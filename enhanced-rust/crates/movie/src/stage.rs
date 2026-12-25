//! What is on the screen: the objects that a movie's timelines have put there, and how they change from frame to frame.
use crate::{
    Button, Character, Drawing, Fact, Facts, Field, Font, Label, Letter, Matrix, Morph, Movie, Op, Place, Rect, Style,
    Timeline, Tint,
};
use std::{collections::BTreeMap, sync::Arc};
use swf::{BlendMode, ButtonState, Filter};

/// What to draw, in order, with later things on top.
#[derive(Clone)]
pub enum Node {
    Draw {
        drawing: Arc<Drawing>,
        matrix: Matrix,
        tint: Tint,
    },
    /// `content` shows only where `mask` has something, however transparent.
    Mask {
        mask: Vec<Node>,
        content: Vec<Node>,
    },
    /// Drawn on its own first, then filtered, tinted and blended with what is below.
    Layer {
        content: Vec<Node>,
        filters: Arc<[Filter]>,
        tint: Tint,
        blend: BlendMode,
    },
}

#[derive(Clone, Copy, Debug, PartialEq, Eq, Hash)]
pub struct Id(u32);

pub struct Object {
    pub movie: Arc<Movie>,
    pub parent: Option<Id>,
    pub character: u16,
    pub depth: u16,
    pub name: Option<Arc<str>>,
    pub matrix: Matrix,
    pub tint: Tint,
    pub ratio: u16,
    /// Masks everything from here up to this depth.
    pub clip_depth: Option<u16>,
    pub filters: Arc<[Filter]>,
    pub blend: BlendMode,
    pub visible: bool,
    /// Moved or coloured by the game: from then on its timeline leaves place and colour alone, as in Flash.
    pub held: bool,
    /// The frame that put it there.
    placed: usize,
    pub kind: Kind,
}

pub enum Kind {
    Drawing(Arc<Drawing>),
    Morph(Arc<Morph>),
    Label(Arc<Label>),
    /// A text field, with its letters in their places.
    Field(Vec<Letter>),
    Clip(Clip),
    Button {
        button: Arc<Button>,
        state: ButtonState,
        children: BTreeMap<u16, Id>,
    },
}

pub struct Clip {
    pub timeline: Arc<Timeline>,
    /// Counts from 0.
    pub frame: usize,
    pub playing: bool,
    pub children: BTreeMap<u16, Id>,
    /// What the game itself draws here, below the children.
    pub pen: Option<Arc<Drawing>>,
}

impl Clip {
    fn new(timeline: Arc<Timeline>) -> Clip {
        Clip { timeline, frame: 0, playing: true, children: BTreeMap::new(), pen: None }
    }
}

/// Finds a font to stand in for one whose letters are not in the movie.
pub type Fallback = Arc<dyn Fn(&Style) -> Option<Arc<Font>> + Send + Sync>;

pub struct Stage {
    objects: Vec<Option<Object>>,
    free: Vec<u32>,
    pub root: Id,
    fallback: Fallback,
    /// Frames with scripts that were entered since [`Stage::entered`] was asked.
    entered: Vec<(Id, usize)>,
}

impl Stage {
    pub fn new(movie: Arc<Movie>, fallback: Fallback) -> Stage {
        let mut stage = Stage { objects: Vec::new(), free: Vec::new(), root: Id(0), fallback, entered: Vec::new() };
        let timeline = movie.root.clone();
        stage.root = stage.add(Object {
            movie,
            parent: None,
            character: 0,
            depth: 0,
            name: None,
            matrix: Matrix::IDENTITY,
            tint: Tint::NONE,
            ratio: 0,
            clip_depth: None,
            filters: Arc::default(),
            blend: BlendMode::Normal,
            visible: true,
            held: false,
            placed: 0,
            kind: Kind::Clip(Clip::new(timeline)),
        });
        stage.enter(stage.root, 0);
        stage
    }

    pub fn get(&self, id: Id) -> Option<&Object> {
        self.objects.get(id.0 as usize)?.as_ref()
    }

    pub fn get_mut(&mut self, id: Id) -> Option<&mut Object> {
        self.objects.get_mut(id.0 as usize)?.as_mut()
    }

