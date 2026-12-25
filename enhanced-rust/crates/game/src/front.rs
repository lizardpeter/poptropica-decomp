//! What lies over the room: the pointer, the names of paintings, cards of found things, the backpack and pictures to look at.
//! While a card or a picture is open, the room stands still, as in the original.
use crate::{
    Files,
    pose::Pose,
    room::{own_facts, plain},
    save::Save,
    say::fit,
};
use poptropica_movie::{ClipEventFlag, Contour, Drawing, Fill, Id, Matrix, Movie, Node, Op, Paint, Place, Segment, Stage};
use std::{collections::VecDeque, sync::Arc};

/// A card's size, whose middle is its origin.
const CARD: [f64; 2] = [280.0, 400.0];
/// The backpack's place, from the right side.
const BAG: [f64; 2] = [36.0, 30.0];

#[derive(Clone, Debug, PartialEq)]
pub enum Sheet {
    Found(u32),
    Gave(u32),
    /// A movie of the original's `popups`.
    Picture(String),
    Backpack,
}

/// What the pointer shows.
#[derive(Clone, Debug, Default, PartialEq)]
pub enum Pointer {
    #[default]
    Arrow,
    /// Where it is, seen from the player's feet.
    Walk([f64; 2]),
    Click,
    Exit {
        label: String,
        angle: f64,
        mirrored: bool,
    },
    Loading,
}

struct Card {
    item: u32,
    id: Id,
    pose: Pose,
    wish: Pose,
}

struct Open {
    sheet: Sheet,
    id: Id,
    cards: Vec<Card>,
    /// Places in a picture that tell something when the pointer is over them.
    hints: Vec<(Id, String)>,
    age: u32,
    leaving: bool,
    filled: bool,
}

/// A click on a card's button: put it on or take it off.
pub struct Wear {
    pub item: u32,
    pub on: bool,
}

#[derive(Default)]
pub struct Front {
    layer: Option<Id>,
    pointer: Option<Id>,
    bag: Option<Id>,
    info: Option<(Id, String, f32)>,
    pub queue: VecDeque<Sheet>,
    open: Option<Open>,
    /// Where the player is seen, for things that are given away.
    pub from: [f64; 2],
}

pub fn block(w: f64, h: f64, color: [u8; 4]) -> Arc<Drawing> {
    let (w, h) = (w as f32, h as f32);
    let segments = [[w, 0.0], [w, h], [0.0, h], [0.0, 0.0]].map(Segment::Line).to_vec();
    Arc::new(Drawing::new(vec![Paint {
        fill: Fill::Color(color),
        stroke: None,
        contours: vec![Contour { start: [0.0; 2], segments }],
    }]))
}

fn file(files: &mut Files, path: &str) -> Option<Arc<Movie>> {
    files.get(path)?
}

impl Front {
    /// Begins again on a new stage.
    pub fn restart(&mut self, stage: &mut Stage) {
        let queue = std::mem::take(&mut self.queue);
        *self = Front { layer: stage.group(stage.root, 2, "front"), queue, ..Front::default() };
    }

    pub fn is_open(&self) -> bool {
        self.open.is_some() || !self.queue.is_empty()
    }

    fn over_bag(&self, at: [f64; 2], width: f64) -> bool {
        self.bag.is_some() && (at[0] - width + BAG[0]).abs() < 26.0 && (at[1] - BAG[1]).abs() < 24.0
    }

