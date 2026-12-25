//! A room of an island: the ground, the ways out and the people, as the original's scene movies state them.
use crate::pose::Pose;
use poptropica_movie::{Call, Character, Fact, Facts, Id, Movie, Op, Stage, Timeline};
use std::sync::Arc;

/// The original's `funcName`.
#[derive(Clone, Copy, Debug, PartialEq, Eq)]
pub enum Ground {
    Ceiling,
    Climb,
    ClimbTop,
    Cloud,
    Dive,
    Enemy,
    Exit,
    Float,
    /// Can't be dropped through.
    Floor,
    Item,
    Object,
    Platform,
    Mover,
    River,
    Splash,
    Spring,
    SpringLine,
    Swim,
    Teleport,
    Wall,
    WallAngle,
    Wind,
}

impl Ground {
    fn named(name: &str) -> Option<Ground> {
        Some(match name {
            "ceilingHit" => Ground::Ceiling,
            "climbHit" => Ground::Climb,
            "climbTopHit" => Ground::ClimbTop,
            "cloudHit" => Ground::Cloud,
            "diveHit" => Ground::Dive,
            "enemyHit" => Ground::Enemy,
            "exitHit" => Ground::Exit,
            "floatHit" => Ground::Float,
            "groundHit" => Ground::Floor,
            "itemHit" => Ground::Item,
            "objectHit" => Ground::Object,
            "platformHit" => Ground::Platform,
            "platformMovingHit" | "platformTurningHit" => Ground::Mover,
            "riverHit" => Ground::River,
            "splashHit" => Ground::Splash,
            "springHit" => Ground::Spring,
            "springLineHit" => Ground::SpringLine,
            "swimHit" => Ground::Swim,
            "teleportHit" => Ground::Teleport,
            "wallHit" => Ground::Wall,
            "wallAngleHit" => Ground::WallAngle,
            "windColumnHit" => Ground::Wind,
            _ => return None,
        })
    }
}

/// Something that can be stood on, bumped into or touched.
pub struct Hit {
    pub id: Id,
    pub kind: Ground,
    pub on: bool,
    pub pose: Pose,
    pub friction: f64,
    /// How fast it moves, or how it throws.
    pub speed: f64,
    pub bounce: f64,
    pub throws: [f64; 3],
    pub offset: [f64; 2],
    /// The foot of a ladder.
    pub base: bool,
    pub item: Option<u32>,
    pub exit: Option<usize>,
    /// Where a teleport leads.
    pub to: Option<[f64; 2]>,
    /// How far a clothes line reaches to each side.
    pub radius: f64,
    pub color: u32,
    /// Between which places a platform goes back and forth.
    pub span: Option<[f64; 2]>,
    /// What is seen of it, if that is a thing of its own.
    pub seen: Option<Id>,
    /// Tips over under weight.
    pub teeters: bool,
    /// A floor that goes along with it.
    pub carries: Option<Id>,
    /// Breaks when it falls far.
    pub breaks: bool,
    /// How far a spider lets itself down.
    pub thread: f64,
}

#[derive(Clone, Debug, PartialEq)]
pub struct Way {
    pub room: String,
    pub at: Option<[f64; 2]>,
}

pub struct Exit {
    pub id: Id,
    /// None for the road to other islands.
    pub to: Option<Way>,
    pub label: String,
    /// Which way its arrow points; 360 is through a door.
    pub angle: f64,
    pub mirrored: bool,
}

pub struct Sign {
    pub id: Id,
    pub text: String,
    /// What a click opens.
    pub picture: Option<String>,
}

pub struct Person {
    pub id: Id,
    pub name: String,
    pub facts: Facts,
    /// The arguments of `createNPC`.
    pub made: Option<Vec<Option<Fact>>>,
}

pub struct Room {
    pub island: String,
    pub name: String,
    pub title: String,
    pub scene: Id,
    pub gravity: f64,
    pub base_ground: f64,
    pub left: f64,
    pub right: f64,
    pub up: f64,
    pub down: f64,
    /// Meeting places, where one walks to a click instead of following the pointer.
    pub common: bool,
    pub backdrop: Option<Id>,
    pub hits: Vec<Hit>,
    pub exits: Vec<Exit>,
    pub signs: Vec<Sign>,
    pub people: Vec<Person>,
    /// Clip made for the player.
    pub player: Option<Id>,
    pub calls: Vec<Call>,
}

pub fn path(island: &str, room: &str) -> String {
    format!("scenes/island{island}/scene{room}.swf")
}

/// How much smaller than the room the backdrop is, and how much slower it moves.
pub const BACKDROP_SCALE: f64 = 0.88;

