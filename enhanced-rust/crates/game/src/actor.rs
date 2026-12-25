//! How a Poptropican moves: walking, running, jumping, ducking, rolling, climbing, swimming and flying, and what the ground
//! does to it. A port of `char.swf`, frame 1; the functions keep their order and numbers, so the two can be read side by side.
use crate::{
    avatar::{Avatar, Effect, curve},
    chance::Chance,
    pose::{Pose, px},
    room::{Ground, Hit, Room},
};
use poptropica_movie::{Id, Rect, Segment, Stage};

const PADDING: f64 = 20.0;
const FAST_SPIN: f64 = 24.0;
const SLOW_SPIN: f64 = 12.0;
const HIGH_JUMP: f64 = -26.0;
const MIN_JUMP: f64 = -12.0;
const WALK: f64 = 6.0;
const RUN: f64 = 20.0;
const FASTEST_FALL: f64 = 30.0;
const CLIMB: f64 = 8.0;
const LOW_ACCEL: f64 = 0.5;
const HIGH_ACCEL: f64 = 1.0;
const SKID: f64 = 10.0;
/// The original's `baseDrag`.
const DRAG: f64 = 0.7;

/// The original's `charState`.
#[derive(Clone, Copy, Debug, PartialEq, Eq)]
pub enum State {
    None,
    Stand,
    Walk,
    Run,
    Jump,
    Skid,
    Push,
    Duck,
    Climb,
    ClimbDown,
    Swim,
    Tread,
    Action,
}

/// What a click sent someone to.
#[derive(Clone, Copy, Debug, PartialEq)]
pub enum Goal {
    Exit(usize),
    /// A person, by number, to talk to.
    Person(usize),
    /// Somebody with a movement of their own.
    Talker(usize),
}

/// What happened to an actor that the game has to see to.
#[derive(Clone, Copy, Debug, PartialEq)]
pub enum Event {
    Reached(Goal),
    Left(usize),
    Took(usize),
    /// Pushes a thing, this fast.
    Pushed(usize, f64),
    /// Was hit by something.
    Struck(usize),
    /// Dust or drops at a place, thrown at some speed.
    Dust {
        at: [f64; 2],
        speed: [f64; 2],
        size: f64,
    },
    Drop {
        at: [f64; 2],
        speed: [f64; 2],
        size: f64,
        stop: f64,
    },
}

/// Where the other one stands, for walking up to somebody.
#[derive(Clone, Copy, Debug)]
pub struct Other {
    pub pose: Pose,
    pub still: bool,
}

pub struct Actor {
    pub id: Id,
    pub avatar: Avatar,
    pub player: bool,
    pub pose: Pose,
    /// Where it was when the camera last moved; the ground is tested there.
    pub seen: [f64; 2],
    hit: Id,
    hit_pose: Pose,
    pub scale: f64,
    pub state: State,
    pub speed: f64,
    pub max_speed: f64,
    accel: f64,
    drag: f64,
    pub v_speed: f64,
    v_accel: f64,
    pub ground: f64,
    pub base_ground: f64,
    pub spin: f64,
    pub jumping: bool,
    pub air_control: bool,
    dropping: bool,
    push_left: bool,
    push_right: bool,
    can_climb: bool,
    climbing: bool,
    climb_base: bool,
    pub left: bool,
    pub right: bool,
    pub up: bool,
    pub down: bool,
    pub target: [f64; 2],
    mouse: [f64; 2],
    target_hor: bool,
    target_ver: bool,
    pub goal: Option<Goal>,
    pub rolling: bool,
    hurting: bool,
    ducking: bool,
    springing: bool,
    pub flying: bool,
    pub swimming: bool,
    /// The pointer is held down, and to be followed.
    pub follow: bool,
    /// Keys: left, right, up, down. They work like a pointer held on that side.
    pub keys: [bool; 4],
    /// Whether keys were used last, not the pointer.
    keyed: bool,
    /// Busy talking.
    pub engaged: bool,
    /// Where a stranger strolls: left, right, up, down. None stays put.
    pub roams: Option<[f64; 4]>,
    current: Option<usize>,
    special: Option<usize>,
    wall: Option<usize>,
    object: Option<usize>,
    exit: Option<usize>,
    pub out: Vec<Event>,
}

fn overlap(a: &Rect, b: &Rect) -> bool {
    a.min[0] <= b.max[0] && b.min[0] <= a.max[0] && a.min[1] <= b.max[1] && b.min[1] <= a.max[1]
}

fn sign(v: f64) -> f64 {
    if v < 0.0 { -1.0 } else { 1.0 }
}