    pub fn clip(&self, id: Id) -> Option<&Clip> {
        if let Kind::Clip(c) = &self.get(id)?.kind { Some(c) } else { None }
    }

    pub fn clip_mut(&mut self, id: Id) -> Option<&mut Clip> {
        if let Kind::Clip(c) = &mut self.get_mut(id)?.kind { Some(c) } else { None }
    }

    /// How many objects there are.
    pub fn count(&self) -> usize {
        self.objects.len() - self.free.len()
    }

    fn add(&mut self, object: Object) -> Id {
        if let Some(i) = self.free.pop() {
            self.objects[i as usize] = Some(object);
            return Id(i);
        }
        self.objects.push(Some(object));
        Id(self.objects.len() as u32 - 1)
    }

    fn remove(&mut self, id: Id) {
        let Some(object) = self.objects[id.0 as usize].take() else { return };
        self.free.push(id.0);
        for child in children(&object).into_iter().flatten() {
            self.remove(*child.1);
        }
    }

    /// Moves every clip that plays to its next frame.
    pub fn tick(&mut self) {
        // a clip that this step adds starts with the next one
        let mut clips = Vec::new();
        self.collect(self.root, &mut clips);
        for id in clips {
            let Some(clip) = self.clip(id).filter(|c| c.playing && c.timeline.frames.len() > 1) else { continue };
            let next = clip.frame + 1;
            if next < clip.timeline.frames.len() {
                self.enter(id, next);
            } else {
                self.go(id, 0);
            }
        }
    }

    fn collect(&self, id: Id, out: &mut Vec<Id>) {
        let Some(object) = self.get(id) else { return };
        if matches!(object.kind, Kind::Clip(_)) {
            out.push(id);
        }
        for child in children(object).into_iter().flatten() {
            self.collect(*child.1, out);
        }
    }

    /// Jumps to a frame, counted from 0. What stays on the screen from here to there is kept as it is.
    pub fn go(&mut self, id: Id, frame: usize) {
        let Some(clip) = self.clip(id) else { return };
        let timeline = clip.timeline.clone();
        let frame = frame.min(timeline.frames.len().saturating_sub(1));
        if frame == clip.frame {
            self.obey(id);
            return;
        }
        // Work out what each depth holds in the end, then change what is there.
        let from = if frame > clip.frame { clip.frame + 1 } else { 0 };
        let mut end: BTreeMap<u16, (Place, usize)> = BTreeMap::new();
        let mut gone = Vec::new();
        for (i, f) in timeline.frames[..=frame].iter().enumerate().skip(from) {
            for op in &f.ops {
                match op {
                    Op::Remove(depth) => {
                        end.remove(depth);
                        gone.push(*depth);
                    }
                    Op::Place(p) => match end.get_mut(&p.depth) {
                        Some((old, _)) if p.moves => merge(old, p),
                        Some(_) => {}
                        None => _ = end.insert(p.depth, ((**p).clone(), i)),
                    },
                }
            }
        }
        if from == 0 {
            // Backwards: only what the same frame puts there again may stay.
            let old: Vec<_> = clip.children.iter().map(|(d, id)| (*d, *id)).collect();
            for (depth, child) in old {
                let same = self.get(child).is_some_and(|o| {
                    end.get(&depth).is_some_and(|(p, placed)| *placed == o.placed && p.character == Some(o.character))
                });
                if !same {
                    self.take(id, depth);
                }
            }
        } else {
            for depth in gone {
                self.take(id, depth);
            }
        }
        for (place, placed) in end.values() {
            let there = self.clip(id).is_some_and(|c| c.children.contains_key(&place.depth));
            self.place(id, &Place { moves: there || place.moves, ..place.clone() }, *placed);
        }
        if let Some(clip) = self.clip_mut(id) {
            clip.frame = frame;
        }
        self.obey(id);
    }

    /// Goes to the next frame.
    fn enter(&mut self, id: Id, frame: usize) {
        let Some(clip) = self.clip_mut(id) else { return };
        clip.frame = frame;
        let timeline = clip.timeline.clone();
        let Some(f) = timeline.frames.get(frame) else { return };
        for op in &f.ops {
            match op {
                Op::Place(p) => self.place(id, p, frame),
                Op::Remove(depth) => self.take(id, *depth),
            }
        }
        self.obey(id);
    }

