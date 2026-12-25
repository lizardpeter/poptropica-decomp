//! One visit: the room, everybody in it, the camera, and what a click means. From `gameplay.swf`, frame 1.
use crate::{
    Files,
    actor::{Actor, Event, Goal, Other, State},
    avatar::{Avatar, Look},
    chance::Chance,
    front::{Front, Pointer, Sheet, Wear, block, costume},
    island::{self, Story},
    pose::Pose,
    room::{self, BACKDROP_SCALE, Room, Way},
    save::Save,
    say::{Bubble, Choice, Speaker},
    things,
};
use poptropica_movie::{Fact, Fallback, Id, Matrix, Movie, Node, Rect, Stage, Tint};
use std::sync::Arc;

/// Frames in a second, as in the original.
pub const RATE: f64 = 31.0;
/// How much of a room is seen from top to bottom, in the original's pixels.
pub const HEIGHT: f64 = 480.0;
/// The camera's fastest step.
const PAN: f64 = 70.0;
/// Where bubbles and notes are drawn, above the room.
const LAYER: u16 = 60000;

/// The player's hands since the last frame.
#[derive(Clone, Copy, Debug, Default)]
pub struct Input {
    /// In the original's pixels, from the view's top left corner.
    pub at: [f64; 2],
    pub pressed: bool,
    pub released: bool,
    pub held: bool,
    /// Left, right, up, down.
    pub keys: [bool; 4],
}

struct Bit {
    id: Id,
    pose: Pose,
    speed: [f64; 2],
    heavy: bool,
    age: u32,
}

/// Somebody who isn't an [`Actor`]: a figure with a movement of its own, whom only the island knows.
pub struct Talker {
    pub id: Id,
    /// Where the player stands to listen, seen from there, when it looks to the right.
    pub place: [f64; 2],
    pub height: f64,
}

pub struct Game {
    pub files: Files,
    pub save: Save,
    pub stage: Stage,
    fallback: Fallback,
    pub chance: Chance,
    camera: Id,
    pan: [f64; 2],
    pub width: f64,
    pub room: Option<Room>,
    /// The room to go to next, and which way to look there.
    next: Option<(Way, f64)>,
    pub actors: Vec<Actor>,
    /// Everybody's part in the room, by the same number as in `actors`, and then the talkers.
    names: Vec<String>,
    words: Vec<Words>,
    pub talkers: Vec<Talker>,
    /// Things that can be clicked from anywhere, such as the balloons in the city.
    pub spots: Vec<Id>,
    bubbles: Vec<Bubble>,
    choice: Option<Choice>,
    /// Who answers what when the player has asked.
    answer: Option<(usize, String)>,
    front: Front,
    bits: Vec<Bit>,
    depth: u16,
    story: Option<Box<dyn Story>>,
    /// From 1 when a room has just come up to 0.
    pub shade: f64,
    pub input: Input,
    /// Whether this frame began with a click.
    pub clicked: bool,
    pointed: Pointer,
    /// The room and player's place changed, or something was found: worth writing down.
    pub changed: bool,
}

/// What somebody says.
#[derive(Default)]
struct Words {
    /// To everyone who comes.
    phrase: String,
    /// Questions and the answers to them.
    talks: Vec<(String, String)>,
}

impl Game {
    pub fn new(save: Save, fallback: Fallback, seed: u64) -> Game {
        let mut save = save;
        let mut chance = Chance::new(seed);
        if save.look.is_none() {
            save.look = Some(Look::random(&mut chance, None, true, false));
        }
        if save.island.is_empty() {
            save.island = island::FIRST.0.to_string();
        }
        let first = save.here().room.clone().unwrap_or((island::FIRST.1.to_string(), [f64::NAN; 2]));
        let at = first.1[0].is_finite().then_some(first.1);
        let (stage, camera) = empty(&fallback);
        Game {
            files: Files::default(),
            save,
            stage,
            fallback,
            chance,
            camera,
            pan: [0.0; 2],
            width: 640.0,
            room: None,
            next: Some((Way { room: first.0, at }, 1.0)),
            actors: Vec::new(),
            names: Vec::new(),
            words: Vec::new(),
            talkers: Vec::new(),
            spots: Vec::new(),
            bubbles: Vec::new(),
            choice: None,
            answer: None,
            front: Front::default(),
            bits: Vec::new(),
            depth: LAYER,
            story: None,
            shade: 1.0,
            input: Input::default(),
            clicked: false,
            pointed: Pointer::Loading,
            changed: true,
        }
    }