impl Actor {
    pub fn new(stage: &mut Stage, id: Id, avatar: Avatar, player: bool, base_ground: f64) -> Option<Actor> {
        let pose = Pose::from(stage, id);
        let hit = stage.child(id, "hit")?;
        if let Some(o) = stage.get_mut(hit) {
            o.visible = false;
        }
        Some(Actor {
            id,
            avatar,
            player,
            pose,
            seen: [pose.x, pose.y],
            hit,
            hit_pose: Pose::from(stage, hit),
            scale: pose.high,
            state: State::None,
            speed: 0.0,
            max_speed: WALK,
            accel: 0.0,
            drag: DRAG,
            v_speed: 0.0,
            v_accel: 0.0,
            ground: base_ground,
            base_ground,
            spin: 0.0,
            jumping: false,
            air_control: false,
            dropping: false,
            push_left: false,
            push_right: false,
            can_climb: false,
            climbing: false,
            climb_base: false,
            left: false,
            right: false,
            up: false,
            down: false,
            target: [pose.x, pose.y],
            mouse: [0.0; 2],
            target_hor: false,
            target_ver: false,
            goal: None,
            rolling: false,
            hurting: false,
            ducking: false,
            springing: false,
            flying: false,
            swimming: false,
            follow: false,
            keys: [false; 4],
            keyed: false,
            engaged: false,
            roams: None,
            current: None,
            special: None,
            wall: None,
            object: None,
            exit: None,
            out: Vec::new(),
        })
    }

    pub fn is_dropping(&self) -> bool {
        self.dropping
    }

    pub fn box_of(&self, stage: &Stage) -> Rect {
        let duck = if self.ducking { 0.5 } else { 1.0 };
        let own = Pose { high: self.hit_pose.high * duck, ..self.hit_pose };
        stage.bounds_inside(self.hit, &own.matrix().then(&self.pose.matrix()))
    }

    fn play(&mut self, stage: &mut Stage, label: &str) {
        self.avatar.play(stage, label);
    }

    /// Goes to a place by itself.
    pub fn send(&mut self, to: [f64; 2], goal: Option<Goal>) {
        (self.target_hor, self.target_ver, self.target, self.goal) = (true, true, to, goal);
    }

    /// Turns to face somebody.
    pub fn face(&mut self, other: &Pose) {
        self.pose.wide = -self.scale * sign(other.wide);
    }

    pub fn stand(&mut self, stage: &mut Stage) {
        if self.state != State::Stand {
            self.state = State::Stand;
            self.play(stage, "stand");
        }
    }

    fn jump(&mut self) {
        self.hurting = false;
        self.ground = self.base_ground;
        self.jumping = true;
        self.v_speed = self.mouse[1] / 8.0;
        if self.swimming {
            self.v_speed = -20.0;
            self.splash(40.0, 30);
        }
        self.v_speed = self.v_speed.clamp(HIGH_JUMP, MIN_JUMP);
        if self.goal.is_some() {
            self.v_speed = self.v_speed.min(MIN_JUMP - 6.0);
        }
        self.speed = self.mouse[0] / 20.0;
        if self.speed != 0.0 {
            self.pose.wide = -self.scale * sign(self.speed);
        }
        self.spin = match self.speed.abs() {
            s if s >= WALK * 2.0 => FAST_SPIN,
            s if s > 4.0 => SLOW_SPIN,
            _ => 0.0,
        };
    }

    fn sideways(&mut self, room: &Room) {
        if !self.rolling && !self.hurting {
            self.speed += self.accel;
        }
        if self.speed.abs() < 0.1 {
            self.speed = 0.0;
        } else if self.speed.abs() >= self.max_speed {
            self.speed = self.max_speed * sign(self.speed);
        }
        if let Some(h) = self.current.and_then(|i| room.hits.get(i)) {
            let slope = h.pose.turn.to_radians();
            self.ground = h.pose.y + (self.pose.x - h.pose.x) * slope.tan();
            self.pose.x = px(self.pose.x + self.speed * slope.cos());
            if h.speed != 0.0 && h.kind != Ground::Spring {
                self.pose.x = px(self.pose.x + h.speed);
            }
            self.pose.turn = 0.0;
        } else {
            self.pose.x = px(self.pose.x + self.speed);
        }
        let s = self.speed.abs();
        self.avatar.sway([-s * 2.0, 0.0], [s, 0.0], 0.0);
    }

    fn upright(&mut self, stage: &mut Stage, room: &Room) {
        self.pose.y = px(self.pose.y + self.v_speed);
        let slope = self.current.and_then(|i| room.hits.get(i)).map(|h| h.pose.turn);
        if self.pose.y + self.v_speed < self.ground - 10.0 {
            if !self.jumping {
                self.jumping = true;
                self.state = State::Jump;
                self.play(stage, "falling");
                self.max_speed = match self.speed.abs() {
                    _ if self.hurting => RUN,
                    s if s > 6.0 => s,
                    _ => WALK,
                };
            }
            if self.v_speed + self.v_accel < FASTEST_FALL {
                self.v_speed += self.v_accel;
            }
            self.v_speed = self.v_speed.max(-FASTEST_FALL - 8.0);
            let v = self.v_speed;
            self.avatar.sway([0.0, -v * 0.5], [0.0, -v], -v);
            (self.push_left, self.push_right, self.rolling) = (false, false, false);
            self.avatar.feet(stage, 0.0);
            return;
        }
        // feet lie along the ground
        self.avatar.feet(
            stage,
            slope.map_or(0.0, |turn| {
                let turn = sign(self.pose.wide) * turn;
                if turn < 0.0 { turn } else { turn / 2.0 }
            }),
        );
        if self.spin == 0.0 {
            self.hurting = false;
        }
        if self.jumping {
            self.jumping = false;
            let turn = self.avatar.pose.turn;
            if self.swimming {
                self.play(stage, "treadland");
            } else if turn < 0.0 && self.spin > 1.0 || turn > 0.0 && self.spin < -1.0 {
                self.rolling = true;
                self.play(stage, "roll");
            } else if self.speed.abs() > 4.0 {
                self.play(stage, "land2");
            } else {
                self.play(stage, "land1");
            }
        }
        self.v_speed = 0.0;
        self.avatar.pose.y = self.avatar.start_y + (self.avatar.pose.turn / 18.0).abs();
        self.pose.y = px(self.ground);
        self.roll();
    }