    /// What a frame's script plainly says about its own clip: that it stops, or isn't seen.
    fn obey(&mut self, id: Id) {
        let Some(object) = self.get(id) else { return };
        let version = object.movie.version;
        let Some(clip) = self.clip_mut(id) else { return };
        let frame = clip.frame;
        if clip.timeline.frames.get(frame).is_none_or(|f| f.scripts.is_empty()) {
            return;
        }
        let scripts = clip.timeline.frames[frame].scripts.clone();
        if scripts.iter().any(|s| stops(s, version)) {
            clip.playing = false;
        }
        let mut facts = Facts::default();
        for s in &scripts {
            facts.read(s, version, &[]);
        }
        if let Some(Fact::Flag(visible)) = facts.values.get("this._visible")
            && let Some(o) = self.get_mut(id)
        {
            o.visible = *visible;
        }
        // areas to click on, which still can be touched
        if facts.number("this._alpha") == Some(0.0)
            && let Some(o) = self.get_mut(id)
        {
            o.tint.mul[3] = 0.0;
        }
        self.entered.push((id, frame));
    }

    /// The frames with scripts that clips have entered since the last call, for the game to act on.
    pub fn entered(&mut self) -> Vec<(Id, usize)> {
        std::mem::take(&mut self.entered)
    }

    fn take(&mut self, id: Id, depth: u16) {
        if let Some(child) = self.clip_mut(id).and_then(|c| c.children.remove(&depth)) {
            self.remove(child);
        }
    }

    fn place(&mut self, id: Id, p: &Place, frame: usize) {
        let Some(movie) = self.get(id).map(|o| o.movie.clone()) else { return };
        let old = self.clip(id).and_then(|c| c.children.get(&p.depth).copied());
        match (old, p.character) {
            (Some(child), character) if p.moves => {
                let swap = character.filter(|c| self.get(child).is_some_and(|o| o.character != *c));
                if let Some(character) = swap {
                    let ratio = p.ratio.unwrap_or(0);
                    let Some(kind) = self.make(&movie, character) else { return };
                    let inside = self.get(child).and_then(children).cloned().unwrap_or_default();
                    for grandchild in inside.into_values() {
                        self.remove(grandchild);
                    }
                    if let Some(o) = self.get_mut(child) {
                        (o.character, o.kind, o.ratio, o.placed) = (character, kind, ratio, frame);
                    }
                }
                if let Some(o) = self.get_mut(child) {
                    change(o, p);
                }
                if swap.is_some() {
                    self.start(child);
                }
            }
            (None, Some(character)) => {
                let Some(kind) = self.make(&movie, character) else { return };
                let mut object = Object {
                    movie,
                    parent: Some(id),
                    character,
                    depth: p.depth,
                    name: None,
                    matrix: Matrix::IDENTITY,
                    tint: Tint::NONE,
                    ratio: 0,
                    clip_depth: None,
                    filters: Arc::default(),
                    blend: BlendMode::Normal,
                    visible: true,
                    held: false,
                    placed: frame,
                    kind,
                };
                change(&mut object, p);
                let child = self.add(object);
                if let Some(clip) = self.clip_mut(id) {
                    clip.children.insert(p.depth, child);
                }
                self.start(child);
            }
            // Something is there already, or there is nothing to change.
            _ => {}
        }
    }

    fn make(&self, movie: &Arc<Movie>, character: u16) -> Option<Kind> {
        Some(match movie.characters.get(&character)? {
            Character::Drawing(d) => Kind::Drawing(d.clone()),
            Character::Morph(m) => Kind::Morph(m.clone()),
            Character::Label(l) => Kind::Label(l.clone()),
            Character::Field(f) => Kind::Field(f.lay_out(&f.text, &self.fonts(movie, f))),
            Character::Clip(t) => Kind::Clip(Clip::new(t.clone())),
            Character::Button(b) => Kind::Button { button: b.clone(), state: ButtonState::UP, children: BTreeMap::new() },
            Character::Bitmap(_) | Character::Font(_) | Character::Sound(_) => return None,
        })
    }

