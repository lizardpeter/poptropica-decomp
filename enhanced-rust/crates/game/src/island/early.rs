//! Early Poptropica: bring the settlers their pig, bucket and flag. From `scenes/islandEarly/`.
use super::Story;
use crate::{
    Game,
    avatar::{curve, paint},
    chance::Chance,
    front::Sheet,
    game::Talker,
    pose::Pose,
    room::Ground,
};
use poptropica_movie::{Id, Segment, Stage};

const BUCKET: u32 = 1;
const EGG: u32 = 2;
const FLAG: u32 = 3;
const GLOW_STICK: u32 = 4;
const PIG: u32 = 6;
const MEDALLION: u32 = 1001;

pub fn story(room: &str) -> Option<Box<dyn Story>> {
    Some(match room {
        "Jamestown" => Box::new(Village::default()),
        "Giant" => Box::new(Giant::default()),
        "Dark" => Box::new(Dark::default()),
        "Pit" => Box::new(Pit::default()),
        "City" => Box::new(City::default()),
        "Museum" => Box::new(Museum),
        "City2" => Box::new(MainStreet::default()),
        _ => return None,
    })
}

/// A settler, who strolls and has lost something.
struct Settler {
    name: &'static str,
    /// The item, what happens when it's back, and the thing that shows it.
    lost: Option<(u32, &'static str, &'static str)>,
    words: &'static str,
    thanks: &'static str,
    /// How far it strolls.
    strolls: f64,
    start: f64,
    wish: f64,
    listens: bool,
    size: f64,
}

/// The settlers in the order of their names, and what they say in the original.
#[derive(Default)]
struct Village {
    settlers: Vec<Settler>,
    ship: bool,
    fires: Vec<(Id, Vec<Flame>)>,
}

struct Flame {
    id: Id,
    pose: Pose,
    speed: f64,
    age: u32,
}

impl Village {
    fn returned(game: &Game) -> bool {
        ["returnPig", "returnBucket", "returnFlag"].iter().all(|e| game.save.did(e))
    }

    /// As `checkShip`.
    fn check_ship(&mut self, game: &mut Game) {
        if self.ship || !Village::returned(game) {
            return;
        }
        self.ship = true;
        for name in ["flag", "ship", "settler6"] {
            game.shows(name, true);
        }
        play(game, "flag");
        for name in ["shipHit1", "shipHit2", "shipHit3"] {
            game.turns(name, true);
        }
    }
}

fn play(game: &mut Game, name: &str) {
    if let Some(id) = game.thing(name)
        && let Some(clip) = game.stage.clip_mut(id)
    {
        clip.playing = true;
    }
}

