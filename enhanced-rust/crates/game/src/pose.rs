//! Where a thing is, the way Flash keeps it: place, turn in degrees and size in percent.
use poptropica_movie::{Id, Matrix, Stage};

/// Flash keeps places in twentieths of a pixel, and drops the rest.
pub fn px(v: f64) -> f64 {
    (v * 20.0).trunc() / 20.0
}

#[derive(Clone, Copy, Debug, PartialEq)]
pub struct Pose {
    pub x: f64,
    pub y: f64,
    pub turn: f64,
    pub wide: f64,
    pub high: f64,
}

impl Pose {
    pub fn of(m: &Matrix) -> Pose {
        let [a, b, c, d, x, y] = m.0.map(f64::from);
        let mirrored = a * d - b * c < 0.0;
        let high = c.hypot(d) * if mirrored { -100.0 } else { 100.0 };
        Pose { x, y, turn: b.atan2(a).to_degrees(), wide: a.hypot(b) * 100.0, high }
    }

    pub fn from(stage: &Stage, id: Id) -> Pose {
        Pose::of(&stage.get(id).map_or(Matrix::IDENTITY, |o| o.matrix))
    }

    pub fn matrix(&self) -> Matrix {
        let (sin, cos) = self.turn.to_radians().sin_cos();
        let (w, h) = (self.wide / 100.0, self.high / 100.0);
        Matrix([w * cos, w * sin, -h * sin, h * cos, self.x, self.y].map(|v| v as f32))
    }

    /// Puts an object there for good.
    pub fn put(&self, stage: &mut Stage, id: Id) {
        if let Some(o) = stage.get_mut(id) {
            (o.matrix, o.held) = (self.matrix(), true);
        }
    }
}

#[cfg(test)]
mod tests {
    use super::*;

    #[test]
    fn a_pose_survives_its_matrix() {
        for pose in [
            Pose { x: 3.0, y: -4.5, turn: 30.0, wide: 80.0, high: 120.0 },
            Pose { x: 0.0, y: 0.0, turn: -65.0, wide: 178.0, high: 87.0 },
        ] {
            let back = Pose::of(&pose.matrix());
            for (a, b) in [(pose.x, back.x), (pose.turn, back.turn), (pose.wide, back.wide), (pose.high, back.high)] {
                assert!((a - b).abs() < 1e-3, "{pose:?} {back:?}");
            }
        }
    }
}
