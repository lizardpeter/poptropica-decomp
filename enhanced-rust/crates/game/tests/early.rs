//! Plays Early Poptropica on the original's files, without a window. They aren't in this repository: `tools/fetch_originals.py`
//! puts them in `.work/originals/as2/files`, or `POPTROPICA_FILES` names their folder. Without them these tests do nothing.
use poptropica_game::{Game, HEIGHT, Input, pose::Pose, room::Way, save::Save};
use std::sync::Arc;

struct Visit {
    game: Game,
    folder: String,
    input: Input,
}

impl Visit {
    fn new(save: Save) -> Option<Visit> {
        let own = concat!(env!("CARGO_MANIFEST_DIR"), "/../../../.work/originals/as2/files").to_string();
        let folder = std::env::var("POPTROPICA_FILES").unwrap_or(own);
        if !std::path::Path::new(&folder).join("char.swf").exists() {
            assert!(std::env::var_os("CI").is_none(), "the original's files aren't in {folder}");
            eprintln!("NOT TESTED: the original's files aren't in {folder}");
            return None;
        }
        // no letters are needed to walk about
        let mut game = Game::new(save, Arc::new(|_: &_| None), 5);
        game.resize(854.0);
        Some(Visit { game, folder, input: Input::default() })
    }

    fn wait(&mut self, frames: u32) {
        for _ in 0..frames {
            for path in self.game.files.wanted() {
                let file = std::fs::read(format!("{}/{path}", self.folder)).map_err(|e| e.to_string());
                self.game.files.supply(&path, file);
            }
            self.game.input = self.input;
            self.input.pressed = false;
            self.game.tick();
        }
    }

    fn click(&mut self, at: [f64; 2]) {
        self.input.at = self.game.seen(at);
        let [x, y] = self.input.at;
        assert!((0.0..self.game.width).contains(&x) && (0.0..HEIGHT).contains(&y), "{at:?} is out of sight");
        self.input.pressed = true;
        self.wait(1);
    }

    /// Clicks cards away.
    fn clear(&mut self) {
        for _ in 0..300 {
            if !self.game.is_paused() {
                return;
            }
            self.input.pressed = true;
            self.input.at = [5.0, HEIGHT - 5.0];
            self.wait(1);
        }
        panic!("something stays open");
    }

    fn go(&mut self, room: &str, x: f64, y: f64) {
        self.game.go(Way { room: room.to_string(), at: Some([x, y]) });
        self.wait(40);
        assert_eq!(self.room(), room);
    }

    fn find(&mut self, room: &str, x: f64, y: f64, item: u32) {
        self.go(room, x, y);
        assert!(self.game.save.has(item), "item {item} isn't in {room}");
        self.clear();
        // it doesn't come back
        self.go(room, x, y);
        assert!(!self.game.is_paused());
    }

    fn room(&self) -> String {
        self.game.room.as_ref().map(|r| r.name.clone()).unwrap_or_default()
    }

    /// Goes to one of the talkers of this room and hears what there is to hear.
    fn talk(&mut self, talker: usize) {
        let place = Pose::from(&self.game.stage, self.game.talkers[talker].id);
        self.go("Jamestown", place.x + 40.0, place.y - 30.0);
        let place = Pose::from(&self.game.stage, self.game.talkers[talker].id);
        self.click([place.x, place.y - 60.0]);
        self.wait(320);
        self.clear();
    }
}

#[test]
fn the_island_can_be_finished() {
    let Some(mut v) = Visit::new(Save::default()) else { return };
    v.wait(40);
    assert_eq!(v.room(), "City2");
    v.find("Balance", 210.0, 203.0, 4);
    v.find("Dark", 1144.0, 1210.0, 2);

    // the giant wants his egg
    v.go("Giant", 1500.0, 632.0);
    let club = |v: &Visit| Pose::from(&v.game.stage, v.game.thing("club").unwrap()).y;
    let before = club(&v);
    let giant = Pose::from(&v.game.stage, v.game.thing("giant").unwrap());
    let place = (0..40).map(|i| [giant.x, giant.y - 20.0 * f64::from(i)]);
    let place = place.into_iter().find(|p| v.game.stage.covers(v.game.talkers[0].id, p.map(|n| n as f32)));
    let place = place.unwrap_or([1300.0, 300.0]);
    v.click(place);
    v.wait(200);
    v.clear();
    assert!(v.game.save.did("returnEgg") && !v.game.save.has(2));
    v.wait(80);
    assert!(club(&v) < before - 100.0, "the club is still down");

    v.find("Garden", 2385.0, 903.0, 1);
    v.find("Graveyard", 2275.0, 845.0, 5);
    v.find("City2", 1868.0, 245.0, 3);
    v.find("Pit", 918.0, 1685.0, 6);

    v.go("Jamestown", 100.0, 800.0);
    for (talker, event) in [(1, "returnPig"), (2, "returnBucket"), (3, "returnFlag")] {
        assert!(!v.game.save.did(event));
        v.talk(talker);
        assert!(v.game.save.did(event), "{event} didn't happen");
    }
    assert!(!v.game.save.has(1001));
    v.talk(4);
    assert!(v.game.save.has(1001), "no medallion");
    assert_eq!(v.game.save.here().finished, 1);

    // what is written down is the same when it is read again
    let kept = Save::read(&v.game.save.write());
    assert_eq!(kept, v.game.save);
    let mut again = Visit::new(kept).unwrap();
    again.wait(40);
    assert_eq!(again.room(), "Jamestown");
}