impl Story for Village {
    fn begin(&mut self, game: &mut Game) {
        let settler = |name, lost, words, thanks, strolls| Settler {
            name,
            lost,
            words,
            thanks,
            strolls,
            start: 0.0,
            wish: 0.0,
            listens: false,
            size: 1.0,
        };
        self.settlers = vec![
            settler(
                "settler2",
                None,
                "Beware! There are thieves around!\nThree of our town's prized\npossessions have been stolen!",
                "",
                1200.0,
            ),
            settler(
                "settler3",
                Some((PIG, "returnPig", "pig")),
                "My precious pig!\nMy prize-winning porker!\nSnatched by that sneaky spider!",
                "Thank you for returning\nmy pig! I'll never let it\nout of my sight again.\nFinally, bacon for all!",
                0.0,
            ),
            settler(
                "settler4",
                Some((BUCKET, "returnBucket", "bucket")),
                "Someone has stolen our\nbucket! Without it, we can't\nget water from the well!",
                "Thank you for finding\nthe bucket! We raise our\nwater glasses to you!",
                0.0,
            ),
            settler(
                "settler5",
                Some((FLAG, "returnFlag", "flag")),
                "We used to fly our flag\nto signal the ships to shore,\nbut the flag was lost. Now\nnobody comes to visit!",
                "Huzzah! You brought back\nour flag! Now the ships\ncan come to shore!",
                0.0,
            ),
            settler(
                "settler6",
                None,
                "Thank you for returning the\nsignal flag! Take this gold medallion\nas a token of my appreciation.",
                "",
                0.0,
            ),
        ];
        for s in &mut self.settlers {
            let Some(id) = game.thing(s.name) else { continue };
            let pose = Pose::from(&game.stage, id);
            (s.start, s.wish, s.size) = (pose.x, pose.x, pose.wide.abs());
            // 110 to the side that it looks to, on the ground
            game.talkers.push(Talker { id, place: [-110.0, -20.0], height: 120.0 });
        }
        for name in ["pig", "bucket", "flag", "ship", "settler6"] {
            game.shows(name, false);
        }
        for name in ["shipHit1", "shipHit2", "shipHit3"] {
            game.turns(name, false);
        }
        for (_, event, thing) in self.settlers.iter().filter_map(|s| s.lost) {
            if game.save.did(event) {
                game.shows(thing, true);
            }
        }
        if game.save.did("returnPig") {
            play(game, "pig");
        }
        self.check_ship(game);
        // the one that welcomes has no name, and the fires neither
        let Some(scene) = game.room.as_ref().map(|r| r.scene) else { return };
        for id in game.stage.children_of(scene) {
            let Some(o) = game.stage.get(id) else { continue };
            if o.character == 85 {
                self.fires.push((id, Vec::new()));
            } else if o.character == 82 && !game.talkers.iter().any(|t| t.id == id) {
                let x = Pose::from(&game.stage, id);
                let words = "Welcome to our town!\nWe're Poptropica's first settlers.";
                let mut s = settler("", None, words, "", 0.0);
                (s.start, s.wish, s.size) = (x.x, x.x, x.wide.abs());
                self.settlers.push(s);
                game.talkers.push(Talker { id, place: [-110.0, -20.0], height: 120.0 });
            }
        }
    }

    fn tick(&mut self, game: &mut Game) {
        for (i, s) in self.settlers.iter_mut().enumerate() {
            let Some(id) = game.talkers.get(i).map(|t| t.id) else { continue };
            if game.chance.number() * 200.0 < 1.0
                && let Some(lids) = game.stage.child(id, "eyelids")
                && let Some(clip) = game.stage.clip_mut(lids)
            {
                clip.playing = true;
            }
            let voice = game.voice(i);
            if s.listens && game.actors[0].goal.is_none() && !game.is_talking(voice) {
                s.listens = false;
            }
            if s.strolls > 0.0 && !s.listens && game.chance.number() * 100.0 < 1.0 {
                s.wish = s.start + (game.chance.number() - 0.5) * s.strolls;
            }
            let mut pose = Pose::from(&game.stage, id);
            let side = if s.wish < pose.x - 10.0 {
                -1.0
            } else if s.wish > pose.x + 10.0 {
                1.0
            } else {
                0.0
            };
            if side == 0.0 {
                game.stage.show(id, "start", false);
            } else {
                pose.x += 4.0 * side;
                pose.wide = -s.size * side;
                if let Some(clip) = game.stage.clip_mut(id) {
                    clip.playing = true;
                }
            }
            pose.put(&mut game.stage, id);
        }
        for (id, flames) in &mut self.fires {
            burn(&mut game.stage, &mut game.chance, *id, flames, 30.0);
        }
    }

    fn clicked(&mut self, game: &mut Game, i: usize) {
        if let (Some(s), Some(t)) = (self.settlers.get_mut(i), game.talkers.get(i)) {
            s.listens = true;
            s.wish = Pose::from(&game.stage, t.id).x;
        }
    }