    pub fn is_loading(&self) -> bool {
        self.next.is_some()
    }

    pub fn go(&mut self, to: Way) {
        let side = self.actors.first().map_or(1.0, |p| p.pose.wide.signum());
        self.next = Some((to, side));
    }

    /// Changes rooms when everything for the next one has arrived.
    fn enter(&mut self) -> Option<()> {
        let (way, side) = self.next.clone()?;
        let island = self.save.island.clone();
        let path = room::path(&island, &way.room);
        // ask for all of them at once
        let need = [path.as_str(), "char.swf", "gameplay.swf", "avatar_head.swf", "avatar_body.swf"];
        let files: Vec<_> = need.iter().map(|p| self.files.get(p)).collect();
        let [movie, body, ..] = &files[..] else { return None };
        if files.iter().any(Option::is_none) {
            return None;
        }
        let (Some(movie), Some(body)) = (movie.clone()?, body.clone()?) else {
            log::error!("there is no room {}", way.room);
            // stay where we are
            self.next = None;
            return None;
        };
        self.next = None;
        self.files.forget_rooms(&path);
        (self.stage, self.camera) = empty(&self.fallback);
        self.stage.load(self.camera, movie);
        self.actors.clear();
        self.names.clear();
        self.words.clear();
        self.talkers.clear();
        self.spots.clear();
        self.bubbles.clear();
        (self.choice, self.answer) = (None, None);
        self.front.restart(&mut self.stage);
        self.bits.clear();
        let mut room = Room::read(&mut self.stage, self.camera, &island, &way.room)?;
        let look = self.save.look.clone()?;
        let player = room.player?;
        if let Some([x, y]) = way.at {
            Pose { x, y, ..Pose::from(&self.stage, player) }.put(&mut self.stage, player);
        }
        self.add(&body, player, look, true, &room);
        if let Some(p) = self.actors.first_mut() {
            p.pose.wide = p.scale * side;
        }
        self.names.push("char".into());
        self.words.push(Words::default());
        for person in std::mem::take(&mut room.people) {
            let args = person.made.unwrap_or_default();
            let arg = |i: usize| args.get(i).and_then(Option::as_ref);
            // people that the original shows only with advertisements
            let Some(look) = look_of(&mut self.chance, &arg) else {
                if let Some(o) = self.stage.get_mut(person.id) {
                    o.visible = false;
                }
                continue;
            };
            if !self.add(&body, person.id, look, false, &room) {
                continue;
            }
            let roams = [0, 1, 2, 3].map(|i| arg(i).and_then(Fact::number).unwrap_or(0.0));
            if let Some(a) = self.actors.last_mut().filter(|_| roams != [0.0; 4]) {
                let [l, r, u, d] = roams;
                a.roams = Some([a.pose.x - l, a.pose.x + r, a.pose.y - u, a.pose.y + d]);
            }
            let text = |name: &str| person.facts.text(name).map(room::plain);
            let talks = (1..=3).filter_map(|n| Some((text(&format!("q{n}"))?, text(&format!("a{n}"))?))).collect();
            let talks = if text("interaction").as_deref() == Some("chat") { talks } else { Vec::new() };
            self.words.push(Words { phrase: text("talkyText").unwrap_or_default(), talks });
            self.names.push(person.name);
        }
        // things taken before are gone
        for hit in &mut room.hits {
            if hit.item.is_some_and(|i| self.save.had(i)) {
                hit.on = false;
                self.stage.detach(hit.id);
            }
        }
        self.story = island::story(&island, &way.room);
        self.room = Some(room);
        if let Some(mut story) = self.story.take() {
            story.begin(self);
            self.story = Some(story);
        }
        self.aim();
        self.shade = 1.0;
        let at = self.actors.first().map(|p| [p.pose.x, p.pose.y])?;
        self.save.here().room = Some((way.room, at));
        self.changed = true;
        Some(())
    }