    fn fonts<'a>(&'a self, movie: &'a Movie, field: &'a Field) -> impl Fn(&Style) -> Option<Arc<Font>> + 'a {
        move |s| {
            let face = if s.face.is_empty() { field.font.as_ref().map_or("", |f| &f.name) } else { &s.face };
            let named = Style { face: face.to_string(), ..s.clone() };
            movie.font(face, s.bold, s.italic).cloned().or_else(|| (self.fallback)(&named))
        }
    }

    fn start(&mut self, id: Id) {
        match self.get(id).map(|o| &o.kind) {
            Some(Kind::Clip(_)) => self.enter(id, 0),
            Some(Kind::Button { state, .. }) => self.press(id, *state),
            _ => {}
        }
    }

    /// Shows a button in another state.
    pub fn press(&mut self, id: Id, to: ButtonState) {
        let Some(object) = self.get_mut(id) else { return };
        let movie = object.movie.clone();
        let Kind::Button { button, state, children } = &mut object.kind else { return };
        *state = to;
        let (button, old) = (button.clone(), std::mem::take(children));
        for child in old.into_values() {
            self.remove(child);
        }
        for r in button.records.iter().filter(|r| r.states.intersects(to)) {
            let Some(kind) = self.make(&movie, r.character) else { continue };
            let child = self.add(Object {
                movie: movie.clone(),
                parent: Some(id),
                character: r.character,
                depth: r.depth,
                name: None,
                matrix: r.matrix,
                tint: r.tint,
                ratio: 0,
                clip_depth: None,
                filters: r.filters.clone(),
                blend: r.blend,
                visible: true,
                held: false,
                placed: 0,
                kind,
            });
            if let Some(Kind::Button { children, .. }) = self.get_mut(id).map(|o| &mut o.kind) {
                children.insert(r.depth, child);
            }
            self.start(child);
        }
    }

    /// The button under a point of the stage, looking through everything that isn't one, as Flash does.
    pub fn button_at(&self, at: [f32; 2]) -> Option<Id> {
        self.find(self.root, at)
    }

    fn find(&self, id: Id, at: [f32; 2]) -> Option<Id> {
        let o = self.get(id).filter(|o| o.visible)?;
        let at = o.matrix.invert()?.apply(at);
        match &o.kind {
            Kind::Button { button, .. } => {
                let mut area = button.records.iter().filter(|r| r.states.contains(ButtonState::HIT_TEST));
                area.any(|r| touches(&o.movie, r.character, &r.matrix, at)).then_some(id)
            }
            Kind::Clip(clip) => {
                // from the top down, but only what its masks let through
                let list: Vec<_> = clip.children.iter().filter_map(|(d, id)| Some((*d, *id, self.get(*id)?))).collect();
                let masks: Vec<_> = list.iter().filter_map(|(d, id, o)| Some((*d, o.clip_depth?, *id))).collect();
                (list.iter().rev().filter(|(_, _, o)| o.clip_depth.is_none())).find_map(|(depth, id, _)| {
                    let shown = (masks.iter())
                        .filter(|(from, to, _)| from < depth && depth <= to)
                        .all(|(_, _, mask)| self.covers(*mask, at));
                    if shown { self.find(*id, at) } else { None }
                })
            }
            _ => None,
        }
    }

    /// Whether an object has something at a point of its parent.
    pub fn covers(&self, id: Id, at: [f32; 2]) -> bool {
        let Some(o) = self.get(id) else { return false };
        let Some(at) = o.matrix.invert().map(|m| m.apply(at)) else { return false };
        match &o.kind {
            Kind::Drawing(d) => d.hit(at),
            Kind::Morph(m) => m.at(o.ratio).hit(at),
            Kind::Label(l) => l.bounds.contains(at),
            Kind::Field(_) => false,
            Kind::Clip(Clip { children, .. }) | Kind::Button { children, .. } => children.values().any(|c| self.covers(*c, at)),
        }
    }

    /// From an object's own coordinates to the stage's.
    pub fn world(&self, id: Id) -> Matrix {
        let (mut out, mut at) = (Matrix::IDENTITY, Some(id));
        while let Some(o) = at.and_then(|id| self.get(id)) {
            (out, at) = (out.then(&o.matrix), o.parent);
        }
        out
    }

    /// The box around an object in its parent, whether or not it is visible.
    pub fn bounds(&self, id: Id) -> Rect {
        self.get(id).map_or(Rect::EMPTY, |o| self.bounds_inside(id, &o.matrix))
    }

    /// The box around what is in an object, in the coordinates that `matrix` leads to.
    pub fn bounds_inside(&self, id: Id, matrix: &Matrix) -> Rect {
        let Some(o) = self.get(id) else { return Rect::EMPTY };
        match &o.kind {
            Kind::Drawing(d) => d.bounds.through(matrix),
            Kind::Morph(m) => m.at(o.ratio).bounds.through(matrix),
            Kind::Label(l) => l.bounds.through(matrix),
            Kind::Field(letters) => {
                letters.iter().fold(Rect::EMPTY, |all, l| all.union(&l.drawing.bounds.through(&l.matrix.then(matrix))))
            }
            Kind::Clip(Clip { children, .. }) | Kind::Button { children, .. } => {
                children.values().fold(Rect::EMPTY, |all, c| {
                    let Some(child) = self.get(*c) else { return all };
                    all.union(&self.bounds_inside(*c, &child.matrix.then(matrix)))
                })
            }
        }
    }

    /// An object by its name, in any case, as Flash finds them.
    pub fn child(&self, id: Id, name: &str) -> Option<Id> {
        let list = children(self.get(id)?)?;
        list.values()
            .copied()
            .find(|c| self.get(*c).and_then(|o| o.name.as_deref()).is_some_and(|n| n.eq_ignore_ascii_case(name)))
    }

    /// An object by names with dots between them.
    pub fn find_path(&self, id: Id, path: &str) -> Option<Id> {
        path.split('.').try_fold(id, |at, name| self.child(at, name))
    }

    pub fn children_of(&self, id: Id) -> Vec<Id> {
        self.get(id).and_then(children).map(|c| c.values().copied().collect()).unwrap_or_default()
    }

    /// Puts another movie in a clip's place. The clip keeps its name, place and colour.
    pub fn load(&mut self, id: Id, movie: Arc<Movie>) {
        for child in self.children_of(id) {
            self.remove(child);
        }
        let Some(o) = self.get_mut(id) else { return };
        o.kind = Kind::Clip(Clip::new(movie.root.clone()));
        o.movie = movie;
        self.enter(id, 0);
    }

    /// Puts a character of a movie into a clip, or an empty clip without one. Something at the same depth goes.
    pub fn attach(&mut self, parent: Id, movie: &Arc<Movie>, character: Option<u16>, depth: u16, name: &str) -> Option<Id> {
        let kind = match character {
            Some(c) => self.make(movie, c)?,
            None => Kind::Clip(Clip::new(Arc::default())),
        };
        self.take(parent, depth);
        self.clip(parent)?;
        let id = self.add(Object {
            movie: movie.clone(),
            parent: Some(parent),
            character: character.unwrap_or(0),
            depth,
            name: Some(name.into()),
            matrix: Matrix::IDENTITY,
            tint: Tint::NONE,
            ratio: 0,
            clip_depth: None,
            filters: Arc::default(),
            blend: BlendMode::Normal,
            visible: true,
            held: true,
            placed: usize::MAX,
            kind,
        });
        self.clip_mut(parent)?.children.insert(depth, id);
        self.start(id);
        Some(id)
    }

    /// Puts an empty clip into a clip.
    pub fn group(&mut self, parent: Id, depth: u16, name: &str) -> Option<Id> {
        let movie = self.get(parent)?.movie.clone();
        self.attach(parent, &movie, None, depth, name)
    }

    /// Takes an object off the stage.
    pub fn detach(&mut self, id: Id) {
        if let Some((parent, depth)) = self.get(id).and_then(|o| Some((o.parent?, o.depth))) {
            self.take(parent, depth);
        }
    }

    /// Exchanges the depths of two objects in the same clip.
    pub fn swap(&mut self, a: Id, b: Id) {
        let place = |id| self.get(id).and_then(|o| Some((o.parent?, o.depth)));
        let (Some((parent, da)), Some((other, db))) = (place(a), place(b)) else { return };
        if parent != other || a == b {
            return;
        }
        if let Some(clip) = self.clip_mut(parent) {
            clip.children.insert(da, b);
            clip.children.insert(db, a);
        }
        for (id, depth) in [(a, db), (b, da)] {
            if let Some(o) = self.get_mut(id) {
                o.depth = depth;
            }
        }
    }

    /// Shows a frame by its label or number (from 1) and stops there, or plays on from it.
    pub fn show(&mut self, id: Id, frame: &str, play: bool) -> bool {
        let Some(clip) = self.clip(id) else { return false };
        let label = clip.timeline.labels.get(&frame.to_lowercase()).copied();
        let Some(to) = label.or_else(|| frame.parse::<usize>().ok()?.checked_sub(1)) else { return false };
        if to >= clip.timeline.frames.len().max(1) {
            return false;
        }
        if let Some(clip) = self.clip_mut(id) {
            clip.playing = play;
        }
        self.go(id, to);
        // the frame's own script may stop it, but not start it
        if !play && let Some(clip) = self.clip_mut(id) {
            clip.playing = false;
        }
        true
    }

    /// Writes other words, without any markup, into a text field.
    pub fn write(&mut self, id: Id, text: &str) {
        let Some(o) = self.get(id) else { return };
        let movie = o.movie.clone();
        let Some(Character::Field(f)) = movie.characters.get(&o.character) else { return };
        let marked = f.html.then(|| text.replace('&', "&amp;").replace('<', "&lt;").replace('\n', "<br>"));
        let letters = f.lay_out(marked.as_deref().unwrap_or(text), &self.fonts(&movie, f));
        if let Some(o) = self.get_mut(id) {
            o.kind = Kind::Field(letters);
        }
    }

    pub fn scene(&self) -> Vec<Node> {
        let mut out = Vec::new();
        self.draw(self.root, &Matrix::IDENTITY, &Tint::NONE, false, &mut out);
        out
    }

    /// One object alone, where it is on the stage, even if it is hidden.
    pub fn scene_of(&self, id: Id) -> Vec<Node> {
        let mut out = Vec::new();
        let Some(o) = self.get(id) else { return out };
        self.draw_inside(o, &self.world(id), &o.tint, false, &mut out);
        out
    }

    fn draw(&self, id: Id, matrix: &Matrix, tint: &Tint, masking: bool, out: &mut Vec<Node>) {
        let Some(o) = self.get(id).filter(|o| o.visible || masking) else { return };
        let matrix = o.matrix.then(matrix);
        let tint = o.tint.then(tint);
        if !masking && tint.hides() {
            return;
        }
        if !masking && (!o.filters.is_empty() || !matches!(o.blend, BlendMode::Normal)) {
            // Filters see the object's own colours; other layers are tinted piece by piece, like everything else.
            let (inner, outer) = if o.filters.is_empty() { (tint, Tint::NONE) } else { (Tint::NONE, tint) };
            let mut content = Vec::new();
            self.draw_inside(o, &matrix, &inner, masking, &mut content);
            if !content.is_empty() {
                out.push(Node::Layer { content, filters: o.filters.clone(), tint: outer, blend: o.blend });
            }
            return;
        }
        self.draw_inside(o, &matrix, &tint, masking, out);
    }

    fn draw_inside(&self, o: &Object, matrix: &Matrix, tint: &Tint, masking: bool, out: &mut Vec<Node>) {
        match &o.kind {
            Kind::Drawing(d) => out.push(Node::Draw { drawing: d.clone(), matrix: *matrix, tint: *tint }),
            Kind::Morph(m) => out.push(Node::Draw { drawing: m.at(o.ratio), matrix: *matrix, tint: *tint }),
            Kind::Label(l) => out.extend(l.letters.iter().map(|l| l.node(matrix, tint))),
            Kind::Field(letters) => out.extend(letters.iter().map(|l| l.node(matrix, tint))),
            Kind::Clip(Clip { children, .. }) | Kind::Button { children, .. } => {
                if let Kind::Clip(Clip { pen: Some(drawing), .. }) = &o.kind {
                    out.push(Node::Draw { drawing: drawing.clone(), matrix: *matrix, tint: *tint });
                }
                let list: Vec<_> = children.iter().map(|(d, id)| (*d, *id)).collect();
                self.draw_list(&list, matrix, tint, masking, out);
            }
        }
    }

    fn draw_list(&self, mut list: &[(u16, Id)], matrix: &Matrix, tint: &Tint, masking: bool, out: &mut Vec<Node>) {
        while let Some(((_, id), rest)) = list.split_first() {
            list = rest;
            let Some(top) = self.get(*id).and_then(|o| o.clip_depth) else {
                self.draw(*id, matrix, tint, masking, out);
                continue;
            };
            let (inside, after) = list.split_at(list.partition_point(|(depth, _)| *depth <= top));
            list = after;
            let (mut mask, mut content) = (Vec::new(), Vec::new());
            self.draw(*id, matrix, &Tint::NONE, true, &mut mask);
            self.draw_list(inside, matrix, tint, masking, &mut content);
            if !content.is_empty() {
                out.push(Node::Mask { mask, content });
            }
        }
    }
}