    fn reached(&mut self, game: &mut Game, i: usize) {
        let Some(s) = self.settlers.get(i) else { return };
        let done = s.lost.is_some_and(|(_, event, _)| game.save.did(event));
        let has = s.lost.is_some_and(|(item, ..)| game.save.has(item));
        let others = ["returnPig", "returnBucket"].iter().all(|e| game.save.did(e));
        let words = match s.name {
            _ if done => "Thanks for your help!",
            "settler2" if Village::returned(game) => "Thanks for your help!",
            "settler6" if game.save.has(MEDALLION) => "Thanks for your help!",
            "settler5" if has && !others => {
                "Huzzah! Our flag! As soon as\nwe get the rest of our\npossesions back I'll raise it."
            }
            _ if has => s.thanks,
            _ => s.words,
        };
        game.say(game.voice(i), words);
    }

    fn said(&mut self, game: &mut Game, who: usize) {
        let Some(s) = who.checked_sub(game.actors.len()).and_then(|i| self.settlers.get(i)) else { return };
        if let Some((item, event, thing)) = s.lost.filter(|l| game.save.has(l.0)) {
            game.save.hand_over(item, event);
            game.changed = true;
            game.show(Sheet::Gave(item));
            game.shows(thing, true);
            if item == PIG {
                play(game, thing);
            }
            self.check_ship(game);
        } else if s.name == "settler6" && !game.save.has(MEDALLION) {
            game.receive(MEDALLION);
            game.save.here().finished += 1;
        }
    }
}

/// A fire: flames that rise and vanish. As `sceneJamestown.swf`, sprite 85, with `TorchFlame`.
fn burn(stage: &mut Stage, chance: &mut Chance, fire: Id, flames: &mut Vec<Flame>, least: f64) {
    if chance.number() > 0.5
        && let Some(movie) = stage.get(fire).map(|o| o.movie.clone())
        && let Some(flame) = movie.exports.get("TorchFlame")
    {
        let used: Vec<u16> = flames.iter().filter_map(|f| stage.get(f.id)).map(|o| o.depth).collect();
        let depth = (1000..).find(|d| !used.contains(d)).unwrap_or(1000);
        if let Some(id) = stage.attach(fire, &movie, Some(*flame), depth, "flame") {
            let size = chance.number() * 50.0 + least;
            let [x, y] = [chance.number() * 10.0 - 5.0, chance.number() * 10.0 - 5.0];
            flames.push(Flame { id, pose: Pose { x, y, turn: 0.0, wide: size, high: size }, speed: 0.0, age: 0 });
        }
    }
    flames.retain_mut(|f| {
        f.speed -= 0.2;
        f.pose.y += f.speed;
        f.age += 1;
        f.pose.put(stage, f.id);
        if f.age >= 24 {
            stage.detach(f.id);
        }
        f.age < 24
    });
}

/// The way past the Purple Giant costs a golden egg.
#[derive(Default)]
struct Giant {
    /// How fast the club goes up, and how that changes.
    club: Option<[f64; 2]>,
    answer: Option<f64>,
}

impl Giant {
    fn answers(&mut self, game: &mut Game, frame: &str) {
        if let Some(id) = game.thing("sayBox") {
            game.stage.show(id, frame, false);
        }
        game.shows("giant", false);
        game.shows("sayBox", true);
        self.answer = Some(0.0);
    }
}

impl Story for Giant {
    fn begin(&mut self, game: &mut Game) {
        game.shows("sayBox", false);
        game.shows("egg", false);
        if game.save.did("returnEgg") {
            for name in ["club", "clubShadow"] {
                game.shows(name, false);
            }
            for name in ["clubHit", "clubHit2"] {
                game.turns(name, false);
            }
        }
        if let Some(id) = game.thing("giant") {
            game.talkers.push(Talker { id, place: [0.0, 0.0], height: 300.0 });
        }
    }

    fn clicked(&mut self, game: &mut Game, _: usize) {
        // one speaks up to him from where one is
        game.actors[0].goal = None;
        if game.save.did("returnEgg") {
        } else if game.save.has(EGG) {
            game.save.hand_over(EGG, "returnEgg");
            game.changed = true;
            game.show(Sheet::Gave(EGG));
            self.club = Some([-0.5, -0.5]);
            self.answers(game, "2");
        } else {
            self.answers(game, "1");
        }
    }