/// Words as they are read, from how they are written in HTML.
pub fn plain(text: &str) -> String {
    text.replace('\r', "\n").replace("&quot;", "\"").replace("&lt;", "<").replace("&gt;", ">").replace("&amp;", "&")
}

fn way(fact: Option<&Fact>) -> Option<Way> {
    let list = fact?.list()?;
    let at = |i: usize| list.get(i).and_then(Fact::number);
    Some(Way { room: list.first()?.text()?.to_string(), at: at(1).zip(at(2)).map(|(x, y)| [x, y]) })
}

fn first_scripts(movie: &Movie, character: u16) -> impl Iterator<Item = &Arc<[u8]>> {
    let timeline: Option<&Arc<Timeline>> = match movie.characters.get(&character) {
        Some(Character::Clip(t)) => Some(t),
        _ => None,
    };
    timeline.into_iter().flat_map(|t| t.frames.iter().take(1)).flat_map(|f| &f.scripts)
}

/// What an object's own script says, and then what its place says about this one of them.
pub fn own_facts(stage: &Stage, id: Id) -> Facts {
    let mut own = Facts::default();
    let Some(o) = stage.get(id) else { return own };
    for script in first_scripts(&o.movie, o.character) {
        own.read(script, o.movie.version, &[]);
    }
    let Some(parent) = o.parent.and_then(|p| stage.clip(p)) else { return own };
    let upto = parent.frame + 1;
    let events = parent.timeline.frames.iter().take(upto).rev().flat_map(|f| &f.ops).find_map(|op| match op {
        Op::Place(p) if p.depth == o.depth => Some(p.events.clone()),
        _ => None,
    });
    for event in events.iter().flat_map(|e| e.iter()) {
        if event.on.contains(poptropica_movie::ClipEventFlag::LOAD) {
            own.read(&event.script, o.movie.version, &[]);
        }
    }
    own
}