    fn add(&mut self, body: &Arc<Movie>, id: Id, look: Look, player: bool, room: &Room) -> bool {
        let place = Pose::from(&self.stage, id);
        self.stage.load(id, body.clone());
        let made = (|| {
            let clip = self.stage.child(id, "avatar")?;
            let avatar = Avatar::new(&mut self.stage, &mut self.files, clip, look)?;
            // strangers stand where they were put
            let ground = if player { room.base_ground } else { place.y };
            Actor::new(&mut self.stage, id, avatar, player, ground)
        })();
        let ok = made.is_some();
        self.actors.extend(made);
        ok
    }

    /// Lets one frame of the original's time pass.
    pub fn tick(&mut self) {
        self.enter();
        let Some(room) = self.room.take() else { return };
        self.shade = (self.shade - 0.1).max(0.0);
        self.room = Some(room);
        if self.over() {
            (self.input.pressed, self.input.released) = (false, false);
            return;
        }
        if self.next.is_none() {
            self.click();
        }
        let input = self.input;
        self.clicked = input.pressed;
        (self.input.pressed, self.input.released) = (false, false);
        let pointer = [input.at[0] - self.pan[0], input.at[1] - self.pan[1]];
        let Some(room) = self.room.take() else { return };
        let mut room = room;
        things::tick(&mut self.stage, &mut room, &self.actors);
        let room = room;
        // only this island's jet pack lifts anybody
        if let Some(p) = self.actors.first_mut() {
            p.flying = room.island == "Early" && p.avatar.look.pack == "jet";
        }
        let mut events = Vec::new();
        for i in 0..self.actors.len() {
            let other = match self.actors[i].goal {
                Some(Goal::Person(n)) => self.other(n),
                Some(Goal::Talker(n)) => self.talkers.get(n).map(|t| {
                    let pose = Pose::from(&self.stage, t.id);
                    Other {
                        pose: Pose { x: pose.x + t.place[0] * pose.wide.signum(), y: pose.y + t.place[1], ..pose },
                        still: true,
                    }
                }),
                _ => None,
            };
            let a = &mut self.actors[i];
            if i == 0 {
                a.keys = if self.next.is_some() { [false; 4] } else { input.keys };
                if a.keys.contains(&true) {
                    a.goal = None;
                }
                a.follow &= input.held;
            }
            a.tick(&mut self.stage, &room, pointer, other, &mut self.chance);
            if i == 0 {
                a.touch(&mut self.stage, &room, &mut self.chance);
                // the ways out are a little outside of the room
                a.pose.x = a.pose.x.clamp(room.left - 150.0, room.right + 150.0);
            }
            a.pose.put(&mut self.stage, a.id);
            let seen = [input.at[0] as f32, input.at[1] as f32];
            a.avatar.tick(&mut self.stage, &mut self.files, seen);
            events.extend(a.out.drain(..).map(|e| (i, e)));
        }
        self.room = Some(room);
        self.sort();
        self.stage.tick();
        for (id, frame) in self.stage.entered() {
            if let Some(a) = self.actors.iter_mut().find(|a| a.avatar.id == id) {
                let effect = a.avatar.frame(&mut self.stage, frame + 1);
                a.effect(effect);
            }
        }
        for (who, event) in events {
            self.see(who, event);
        }
        if let Some(mut story) = self.story.take() {
            story.tick(self);
            self.story = Some(story);
        }
        self.scatter();
        self.follow_player();
        self.speak();
    }

    /// What lies over the room. Says whether the room stands still.
    fn over(&mut self) -> bool {
        if let Some(p) = self.actors.first() {
            self.front.from = [p.pose.x + self.pan[0], p.pose.y + self.pan[1]];
        }
        let Input { at, pressed, .. } = self.input;
        let size = [self.width, HEIGHT];
        let open = self.front.is_open();
        let (taken, wear) = self.front.tick(&mut self.stage, &mut self.files, &self.save, size, at, pressed);
        self.input.pressed &= !taken;
        if self.front.is_open() {
            let hint = self.front.hint(&self.stage, at);
            self.front.name(&mut self.stage, &mut self.files, hint.as_deref(), at, self.width);
        }
        if let Some(Wear { item, on }) = wear
            && let Some((part, costume)) = costume(item)
        {
            self.wear(|look| {
                *if part == "pack" { &mut look.pack } else { &mut look.overshirt } = if on { costume } else { "1" }.into()
            });
        }
        let kind = if self.next.is_some() { Pointer::Loading } else { self.pointed.clone() };
        self.front.point(&mut self.stage, &mut self.files, at, &kind, self.width);
        open || self.front.is_open()
    }