    /// One frame. Says whether it took the click, and what is put on or taken off.
    pub fn tick(
        &mut self,
        stage: &mut Stage,
        files: &mut Files,
        save: &Save,
        size: [f64; 2],
        at: [f64; 2],
        pressed: bool,
    ) -> (bool, Option<Wear>) {
        let Some(layer) = self.layer else { return (false, None) };
        let mut wear = None;
        let bag = save.islands.get(&save.island).is_some_and(|i| !i.items.is_empty());
        if bag
            && self.bag.is_none()
            && let Some(gameplay) = file(files, "gameplay.swf")
        {
            let bar = stage.attach(layer, &gameplay, Some(422), 10, "bag");
            for part in bar.map(|b| stage.children_of(b)).unwrap_or_default() {
                let keep = stage.get(part).is_some_and(|o| o.name.as_deref() == Some("btnInventory"));
                if keep {
                    Pose { x: 0.0, y: 0.0, ..Pose::from(stage, part) }.put(stage, part);
                } else {
                    stage.detach(part);
                }
            }
            self.bag = bar;
        }
        if let Some(b) = self.bag {
            Pose { x: size[0] - BAG[0], y: BAG[1], turn: 0.0, wide: 125.0, high: 125.0 }.put(stage, b);
        }
        let mut taken = self.is_open();
        if !taken && pressed && self.over_bag(at, size[0]) {
            self.queue.push_back(Sheet::Backpack);
            taken = true;
        }
        if self.open.is_none()
            && let Some(sheet) = self.queue.pop_front()
            && let Some(id) = stage.group(layer, 20, "sheet")
        {
            self.open = Some(Open { sheet, id, cards: Vec::new(), hints: Vec::new(), age: 0, leaving: false, filled: false });
        }
        if let Some(mut open) = self.open.take() {
            let from = self.from;
            if !open.filled {
                open.filled = open.fill(stage, files, save, size, from);
            } else {
                wear = open.tick(stage, save, size, at, pressed);
            }
            if open.is_gone() {
                stage.detach(open.id);
            } else {
                self.open = Some(open);
            }
        }
        (taken, wear)
    }

    /// What a picture tells about the place under the pointer.
    pub fn hint(&self, stage: &Stage, at: [f64; 2]) -> Option<String> {
        let open = self.open.as_ref().filter(|o| !o.leaving)?;
        let (_, text) = open.hints.iter().find(|(id, _)| {
            let parent = stage.get(*id).and_then(|o| o.parent);
            let inside = parent.and_then(|p| stage.world(p).invert()).map(|m| m.apply(at.map(|v| v as f32)));
            inside.is_some_and(|p| stage.covers(*id, p))
        })?;
        Some(text.clone())
    }

    /// Names what is under the pointer, as the museum does.
    pub fn name(&mut self, stage: &mut Stage, files: &mut Files, text: Option<&str>, at: [f64; 2], width: f64) {
        let Some(layer) = self.layer else { return };
        if self.info.as_ref().map(|i| i.1.as_str()) != text {
            if let Some((id, ..)) = self.info.take() {
                stage.detach(id);
            }
            if let Some(text) = text
                && let Some(gameplay) = file(files, "gameplay.swf")
                && let Some(id) = stage.attach(layer, &gameplay, Some(426), 25, "info")
            {
                note(stage, id, text);
                self.info = Some((id, text.to_string(), 0.0));
            }
        }
        if let Some((id, _, shown)) = &mut self.info {
            *shown = (*shown + 0.1).min(1.0);
            let b = stage.bounds_inside(*id, &Matrix::IDENTITY);
            let half = f64::from(b.width()) / 2.0 + 8.0;
            let x = at[0].clamp(half, (width - half).max(half));
            // above the pointer, below it at the top of the view
            let above = at[1] - f64::from(b.max[1]) - 18.0;
            let y = if above + f64::from(b.min[1]) < 4.0 { at[1] - f64::from(b.min[1]) + 40.0 } else { above };
            Pose { x, y, turn: 0.0, wide: 100.0, high: 100.0 }.put(stage, *id);
            if let Some(o) = stage.get_mut(*id) {
                o.tint.mul[3] = *shown;
            }
        }
    }