    fn roll(&mut self) {
        let turn = &mut self.avatar.pose.turn;
        if self.spin < -1.0 {
            self.spin = if *turn < 0.0 && *turn > -45.0 { (*turn / 2.0).round() } else { -FAST_SPIN * 1.2 };
        } else if self.spin > 1.0 {
            self.spin = if *turn > 0.0 && *turn < 45.0 { (*turn / 2.0).round() } else { FAST_SPIN * 1.2 };
        } else {
            self.rolling = false;
            self.spin = 0.0;
            *turn = if turn.abs() > 0.1 { *turn - *turn / 4.0 } else { 0.0 };
        }
    }

    fn dust(&mut self, chance: &mut Chance) {
        if matches!(self.state, State::Run | State::Skid) && self.speed.abs() > 2.0 && self.player {
            let at = [self.pose.x + chance.number() * 20.0 - 10.0, self.pose.y];
            let speed = [chance.number() * 4.0 - 2.0, -chance.number() * 2.0 - 2.0];
            self.out.push(Event::Dust { at, speed, size: chance.number() * 50.0 + 50.0 });
        }
    }

    fn thud(&mut self) {
        for i in 0..10 {
            let side = f64::from(i) * 2.0 - 9.0;
            let at = [self.pose.x + side, self.pose.y - 65.0];
            self.out.push(Event::Dust { at, speed: [side, side.rem_euclid(6.0) - 3.0], size: 35.0 });
        }
    }

    fn splash(&mut self, above: f64, count: u32) {
        let mut chance = Chance::new(self.pose.x.to_bits() ^ self.pose.y.to_bits());
        for _ in 0..count {
            let at = [
                self.pose.x + chance.number() * 20.0 - 10.0,
                self.pose.y - above + chance.number() * above / 2.0 - above / 4.0,
            ];
            let speed = [chance.number() * 10.0 - 5.0, -self.v_speed.abs() / 3.0 + chance.number() * 8.0 - 8.0];
            self.out.push(Event::Drop { at, speed, size: chance.number() * 50.0 + 50.0, stop: f64::INFINITY });
        }
    }

    fn jet(&mut self, chance: &mut Chance) {
        for _ in 0..2 {
            let at = [self.pose.x + self.pose.wide / 6.0 + chance.number() * 10.0 - 5.0, self.pose.y - 30.0];
            let speed = [chance.number() * 2.0 - 1.0, chance.number() * 2.0 + 6.0];
            self.out.push(Event::Dust { at, speed, size: chance.number() * 50.0 + 100.0 });
        }
    }

    fn go_up(&mut self, stage: &mut Stage) {
        if self.state != State::Jump && self.avatar.pose.turn.abs() < 10.0 {
            self.state = State::Jump;
            self.play(
                stage,
                if self.swimming {
                    "treadjump"
                } else if self.left || self.right {
                    "jump2"
                } else {
                    "jump1"
                },
            );
        }
    }

    fn climb(&mut self, stage: &mut Stage, room: &Room) {
        if self.state != State::Climb {
            self.state = State::Climb;
            self.play(stage, "climb");
            self.climbing = true;
        }
        if self.jumping || self.dropping {
            (self.speed, self.jumping, self.dropping) = (0.0, false, false);
        }
        self.run_on(stage);
        if let Some(h) = self.special.and_then(|i| room.hits.get(i)) {
            let height = f64::from(stage.bounds(h.id).height());
            if self.pose.y - CLIMB > h.pose.y - height / 2.0 || h.base {
                self.pose.y = px(self.pose.y - CLIMB);
            }
        }
        self.rolling = false;
        self.v_speed = 0.0;
    }

    fn climb_down(&mut self, stage: &mut Stage) {
        if self.state != State::ClimbDown {
            self.state = State::ClimbDown;
            self.play(stage, "climbdown");
            self.climbing = true;
        }
        if self.jumping || self.dropping || self.rolling {
            (self.speed, self.jumping, self.dropping) = (0.0, false, false);
        }
        self.pose.y = px(self.pose.y + CLIMB * 1.5);
        self.rolling = false;
        self.v_speed = 0.0;
    }

    /// The original's `avatar.play()`.
    fn run_on(&mut self, stage: &mut Stage) {
        if let Some(clip) = stage.clip_mut(self.avatar.id) {
            clip.playing = true;
        }
    }

    fn duck(&mut self, stage: &mut Stage) {
        self.hurting = false;
        if !self.ducking {
            self.ducking = true;
            self.state = State::Duck;
            if self.left || self.right || self.spin != 0.0 {
                self.rolling = true;
                self.play(stage, "duckroll");
                self.spin = FAST_SPIN;
                if self.speed.abs() < 12.0 && (self.left || self.right) {
                    self.speed = if self.left { -12.0 } else { 12.0 };
                }
            } else {
                self.play(stage, "duck");
            }
        }
        if self.spin.abs() < 12.0 {
            self.accel = 0.0;
            self.speed *= self.drag;
        }
    }