    pub fn is_paused(&self) -> bool {
        self.front.is_open()
    }

    /// Opens a card or a picture over the room.
    pub fn show(&mut self, sheet: Sheet) {
        self.front.queue.push_back(sheet);
    }

    fn other(&self, n: usize) -> Option<Other> {
        let a = self.actors.get(n)?;
        Some(Other { pose: a.pose, still: a.speed == 0.0 && a.v_speed == 0.0 })
    }

    /// Whoever stands lower is nearer.
    fn sort(&mut self) {
        let Some((player, others)) = self.actors.split_first() else { return };
        let depth = |stage: &Stage, id| stage.get(id).map_or(0, |o| o.depth);
        for a in others {
            let (mine, own) = (depth(&self.stage, a.id), depth(&self.stage, player.id));
            let nearer = a.pose.y > player.pose.y + 10.0;
            if nearer && mine < own || !nearer && mine > own {
                self.stage.swap(a.id, player.id);
            }
        }
    }

    fn see(&mut self, who: usize, event: Event) {
        match event {
            Event::Reached(Goal::Exit(i)) | Event::Left(i) if who == 0 => self.leave(i),
            Event::Reached(Goal::Person(n)) if who == 0 => {
                self.meet(n);
            }
            Event::Reached(Goal::Talker(n)) if who == 0 => {
                if let Some(mut story) = self.story.take() {
                    story.reached(self, n);
                    self.story = Some(story);
                }
            }
            Event::Pushed(i, speed) => {
                if let Some(h) = self.room.as_mut().and_then(|r| r.hits.get_mut(i)) {
                    h.speed = speed;
                }
            }
            Event::Struck(i) => {
                if let Some(mut story) = self.story.take() {
                    story.struck(self, i);
                    self.story = Some(story);
                }
            }
            Event::Took(i) if who == 0 => self.take(i),
            Event::Dust { at, speed, size } => self.bit("Dust", at, speed, size, false),
            Event::Drop { at, speed, size, .. } => self.bit("Drip", at, speed, size, true),
            _ => {}
        }
    }

    fn leave(&mut self, exit: usize) {
        let Some(exit) = self.room.as_ref().and_then(|r| r.exits.get(exit)) else { return };
        match exit.to.clone() {
            Some(to) => self.go(to),
            None => self.say(0, "The other islands\naren't open yet."),
        }
    }

    fn take(&mut self, hit: usize) {
        let Some(hit) = self.room.as_mut().and_then(|r| r.hits.get_mut(hit)).filter(|h| h.on) else { return };
        let Some(item) = hit.item else { return };
        hit.on = false;
        let id = hit.id;
        self.stage.detach(id);
        self.receive(item);
    }

    /// Gives the player an item.
    pub fn receive(&mut self, item: u32) {
        self.save.here().items.insert(item);
        self.changed = true;
        self.show(Sheet::Found(item));
        if self.save.island == "Early" && item == 5 {
            self.wear(|look| look.pack = "jet".into());
        }
    }

    /// Changes the player's clothes, for good.
    pub fn wear(&mut self, change: impl FnOnce(&mut Look)) {
        let Some(mut look) = self.save.look.clone() else { return };
        change(&mut look);
        self.save.look = Some(look.clone());
        self.changed = true;
        if let Some(p) = self.actors.first_mut() {
            p.avatar.wear(&mut self.stage, look);
        }
    }

    /// Somebody that the player came to says something, or can be asked.
    fn meet(&mut self, n: usize) {
        let Some(words) = self.words.get(n) else { return };
        if words.talks.is_empty() {
            let phrase = words.phrase.clone();
            return self.say(n, &phrase);
        }
        let asks: Vec<String> = words.talks.iter().map(|t| t.0.clone()).collect();
        let Some(Some(gameplay)) = self.files.get("gameplay.swf") else { return };
        self.hush();
        self.depth = LAYER + (self.depth - LAYER + 1) % 1000;
        self.choice = Choice::new(&mut self.stage, self.camera, &gameplay, self.depth, n, &asks);
    }