    /// Chooses what the pointer looks like. It is drawn apart from everything else, so that it never lags behind the hand.
    pub fn point(&mut self, stage: &mut Stage, files: &mut Files, at: [f64; 2], kind: &Pointer, width: f64) {
        let Some(layer) = self.layer else { return };
        if self.pointer.is_none()
            && let Some(framework) = file(files, "framework.swf")
        {
            let clip = framework.exports.get("LibPointer").copied();
            self.pointer = clip.and_then(|c| stage.attach(layer, &framework, Some(c), 30, "pointer"));
        }
        let Some(id) = self.pointer else { return };
        if let Some(o) = stage.get_mut(id) {
            o.visible = false;
        }
        let kind = if self.open.is_some() || self.over_bag(at, width) { &Pointer::Click } else { kind };
        let frame = match kind {
            Pointer::Arrow => "arrow",
            Pointer::Walk(_) => "directional",
            Pointer::Click => "click",
            Pointer::Exit { angle, .. } if *angle == 360.0 => "exit3D",
            Pointer::Exit { .. } => "exit",
            Pointer::Loading => "loading",
        };
        stage.show(id, frame, false);
        match kind {
            Pointer::Walk([x, y]) => {
                // as `updatePointer`
                let Some(c) = stage.child(id, "directional") else { return };
                let level = if *x >= 0.0 { 180.0 } else { 0.0 };
                let turn = ((y + 50.0) / x).atan().to_degrees() + level;
                let (frame, turn) = match () {
                    () if x.abs() < 60.0 && (10.0..120.0).contains(y) => ("none", turn),
                    () if *y > 120.0 => ("up", turn),
                    () if *y < -10.0 => ("down", turn),
                    () => ("side", level),
                };
                stage.show(c, frame, false);
                Pose { turn: if turn.is_finite() { turn } else { 0.0 }, ..Pose::from(stage, c) }.put(stage, c);
                if let Some(base) = stage.child(c, "base").filter(|_| frame != "none" && frame != "down") {
                    Pose { wide: x.hypot(y + 65.0).min(700.0), ..Pose::from(stage, base) }.put(stage, base);
                }
            }
            Pointer::Exit { label, angle, mirrored } => {
                if let Some(c) = stage.child(id, "exit").filter(|_| *angle != 360.0) {
                    let wide = if *mirrored { -100.0 } else { 100.0 };
                    Pose { turn: *angle, wide, high: 100.0, ..Pose::from(stage, c) }.put(stage, c);
                }
                if let Some(c) = stage.child(id, "labelFld") {
                    stage.write(c, label);
                }
            }
            _ => {}
        }
    }
}

impl Front {
    pub fn pointer(&self, stage: &mut Stage, at: [f64; 2]) -> Vec<Node> {
        let Some(id) = self.pointer else { return Vec::new() };
        Pose { x: at[0], y: at[1], turn: 0.0, wide: 100.0, high: 100.0 }.put(stage, id);
        stage.scene_of(id)
    }
}

/// Fits a note's back to its words, with a border that stays as wide as it is.
fn note(stage: &mut Stage, id: Id, text: &str) {
    let Some([x, y, w, h]) = fit(stage, id, "1", text, 4.0) else { return };
    if let Some(back) = stage.child(id, "txtBox1") {
        stage.detach(back);
    }
    for (depth, border, color) in [(1, 5.0, [0, 0, 0, 90]), (2, 0.0, [255; 4])] {
        let Some(back) = stage.group(id, depth, "back") else { continue };
        if let Some(clip) = stage.clip_mut(back) {
            clip.pen = Some(block(w + border * 2.0, h + border * 2.0, color));
        }
        Pose { x: x - w / 2.0 - border, y: y - h / 2.0 - border, turn: 0.0, wide: 100.0, high: 100.0 }.put(stage, back);
    }
}

impl Open {
    fn is_gone(&self) -> bool {
        self.leaving && self.age > 12
    }