/// The box around some nodes, without what filters add.
pub fn bounds(nodes: &[Node]) -> Rect {
    nodes.iter().fold(Rect::EMPTY, |all, node| {
        all.union(&match node {
            Node::Draw { drawing, matrix, .. } => drawing.bounds.through(matrix),
            Node::Mask { mask, content } => {
                let r = bounds(mask).intersect(&bounds(content));
                if r.is_empty() { Rect::EMPTY } else { r }
            }
            Node::Layer { content, .. } => bounds(content),
        })
    })
}

/// Whether a character has something at a point, in its first frame.
fn touches(movie: &Movie, character: u16, matrix: &Matrix, at: [f32; 2]) -> bool {
    let Some(at) = matrix.invert().map(|m| m.apply(at)) else { return false };
    match movie.characters.get(&character) {
        Some(Character::Drawing(d)) => d.hit(at),
        Some(Character::Morph(m)) => m.at(0).hit(at),
        Some(Character::Label(l)) => l.bounds.contains(at),
        Some(Character::Field(f)) => f.bounds.contains(at),
        Some(Character::Clip(t)) => (t.frames.iter().take(1).flat_map(|f| &f.ops)).any(|op| match op {
            Op::Place(p) => {
                let matrix = p.matrix.unwrap_or_default();
                p.character.is_some_and(|c| touches(movie, c, &matrix, at))
            }
            Op::Remove(_) => false,
        }),
        _ => false,
    }
}

