//! Speech bubbles. From `gameplay.swf`: `showSay`, `positionChat`, `shrinkSay` and the clip `SayClip`.
use crate::pose::Pose;
use poptropica_movie::{Id, Movie, Rect, Stage};
use std::sync::Arc;

const PADDING: f64 = 10.0;

/// Who says it: where the head is, over which the bubble goes.
#[derive(Clone, Copy, Debug)]
pub struct Speaker {
    pub at: [f64; 2],
    pub height: f64,
    /// Which way it looks: 1 or -1.
    pub side: f64,
}

pub struct Bubble {
    pub id: Id,
    /// The number of the one who speaks.
    pub who: usize,
    size: [f64; 2],
    age: f64,
    wait: f64,
    grown: f64,
    shrinking: bool,
}

impl Bubble {
    pub fn new(stage: &mut Stage, layer: Id, gameplay: &Arc<Movie>, depth: u16, who: usize, text: &str) -> Option<Bubble> {
        let id = stage.attach(layer, gameplay, gameplay.exports.get("SayClip").copied(), depth, "say")?;
        if let Some(o) = stage.child(id, "adText").and_then(|c| stage.get_mut(c)) {
            o.visible = false;
        }
        let size = fit(stage, id, "", text, PADDING)?;
        let size = [size[2], size[3]];
        let wait = text.chars().count() as f64 * 1.5 + 40.0;
        Some(Bubble { id, who, size, age: 0.0, wait, grown: 0.0, shrinking: false })
    }

    pub fn close(&mut self) {
        self.shrinking = true;
    }

    pub fn is_open(&self) -> bool {
        !self.shrinking
    }

    /// One frame. `view` is what the camera shows, in the room's coordinates. Says whether the speaker is done.
    pub fn tick(&mut self, stage: &mut Stage, speaker: Speaker, view: Rect) -> bool {
        let mut done = false;
        if self.shrinking {
            self.grown /= 2.0;
        } else {
            self.grown = if self.grown < 99.0 { self.grown + (100.0 - self.grown) / 2.0 } else { 100.0 };
            self.age += 1.0;
            if self.age > self.wait {
                self.shrinking = true;
                done = true;
            }
        }
        let [w, h] = self.size;
        let half = w / 2.0;
        let [left, top, right] = [view.min[0], view.min[1], view.max[0]].map(f64::from);
        let y = (speaker.at[1] - h - speaker.height - 10.0).max(top + 10.0);
        let x = speaker.at[0].clamp(left + 10.0 + half, (right - half - 10.0).max(left + 10.0 + half));
        if let Some(line) = stage.child(self.id, "line") {
            let mut pose = Pose::from(stage, line);
            pose.x = speaker.at[0] - x;
            pose.y = speaker.at[1] - y - (speaker.height - 100.0);
            pose.wide = 100.0 * speaker.side;
            if pose.x > half - 10.0 {
                (pose.x, pose.wide) = (half - 10.0, 100.0);
            } else if pose.x < 10.0 - half {
                (pose.x, pose.wide) = (10.0 - half, -100.0);
            }
            pose.put(stage, line);
        }
        // it grows out of the speaker's mouth
        let part = self.grown / 100.0;
        Pose { x, y: y + h * (1.0 - part), turn: 0.0, wide: self.grown.max(0.1), high: self.grown.max(0.1) }
            .put(stage, self.id);
        done
    }

    pub fn is_gone(&self) -> bool {
        self.shrinking && self.grown <= 10.0
    }
}

/// Fits a bubble's back to its words. As `sizeBubbles` of all of them; gives the back's middle and size.
pub fn fit(stage: &mut Stage, bubble: Id, n: &str, text: &str, padding: f64) -> Option<[f64; 4]> {
    let (field, back) = (stage.child(bubble, &format!("fld{n}"))?, stage.child(bubble, &format!("txtBox{n}"))?);
    stage.write(field, text);
    let (words, own) = (stage.bounds(field), stage.bounds(back));
    let size = [f64::from(words.width()) + 4.0 + padding * 2.0, f64::from(words.height()) + 8.0 + padding * 2.0];
    let middle = [f64::from(words.min[0] + words.max[0]) / 2.0, f64::from(words.min[1] + words.max[1]) / 2.0];
    let mut pose = Pose::from(stage, back);
    (pose.x, pose.y) = (middle[0], middle[1]);
    pose.wide *= size[0] / f64::from(own.width().max(1.0));
    pose.high *= size[1] / f64::from(own.height().max(1.0));
    pose.put(stage, back);
    Some([middle[0], middle[1], size[0], size[1]])
}

/// Three things to ask somebody. As the clip `Chat`.
pub struct Choice {
    pub id: Id,
    pub who: usize,
    boxes: Vec<[f64; 4]>,
    shown: f32,
}

impl Choice {
    pub fn new(stage: &mut Stage, layer: Id, gameplay: &Arc<Movie>, depth: u16, who: usize, asks: &[String]) -> Option<Choice> {
        let id = stage.attach(layer, gameplay, gameplay.exports.get("Chat").copied(), depth, "chat")?;
        stage.show(id, "2", false);
        if let Some(o) = stage.child(id, "adText").and_then(|c| stage.get_mut(c)) {
            o.visible = false;
        }
        let mut boxes: Vec<[f64; 4]> = Vec::new();
        for (i, ask) in asks.iter().enumerate() {
            let n = (i + 1).to_string();
            let mut place = fit(stage, id, &n, ask, PADDING)?;
            if let Some(above) = boxes.last() {
                // half a padding between one and the next
                let down = above[1] + above[3] / 2.0 + PADDING / 2.0 + place[3] / 2.0 - place[1];
                for part in [format!("fld{n}"), format!("txtBox{n}")] {
                    let part = stage.child(id, &part)?;
                    let mut pose = Pose::from(stage, part);
                    pose.y += down;
                    pose.put(stage, part);
                }
                place[1] += down;
            }
            boxes.push(place);
        }
        Some(Choice { id, who, boxes, shown: 0.0 })
    }

    pub fn tick(&mut self, stage: &mut Stage, speaker: Speaker, view: Rect) {
        let (Some(first), Some(last)) = (self.boxes.first(), self.boxes.last()) else { return };
        let (top, bottom) = (first[1] - first[3] / 2.0, last[1] + last[3] / 2.0);
        let half = self.boxes.iter().fold(0.0, |w: f64, b| w.max(b[2] / 2.0 + b[0].abs())) + 10.0;
        let [left, up, right] = [view.min[0], view.min[1], view.max[0]].map(f64::from);
        let x = speaker.at[0].clamp(left + half, (right - half).max(left + half));
        let y = (speaker.at[1] - speaker.height - 14.0 - bottom).max(up + 10.0 - top);
        Pose { x, y, turn: 0.0, wide: 100.0, high: 100.0 }.put(stage, self.id);
        self.shown = (self.shown + 0.2).min(1.0);
        if let Some(o) = stage.get_mut(self.id) {
            o.tint.mul[3] = self.shown;
        }
    }

    /// Which question is at a point of the room.
    pub fn at(&self, stage: &Stage, at: [f64; 2]) -> Option<usize> {
        let place = Pose::from(stage, self.id);
        let [x, y] = [at[0] - place.x, at[1] - place.y];
        self.boxes.iter().position(|b| (x - b[0]).abs() < b[2] / 2.0 && (y - b[1]).abs() < b[3] / 2.0)
    }
}