#[test]
fn a_balloon_colours_the_skin_and_a_found_jet_pack_is_worn() {
    let Some(mut v) = Visit::new(Save::default()) else { return };
    v.go("City", 2850.0, 1330.0);
    let skin = |v: &Visit| v.game.save.look.as_ref().unwrap().skin;
    let before = skin(&v);
    let scene = v.game.room.as_ref().unwrap().scene;
    let balloon = v.game.stage.find_path(scene, "cart.balloon3.balloon").unwrap();
    let b = v.game.stage.bounds_inside(balloon, &v.game.stage.world(balloon));
    let [ox, oy] = v.game.seen([0.0, 0.0]);
    v.click([f64::from(b.min[0] + b.max[0]) / 2.0 - ox, f64::from(b.min[1] + b.max[1]) / 2.0 - oy]);
    assert_ne!(skin(&v), before);

    v.find("Graveyard", 2275.0, 845.0, 5);
    assert_eq!(v.game.save.look.as_ref().unwrap().pack, "jet");
}

/// Falling out of the garden.
const ONE_WAY: [&str; 1] = ["Garden to City2"];

#[test]
fn every_way_out_leads_somewhere_and_back_onto_the_ground() {
    let Some(mut v) = Visit::new(Save::default()) else { return };
    let rooms =
        ["City", "City2", "Common", "Arcade", "Museum", "Dark", "Pit", "Jamestown", "Balance", "Giant", "Garden", "Graveyard"];
    let (mut failed, mut one_way) = (Vec::new(), Vec::new());
    for room in rooms {
        v.go(room, 300.0, 300.0);
        let ways: Vec<Way> = v.game.room.as_ref().unwrap().exits.iter().filter_map(|e| e.to.clone()).collect();
        assert!(!ways.is_empty(), "{room} has no way out");
        for way in ways {
            assert!(rooms.contains(&way.room.as_str()), "{room} leads to {}", way.room);
            v.game.go(way.clone());
            v.wait(90);
            assert_eq!(v.room(), way.room);
            let (r, p) = (v.game.room.as_ref().unwrap(), v.game.player().unwrap());
            let inside = (r.left..=r.right).contains(&p.pose.x) && p.pose.y <= r.base_ground + 30.0;
            assert!(inside, "from {room} to {way:?}: at {}, {}", p.pose.x, p.pose.y);
            // and back again on foot, by a click on what is seen of the way out
            let back = r.exits.iter().find(|e| e.to.as_ref().is_some_and(|t| t.room == room)).map(|e| e.id);
            let Some(id) = back else {
                one_way.push(format!("{room} to {}", way.room));
                continue;
            };
            let spots = (0..48).flat_map(|y| (0..85).map(move |x| [f64::from(x) * 10.0 + 5.0, f64::from(y) * 10.0 + 5.0]));
            let [ox, oy] = v.game.seen([0.0, 0.0]);
            let exit = v.game.room.as_ref().unwrap().exits.iter().position(|e| e.id == id);
            let mut places = spots.map(|[x, y]| [x - ox, y - oy]);
            let Some(place) =
                places.find(|p| v.game.room.as_ref().unwrap().exit_at(&v.game.stage, p.map(|n| n as f32)) == exit)
            else {
                failed.push(format!("{} to {room}: not in sight", way.room));
                continue;
            };
            v.click(place);
            for _ in 0..12 {
                if v.room() == way.room {
                    v.wait(31);
                }
            }
            if v.room() != room {
                let p = v.game.player().unwrap();
                failed.push(format!(
                    "{} to {room}: stays at {:.0}, {:.0} {:?} {:?} v {}",
                    way.room, p.pose.x, p.pose.y, p.goal, p.state, p.v_speed
                ));
            }
        }
    }
    assert!(failed.is_empty(), "{failed:#?} {one_way:?}");
    assert_eq!(one_way, ONE_WAY);
}