fn children(o: &Object) -> Option<&BTreeMap<u16, Id>> {
    match &o.kind {
        Kind::Clip(Clip { children, .. }) | Kind::Button { children, .. } => Some(children),
        _ => None,
    }
}

fn change(o: &mut Object, p: &Place) {
    if !o.held {
        o.matrix = p.matrix.unwrap_or(o.matrix);
        o.tint = p.tint.unwrap_or(o.tint);
    }
    o.ratio = p.ratio.unwrap_or(o.ratio);
    o.clip_depth = p.clip_depth.or(o.clip_depth);
    o.blend = p.blend.unwrap_or(o.blend);
    o.visible = p.visible.unwrap_or(o.visible);
    if let Some(filters) = &p.filters {
        o.filters = filters.clone();
    }
    if let Some(name) = &p.name {
        o.name = Some(name.clone());
    }
}

fn merge(old: &mut Place, p: &Place) {
    old.character = p.character.or(old.character);
    old.matrix = p.matrix.or(old.matrix);
    old.tint = p.tint.or(old.tint);
    old.ratio = p.ratio.or(old.ratio);
    old.clip_depth = p.clip_depth.or(old.clip_depth);
    old.blend = p.blend.or(old.blend);
    old.visible = p.visible.or(old.visible);
    old.filters = p.filters.clone().or(old.filters.take());
    old.name = p.name.clone().or(old.name.take());
}

/// Whether a script stops its clip before it decides anything.
fn stops(script: &[u8], version: u8) -> bool {
    use swf::avm1::types::Action;
    let mut reader = swf::avm1::read::Reader::new(script, version);
    while let Ok(action) = reader.read_action() {
        match action {
            Action::Stop => return true,
            Action::End | Action::If(_) | Action::Jump(_) => return false,
            _ => {}
        }
    }
    false
}