    /// Puts everything in once the files are there. A missing file closes it.
    fn fill(&mut self, stage: &mut Stage, files: &mut Files, save: &Save, size: [f64; 2], from: [f64; 2]) -> bool {
        let list: Vec<u32> = match &self.sheet {
            Sheet::Found(i) | Sheet::Gave(i) => vec![*i],
            Sheet::Backpack => save.islands.get(&save.island).map(|i| i.items.iter().copied().collect()).unwrap_or_default(),
            Sheet::Picture(path) => {
                let Some(movie) = files.get(&format!("popups/{path}")) else { return false };
                let Some(movie) = movie else {
                    (self.leaving, self.age) = (true, 100);
                    return true;
                };
                self.dim(stage, size);
                let stage_size = [movie.stage.width(), movie.stage.height()].map(f64::from);
                if let Some(id) = stage.attach(self.id, &movie, None, 2, "picture") {
                    stage.load(id, movie);
                    // its first frames only wait for it to load
                    stage.show(id, "3", false);
                    for part in stage.children_of(id) {
                        let facts = own_facts(stage, part);
                        let name = stage.get(part).and_then(|o| o.name.clone()).unwrap_or_default();
                        if let Some(text) = facts.text("infoText") {
                            self.hints.push((part, plain(text)));
                        } else if &*name == "info" || is_link(stage, part) {
                            // the hint is a note of our own, and the websites are gone
                            stage.detach(part);
                        }
                    }
                    let scale = 100.0 * (size[1] / stage_size[1]).min(size[0] / stage_size[0]);
                    let x = (size[0] - stage_size[0] * scale / 100.0) / 2.0;
                    Pose { x, y: 0.0, turn: 0.0, wide: scale, high: scale }.put(stage, id);
                }
                return true;
            }
        };
        // all are asked for before any is waited for
        let movies: Vec<_> = list.iter().map(|i| files.get(&format!("items/item{i}.swf"))).collect();
        if movies.iter().any(Option::is_none) {
            return false;
        }
        if !matches!(self.sheet, Sheet::Gave(_)) {
            self.dim(stage, size);
        }
        let cards: Vec<_> = list.into_iter().zip(movies.into_iter().flatten()).filter_map(|(i, m)| Some((i, m?))).collect();
        // as many in a row as makes them largest
        let best = |columns: usize| {
            let rows = cards.len().div_ceil(columns);
            let scale = (size[0] - 40.0) / (columns as f64 * (CARD[0] + 24.0));
            scale.min((size[1] - 30.0) / (rows as f64 * (CARD[1] + 24.0))).min(1.0)
        };
        let columns = (1..=cards.len().max(1)).max_by(|a, b| best(*a).total_cmp(&best(*b)).then(b.cmp(a))).unwrap_or(1);
        let (scale, rows, count) = (best(columns), cards.len().div_ceil(columns), cards.len());
        for (n, (item, movie)) in cards.into_iter().enumerate() {
            let Some(id) = stage.attach(self.id, &movie, None, 10 + n as u16, "card") else { continue };
            stage.load(id, movie);
            let (row, column) = (n / columns, n % columns);
            let in_row = columns.min(count - row * columns);
            let place = |i: usize, of: usize, card: f64| (i as f64 - (of as f64 - 1.0) / 2.0) * (card + 24.0) * scale;
            let wish = Pose {
                x: size[0] / 2.0 + place(column, in_row, CARD[0]),
                y: size[1] / 2.0 + place(row, rows, CARD[1]),
                turn: 0.0,
                wide: scale * 100.0,
                high: scale * 100.0,
            };
            let small = Pose { wide: 5.0, high: 5.0, ..wish };
            let (pose, wish) = match self.sheet {
                Sheet::Gave(_) => (
                    Pose { x: from[0], y: from[1] - 50.0, ..small },
                    Pose { x: from[0], y: (from[1] - 175.0).max(80.0), wide: 35.0, high: 35.0, ..wish },
                ),
                Sheet::Backpack => (Pose { x: size[0] - BAG[0], y: BAG[1], ..small }, wish),
                _ => (Pose { x: from[0], y: from[1] - 50.0, ..small }, wish),
            };
            pose.put(stage, id);
            self.cards.push(Card { item, id, pose, wish });
        }
        if self.cards.is_empty() {
            (self.leaving, self.age) = (true, 100);
        }
        true
    }