    /// A bubble over somebody: an actor, or after them a talker.
    pub fn say(&mut self, who: usize, text: &str) {
        self.hush();
        if text.is_empty() {
            return;
        }
        let Some(Some(gameplay)) = self.files.get("gameplay.swf") else { return };
        self.depth = LAYER + (self.depth - LAYER + 1) % 1000;
        self.bubbles.extend(Bubble::new(&mut self.stage, self.camera, &gameplay, self.depth, who, text));
        if let Some(a) = self.actors.get_mut(who) {
            a.engaged = true;
            a.stand(&mut self.stage);
            a.avatar.talk(&mut self.stage, true);
        }
    }

    pub fn hush(&mut self) {
        self.answer = None;
        if let Some(c) = self.choice.take() {
            self.stage.detach(c.id);
            if let Some(a) = self.actors.get_mut(c.who) {
                a.engaged = false;
            }
        }
        for b in self.bubbles.iter_mut().filter(|b| b.is_open()) {
            b.close();
            if let Some(a) = self.actors.get_mut(b.who) {
                a.engaged = false;
                a.avatar.talk(&mut self.stage, false);
            }
        }
    }

    pub fn is_talking(&self, who: usize) -> bool {
        self.bubbles.iter().any(|b| b.who == who && b.is_open())
    }

    fn speak(&mut self) {
        let view = Rect::new(-self.pan[0] as f32, -self.pan[1] as f32, self.width as f32, HEIGHT as f32);
        let mut over = Vec::new();
        for b in &mut self.bubbles {
            let speaker = if let Some(a) = self.actors.get(b.who) {
                Speaker { at: [a.pose.x, a.pose.y], height: a.scale, side: a.pose.wide.signum() }
            } else if let Some(t) = self.talkers.get(b.who - self.actors.len()) {
                let pose = Pose::from(&self.stage, t.id);
                Speaker { at: [pose.x, pose.y], height: t.height, side: pose.wide.signum() }
            } else {
                continue;
            };
            if b.tick(&mut self.stage, speaker, view) {
                over.push(b.who);
            }
        }
        if let (Some(c), Some(p)) = (&mut self.choice, self.actors.first()) {
            let speaker = Speaker { at: [p.pose.x, p.pose.y], height: p.scale, side: p.pose.wide.signum() };
            c.tick(&mut self.stage, speaker, view);
        }
        let (gone, left) = std::mem::take(&mut self.bubbles).into_iter().partition(Bubble::is_gone);
        self.bubbles = left;
        for b in gone {
            self.stage.detach(b.id);
        }
        for who in over {
            if let Some(a) = self.actors.get_mut(who) {
                a.engaged = false;
                a.avatar.talk(&mut self.stage, false);
            }
            if who == 0
                && let Some((other, words)) = self.answer.take()
            {
                self.say(other, &words);
            } else if let Some(mut story) = self.story.take() {
                story.said(self, who);
                self.story = Some(story);
            }
        }
    }

    /// What is under a point of the room, from the top down.
    fn at(&self, at: [f64; 2]) -> Under {
        let Some(room) = &self.room else { return Under::Ground };
        let p = at.map(|v| v as f32);
        let spot = self.spots.iter().position(|id| {
            let outer = self.stage.get(*id).and_then(|o| o.parent).and_then(|o| self.stage.world(o).invert());
            let seen = self.seen(at).map(|v| v as f32);
            outer.is_some_and(|m| self.stage.covers(*id, m.apply(seen)))
        });
        if let Some(i) = spot {
            return Under::Spot(i);
        }
        for id in self.stage.children_of(room.scene).into_iter().rev() {
            if !self.stage.get(id).is_some_and(|o| o.visible) {
                continue;
            }
            let actor = self.actors.iter().position(|a| a.id == id).filter(|i| *i > 0);
            let talker = self.talkers.iter().position(|t| t.id == id);
            let exit = room.exits.iter().position(|e| e.id == id);
            let sign = room.signs.iter().position(|s| s.id == id);
            let found = if let Some(i) = actor {
                Under::Person(i)
            } else if let Some(i) = talker {
                Under::Talker(i)
            } else if let Some(i) = exit {
                Under::Exit(i)
            } else if let Some(i) = sign {
                Under::Sign(i)
            } else {
                continue;
            };
            // a person is as easy to hit between the arms and legs
            let near = actor.and_then(|i| self.actors.get(i)).is_some_and(|a| {
                let [x, y] = [(at[0] - a.pose.x) / a.scale, (at[1] - a.pose.y) / a.scale];
                x.abs() < 0.3 && (-1.1..0.05).contains(&y)
            });
            if near || self.stage.covers(id, p) {
                return found;
            }
        }
        Under::Ground
    }

