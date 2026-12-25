//! Things that many rooms have: platforms that go back and forth, seesaws, and what can be pushed. In the original each has the
//! same script in every room; these are `sceneBalance.swf`, sprites 150, 142 and 140.
use crate::{
    actor::Actor,
    pose::{Pose, px},
    room::{Ground, Room},
};
use poptropica_movie::Stage;

pub fn tick(stage: &mut Stage, room: &mut Room, actors: &[Actor]) {
    for i in 0..room.hits.len() {
        let h = &room.hits[i];
        if h.kind == Ground::Mover && h.span.is_some() {
            shuttle(stage, room, i);
        } else if h.teeters {
            seesaw(stage, room, i, actors);
        } else if h.kind == Ground::Object && h.on {
            boulder(stage, room, i);
        }
    }
}

fn shuttle(stage: &mut Stage, room: &mut Room, i: usize) {
    let h = &mut room.hits[i];
    let Some([left, right]) = h.span else { return };
    // `bounce` isn't used by a platform: it keeps which way it is pulled
    if h.bounce.abs() != 1.0 {
        h.bounce = 1.0;
    }
    if (h.speed + h.bounce).abs() < 8.0 {
        h.speed += h.bounce;
    }
    h.pose.x = px(h.pose.x + h.speed);
    if h.pose.x > right {
        h.bounce = -1.0;
    } else if h.pose.x < left {
        h.bounce = 1.0;
    }
    h.pose.put(stage, h.id);
    if let Some(seen) = h.seen {
        let mut pose = Pose::from(stage, seen);
        pose.x += h.speed;
        pose.put(stage, seen);
    }
}

fn seesaw(stage: &mut Stage, room: &mut Room, i: usize, actors: &[Actor]) {
    let half = f64::from(stage.bounds(room.hits[i].id).width()) / 2.0;
    let (id, x) = (room.hits[i].id, room.hits[i].pose.x);
    let on = |at: [f64; 2]| stage.covers(id, at.map(|v| v as f32));
    let people = actors.iter().filter(|a| a.v_speed >= 0.0 && !a.is_dropping() && on(a.seen)).map(|a| a.pose.x);
    let things = room.hits.iter().filter(|o| o.kind == Ground::Object && o.on && on([o.pose.x, o.pose.y])).map(|o| o.pose.x);
    let weights: Vec<f64> = people.chain(things).map(|at| (at - x) / half * 30.0).collect();
    let wish = weights.iter().sum::<f64>() / weights.len().max(1) as f64;
    let h = &mut room.hits[i];
    let turn = ((wish - h.pose.turn) / 4.0).clamp(-1.0, 1.0);
    h.pose.turn += turn;
    h.pose.put(stage, h.id);
    if let Some(seen) = h.seen {
        let mut pose = Pose::from(stage, seen);
        pose.turn += turn;
        pose.put(stage, seen);
    }
}

/// Rolls when pushed and falls where there is no floor. The original gives it the whole movement of a person; what is left out
/// needs ladders, water and the like.
fn boulder(stage: &mut Stage, room: &mut Room, i: usize) {
    let h = &room.hits[i];
    let (id, before) = (h.id, h.pose);
    let floor = room.hits.iter().enumerate().find(|(n, f)| {
        let holds = matches!(f.kind, Ground::Platform | Ground::Mover | Ground::Floor);
        *n != i && f.on && holds && Some(f.id) != h.carries && stage.covers(f.id, [before.x as f32, before.y as f32])
    });
    let floor = floor.map(|(_, f)| (f.pose, f.speed, f.friction, f.kind));
    let bottom = room.base_ground;
    let gravity = room.gravity;
    let h = &mut room.hits[i];
    // `bounce` is how fast it falls
    let mut fall = if h.bounce == -20.0 { 0.0 } else { h.bounce };
    let mut pose = before;
    pose.x += h.speed;
    match floor.filter(|_| fall >= 0.0) {
        Some((f, carried, friction, kind)) => {
            pose.x += carried;
            pose.y = f.y + (pose.x - f.x) * f.turn.to_radians().tan();
            pose.turn += (f.turn - pose.turn) / 4.0;
            // a slope makes it roll
            h.speed *= friction;
            if h.breaks && fall > 20.0 && kind == Ground::Floor {
                h.on = false;
                stage.show(id, "3", true);
            }
            fall = 0.0;
        }
        None if pose.y + fall < bottom - 15.0 => {
            // things that hang where nothing holds them wait for the first push
            if h.speed != 0.0 || fall != 0.0 {
                fall = (fall + gravity).min(30.0);
                pose.y += fall;
            }
        }
        None => fall = 0.0,
    }
    if h.speed.abs() < 0.1 {
        h.speed = 0.0;
    }
    h.bounce = fall;
    (pose.x, pose.y) = (px(pose.x), px(pose.y));
    h.pose = pose;
    pose.put(stage, id);
    let (carries, moved, speed) = (h.carries, [pose.x - before.x, pose.y - before.y], h.speed);
    if let Some(top) = room.hits.iter_mut().find(|t| Some(t.id) == carries) {
        top.pose.x += moved[0];
        top.pose.y += moved[1];
        top.speed = speed;
        top.pose.put(stage, top.id);
    }
}