impl Room {
    /// Reads a room that was put on the stage. `root` is the clip that its movie was loaded into.
    pub fn read(stage: &mut Stage, root: Id, island: &str, name: &str) -> Option<Room> {
        let scene = stage.child(root, "scene")?;
        // the editor's place for it means nothing: its movie moves it here first
        stage.get_mut(scene)?.matrix = poptropica_movie::Matrix::IDENTITY;
        let movie = stage.get(scene)?.movie.clone();
        let version = movie.version;
        let mut facts = Facts::default();
        for script in first_scripts(&movie, stage.get(scene)?.character) {
            facts.read(script, version, &["initChars"]);
        }
        let number = |name: &str, otherwise: f64| facts.number(name).unwrap_or(otherwise);
        let mut room = Room {
            island: island.to_string(),
            name: name.to_string(),
            title: facts.text("roomName").unwrap_or_default().to_string(),
            scene,
            gravity: number("gravity", 1.5),
            base_ground: number("baseGround", 1000.0),
            left: number("leftLimit", 0.0),
            right: number("rightLimit", 640.0),
            up: number("upLimit", 0.0),
            down: number("downLimit", 480.0),
            common: facts.flag("common"),
            backdrop: None,
            hits: Vec::new(),
            exits: Vec::new(),
            signs: Vec::new(),
            people: Vec::new(),
            player: None,
            calls: std::mem::take(&mut facts.calls),
        };
        // from the top down, the order in which Flash goes through them
        for id in stage.children_of(scene).into_iter().rev() {
            let Some(o) = stage.get(id) else { continue };
            let own_name = o.name.as_deref().unwrap_or_default().to_string();
            let mut own = own_facts(stage, id);
            for (key, value) in &facts.values {
                if let Some(key) = key.strip_prefix(&format!("{own_name}.")).filter(|_| !own_name.is_empty()) {
                    own.values.insert(key.to_string(), value.clone());
                }
            }
            let pose = Pose::from(stage, id);
            for value in own.values.values_mut() {
                match value {
                    Fact::FromX(more) => *value = Fact::Number(pose.x + *more),
                    Fact::FromY(more) => *value = Fact::Number(pose.y + *more),
                    _ => {}
                }
            }
            let made = |method: &str| own.calls.iter().any(|c| c.method == method);
            if made("setExitClick") || own.text("desc").is_some() || own.values.get("desc").is_some_and(|d| d.list().is_some())
            {
                let mut to = way(own.values.get("desc"));
                // rooms that only held advertisements are passed over
                if to.as_ref().is_some_and(|t| t.room.starts_with("Ad")) {
                    let sides = [way(own.values.get("leftExit")), way(own.values.get("rightExit"))];
                    to = sides.into_iter().flatten().find(|w| w.room != name);
                }
                room.exits.push(Exit {
                    id,
                    to,
                    label: own.text("labelText").unwrap_or_default().to_string(),
                    angle: own.number("angle").unwrap_or(0.0),
                    mirrored: own.number("scale").unwrap_or(100.0) < 0.0,
                });
            } else if own.text("labelText").is_some() {
                let angle = own.number("angle").unwrap_or(0.0);
                room.exits.push(Exit { id, to: None, label: own.text("labelText")?.to_string(), angle, mirrored: false });
            } else if let Some(text) = own.text("infoText") {
                let picture = own.text("popupName").map(str::to_string);
                room.signs.push(Sign { id, text: plain(text), picture });
            }
            let thing = |name: &str| match own.values.get(name) {
                Some(Fact::Thing(t)) => stage.child(scene, t.trim_start_matches("_parent.")),
                _ => None,
            };
            if let Some(kind) = own.text("id").filter(|i| *i == "hit").and(own.text("funcName")).and_then(Ground::named) {
                room.hits.push(Hit {
                    id,
                    kind,
                    on: true,
                    pose,
                    friction: own.number("friction").unwrap_or(0.7),
                    speed: own.number("speed").unwrap_or(0.0),
                    bounce: own.number("vSpeed").unwrap_or(-20.0),
                    throws: ["hitSpin", "hitVSpeed", "hitSpeed"].map(|n| own.number(n).unwrap_or(0.0)),
                    offset: ["xHitOffset", "yHitOffset"].map(|n| own.number(n).unwrap_or(0.0)),
                    base: own.flag("base"),
                    item: own.number("item").map(|i| i as u32),
                    exit: room.exits.iter().position(|e| e.id == id),
                    to: own.number("xPos").zip(own.number("yPos")).map(|(x, y)| [x, y]),
                    radius: own.number("radius").unwrap_or(100.0),
                    color: own.number("lineColor").unwrap_or(16_777_215.0) as u32,
                    span: own.number("left").zip(own.number("right")).map(|(l, r)| [l, r]),
                    seen: thing("visClip"),
                    teeters: own.values.contains_key("totalRotation"),
                    carries: thing("groundClip"),
                    breaks: stage.clip(id).is_some_and(|c| c.timeline.frames.len() > 2),
                    thread: own.number("distance").unwrap_or(0.0),
                });
            }
            if own_name == "char" {
                room.player = Some(id);
            } else if room.calls.iter().any(|c| c.object == own_name && c.method == "createNPC") {
                let made = room.calls.iter().rfind(|c| c.object == own_name && c.method == "createNPC").map(|c| c.args.clone());
                room.people.push(Person { id, name: own_name, facts: own, made });
            }
        }
        // places for people whom only advertisements brought
        let kind = room.player.and_then(|p| stage.get(p)).map(|o| o.character);
        for id in stage.children_of(scene) {
            let used = room.player == Some(id) || room.people.iter().any(|p| p.id == id);
            if let Some(o) = stage.get_mut(id).filter(|o| !used && Some(o.character) == kind) {
                o.visible = false;
            }
        }
        // the frame around where an advertisement went
        if let Some(o) = stage.child(scene, "adArea").and_then(|c| stage.get_mut(c)) {
            o.visible = false;
        }
        for (key, value) in &facts.values {
            if let (Some(name), Fact::Flag(false)) = (key.strip_suffix("._visible"), value)
                && let Some(o) = stage.find_path(scene, name).and_then(|c| stage.get_mut(c))
            {
                o.visible = false;
            }
        }
        room.lay_out(stage);
        Some(room)
    }

    /// Puts the painted room where the original showed its picture of it, as shapes, so that it stays sharp.
    fn lay_out(&mut self, stage: &mut Stage) {
        for (vector, picture) in [("bdVector", "bd"), ("bgVector", "bg"), ("fgVector", "fg")] {
            let Some(art) = stage.child(self.scene, vector) else { continue };
            if let Some(empty) = stage.child(self.scene, picture) {
                stage.swap(art, empty);
            }
            if vector == "bdVector" {
                self.backdrop = Some(art);
            }
            // it was one still picture
            let mut inside = vec![art];
            while let Some(id) = inside.pop() {
                if let Some(clip) = stage.clip_mut(id) {
                    clip.playing = false;
                }
                inside.extend(stage.children_of(id));
            }
        }
    }

    pub fn exit_at(&self, stage: &Stage, at: [f32; 2]) -> Option<usize> {
        self.exits.iter().position(|e| stage.get(e.id).is_some_and(|o| o.visible) && stage.covers(e.id, at))
    }

    pub fn hit_mut(&mut self, stage: &Stage, name: &str) -> Option<&mut Hit> {
        let id = stage.child(self.scene, name)?;
        self.hits.iter_mut().find(|h| h.id == id)
    }
}