    fn click(&mut self) {
        let at = [self.input.at[0] - self.pan[0], self.input.at[1] - self.pan[1]];
        if let Some(c) = &self.choice
            && let Some(i) = c.at(&self.stage, at)
        {
            self.pointed = Pointer::Click;
            let who = c.who;
            if self.input.pressed {
                let talk = self.words.get(who).and_then(|w| w.talks.get(i)).cloned();
                self.hush();
                if let Some((ask, answer)) = talk {
                    self.say(0, &ask);
                    self.answer = Some((who, answer));
                }
                // it is no step to take
                self.input.held = false;
            }
            return;
        }
        let under = self.at(at);
        let text = match (&under, &self.room) {
            (Under::Sign(i), Some(r)) => Some(r.signs[*i].text.clone()),
            _ => None,
        };
        self.front.name(&mut self.stage, &mut self.files, text.as_deref(), self.input.at, self.width);
        self.pointed = match &under {
            Under::Ground => match (self.actors.first(), &self.room) {
                (Some(p), Some(r)) if !r.common => Pointer::Walk([at[0] - p.pose.x, at[1] - p.pose.y]),
                _ => Pointer::Arrow,
            },
            Under::Person(_) | Under::Talker(_) | Under::Sign(_) | Under::Spot(_) => Pointer::Click,
            Under::Exit(i) => self.room.as_ref().map_or(Pointer::Arrow, |r| {
                let e = &r.exits[*i];
                Pointer::Exit { label: e.label.clone(), angle: e.angle, mirrored: e.mirrored }
            }),
        };
        if !self.input.pressed {
            return;
        }
        let Some(player) = self.actors.first_mut() else { return };
        player.air_control = true;
        self.hush();
        log::debug!("clicked {under:?} at {at:?}");
        match under {
            Under::Ground => {
                let Some(player) = self.actors.first_mut() else { return };
                player.goal = None;
                if self.room.as_ref().is_some_and(|r| r.common) {
                    player.send(at, None);
                } else {
                    player.follow = true;
                }
            }
            Under::Person(i) => {
                let Some(o) = self.other(i) else { return };
                self.actors[i].engaged = true;
                self.actors[0].send([o.pose.x, o.pose.y], Some(Goal::Person(i)));
            }
            Under::Exit(i) => {
                let Some(id) = self.room.as_ref().map(|r| r.exits[i].id) else { return };
                let pose = Pose::from(&self.stage, id);
                self.actors[0].send([pose.x, pose.y], Some(Goal::Exit(i)));
            }
            Under::Spot(i) => {
                // it is no step to take
                self.input.held = false;
                if let Some(mut story) = self.story.take() {
                    story.pressed(self, i);
                    self.story = Some(story);
                }
            }
            Under::Sign(i) => {
                if let Some(path) = self.room.as_ref().and_then(|r| r.signs[i].picture.clone()) {
                    self.show(Sheet::Picture(path));
                }
            }
            Under::Talker(i) => {
                self.actors[0].send(at, Some(Goal::Talker(i)));
                if let Some(mut story) = self.story.take() {
                    story.clicked(self, i);
                    self.story = Some(story);
                }
            }
        }
    }

    fn bit(&mut self, name: &str, at: [f64; 2], speed: [f64; 2], size: f64, heavy: bool) {
        let Some(room) = &self.room else { return };
        let Some(movie) = self.stage.get(room.scene).map(|o| o.movie.clone()) else { return };
        let Some(character) = movie.exports.get(name).copied() else { return };
        // behind everybody, on the painted room
        let ground = self.stage.child(room.scene, "bg").or_else(|| self.stage.child(room.scene, "bgVector"));
        let Some(depth) = ground.and_then(|g| self.stage.get(g)).map(|o| o.depth) else { return };
        let layer = match self.stage.child(room.scene, "bits") {
            Some(l) => l,
            None => {
                let used = |d: u16| {
                    self.stage.children_of(room.scene).iter().any(|c| self.stage.get(*c).is_some_and(|o| o.depth == d))
                };
                let Some(free) = (depth + 1..u16::MAX).find(|d| !used(*d)) else { return };
                let Some(l) = self.stage.attach(room.scene, &movie, None, free, "bits") else { return };
                l
            }
        };
        self.depth = LAYER + (self.depth - LAYER + 1) % 1000;
        let Some(id) = self.stage.attach(layer, &movie, Some(character), self.depth, "bit") else { return };
        let pose = Pose { x: at[0], y: at[1], turn: 0.0, wide: size, high: size };
        pose.put(&mut self.stage, id);
        self.bits.push(Bit { id, pose, speed, heavy, age: 0 });
    }