    fn tick(&mut self, game: &mut Game) {
        let x = game.actors[0].pose.x;
        if let Some(shown) = &mut self.answer {
            *shown += 0.1;
            let gone = *shown > 0.5 && game.clicked;
            if let Some(id) = game.thing("sayBox") {
                let pose = Pose { x: x.clamp(1000.0, 1600.0), ..Pose::from(&game.stage, id) };
                pose.put(&mut game.stage, id);
                if let Some(o) = game.stage.get_mut(id) {
                    o.tint.mul[3] = shown.min(1.0) as f32;
                }
            }
            if gone {
                self.answer = None;
                game.shows("sayBox", false);
                game.shows("giant", true);
            }
        }
        let Some([speed, step]) = &mut self.club else { return };
        let Some(id) = game.thing("club") else { return };
        let mut pose = Pose::from(&game.stage, id);
        if (pose.x - x).abs() < 400.0 {
            *speed += *step;
            pose.y += *speed;
            pose.put(&mut game.stage, id);
            let moved = *speed;
            if *speed < -12.0 {
                *step = 0.5;
            }
            if *speed >= 0.0 {
                self.club = None;
            }
            if let Some(room) = &mut game.room
                && let Some(h) = room.hit_mut(&game.stage, "clubHit")
            {
                h.pose.y += moved;
                h.pose.put(&mut game.stage, h.id);
            }
            if let Some(shadow) = game.thing("clubShadow") {
                let mut pose = Pose::from(&game.stage, shadow);
                pose.wide += moved / 6.0;
                pose.high = pose.wide;
                pose.put(&mut game.stage, shadow);
            }
        }
    }
}

/// Without a glow stick one sees nothing here.
#[derive(Default)]
struct Dark {
    lit: bool,
}

impl Story for Dark {
    fn begin(&mut self, game: &mut Game) {
        self.lit = game.save.has(GLOW_STICK);
        game.shows("black", !self.lit);
        for name in ["light", "fg"] {
            game.shows(name, self.lit);
        }
        for name in ["rope1", "rope2", "rope3"] {
            game.turns(name, self.lit);
        }
        game.turns("ground1", !self.lit);
        let look = game.save.look.clone();
        if let Some(mut look) = look {
            // only in this room: it isn't kept
            if self.lit {
                look.item = "2".into();
            }
            game.actors[0].avatar.wear(&mut game.stage, look);
        }
        game.actors[0].avatar.shadow = !self.lit;
        if let Some(light) = game.thing("light").filter(|_| self.lit) {
            let p = game.actors[0].pose;
            Pose { x: p.x, y: p.y - 50.0, ..Pose::from(&game.stage, light) }.put(&mut game.stage, light);
        }
    }

    fn tick(&mut self, game: &mut Game) {
        let p = game.actors[0].pose;
        if let Some(light) = game.thing("light").filter(|_| self.lit) {
            let mut pose = Pose::from(&game.stage, light);
            pose.x += (p.x - pose.x) / 4.0;
            pose.y += (p.y - 50.0 - pose.y) / 4.0;
            pose.put(&mut game.stage, light);
        }
    }
}

/// The balloons on the cart give their colour to whoever takes one.
#[derive(Default)]
struct City {
    colors: Vec<u32>,
}

impl Story for City {
    fn begin(&mut self, game: &mut Game) {
        // the first has the colour that one came with
        self.colors = vec![game.save.look.as_ref().map_or(0, |l| l.skin)];
        while self.colors.len() < 5 {
            let Some(color) = game.chance.pick(&BALLOONS).copied() else { return };
            if !self.colors.contains(&color) {
                self.colors.push(color);
            }
        }
        let Some(scene) = game.room.as_ref().map(|r| r.scene) else { return };
        for (i, color) in self.colors.iter().enumerate() {
            let Some(balloon) = game.stage.find_path(scene, &format!("cart.balloon{}.balloon", i + 1)) else { continue };
            if let Some(o) = game.stage.child(balloon, "shape").and_then(|s| game.stage.get_mut(s)) {
                o.tint = paint(*color);
            }
            game.spots.push(balloon);
        }
    }