    fn dim(&self, stage: &mut Stage, size: [f64; 2]) {
        if let Some(id) = stage.group(self.id, 1, "dim")
            && let Some(clip) = stage.clip_mut(id)
        {
            clip.pen = Some(block(size[0], size[1], [0, 0, 0, 150]));
        }
    }

    fn leave(&mut self, to: Option<[f64; 2]>) {
        (self.leaving, self.age) = (true, 0);
        for c in &mut self.cards {
            let [x, y] = to.unwrap_or([c.pose.x, c.pose.y]);
            c.wish = Pose { x, y, turn: 0.0, wide: 0.0, high: 0.0 };
        }
    }

    fn tick(&mut self, stage: &mut Stage, save: &Save, size: [f64; 2], at: [f64; 2], pressed: bool) -> Option<Wear> {
        self.age += 1;
        for c in &mut self.cards {
            let near = |now: f64, wish: f64| now + (wish - now) / 4.0;
            c.pose.x = near(c.pose.x, c.wish.x);
            c.pose.y = near(c.pose.y, c.wish.y);
            c.pose.wide = near(c.pose.wide, c.wish.wide);
            c.pose.high = c.pose.wide;
            c.pose.put(stage, c.id);
        }
        if let Some(o) = stage.child(self.id, "dim").and_then(|d| stage.get_mut(d)) {
            o.tint.mul[3] = if self.leaving { 1.0 - self.age as f32 / 12.0 } else { (self.age as f32 / 8.0).min(1.0) }.max(0.0);
        }
        // a card tells itself which of its buttons it has now
        for c in &self.cards {
            let on = worn(save, c.item);
            for (name, shows) in [("card.btnPutOn", !on), ("card.btnTakeOff", on)] {
                if let Some(o) = stage.find_path(c.id, name).and_then(|b| stage.get_mut(b)) {
                    o.visible = shows && costume(c.item).is_some();
                }
            }
        }
        if self.leaving {
            return None;
        }
        let bag = Some([size[0] - BAG[0], BAG[1]]);
        match self.sheet {
            Sheet::Gave(_) => {
                if self.age > 28 {
                    self.leave(Some([self.cards[0].wish.x, self.cards[0].wish.y + 125.0]));
                }
            }
            _ if pressed && self.age > 6 => {
                let over = self.cards.iter().find(|c| {
                    let scale = c.pose.wide / 100.0;
                    let [x, y] = [(at[0] - c.pose.x) / scale, (at[1] - c.pose.y) / scale];
                    costume(c.item).is_some() && x.abs() < 125.0 && (135.0..195.0).contains(&y)
                });
                match over {
                    Some(c) => return Some(Wear { item: c.item, on: !worn(save, c.item) }),
                    None => self.leave(bag),
                }
            }
            _ => {}
        }
        None
    }
}

/// Buttons whose script opens a website.
fn is_link(stage: &Stage, id: Id) -> bool {
    let place = stage.get(id).and_then(|o| Some((o.depth, stage.clip(o.parent?)?)));
    place.is_some_and(|(depth, parent)| {
        let ops = parent.timeline.frames.iter().take(parent.frame + 1).flat_map(|f| &f.ops);
        let on_release = |p: &Place| p.events.iter().any(|e| e.on.contains(ClipEventFlag::RELEASE));
        ops.into_iter().any(|op| matches!(op, Op::Place(p) if p.depth == depth && on_release(p)))
    })
}

/// Which part of the clothes a card changes, and to what.
pub fn costume(item: u32) -> Option<(&'static str, &'static str)> {
    match item {
        5 => Some(("pack", "jet")),
        1001 => Some(("overshirt", "medalEarly")),
        _ => None,
    }
}

fn worn(save: &Save, item: u32) -> bool {
    let Some(look) = &save.look else { return false };
    match costume(item) {
        Some(("pack", c)) => look.pack == c,
        Some((_, c)) => look.overshirt == c,
        None => false,
    }
}