    fn left_right(&mut self, stage: &mut Stage, side: f64) {
        if side < 0.0 {
            self.push_right = false;
        } else {
            self.push_left = false;
        }
        if self.jumping {
            self.accel = 2.0 * HIGH_ACCEL * side;
        } else if self.state != State::Duck {
            self.accel = HIGH_ACCEL * side;
        }
        if self.state != State::Jump {
            self.pose.wide = -self.scale * side;
        }
        if matches!(self.state, State::Jump | State::Duck | State::Climb | State::ClimbDown) {
            return;
        }
        if self.speed.abs() < 3.0 {
            self.speed = 3.0 * side;
        }
        if self.speed * side < 0.0 {
            self.speed *= self.drag;
        }
        let runs = self.max_speed > WALK + 4.0;
        let mut change = |state: State, label: &str, slow: bool| {
            if self.state != state {
                self.state = state;
                self.avatar.play(stage, label);
                if slow {
                    self.max_speed = WALK;
                }
            }
        };
        if self.swimming {
            change(State::Swim, "swim", true);
        } else if self.push_left || self.push_right {
            change(State::Push, "push", true);
            self.accel = LOW_ACCEL * side;
        } else if runs {
            change(State::Run, "run", false);
        } else {
            change(State::Walk, "walk", false);
            self.accel = HIGH_ACCEL * side;
        }
    }

    fn halt(&mut self, stage: &mut Stage) {
        (self.push_left, self.push_right, self.accel) = (false, false, 0.0);
        if !matches!(self.state, State::Jump | State::Duck) {
            if self.swimming {
                if self.state != State::Tread {
                    self.state = State::Tread;
                    self.play(stage, "tread");
                }
            } else if self.speed.abs() > SKID && self.state != State::Skid {
                self.state = State::Skid;
                self.play(stage, "skid");
            } else if !matches!(self.state, State::Skid | State::Action | State::Climb | State::ClimbDown) {
                self.stand(stage);
            }
        }
        if !self.jumping && !self.ducking {
            self.speed *= if self.speed.abs() > WALK { self.drag + (1.0 - self.drag) / 2.0 } else { self.drag };
        }
    }

    /// As `targetControl`: goes to its target by itself.
    fn walk_to_target(&mut self, room: &Room, other: Option<Other>) {
        self.mouse = [self.target[0] - self.pose.x, self.target[1] - self.pose.y - if self.flying { 80.0 } else { 20.0 }];
        let slow = |me: &mut Actor, slow: bool| {
            if slow { me.max_speed += (WALK - me.max_speed) / 4.0 } else { me.max_speed = RUN }
        };
        match (self.goal, other) {
            (Some(Goal::Exit(_)), _) => {
                slow(self, (self.pose.x - self.target[0]).abs() < 200.0);
                // the original left out who comes down a rope, who then hung there
                let rests = matches!(self.state, State::Stand | State::Tread | State::Climb | State::ClimbDown);
                if !self.target_hor && !self.target_ver && rests {
                    self.out.extend(self.goal.take().map(Event::Reached));
                }
            }
            (Some(Goal::Person(_)), Some(o)) => {
                self.target = [o.pose.x - 110.0 * sign(o.pose.wide), o.pose.y];
                let (dx, dy) = ((self.pose.x - self.target[0]).abs(), (self.pose.y - self.target[1]).abs());
                slow(self, dx < 200.0);
                let there = dx < PADDING && dy < PADDING * 2.0 && o.still && self.state == State::Stand;
                if there || self.state == State::Push && dx < 120.0 {
                    if self.state == State::Push {
                        self.target = [self.pose.x, self.pose.y];
                    }
                    self.face(&o.pose);
                    self.drag = DRAG;
                    self.out.extend(self.goal.take().map(Event::Reached));
                }
            }
            (Some(Goal::Talker(_)), Some(o)) => {
                self.target = [o.pose.x, o.pose.y];
                let (dx, dy) = ((self.pose.x - self.target[0]).abs(), (self.pose.y - self.target[1]).abs());
                slow(self, dx < 200.0);
                if dx < 21.0 && dy < 30.0 {
                    self.speed = 0.0;
                    self.face(&o.pose);
                    self.out.extend(self.goal.take().map(Event::Reached));
                }
            }
            _ => {}
        }
        let [tx, ty] = self.target;
        let (x, y) = (self.pose.x, self.pose.y);
        let tracking = matches!(self.goal, Some(Goal::Person(_)));
        let near = match self.goal {
            Some(Goal::Person(_)) => PADDING * 2.0,
            // some grounds lie half a pixel too deep for the original's 20
            Some(Goal::Exit(_)) => PADDING * 1.5,
            _ => PADDING,
        };
        self.target_hor = !((x - tx).abs() < PADDING || self.jumping);
        if (y - ty).abs() < near {
            self.target_ver = false;
        } else if tracking {
            self.target_ver = true;
        }
        self.left = tx < x && self.target_hor;
        self.right = tx > x && self.target_hor;
        let higher = ty < y - PADDING && !room.common || ty < y - PADDING * 6.0 || (self.climbing || self.flying) && ty < y;
        self.up = higher && (x - tx).abs() < PADDING * 12.0 && self.target_ver;
        self.down = ty > y + PADDING && (x - tx).abs() < PADDING * 6.0 && self.target_ver;
        self.steer(10.0, room.common);
    }

