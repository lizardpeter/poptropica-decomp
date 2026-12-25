//! Places, sizes and colours. Lengths are in Flash pixels (20 twips).

/// `x' = a x + c y + tx`, `y' = b x + d y + ty`, stored as `[a, b, c, d, tx, ty]`.
#[derive(Clone, Copy, Debug, PartialEq)]
pub struct Matrix(pub [f32; 6]);

impl Default for Matrix {
    fn default() -> Self {
        Self::IDENTITY
    }
}

impl Matrix {
    pub const IDENTITY: Matrix = Matrix([1.0, 0.0, 0.0, 1.0, 0.0, 0.0]);

    pub fn scale(x: f32, y: f32) -> Matrix {
        Matrix([x, 0.0, 0.0, y, 0.0, 0.0])
    }

    pub fn shift(x: f32, y: f32) -> Matrix {
        Matrix([1.0, 0.0, 0.0, 1.0, x, y])
    }

    pub fn apply(&self, [x, y]: [f32; 2]) -> [f32; 2] {
        let [a, b, c, d, tx, ty] = self.0;
        [a * x + c * y + tx, b * x + d * y + ty]
    }

    /// This matrix first, then `next`.
    pub fn then(&self, next: &Matrix) -> Matrix {
        let [a, b, c, d, tx, ty] = self.0;
        let [na, nb, nc, nd, ntx, nty] = next.0;
        Matrix([
            a * na + b * nc,
            a * nb + b * nd,
            c * na + d * nc,
            c * nb + d * nd,
            tx * na + ty * nc + ntx,
            tx * nb + ty * nd + nty,
        ])
    }

    pub fn invert(&self) -> Option<Matrix> {
        let [a, b, c, d, tx, ty] = self.0.map(f64::from);
        let det = a * d - b * c;
        if det == 0.0 || !det.is_finite() {
            return None;
        }
        let out = [d / det, -b / det, -c / det, a / det, (c * ty - d * tx) / det, (b * tx - a * ty) / det];
        Some(Matrix(out.map(|v| v as f32)))
    }

    /// How much longer lengths get, on average.
    pub fn size(&self) -> f32 {
        let [a, b, c, d, ..] = self.0;
        (a * d - b * c).abs().sqrt()
    }

    /// The most that any length can grow.
    pub fn stretch(&self) -> f32 {
        let [a, b, c, d, ..] = self.0;
        a.hypot(b).max(c.hypot(d))
    }
}

impl From<&swf::Matrix> for Matrix {
    fn from(m: &swf::Matrix) -> Self {
        Matrix([m.a.to_f32(), m.b.to_f32(), m.c.to_f32(), m.d.to_f32(), m.tx.to_pixels() as f32, m.ty.to_pixels() as f32])
    }
}

/// A colour change: each of red, green, blue and alpha times `mul`, plus `add`, with 1 as the full value.
#[derive(Clone, Copy, Debug, PartialEq)]
pub struct Tint {
    pub mul: [f32; 4],
    pub add: [f32; 4],
}

impl Default for Tint {
    fn default() -> Self {
        Self::NONE
    }
}

impl Tint {
    pub const NONE: Tint = Tint { mul: [1.0; 4], add: [0.0; 4] };

    pub fn color(c: [u8; 4]) -> Tint {
        Tint { mul: c.map(|v| f32::from(v) / 255.0), add: [0.0; 4] }
    }

    /// This change first, then `next`.
    pub fn then(&self, next: &Tint) -> Tint {
        let mut out = *self;
        for i in 0..4 {
            out.mul[i] = self.mul[i] * next.mul[i];
            out.add[i] = self.add[i] * next.mul[i] + next.add[i];
        }
        out
    }

    pub fn hides(&self) -> bool {
        self.mul[3] <= 0.0 && self.add[3] <= 0.0
    }
}