    fn pressed(&mut self, game: &mut Game, i: usize) {
        if let Some(color) = self.colors.get(i).copied() {
            game.wear(|look| look.skin = color);
        }
    }
}

/// `colors` of `char.swf`, sprite 464.
const BALLOONS: [u32; 20] = [
    0xFFDFD5, 0xFFCC99, 0xF5CD70, 0xD89210, 0x8E3D06, 0x33CC00, 0x339900, 0x0099CC, 0x3333CC, 0xD1B3FB, 0x9966CC, 0xFFFF00,
    0xFFCC33, 0xFF3300, 0xFF99CC, 0xFF3399, 0x00CCCC, 0xCCCCCC, 0xFFFFFF, 0x333333,
];

struct Museum;

impl Story for Museum {
    /// The curator only comes for the guests of another island.
    fn begin(&mut self, game: &mut Game) {
        game.sends_away("char4");
    }
}

/// The spiders of the Pit: small ones on threads, and the big one that has the pig.
#[derive(Default)]
struct Pit {
    hanging: Vec<Hanging>,
    big: Option<Big>,
}

struct Hanging {
    hit: usize,
    start: [f64; 2],
    wish: f64,
    speed: [f64; 2],
    legs: Vec<(Id, Pose)>,
}

struct Big {
    hit: usize,
    wish: f64,
    speed: f64,
    size: f64,
    step: f64,
    head: Option<(Id, Pose)>,
    walks: bool,
}

impl Story for Pit {
    fn begin(&mut self, game: &mut Game) {
        let Some(room) = &mut game.room else { return };
        for (i, h) in room.hits.iter_mut().enumerate().filter(|(_, h)| h.kind == Ground::Enemy) {
            if game.stage.child(h.id, "head").is_some() {
                h.throws = [-4.0, -20.0, 15.0];
                let head = game.stage.child(h.id, "head").map(|id| (id, Pose::from(&game.stage, id)));
                self.big =
                    Some(Big { hit: i, wish: h.pose.x, speed: 0.0, size: h.pose.wide.abs(), step: 0.0, head, walks: true });
            } else {
                h.throws = [-12.0, 0.0, 15.0];
                let legs = (1..=8).filter_map(|n| game.stage.child(h.id, &format!("leg{n}")));
                let legs = legs.map(|id| (id, Pose::from(&game.stage, id))).collect();
                self.hanging.push(Hanging { hit: i, start: [h.pose.x, h.pose.y], wish: h.pose.y, speed: [0.0; 2], legs });
            }
        }
        // she looks the other way
        if let Some(goth) = game.actors.get_mut(1) {
            goth.pose.wide *= -1.0;
        }
    }