    /// Changes direction in the air.
    fn steer(&mut self, by: f64, common: bool) {
        if self.jumping && self.air_control && !self.hurting && !self.push_left && !self.push_right && !common {
            self.max_speed = RUN;
            self.speed = self.mouse[0] / by;
        }
    }

    /// As `mouseControl`: follows the pointer while it is held.
    fn follow_pointer(&mut self, pointer: [f64; 2]) {
        self.mouse = [pointer[0] - self.pose.x, pointer[1] - self.pose.y];
        let [k_left, k_right, k_up, k_down] = self.keys;
        let mut follow = self.follow;
        let held = self.keys.contains(&true);
        self.keyed = held || self.keyed && !follow;
        if self.keyed && !held {
            self.mouse = [0.0, -200.0];
        } else if held {
            // the places where a held pointer walks, runs, jumps and ducks
            follow = true;
            let x = f64::from(i8::from(k_right) - i8::from(k_left)) * if self.jumping { 200.0 } else { 260.0 };
            let y = if k_up {
                -200.0
            } else if k_down {
                20.0
            } else {
                -40.0
            };
            self.mouse = [x, y];
            self.air_control = true;
        }
        let [mx, my] = self.mouse;
        // on a ladder only a pointer straight to the side leads away from it
        let free = !self.climbing || (-120.0..=-10.0).contains(&my);
        let left = (mx < -60.0 || self.left && mx < 0.0) && follow && free;
        let right = !left && (mx > 60.0 || self.right && mx > 0.0) && follow && free;
        if left || right {
            self.max_speed = if self.push_left || self.push_right { WALK } else { (mx / 15.0).abs().clamp(WALK, RUN) };
        }
        (self.left, self.right, self.target_hor) = (left, right, left || right);
        let near = mx.abs() < 60.0;
        let up = (my < -120.0 || self.up && my < -65.0 && (near || self.flying)) && follow;
        let down = !up && (my > -10.0 || self.down && my > -65.0 && near && !self.flying) && follow;
        (self.up, self.down, self.target_ver) = (up, down, up || down);
        // let go of the keys, and a jump goes on as it was
        if held || !self.keyed {
            self.steer(20.0, false);
        }
    }

    fn stroll(&mut self, chance: &mut Chance) {
        let Some([l, r, u, d]) = self.roams else { return };
        if !self.engaged && self.state == State::Stand && chance.number() * 120.0 < 1.0 {
            self.send([l + (r - l) * chance.number(), u + (d - u) * chance.number()], None);
        }
    }

    /// One frame. As `playerMovement`.
    pub fn tick(&mut self, stage: &mut Stage, room: &Room, pointer: [f64; 2], other: Option<Other>, chance: &mut Chance) {
        if !self.player {
            self.stroll(chance);
        }
        if self.goal.is_some() || !self.player {
            self.walk_to_target(room, other);
        } else {
            self.follow_pointer(pointer);
        }
        self.sideways(room);
        self.avatar.pose.turn = (self.avatar.pose.turn - self.spin + 180.0).rem_euclid(360.0) - 180.0;
        if self.climbing {
            self.roll();
        } else {
            self.upright(stage, room);
        }
        self.dust(chance);
        if chance.number() * 120.0 < 1.0 && self.state == State::Stand {
            self.avatar.blink(stage);
        }
        self.v_accel = room.gravity;
        if self.up {
            if self.can_climb {
                self.climb(stage, room);
            } else if self.flying && self.v_speed >= -12.0 && !self.hurting {
                if !self.jumping {
                    self.ground = self.base_ground;
                    self.jumping = true;
                    self.state = State::Jump;
                    self.play(stage, "falling");
                    self.v_speed -= 10.0;
                }
                if self.mouse[1] < -120.0 {
                    self.v_accel = -1.5;
                } else {
                    self.v_accel = 0.0;
                    self.v_speed *= 0.7;
                }
                self.v_speed = self.v_speed.max(-10.0);
                if self.mouse[0].abs() > 20.0 {
                    self.pose.wide = -self.scale * sign(self.mouse[0]);
                }
                self.jet(chance);
            } else {
                self.go_up(stage);
            }
        } else if self.down {
            if self.swimming {
            } else if self.can_climb && !self.climb_base {
                self.climb_down(stage);
            } else if self.goal.is_some() {
                self.dropping = true;
                self.current = None;
                self.ground = self.base_ground;
            } else if !self.jumping {
                self.duck(stage);
                self.climbing = false;
            }
        } else {
            self.dropping = false;
            if self.state == State::Duck && self.spin.abs() < 24.0 {
                self.run_on(stage);
            }
            self.ducking = false;
        }
        if self.left {
            self.left_right(stage, -1.0);
        } else if self.right {
            self.left_right(stage, 1.0);
        } else {
            self.halt(stage);
        }
    }

