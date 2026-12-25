//! A Poptropican's body: clothes, colours, limbs, hair that swings and eyes that follow the pointer. From `char.swf`, sprite
//! 464, and `avatar_head.swf`.
use crate::{Files, chance::Chance, clothes, pose::Pose};
use poptropica_movie::{Contour, Drawing, Facts, Fill, Id, Join, Paint, Segment, Stage, Stroke, Tint};
use serde::{Deserialize, Serialize};
use std::{collections::HashMap, sync::Arc};

/// Clothes and colours. A part is a file's name or a frame's label; "1" is none.
#[derive(Clone, Debug, PartialEq, Serialize, Deserialize)]
pub struct Look {
    pub girl: bool,
    pub skin: u32,
    pub hair_color: u32,
    pub eyes: String,
    pub mouth: String,
    pub hair: String,
    pub shirt: String,
    pub pants: String,
    pub marks: String,
    pub item: String,
    pub pack: String,
    pub facial: String,
    pub overshirt: String,
    pub overpants: String,
}

impl Look {
    /// As `createRandomParts`.
    pub fn random(chance: &mut Chance, girl: Option<bool>, plain: bool, bold: bool) -> Look {
        let girl = girl.unwrap_or_else(|| chance.number() >= 0.5);
        let skin = chance.pick(clothes::SKIN).copied().unwrap_or_default();
        let hair_color = chance.pick(clothes::HAIR).copied().unwrap_or_default();
        let eyes = ((chance.number() * 3.0).ceil().max(1.0) as u32).to_string();
        let mut part = |what: &str| {
            let fits = |c: &&(&str, bool, bool, &[&'static str])| c.0 == what && c.1 == girl && if c.2 { bold } else { plain };
            let list: Vec<&str> = clothes::CHOICES.iter().filter(fits).flat_map(|c| c.3).copied().collect();
            chance.pick(&list).copied().unwrap_or("1").to_string()
        };
        Look {
            girl,
            skin,
            hair_color,
            eyes,
            pants: part("pants"),
            shirt: part("shirt"),
            hair: part("hair"),
            mouth: part("mouth"),
            marks: part("marks"),
            item: part("item"),
            pack: part("pack"),
            facial: part("facial"),
            overpants: part("overpants"),
            overshirt: part("overshirt"),
        }
    }

    fn line(&self) -> u32 {
        ((self.skin >> 16 & 255) * 4 / 5) << 16 | ((self.skin >> 8 & 255) * 4 / 5) << 8 | ((self.skin & 255) * 4 / 5)
    }

    fn part(&self, slot: Slot) -> &str {
        match slot {
            Slot::Hair => &self.hair,
            Slot::Marks => &self.marks,
            Slot::Shirt => &self.shirt,
            Slot::Pants => &self.pants,
            Slot::Item => &self.item,
            Slot::Pack => &self.pack,
            Slot::Facial => &self.facial,
            Slot::Overshirt => &self.overshirt,
            Slot::Overpants => &self.overpants,
        }
    }
}

#[derive(Clone, Copy, Debug, PartialEq, Eq, Hash)]
enum Slot {
    Hair,
    Marks,
    Shirt,
    Pants,
    Item,
    Pack,
    Facial,
    Overshirt,
    Overpants,
}

/// Where each part goes, and the depth of those that the body has no clip for.
const SLOTS: [(Slot, &str, &str, u16); 9] = [
    (Slot::Hair, "hair", "hair", 0),
    (Slot::Marks, "marks", "head.marks", 0),
    (Slot::Pants, "pants", "body.pants", 100),
    (Slot::Shirt, "shirt", "body.shirt", 101),
    (Slot::Overpants, "overpants", "body.overpants", 102),
    (Slot::Overshirt, "overshirt", "body.overshirt", 103),
    (Slot::Item, "item", "item", 0),
    (Slot::Pack, "pack", "pack", 0),
    (Slot::Facial, "facial", "head.facial", 0),
];

/// Where a part's file is: numbers got names later, and names are written small.
fn file(what: &str, part: &str) -> String {
    let named = part.parse().ok().and_then(|n: u16| clothes::NAMES.iter().find(|c| c.0 == what && c.1 == n));
    let part: String = named.map_or(part, |c| c.2).to_lowercase().split_whitespace().collect();
    let part = if part.is_empty() || part == "0" { "1" } else { &part };
    format!("avatarParts/{what}/avatar_{what}_{part}.swf")
}

/// Hangs on something else as if by a spring.
struct Follow {
    id: Id,
    target: Id,
    pose: Pose,
    from: [f64; 2],
    speed: [f64; 2],
    pull: f64,
    damp: f64,
    kind: Hang,
}

#[derive(Clone, Copy, PartialEq)]
enum Hang {
    Head,
    Pack,
    /// Turned with the hand, or with its own swing.
    Item {
        swings: bool,
    },
}

struct Limb {
    joint: Id,
    end: Id,
    /// -1 for an arm, 1 for a leg.
    bend: f64,
    turn: f64,
}

/// What a frame of the body does to the one who owns it.
#[derive(Clone, Copy, Debug, PartialEq, Eq)]
pub enum Effect {
    None,
    /// Leaves the ground.
    Jump,
    /// The movement is over.
    Done,
    /// So is the roll.
    Rolled,
    /// Leaps for joy.
    Cheer,
}

pub struct Avatar {
    pub id: Id,
    pub look: Look,
    pub pose: Pose,
    pub start_y: f64,
    pub talking: bool,
    /// Seen only as a black shape.
    pub shadow: bool,
    hanging: Vec<Follow>,
    limbs: Vec<Limb>,
    worn: HashMap<Slot, (String, Facts)>,
    changed: bool,
    pants_color: Option<u32>,
}

/// Gives everything one colour. As `Color.setRGB`.
pub fn paint(color: u32) -> Tint {
    let part = |shift: u32| (color >> shift & 255) as f32 / 255.0;
    Tint { mul: [0.0, 0.0, 0.0, 1.0], add: [part(16), part(8), part(0), 0.0] }
}

impl Avatar {
    /// Makes a body in `char.swf`'s avatar clip, once the head and body are there.
    pub fn new(stage: &mut Stage, files: &mut Files, id: Id, look: Look) -> Option<Avatar> {
        let (head, body) = (files.get("avatar_head.swf")??, files.get("avatar_body.swf")??);
        // the second frame is the one where a body is ready
        stage.go(id, 1);
        for (name, movie) in [("head", head), ("body", body)] {
            let clip = stage.child(id, name)?;
            stage.load(clip, movie);
        }
        for name in ["fatBody", "hit"] {
            if let Some(o) = stage.child(id, name).and_then(|c| stage.get_mut(c)) {
                o.visible = false;
            }
        }
        let find = |name: &str| stage.child(id, name);
        let (neck, body, hand1) = (find("neck")?, find("body")?, find("hand1")?);
        let follow = |id: Id, target, from, pull, damp, kind| {
            let pose = Pose::from(stage, id);
            Follow { id, target, pose, from, speed: [0.0; 2], pull, damp, kind }
        };
        let head = find("head")?;
        let hanging = vec![
            follow(head, neck, [-17.0, -72.0], 1.4, 0.4, Hang::Head),
            follow(find("hair")?, head, [11.0, -10.0], 3.5, 0.35, Hang::Head),
            follow(find("pack")?, body, [15.0, -10.0], 1.3, 0.6, Hang::Pack),
            follow(find("item")?, hand1, [-4.0, -4.0], 1.5, 0.35, Hang::Item { swings: false }),
        ];
        let limb = |joint: &str, end: &str, bend| Some(Limb { joint: find(joint)?, end: find(end)?, bend, turn: 0.0 });
        let limbs = vec![
            limb("leg1", "foot1", 1.0)?,
            limb("leg2", "foot2", 1.0)?,
            limb("arm1", "hand1", -1.0)?,
            limb("arm2", "hand2", -1.0)?,
        ];
        let pose = Pose::from(stage, id);
        for limb in &limbs {
            // the editor's mark for a joint
            if let Some(o) = stage.child(limb.joint, "jointShape").and_then(|c| stage.get_mut(c)) {
                o.visible = false;
            }
        }
        let clip = stage.child(id, "body")?;
        let movie = stage.get(clip)?.movie.clone();
        for (_, name, path, depth) in SLOTS.iter().filter(|s| s.3 > 0) {
            if stage.find_path(id, path).is_none() {
                stage.attach(clip, &movie, None, *depth, name);
            }
        }
        let mut avatar = Avatar {
            id,
            look,
            pose,
            start_y: pose.y,
            talking: false,
            shadow: false,
            hanging,
            limbs,
            worn: HashMap::new(),
            changed: true,
            pants_color: None,
        };
        avatar.face(stage);
        avatar.play(stage, "stand");
        Some(avatar)
    }

    pub fn wear(&mut self, stage: &mut Stage, look: Look) {
        self.look = look;
        self.changed = true;
        self.face(stage);
    }

    /// Plays a movement by its label. Returns the frame's number, from 1.
    pub fn play(&mut self, stage: &mut Stage, label: &str) {
        stage.show(self.id, label, true);
    }

    fn part(&self, stage: &Stage, path: &str) -> Option<Id> {
        stage.find_path(self.id, path)
    }

    fn set(&self, stage: &mut Stage, path: &str, frame: &str, play: bool) {
        if let Some(id) = self.part(stage, path) {
            stage.show(id, frame, play);
        }
    }

    /// As `resetFace`.
    pub fn face(&mut self, stage: &mut Stage) {
        self.set(stage, "head.eyes", &self.look.eyes, false);
        self.set(stage, "head.eyelashes", "1", false);
        if !self.talking {
            self.set(stage, "head.mouth", &self.look.mouth, false);
            self.set(stage, "head.eyes.pupils", "1", false);
        }
        self.colors(stage);
    }

    pub fn talk(&mut self, stage: &mut Stage, talking: bool) {
        self.talking = talking;
        let mouth = if talking { "talk" } else { &self.look.mouth };
        self.set(stage, "head.mouth", mouth, false);
        self.set(stage, "head.eyes.pupils", if talking { "2" } else { "1" }, false);
    }

    pub fn blink(&self, stage: &mut Stage) {
        let frame = |path: &str| self.part(stage, path).and_then(|id| stage.clip(id)).map_or(0, |c| c.frame + 1);
        if frame("head.eyes") < 4 && frame("head.eyes.pupils") < 3 {
            self.set(stage, "head.eyes", "blink", true);
            self.set(stage, "head.eyelashes", "blink", true);
        }
    }

    fn color(&self, stage: &mut Stage, path: &str, color: u32) {
        if let Some(o) = self.part(stage, path).and_then(|id| stage.get_mut(id)) {
            o.tint = paint(color);
            if !path.starts_with("body.skinShape") {
                let matrix = o.matrix;
                (o.held, o.matrix) = (true, matrix);
            }
        }
    }

    fn colors(&self, stage: &mut Stage) {
        for path in [
            "hand1.skinShape",
            "hand2.skinShape",
            "foot1.inner.skinShape",
            "foot2.inner.skinShape",
            "head.headSkin.skinShape",
            "body.skinShape",
            "head.eyes.eyelids.skinShape",
        ] {
            self.color(stage, path, self.look.skin);
        }
        for (_, _, path, _) in SLOTS {
            self.color(stage, &format!("{path}.skinShape"), self.look.skin);
            self.color(stage, &format!("{path}.hairShape"), self.look.hair_color);
        }
        // red only when angry
        for path in ["head.headSkin.red", "head.eyes.eyelids.red", "head.eyes.eyelids.overlay"] {
            if let Some(o) = self.part(stage, path).and_then(|id| stage.get_mut(id)) {
                o.visible = false;
            }
        }
        if let Some(o) = self.part(stage, "head.eyelashes").and_then(|id| stage.get_mut(id)) {
            o.visible = self.look.girl;
        }
    }

    /// Puts on what has arrived.
    fn dress(&mut self, stage: &mut Stage, files: &mut Files) {
        let mut waiting = false;
        for (slot, what, path, _) in SLOTS {
            let part = self.look.part(slot);
            if self.worn.get(&slot).is_some_and(|(p, _)| p == part) {
                continue;
            }
            let Some(movie) = files.get(&file(what, part)) else {
                waiting = true;
                continue;
            };
            let Some(clip) = self.part(stage, path) else { continue };
            let mut facts = Facts::default();
            if let Some(movie) = movie {
                for script in movie.root.frames.iter().take(1).flat_map(|f| &f.scripts) {
                    facts.read(script, movie.version, &[]);
                }
                stage.load(clip, movie);
            }
            self.worn.insert(slot, (part.to_string(), facts));
        }
        self.changed = waiting;
        self.hide_covered(stage);
        self.colors(stage);
    }

    /// Clothes can hide what is under them. As `partLoaded`.
    fn hide_covered(&mut self, stage: &mut Stage) {
        let says = |slots: &[Slot], name: &str| slots.iter().any(|s| self.worn.get(s).is_some_and(|w| w.1.flag(name)));
        let clothes = [Slot::Overshirt, Slot::Overpants, Slot::Shirt];
        let pants = !says(&clothes, "hidePants");
        let legs = !says(&[Slot::Overshirt], "hideLegsAndFeet");
        let arms = !says(&[Slot::Facial], "hideArms");
        let shows = [
            ("body.pants", pants),
            ("body.shirt", !says(&clothes, "hideShirt")),
            ("hair", !says(&[Slot::Facial, Slot::Marks], "hideHair")),
            ("leg1", legs),
            ("leg2", legs),
            ("foot1", legs),
            ("foot2", legs),
            ("arm1", arms),
            ("arm2", arms),
            ("hand1", arms),
            ("hand2", arms),
            // worn only until the real clothes are there
            ("body.undershirt", !self.worn.contains_key(&Slot::Shirt)),
            ("body.underpants", !self.worn.contains_key(&Slot::Pants)),
        ];
        for (path, visible) in shows {
            if let Some(o) = self.part(stage, path).and_then(|id| stage.get_mut(id)) {
                o.visible = visible;
            }
        }
        let color = self.worn.get(&Slot::Pants).and_then(|w| w.1.number("pantsColor"));
        self.pants_color = color.filter(|_| pants).map(|c| c as u32);
        let swings = says(&[Slot::Item], "doRotation");
        for f in &mut self.hanging {
            if let Hang::Item { .. } = f.kind {
                f.kind = Hang::Item { swings };
            }
        }
    }

    /// Pushes the head, hair or pack aside, as moving does.
    pub fn sway(&mut self, head: [f64; 2], hair: [f64; 2], pack: f64) {
        for (i, [x, y]) in [(0, head), (1, hair), (2, [0.0, pack])] {
            self.hanging[i].pose.x += x;
            self.hanging[i].pose.y += y;
        }
    }

    /// Turns both feet to the ground.
    pub fn feet(&self, stage: &mut Stage, turn: f64) {
        for path in ["foot1.inner", "foot2.inner"] {
            if let Some(id) = self.part(stage, path) {
                let pose = Pose { turn, ..Pose::from(stage, id) };
                pose.put(stage, id);
            }
        }
    }

    /// One frame of everything that moves by itself. `pointer` is in the stage's coordinates.
    pub fn tick(&mut self, stage: &mut Stage, files: &mut Files, pointer: [f32; 2]) {
        if self.changed {
            self.dress(stage, files);
        }
        self.pose.put(stage, self.id);
        if let Some(o) = stage.get_mut(self.id) {
            o.tint = if self.shadow { paint(0) } else { Tint::NONE };
        }
        for i in 0..self.limbs.len() {
            let Limb { joint, end, bend, .. } = self.limbs[i];
            let (from, to) = (Pose::from(stage, joint), Pose::from(stage, end));
            let (x, y) = (to.x - from.x, to.y - from.y);
            const LONGEST: f64 = 80.0;
            let mut turn = (y / x).atan() + if x < 0.0 { std::f64::consts::TAU } else { std::f64::consts::PI };
            let length = x.hypot(y);
            if length < LONGEST {
                turn += bend * std::f64::consts::FRAC_PI_2 * (LONGEST - length) / LONGEST;
            }
            self.limbs[i].turn = turn;
            let knee = [(-40.0 * turn.cos()) as f32, (-40.0 * turn.sin()) as f32];
            let color = if bend > 0.0 { self.pants_color.unwrap_or(self.look.line()) } else { self.look.line() };
            let line = line([0.0; 2], knee, [x as f32, y as f32], 4.0, color);
            if let Some(clip) = stage.clip_mut(joint) {
                clip.pen = Some(line);
            }
        }
        let hand = self.limbs[2].turn;
        for i in 0..self.hanging.len() {
            let target = Pose::from(stage, self.hanging[i].target);
            let f = &mut self.hanging[i];
            let goal = [target.x + f.from[0], target.y + f.from[1]];
            for (axis, at) in [f.pose.x, f.pose.y].into_iter().enumerate() {
                f.speed[axis] = (f.speed[axis] + (goal[axis] - at) * f.pull) * f.damp;
            }
            f.pose.x += f.speed[0];
            f.pose.y += f.speed[1];
            match f.kind {
                Hang::Head => {}
                Hang::Pack => f.pose.turn += (target.turn - f.pose.turn) / 2.0,
                Hang::Item { swings: true } => f.pose.turn = f.speed[1] / 2.0,
                Hang::Item { swings: false } => f.pose.turn = 180.0 + hand.to_degrees() * 0.8,
            }
            f.pose.put(stage, f.id);
        }
        self.look_at(stage, pointer);
    }

    /// Eyes follow the pointer. As `avatar_head.swf`, sprite 483.
    fn look_at(&self, stage: &mut Stage, pointer: [f32; 2]) {
        let (Some(eyes), Some(pupils)) = (self.part(stage, "head.eyes"), self.part(stage, "head.eyes.pupils")) else { return };
        let frame = |id| stage.clip(id).map_or(0, |c| c.frame + 1);
        let (at, eye) = (frame(pupils), frame(eyes));
        if eye == 9 {
            // the end of a blink
            self.set(stage, "head.eyes", &self.look.eyes, false);
        }
        let mut height = 0.0;
        if at <= 2
            && let Some([x, y]) = stage.world(pupils).invert().map(|m| m.apply(pointer).map(f64::from))
        {
            for name in ["pupil1", "pupil2"] {
                let Some(id) = stage.child(pupils, name) else { continue };
                let mut pose = Pose::from(stage, id);
                pose.turn = if at == 2 { 0.0 } else { (y - pose.y).atan2(x - pose.x).to_degrees() + 180.0 };
                pose.put(stage, id);
                if name == "pupil1" && at == 1 {
                    height = 10.0 * pose.turn.to_radians().sin();
                }
            }
        }
        let (lids, turn, lashes) = match (eye, at) {
            (1 | 2, 1 | 2) => (-height - 65.0, -0.4 * height.max(0.0), -height - 32.0),
            (1 | 2, _) => (-62.0, 0.0, -32.0),
            (3, _) => (-91.0, 0.0, -32.0),
            (4, _) => (-48.5, 0.0, -32.0),
            _ => (-34.0, 0.0, -32.0),
        };
        if let Some(id) = stage.child(eyes, "eyelids") {
            Pose { y: lids, turn, ..Pose::from(stage, id) }.put(stage, id);
        }
        if let Some(id) = self.part(stage, "head.eyelashes") {
            Pose { y: lashes, ..Pose::from(stage, id) }.put(stage, id);
        }
    }

    /// What the scripts on the body's frames do, by the frame's number from 1.
    pub fn frame(&mut self, stage: &mut Stage, frame: usize) -> Effect {
        // eyes, mouth, whether the mouth moves, pupils
        let (eyes, mouth, moves, pupils) = match frame {
            45 => ("casual", "", false, "1"),
            79 | 205 => ("squint", "", false, "1"),
            103 => ("open", "", false, "down"),
            147 => ("open", "laugh", true, "down"),
            178 => ("open", "ooh", true, "down"),
            231 | 500 => ("laugh", "laugh", true, ""),
            279 | 781 => ("cry", "cry", true, ""),
            345 | 462 => ("angry", "angry", false, ""),
            429 => ("cry", "", false, "down"),
            443 => ("cry", "ooh", true, "down"),
            457 => ("open", "", false, ""),
            533 => ("laugh", "ooh", true, ""),
            572 => ("angry", "ooh", true, ""),
            592 | 602 => ("open", "ooh", true, "up"),
            618 => ("casual", "ooh", true, "down"),
            626 | 653 | 689 | 708 => ("", "ooh", true, ""),
            727 => ("", "laugh", true, ""),
            746 => ("", "angry", false, ""),
            754 => ("angry", "", false, ""),
            802 | 815 => ("open", "", false, "up"),
            833 => ("laugh", "15", false, ""),
            877 => ("open", "laugh", true, ""),
            978 => ("open", "thinking", false, "up"),
            _ => ("", "", false, ""),
        };
        if matches!(frame, 3 | 45 | 79 | 586 | 626 | 653 | 689) {
            self.face(stage);
        }
        for (path, to, play) in [("head.eyes", eyes, false), ("head.mouth", mouth, moves), ("head.eyes.pupils", pupils, false)]
        {
            if !to.is_empty() && !(path == "head.mouth" && self.talking) {
                self.set(stage, path, to, play);
            }
        }
        let again = match frame {
            44 => "standstart",
            78 => "walkstart",
            102 => "runstart",
            499 => "pushstart",
            571 => "cabbagestart",
            617 => "climbstart",
            652 => "swimstart",
            688 => "treadstart",
            726 => "stand",
            977 => "sitstart",
            _ => "",
        };
        if !again.is_empty() {
            self.play(stage, again);
        }
        // eyes and lids are new objects on some frames
        self.colors(stage);
        match frame {
            106 | 150 => Effect::Jump,
            442 | 461 => Effect::Rolled,
            146 | 177 | 230 | 278 | 344 | 428 | 591 | 601 | 700 | 745 | 780 | 832 | 876 | 919 => Effect::Done,
            509 => Effect::Cheer,
            _ => Effect::None,
        }
    }

    /// The frame's number, from 1.
    pub fn at(&self, stage: &Stage) -> usize {
        stage.clip(self.id).map_or(0, |c| c.frame + 1)
    }
}

fn line(start: [f32; 2], bend: [f32; 2], end: [f32; 2], width: f32, color: u32) -> Arc<Drawing> {
    curve(start, vec![Segment::Curve(bend, end)], width, color)
}

/// A line that the game draws itself.
pub fn curve(start: [f32; 2], segments: Vec<Segment>, width: f32, color: u32) -> Arc<Drawing> {
    let [_, r, g, b] = color.to_be_bytes();
    let cap = poptropica_movie::Cap::Round;
    Arc::new(Drawing::new(vec![Paint {
        fill: Fill::Color([r, g, b, 255]),
        stroke: Some(Stroke { width, scales: true, start: cap, end: cap, join: Join::Round }),
        contours: vec![Contour { start, segments }],
    }]))
}