    fn scatter(&mut self) {
        let stage = &mut self.stage;
        self.bits.retain_mut(|b| {
            b.age += 1;
            if b.heavy {
                b.speed[1] += 1.0;
                (b.pose.wide, b.pose.high) = (b.pose.wide - 4.0, b.pose.high - 4.0);
            } else {
                b.speed = b.speed.map(|v| v * 0.95);
            }
            b.pose.x += b.speed[0];
            b.pose.y += b.speed[1];
            b.pose.put(stage, b.id);
            let stays = if b.heavy { b.pose.wide > 0.0 } else { b.age < 24 };
            if !stays {
                stage.detach(b.id);
            }
            stays
        });
    }

    fn wish(&self) -> Option<[f64; 2]> {
        let p = &self.actors.first()?.pose;
        Some([self.width / 2.0 - p.x, HEIGHT / 2.0 - (p.y - 90.0)])
    }

    fn hold(&mut self) {
        let Some(room) = &self.room else { return };
        // a room narrower than the view stands in its middle
        let fit = |v: f64, from: f64, to: f64, view: f64| {
            if to - from < view { (view - to - from) / 2.0 } else { v.clamp(view - to, -from) }
        };
        self.pan = [fit(self.pan[0], room.left, room.right, self.width), fit(self.pan[1], room.up, room.down, HEIGHT)];
        Pose { x: self.pan[0], y: self.pan[1], turn: 0.0, wide: 100.0, high: 100.0 }.put(&mut self.stage, self.camera);
        if let Some(back) = room.backdrop {
            let size = BACKDROP_SCALE * 100.0;
            // it has to fill a view wider than the original's as well
            let [x, y] = self.pan.map(|v| -v / 5.0);
            let grow = ((self.width - 640.0) / (room.right - room.left).max(1.0)).max(0.0) * 100.0;
            Pose { x: x - grow, y, turn: 0.0, wide: size + grow, high: size + grow }.put(&mut self.stage, back);
        }
        for a in &mut self.actors {
            a.seen = [a.pose.x, a.pose.y];
        }
    }

    /// Looks at the player at once.
    fn aim(&mut self) {
        if let Some(wish) = self.wish() {
            self.pan = wish.map(f64::round);
            self.hold();
        }
    }

    /// The camera goes a quarter of the way in each frame. As `pan`.
    fn follow_player(&mut self) {
        let Some(wish) = self.wish() else { return };
        let mut step = [0, 1].map(|i| ((wish[i] - self.pan[i]) / 4.0).round());
        let length = step[0].hypot(step[1]);
        if length > PAN {
            step = step.map(|s| s * PAN / length);
        }
        self.pan = [self.pan[0] + step[0], self.pan[1] + step[1]];
        self.hold();
    }

    /// Changes the shape of the window: how wide the view is for the original's height.
    pub fn resize(&mut self, width: f64) {
        if (self.width - width).abs() > 0.01 {
            self.width = width;
            self.aim();
        }
    }

    pub fn scene(&self) -> Vec<Node> {
        let mut scene = self.stage.scene();
        if self.shade > 0.0 {
            let drawing = block(self.width, HEIGHT, [0, 0, 0, 255]);
            scene.push(Node::Draw {
                drawing,
                matrix: Matrix::IDENTITY,
                tint: Tint::color([255, 255, 255, (self.shade * 255.0) as u8]),
            });
        }
        scene
    }

    /// The pointer at a place of the view.
    pub fn pointer(&mut self, at: [f64; 2]) -> Vec<Node> {
        self.front.pointer(&mut self.stage, at)
    }

    /// Shows what is in the backpack, or closes what is open.
    pub fn backpack(&mut self) {
        if self.front.is_open() {
            self.input = Input { at: [-1.0; 2], pressed: true, ..self.input };
        } else if !self.save.here().items.is_empty() {
            self.show(Sheet::Backpack);
        }
    }