    /// Finds out what it stands on and bumps into. As `hitTests`.
    pub fn touch(&mut self, stage: &mut Stage, room: &Room, chance: &mut Chance) {
        for (i, h) in room.hits.iter().enumerate().filter(|(_, h)| h.on) {
            match h.kind {
                Ground::Ceiling => {
                    self.ceiling(stage, h);
                    continue;
                }
                Ground::Item => {
                    let inner = stage.child(h.id, "hit").unwrap_or(h.id);
                    let place = stage.get(h.id).map(|o| o.matrix).unwrap_or_default();
                    let own = stage.get(inner).filter(|_| inner != h.id).map(|o| o.matrix.then(&place)).unwrap_or(place);
                    if self.player && overlap(&stage.bounds_inside(inner, &own), &self.box_of(stage)) {
                        (self.speed, self.v_speed) = (0.0, 0.0);
                        self.out.push(Event::Took(i));
                    }
                    continue;
                }
                Ground::Object => {
                    self.shove(stage, i, h);
                    continue;
                }
                Ground::Enemy => {
                    self.hurt(stage, i, h);
                    continue;
                }
                Ground::Wall => {
                    self.bump(stage, room, i, h);
                    continue;
                }
                Ground::SpringLine => {
                    self.bounce(stage, room, i, h, chance);
                    continue;
                }
                _ => {}
            }
            let at = [(self.seen[0] + h.offset[0]) as f32, (self.seen[1] + h.offset[1]) as f32];
            if stage.covers(h.id, at) {
                self.on(stage, room, i, h);
            } else if self.current == Some(i) {
                self.current = None;
                self.ground = self.base_ground;
                self.swimming = false;
                match h.kind {
                    Ground::Mover => self.speed += h.speed,
                    Ground::Cloud => self.springing = false,
                    _ => {}
                }
            } else if self.special == Some(i) {
                self.special = None;
                match h.kind {
                    Ground::Climb => {
                        (self.can_climb, self.climbing) = (false, false);
                        if matches!(self.state, State::Climb | State::ClimbDown) {
                            self.state = State::None;
                        }
                    }
                    Ground::Cloud | Ground::Float | Ground::River | Ground::Wind => {
                        self.ground = self.base_ground;
                        self.springing = false;
                    }
                    _ => {}
                }
            } else if self.exit == Some(i) {
                self.exit = None;
            }
        }
    }

    fn airborne(&mut self, stage: &mut Stage) {
        self.ground = self.base_ground;
        self.jumping = true;
        if self.state != State::Jump {
            self.state = State::Jump;
            self.play(stage, if self.spin != 0.0 { "spinning" } else { "falling" });
        }
    }