    fn tick(&mut self, game: &mut Game) {
        let player = game.actors[0].pose.x;
        let Some(room) = &mut game.room else { return };
        let stage = &mut game.stage;
        for s in &mut self.hanging {
            let h = &mut room.hits[s.hit];
            if game.chance.number() * 24.0 < 1.0 {
                s.wish = s.start[1] + game.chance.number() * h.thread;
                s.speed[0] = (s.wish - h.pose.y) / 40.0;
            }
            s.speed[0] = (s.speed[0] + (s.start[0] - h.pose.x) / 24.0) * 0.8;
            s.speed[1] = (s.speed[1] + (s.wish - h.pose.y) / 24.0) * 0.8;
            h.pose.x += s.speed[0];
            h.pose.y += s.speed[1];
            h.pose.put(stage, h.id);
            let up = [(s.start[0] - h.pose.x) as f32, (s.start[1] - h.pose.y) as f32];
            if let Some(clip) = stage.clip_mut(h.id) {
                clip.pen = Some(curve(up, vec![Segment::Curve([up[0], up[1] / 2.0], [0.0, 0.0])], 1.0, 9_484_884));
            }
            for (id, leg) in &s.legs {
                let bend = 12.0 * (s.speed[1] / leg.y) * leg.x.signum();
                Pose { turn: leg.turn - bend, ..*leg }.put(stage, *id);
            }
        }
        let Some(b) = &mut self.big else { return };
        let h = &mut room.hits[b.hit];
        if game.chance.number() * 48.0 < 1.0 {
            let after = game.chance.number() < 0.5 && player > 100.0;
            b.wish = if after { player } else { game.chance.number() * (room.right - 300.0) + 200.0 };
        }
        let away = b.wish - h.pose.x;
        let pull = if away.abs() > 40.0 { 4.0 * away.signum() } else { 0.0 };
        if pull == 0.0 {
            b.speed *= 0.5;
        }
        if (b.speed + pull).abs() <= 12.0 {
            b.speed += pull;
        }
        if b.speed != 0.0 {
            h.pose.wide = -b.size * b.speed.signum();
        }
        h.pose.x += b.speed;
        h.pose.put(stage, h.id);
        let walks = b.speed.abs() > 1.0;
        if walks {
            b.step += 0.5;
            if let Some((id, head)) = b.head {
                let sway = 2.0 * b.step.sin();
                Pose { turn: sway, y: head.y - sway, ..head }.put(stage, id);
            }
        }
        if walks != b.walks {
            b.walks = walks;
            for (side, later) in [("legsFront", 0), ("legsBack", 2)] {
                for n in 1..=4 {
                    let Some(leg) = stage.find_path(h.id, &format!("{side}.leg{n}")) else { continue };
                    if walks {
                        stage.show(leg, &(n * 2 + later).to_string(), true);
                    } else if let Some(clip) = stage.clip_mut(leg) {
                        clip.playing = false;
                    }
                }
            }
        }
    }
}

/// The two that glide up and down Main Street, and the leaking water tower.
#[derive(Default)]
struct MainStreet {
    gliders: Vec<Glider>,
    tap: Option<Id>,
}

struct Glider {
    id: Id,
    pose: Pose,
    speed: f64,
    start: f64,
    step: f64,
    sway: [f64; 2],
    waits: f64,
}

impl Story for MainStreet {
    fn begin(&mut self, game: &mut Game) {
        let Some(scene) = game.room.as_ref().map(|r| r.scene) else { return };
        for id in game.stage.children_of(scene) {
            let Some(o) = game.stage.get(id) else { continue };
            let sway = match o.character {
                163 => [0.5, 3.0],
                165 => [0.7, 2.0],
                181 => {
                    self.tap = Some(id);
                    continue;
                }
                _ => continue,
            };
            let pose = Pose::from(&game.stage, id);
            self.gliders.push(Glider { id, pose, speed: -5.0, start: pose.y, step: 0.0, sway, waits: 0.0 });
        }
    }

    fn tick(&mut self, game: &mut Game) {
        for g in &mut self.gliders {
            if g.waits > 0.0 {
                g.waits -= 1.0;
            } else {
                g.pose.x += g.speed;
                g.step += g.sway[0];
                g.pose.y = g.start + g.sway[1] * g.step.sin();
            }
            if g.pose.x < 900.0 {
                (g.speed, g.pose.wide) = (5.0, -100.0);
            } else if g.pose.x > 1870.0 {
                (g.speed, g.pose.wide) = (-5.0, 100.0);
            }
            if game.chance.number() * 30.0 < 1.0 {
                g.waits = game.chance.number() * 30.0 + 30.0;
            }
            g.pose.put(&mut game.stage, g.id);
        }
    }
}