    /// The part of the view that the room covers.
    pub fn window(&self) -> Rect {
        let all = Rect::new(0.0, 0.0, self.width as f32, HEIGHT as f32);
        self.room.as_ref().map_or(all, |r| {
            let [x, y] = self.pan;
            let own = Rect { min: [(r.left + x) as f32, (r.up + y) as f32], max: [(r.right + x) as f32, (r.down + y) as f32] };
            all.intersect(&own)
        })
    }

    /// Where a place of the room is in the view.
    pub fn seen(&self, [x, y]: [f64; 2]) -> [f64; 2] {
        [x + self.pan[0], y + self.pan[1]]
    }

    /// What is behind a room's painted backdrop: the original filled its picture of it with this before painting.
    pub fn background(&self) -> [u8; 4] {
        let outside = self.room.as_ref().is_some_and(|r| r.backdrop.is_some());
        if outside { [0x13, 0x9f, 0xfe, 255] } else { [0, 0, 0, 255] }
    }

    pub fn player(&self) -> Option<&Actor> {
        self.actors.first()
    }

    pub fn state(&self) -> Option<State> {
        self.player().map(|p| p.state)
    }

    pub fn shows(&mut self, name: &str, visible: bool) {
        let Some(scene) = self.room.as_ref().map(|r| r.scene) else { return };
        if let Some(o) = self.stage.child(scene, name).and_then(|c| self.stage.get_mut(c)) {
            o.visible = visible;
        }
    }

    /// Takes somebody out of the room, by the name in the original.
    pub fn sends_away(&mut self, name: &str) {
        if let Some(i) = self.names.iter().position(|n| n == name).filter(|i| *i > 0) {
            let id = self.actors.remove(i).id;
            self.names.remove(i);
            self.words.remove(i);
            self.stage.detach(id);
        }
    }

    pub fn turns(&mut self, name: &str, on: bool) {
        if let Some(room) = &mut self.room
            && let Some(h) = room.hit_mut(&self.stage, name)
        {
            h.on = on;
        }
    }

    /// A number for whoever speaks, from a talker's.
    pub fn voice(&self, talker: usize) -> usize {
        self.actors.len() + talker
    }

    pub fn thing(&self, name: &str) -> Option<Id> {
        self.stage.child(self.room.as_ref()?.scene, name)
    }
}

#[derive(Clone, Copy, Debug)]
enum Under {
    Ground,
    Person(usize),
    Talker(usize),
    Exit(usize),
    Sign(usize),
    Spot(usize),
}

fn empty(fallback: &Fallback) -> (Stage, Id) {
    let nothing = Arc::new(Movie::empty(Rect::new(0.0, 0.0, 640.0, HEIGHT as f32), RATE as f32));
    let mut stage = Stage::new(nothing.clone(), fallback.clone());
    let root = stage.root;
    let camera = stage.attach(root, &nothing, None, 1, "camera").unwrap_or(root);
    if let Some(o) = stage.get_mut(camera) {
        o.matrix = Matrix::IDENTITY;
    }
    (stage, camera)
}

/// What the arguments of `createNPC` say about somebody's looks.
fn look_of<'a>(chance: &mut Chance, arg: &dyn Fn(usize) -> Option<&'a Fact>) -> Option<Look> {
    let number = |i: usize| arg(i).and_then(Fact::number);
    let girl = number(5).map(|g| g != 1.0);
    match arg(4)?.text()? {
        "random" => {
            let kind = arg(6).and_then(Fact::text).unwrap_or("both");
            Some(Look::random(chance, girl, kind != "rad", kind == "rad" || kind == "both"))
        }
        "specific" => {
            let part = |i: usize| match arg(i) {
                Some(Fact::Number(n)) => (*n as i64).to_string(),
                Some(Fact::Text(t)) => t.clone(),
                _ => "1".to_string(),
            };
            Some(Look {
                girl: girl.unwrap_or_default(),
                skin: number(7).unwrap_or_default() as u32,
                hair_color: number(8).unwrap_or_default() as u32,
                eyes: part(9),
                mouth: part(10),
                marks: part(11),
                facial: part(12),
                hair: part(13),
                shirt: part(14),
                pants: part(15),
                pack: part(16),
                item: part(17),
                overshirt: part(18),
                overpants: part(19),
            })
        }
        _ => None,
    }
}