impl From<&swf::ColorTransform> for Tint {
    fn from(c: &swf::ColorTransform) -> Self {
        Tint { mul: c.mult_rgba_normalized(), add: c.add_rgba_normalized() }
    }
}

#[derive(Clone, Copy, Debug, PartialEq)]
pub struct Rect {
    pub min: [f32; 2],
    pub max: [f32; 2],
}

impl Rect {
    pub const EMPTY: Rect = Rect { min: [f32::INFINITY; 2], max: [f32::NEG_INFINITY; 2] };

    pub fn new(x: f32, y: f32, w: f32, h: f32) -> Rect {
        Rect { min: [x, y], max: [x + w, y + h] }
    }

    pub fn is_empty(&self) -> bool {
        self.min[0] >= self.max[0] || self.min[1] >= self.max[1]
    }

    pub fn width(&self) -> f32 {
        (self.max[0] - self.min[0]).max(0.0)
    }

    pub fn height(&self) -> f32 {
        (self.max[1] - self.min[1]).max(0.0)
    }

    pub fn include(&mut self, p: [f32; 2]) {
        for ((min, max), v) in self.min.iter_mut().zip(&mut self.max).zip(p) {
            *min = min.min(v);
            *max = max.max(v);
        }
    }

    pub fn union(&self, o: &Rect) -> Rect {
        let mut out = *self;
        if o.min[0] <= o.max[0] {
            out.include(o.min);
            out.include(o.max);
        }
        out
    }

    pub fn intersect(&self, o: &Rect) -> Rect {
        Rect {
            min: [self.min[0].max(o.min[0]), self.min[1].max(o.min[1])],
            max: [self.max[0].min(o.max[0]), self.max[1].min(o.max[1])],
        }
    }

    pub fn grow(&self, x: f32, y: f32) -> Rect {
        Rect { min: [self.min[0] - x, self.min[1] - y], max: [self.max[0] + x, self.max[1] + y] }
    }

    pub fn contains(&self, [x, y]: [f32; 2]) -> bool {
        x >= self.min[0] && x < self.max[0] && y >= self.min[1] && y < self.max[1]
    }

    /// The upright box around this one after `m`.
    pub fn through(&self, m: &Matrix) -> Rect {
        let mut out = Rect::EMPTY;
        if self.min[0] <= self.max[0] {
            for p in [self.min, [self.max[0], self.min[1]], self.max, [self.min[0], self.max[1]]] {
                out.include(m.apply(p));
            }
        }
        out
    }
}

impl From<&swf::Rectangle<swf::Twips>> for Rect {
    fn from(r: &swf::Rectangle<swf::Twips>) -> Self {
        if !r.is_valid() {
            return Rect::EMPTY;
        }
        let px = |t: swf::Twips| t.to_pixels() as f32;
        Rect { min: [px(r.x_min), px(r.y_min)], max: [px(r.x_max), px(r.y_max)] }
    }
}

#[cfg(test)]
mod tests {
    use super::*;

    #[test]
    fn a_matrix_and_its_inverse_cancel_out() {
        let m = Matrix([2.0, 1.0, -1.0, 3.0, 10.0, -4.0]);
        let p = m.then(&m.invert().unwrap()).apply([5.0, 7.0]);
        assert!((p[0] - 5.0).abs() < 1e-4 && (p[1] - 7.0).abs() < 1e-4);
        assert_eq!(Matrix::scale(2.0, 2.0).then(&Matrix::shift(1.0, 0.0)).apply([1.0, 1.0]), [3.0, 2.0]);
    }

    #[test]
    fn colour_changes_apply_from_the_inside_out() {
        let half = Tint { mul: [0.5; 4], add: [0.0; 4] };
        let lighter = Tint { mul: [1.0; 4], add: [0.2; 4] };
        assert_eq!(lighter.then(&half).add, [0.1; 4]);
        assert_eq!(half.then(&lighter).add, [0.2; 4]);
    }
}