    fn on(&mut self, stage: &mut Stage, room: &Room, i: usize, h: &Hit) {
        let height = f64::from(stage.bounds(h.id).height());
        match h.kind {
            Ground::Platform | Ground::Mover if self.v_speed >= 0.0 && !self.dropping => {
                self.current = Some(i);
                self.drag = h.friction;
                self.swimming = false;
            }
            Ground::Floor if self.v_speed >= 0.0 => {
                self.current = Some(i);
                self.drag = h.friction;
            }
            Ground::Climb if !self.hurting => {
                let turned = h.pose.turn != 0.0;
                if !(self.rolling || self.jumping || self.up || self.down || turned) {
                    return;
                }
                self.climb_base = h.base;
                self.special = Some(i);
                self.can_climb = true;
                let middle = h.pose.x - (self.pose.y - h.pose.y) * h.pose.turn.to_radians().tan();
                self.avatar.pose.turn = self.scale / self.pose.wide * h.pose.turn;
                if self.up || self.down || turned {
                    self.pose.x = px(self.pose.x + (middle - self.pose.x) / 4.0);
                }
                if self.jumping && !self.climb_base {
                    self.climb(stage, room);
                    self.pose.x = px(middle);
                }
                if self.rolling {
                    self.climb_down(stage);
                    self.pose.x = px(middle);
                }
            }
            Ground::ClimbTop if !self.jumping && !self.dropping => {
                self.climbing = false;
                self.ground = self.base_ground;
                self.jumping = true;
                self.state = State::Jump;
                self.play(stage, "falling");
                self.v_speed = -15.0;
            }
            Ground::Cloud => {
                if self.v_speed > 18.0 && !self.springing {
                    self.springing = true;
                    self.play(stage, "falling");
                }
                if self.springing {
                    self.special = Some(i);
                    self.v_speed *= 0.8;
                    self.v_accel = -(self.pose.y - h.pose.y) / 20.0 - room.gravity;
                } else if self.v_speed >= 0.0 {
                    self.current = Some(i);
                    self.drag = h.friction;
                }
            }
            Ground::Float => {
                self.special = Some(i);
                self.airborne(stage);
                self.v_accel = room.gravity - (height - (h.pose.y - self.pose.y)) / 200.0 - self.v_speed / 40.0;
            }
            Ground::Wind => {
                self.special = Some(i);
                self.airborne(stage);
                if self.current.is_some() {
                    self.v_speed = -10.0;
                }
                self.v_accel = room.gravity - 3.0 + (h.pose.y - self.pose.y) / height * 3.0;
            }
            Ground::Teleport => {
                if let Some(to) = h.to {
                    [self.pose.x, self.pose.y] = to;
                    (self.speed, self.v_speed, self.air_control) = (0.0, 1.0, false);
                }
            }
            Ground::River => {
                if self.special != Some(i) {
                    self.splash(40.0, 30);
                    self.special = Some(i);
                    self.ground = self.base_ground;
                    self.jumping = true;
                    self.play(stage, "falling");
                    self.spin = 0.0;
                }
                self.v_accel = 0.0;
                self.speed += (h.speed - self.speed) / 4.0;
                let wave = 0.02 * (self.pose.x - h.pose.x);
                self.pose.turn += (10.0 * wave.cos() - self.pose.turn) / 8.0;
                self.avatar.pose.turn -= self.avatar.pose.turn / 8.0;
                self.air_control = self.up;
                if self.up {
                    self.v_speed = -22.0;
                    self.play(stage, "falling");
                } else {
                    self.v_speed = 0.0;
                    let tall = f64::from(self.box_of(stage).height());
                    let to = 4.0 * (tall - 55.0) - 20.0 + h.pose.y + 10.0 * wave.sin();
                    self.pose.y = px(self.pose.y + (to - self.pose.y) / 8.0);
                }
            }
            Ground::Splash if self.special != Some(i) => {
                self.splash(40.0, 30);
                self.special = Some(i);
            }
            Ground::Spring if self.v_speed >= 0.0 => {
                self.state = State::None;
                self.airborne(stage);
                self.pose.y = px(h.pose.y + (self.pose.x - h.pose.x) * h.pose.turn.to_radians().tan());
                if h.pose.turn == 0.0 {
                    self.v_speed = h.bounce;
                } else {
                    self.air_control = false;
                    let (sin, cos) = (h.pose.turn + 90.0).to_radians().sin_cos();
                    (self.speed, self.v_speed) = (h.bounce * cos, h.bounce * sin);
                }
            }
            Ground::Swim if self.current != Some(i) => {
                self.splash(40.0, 30);
                self.current = Some(i);
                self.swimming = true;
                self.drag = DRAG;
            }
            Ground::WallAngle => {
                let slope = h.pose.turn.to_radians();
                let middle = h.pose.x - (self.pose.y - h.pose.y) * slope.tan();
                let half = h.pose.wide / 2.0 / slope.cos();
                let nudge = if self.mouse[0] > 0.0 { 2.0 } else { -2.0 };
                if (self.speed < 0.0 || self.jumping) && self.pose.x > middle {
                    self.pose.x = px(middle + half + nudge);
                    (self.push_left, self.speed, self.accel) = (true, 0.0, 0.0);
                } else if (self.speed > 0.0 || self.jumping) && self.pose.x <= middle {
                    self.pose.x = px(middle - half + nudge);
                    (self.push_right, self.speed, self.accel) = (true, 0.0, 0.0);
                }
            }
            Ground::Exit if self.exit != Some(i) => {
                self.exit = Some(i);
                self.out.extend(h.exit.map(Event::Left));
            }
            _ => {}
        }
    }

    /// A clothes line: bends under the weight, throws one up again, and turns one over. As `springLineHit`; a fast fall is
    /// caught here too, which could slip through the thin line in the original.
    fn bounce(&mut self, stage: &mut Stage, room: &Room, i: usize, h: &Hit, chance: &mut Chance) {
        let Some(line) = stage.child(h.id, "hit") else { return };
        let (x, y) = (self.pose.x - h.pose.x, self.pose.y - h.pose.y);
        let on = self.special == Some(i);
        let falls_on = self.v_speed > 0.0 && y >= 0.0 && y - self.v_speed <= 1.0;
        let r = h.radius;
        let point = |x: f64, y: f64| [x as f32, y as f32];
        let shape = |stage: &mut Stage, segments: Vec<Segment>| {
            if let Some(clip) = stage.clip_mut(line) {
                clip.pen = Some(curve(point(-r, 0.0), segments, 3.0, h.color));
            }
        };
        let hanging: Vec<Id> = stage.children_of(h.id).into_iter().filter(|c| *c != line).collect();
        if x.abs() < r && (on && y > 0.0 || falls_on) {
            self.special = Some(i);
            self.v_accel = -y / 20.0 - room.gravity;
            let turn = self.avatar.pose.turn;
            let tilt = 90.0 - (turn.abs() - 90.0).abs();
            self.avatar.pose.y = self.avatar.start_y + tilt / 3.0;
            if turn > 0.0 && self.spin + tilt / 30.0 < 30.0 {
                self.spin += tilt / 30.0;
            } else if turn < 0.0 && self.spin - tilt / 30.0 > -30.0 {
                self.spin -= tilt / 30.0;
            } else if turn == 0.0 {
                self.spin += chance.number() * 2.0 - 1.0;
            }
            if !self.springing {
                self.springing = true;
                self.play(stage, "falling");
            }
            let wide = 10.0 + if turn != 0.0 { tilt / 3.0 } else { 0.0 };
            let low = y + 2.0;
            shape(
                stage,
                vec![
                    Segment::Line(point((x - wide - r) / 2.0, low / 2.0)),
                    Segment::Curve(point(x - wide, low), point(x, low)),
                    Segment::Curve(point(x + wide, low), point((x + wide + r) / 2.0, low / 2.0)),
                    Segment::Line(point(r, 0.0)),
                ],
            );
            for id in hanging {
                let mut pose = Pose::from(stage, id);
                let end = if pose.x < x { -r } else { r };
                pose.y = y * (pose.x - end) / (x - end);
                pose.turn = (y / (x - end)).atan().to_degrees();
                pose.put(stage, id);
            }
        } else if on || stage.clip(line).is_some_and(|c| c.pen.is_none()) {
            if on {
                self.special = None;
                self.v_accel = room.gravity;
                self.springing = false;
            }
            shape(stage, vec![Segment::Line(point(r, 0.0))]);
            for id in hanging {
                Pose { y: 0.0, turn: 0.0, ..Pose::from(stage, id) }.put(stage, id);
            }
        }
    }

    fn ceiling(&mut self, stage: &Stage, h: &Hit) {
        if self.v_speed >= 0.0 {
            return;
        }
        let hits = if h.pose.turn != 0.0 {
            stage.covers(h.id, [self.seen[0] as f32, self.seen[1] as f32 - 90.0])
        } else {
            overlap(&stage.bounds(h.id), &self.box_of(stage))
        };
        if hits {
            self.v_speed = 5.0;
            self.thud();
        }
    }

    fn bump(&mut self, stage: &Stage, room: &Room, i: usize, h: &Hit) {
        let (wall, me) = (stage.bounds(h.id), self.box_of(stage));
        if !overlap(&wall, &me) {
            if self.wall == Some(i) {
                self.wall = None;
                (self.push_left, self.push_right) = (false, false);
            }
            return;
        }
        self.wall = Some(i);
        let carried = self.current.and_then(|c| room.hits.get(c)).map_or(0.0, |c| c.speed);
        let reach = f64::from(wall.width()) / 2.0 - 1.0 + f64::from(me.width()) / 2.0 - 1.0;
        if self.pose.x > h.pose.x && (self.speed < 0.0 || carried < 0.0) {
            self.pose.x = px(h.pose.x + reach);
            (self.push_left, self.speed, self.accel) = (true, 0.0, 0.0);
        } else if self.pose.x <= h.pose.x && (self.speed > 0.0 || carried > 0.0) {
            self.pose.x = px(h.pose.x - reach);
            (self.push_right, self.speed, self.accel) = (true, 0.0, 0.0);
        }
    }

    fn shove(&mut self, stage: &Stage, i: usize, h: &Hit) {
        let inner = stage.child(h.id, "hit").unwrap_or(h.id);
        let place = stage.get(h.id).map(|o| o.matrix).unwrap_or_default();
        let (thing, me) = (stage.bounds(inner).through(&place), self.box_of(stage));
        if overlap(&thing, &me) {
            self.object = Some(i);
            let reach = f64::from(thing.width()) / 2.0 - 1.0 + f64::from(me.width()) / 2.0 - 1.0;
            if self.pose.x > h.pose.x && self.speed < 0.0 {
                self.pose.x = px(self.pose.x + (h.pose.x + reach - self.pose.x) / 4.0);
                self.push_left = true;
                self.out.push(Event::Pushed(i, self.speed));
            } else if self.pose.x <= h.pose.x && self.speed > 0.0 {
                self.pose.x = px(self.pose.x + (h.pose.x - reach - self.pose.x) / 4.0);
                self.push_right = true;
                self.out.push(Event::Pushed(i, self.speed));
            }
        } else if self.object == Some(i) {
            self.object = None;
            (self.push_left, self.push_right) = (false, false);
        }
    }

    fn hurt(&mut self, stage: &mut Stage, i: usize, h: &Hit) {
        let inner = stage.child(h.id, "hit").unwrap_or(h.id);
        let place = stage.get(h.id).filter(|_| inner != h.id).map(|o| o.matrix).unwrap_or_default();
        if self.hurting || !overlap(&stage.bounds(inner).through(&place), &self.box_of(stage)) {
            return;
        }
        let side = if self.pose.x < h.pose.x { -1.0 } else { 1.0 };
        let [spin, up, along] = h.throws;
        self.knock(stage, [spin, up, along * side]);
        self.out.push(Event::Struck(i));
    }

    /// Sends the player tumbling: how it turns, and how fast it goes down and along.
    fn knock(&mut self, stage: &mut Stage, [spin, up, along]: [f64; 3]) {
        self.hurting = true;
        self.current = None;
        self.ground = self.base_ground;
        self.jumping = true;
        self.climbing = false;
        self.state = State::Jump;
        self.play(stage, "hurt");
        if spin != 0.0 {
            self.spin = spin;
        }
        if up != 0.0 {
            self.v_speed = up;
        }
        self.speed = along;
        self.max_speed = RUN;
    }

    /// What a frame of the body's movement does.
    pub fn effect(&mut self, effect: Effect) {
        match effect {
            Effect::None => {}
            Effect::Jump => self.jump(),
            Effect::Done => self.state = State::None,
            Effect::Rolled => (self.state, self.rolling) = (State::None, false),
            Effect::Cheer => {
                self.state = State::Jump;
                self.ground = self.base_ground;
                self.jumping = true;
                (self.spin, self.v_speed, self.max_speed) = (0.0, -18.0, 6.0);
            }
        }
    }
}
