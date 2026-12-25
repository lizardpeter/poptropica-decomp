//! Vector drawings. Flash stores loose edges with a colour on each side; here the edges of each colour are joined into closed
//! contours, which is what a renderer needs.
use crate::{Matrix, Rect, bitmap::Bitmap};
use std::{
    collections::HashMap,
    sync::{
        Arc, Mutex,
        atomic::{AtomicU64, Ordering},
    },
};
use swf::{FillStyle, LineCapStyle, LineJoinStyle, LineStyle, ShapeRecord};

/// A number that no other drawing or picture in this run has, for caches.
pub(crate) fn fresh_id() -> u64 {
    static NEXT: AtomicU64 = AtomicU64::new(1);
    NEXT.fetch_add(1, Ordering::Relaxed)
}

#[derive(Clone, Copy, Debug, PartialEq)]
pub enum Segment {
    Line([f32; 2]),
    Curve([f32; 2], [f32; 2]),
}

#[derive(Clone, Debug, PartialEq)]
pub struct Contour {
    pub start: [f32; 2],
    pub segments: Vec<Segment>,
}

impl Contour {
    pub fn is_closed(&self) -> bool {
        matches!(self.segments.last(), Some(Segment::Line(p) | Segment::Curve(_, p)) if *p == self.start)
    }
}

#[derive(Clone, Copy, Debug, PartialEq, Eq, Hash)]
pub enum Spread {
    Pad,
    Reflect,
    Repeat,
}

#[derive(Clone, Debug)]
pub enum Fill {
    Color([u8; 4]),
    /// `matrix` takes a place in the drawing to -1..1 across the gradient. `focal` is where a radial one starts, -1..1.
    Gradient {
        radial: bool,
        focal: f32,
        spread: Spread,
        stops: Vec<(u8, [u8; 4])>,
        matrix: Matrix,
    },
    /// `matrix` takes a place in the drawing to a place in the picture, in its pixels. The original's wish for blocky
    /// enlargement is left out: it was the editor's default, and only shows when a window is larger than in 2007.
    Picture {
        bitmap: Arc<Bitmap>,
        matrix: Matrix,
        repeat: bool,
    },
}

#[derive(Clone, Copy, Debug, PartialEq)]
pub enum Join {
    Round,
    Bevel,
    Miter(f32),
}

#[derive(Clone, Copy, Debug, PartialEq, Eq)]
pub enum Cap {
    Round,
    Butt,
    Square,
}

#[derive(Clone, Copy, Debug, PartialEq)]
pub struct Stroke {
    pub width: f32,
    /// False for a line that stays as wide when the drawing is enlarged.
    pub scales: bool,
    pub start: Cap,
    pub end: Cap,
    pub join: Join,
}

#[derive(Clone, Debug)]
pub struct Paint {
    pub fill: Fill,
    /// None for a filled area.
    pub stroke: Option<Stroke>,
    pub contours: Vec<Contour>,
}

#[derive(Clone, Debug)]
pub struct Drawing {
    pub id: u64,
    pub bounds: Rect,
    /// In the order they are painted.
    pub paints: Vec<Paint>,
}

type Spot = (i32, i32);
type Pictures = HashMap<u16, Arc<Bitmap>>;

#[derive(Clone, Copy)]
struct Edge {
    from: Spot,
    control: Option<Spot>,
    to: Spot,
}

fn pixels((x, y): Spot) -> [f32; 2] {
    [x as f32 / 20.0, y as f32 / 20.0]
}

/// Joins edges end to start. Closed areas always close; an outline may stay open.
fn join(edges: &[Edge]) -> Vec<Contour> {
    let mut starts: HashMap<Spot, Vec<usize>> = HashMap::new();
    for (i, e) in edges.iter().enumerate().rev() {
        starts.entry(e.from).or_default().push(i);
    }
    let mut used = vec![false; edges.len()];
    let mut out = Vec::new();
    for first in 0..edges.len() {
        if used[first] {
            continue;
        }
        let begin = edges[first].from;
        let mut contour = Contour { start: pixels(begin), segments: Vec::new() };
        let mut at = Some(first);
        while let Some(i) = at {
            used[i] = true;
            let end = pixels(edges[i].to);
            contour.segments.push(match edges[i].control {
                Some(c) => Segment::Curve(pixels(c), end),
                None => Segment::Line(end),
            });
            if edges[i].to == begin {
                break;
            }
            at = starts.get_mut(&edges[i].to).and_then(|list| {
                while let Some(next) = list.pop() {
                    if !used[next] {
                        return Some(next);
                    }
                }
                None
            });
        }
        out.push(contour);
    }
    out
}

fn fill(style: &FillStyle, pictures: &Pictures) -> Fill {
    // A gradient is 32768 twips wide, around its middle.
    let across = |m: &swf::Matrix| {
        Matrix::from(m).invert().unwrap_or(Matrix::scale(0.0, 0.0)).then(&Matrix::scale(1.0 / 819.2, 1.0 / 819.2))
    };
    let gradient = |g: &swf::Gradient, radial, focal| Fill::Gradient {
        radial,
        focal,
        spread: match g.spread {
            swf::GradientSpread::Pad => Spread::Pad,
            swf::GradientSpread::Reflect => Spread::Reflect,
            swf::GradientSpread::Repeat => Spread::Repeat,
        },
        stops: g.records.iter().map(|r| (r.ratio, [r.color.r, r.color.g, r.color.b, r.color.a])).collect(),
        matrix: across(&g.matrix),
    };
    match style {
        FillStyle::Color(c) => Fill::Color([c.r, c.g, c.b, c.a]),
        FillStyle::LinearGradient(g) => gradient(g, false, 0.0),
        FillStyle::RadialGradient(g) => gradient(g, true, 0.0),
        FillStyle::FocalGradient { gradient: g, focal_point } => gradient(g, true, focal_point.to_f32()),
        FillStyle::Bitmap { id, matrix, is_repeating, .. } => match pictures.get(id) {
            Some(bitmap) => {
                // Flash measures pictures in twips.
                let [a, b, c, d, tx, ty] = Matrix::from(matrix).0;
                let place = Matrix([a / 20.0, b / 20.0, c / 20.0, d / 20.0, tx, ty]);
                Fill::Picture {
                    bitmap: bitmap.clone(),
                    matrix: place.invert().unwrap_or(Matrix::scale(0.0, 0.0)),
                    repeat: *is_repeating,
                }
            }
            // The editor writes picture 65535 for one that was deleted.
            None => Fill::Color([0; 4]),
        },
    }
}

fn stroke(style: &LineStyle) -> Stroke {
    let cap = |c| match c {
        LineCapStyle::Round => Cap::Round,
        LineCapStyle::None => Cap::Butt,
        LineCapStyle::Square => Cap::Square,
    };
    Stroke {
        width: style.width().to_pixels() as f32,
        scales: style.allow_scale_x() || style.allow_scale_y(),
        start: cap(style.start_cap()),
        end: cap(style.end_cap()),
        join: match style.join_style() {
            LineJoinStyle::Round => Join::Round,
            LineJoinStyle::Bevel => Join::Bevel,
            LineJoinStyle::Miter(limit) => Join::Miter(limit.to_f32()),
        },
    }
}

/// The styles and loose edges read so far.
struct Layer {
    fills: Vec<FillStyle>,
    lines: Vec<LineStyle>,
    areas: Vec<Vec<Edge>>,
    strokes: Vec<Vec<Edge>>,
}

impl Layer {
    fn new(fills: &[FillStyle], lines: &[LineStyle]) -> Layer {
        Layer {
            fills: fills.to_vec(),
            lines: lines.to_vec(),
            areas: vec![Vec::new(); fills.len()],
            strokes: vec![Vec::new(); lines.len()],
        }
    }

    fn finish(&self, pictures: &Pictures, out: &mut Vec<Paint>) {
        for (style, edges) in self.fills.iter().zip(&self.areas).filter(|(_, e)| !e.is_empty()) {
            out.push(Paint { fill: fill(style, pictures), stroke: None, contours: join(edges) });
        }
        for (style, edges) in self.lines.iter().zip(&self.strokes).filter(|(_, e)| !e.is_empty()) {
            out.push(Paint { fill: fill(style.fill_style(), pictures), stroke: Some(stroke(style)), contours: join(edges) });
        }
    }
}

impl Drawing {
    pub fn read(fills: &[FillStyle], lines: &[LineStyle], records: &[ShapeRecord], pictures: &Pictures) -> Drawing {
        let mut paints = Vec::new();
        let mut layer = Layer::new(fills, lines);
        // Each style number counts from 1; 0 is none. Numbers past the end of the list also draw nothing.
        let (mut left, mut right, mut line) = (0usize, 0usize, 0usize);
        let mut pen: Spot = (0, 0);
        for record in records {
            let edge = match record {
                ShapeRecord::StyleChange(change) => {
                    if let Some(styles) = &change.new_styles {
                        layer.finish(pictures, &mut paints);
                        layer = Layer::new(&styles.fill_styles, &styles.line_styles);
                        (left, right, line) = (0, 0, 0);
                    }
                    if let Some(to) = &change.move_to {
                        pen = (to.x.get(), to.y.get());
                    }
                    left = change.fill_style_0.map_or(left, |v| v as usize);
                    right = change.fill_style_1.map_or(right, |v| v as usize);
                    line = change.line_style.map_or(line, |v| v as usize);
                    continue;
                }
                ShapeRecord::StraightEdge { delta } => {
                    Edge { from: pen, control: None, to: (pen.0 + delta.dx.get(), pen.1 + delta.dy.get()) }
                }
                ShapeRecord::CurvedEdge { control_delta: c, anchor_delta: a } => {
                    let control = (pen.0 + c.dx.get(), pen.1 + c.dy.get());
                    Edge { from: pen, control: Some(control), to: (control.0 + a.dx.get(), control.1 + a.dy.get()) }
                }
            };
            pen = edge.to;
            if left != right {
                if let Some(area) = right.checked_sub(1).and_then(|i| layer.areas.get_mut(i)) {
                    area.push(edge);
                }
                if let Some(area) = left.checked_sub(1).and_then(|i| layer.areas.get_mut(i)) {
                    area.push(Edge { from: edge.to, to: edge.from, ..edge });
                }
            }
            if let Some(stroke) = line.checked_sub(1).and_then(|i| layer.strokes.get_mut(i)) {
                stroke.push(edge);
            }
        }
        layer.finish(pictures, &mut paints);
        Drawing::new(paints)
    }

    pub fn new(paints: Vec<Paint>) -> Drawing {
        let mut bounds = Rect::EMPTY;
        for paint in &paints {
            let mut b = Rect::EMPTY;
            for contour in &paint.contours {
                let mut at = contour.start;
                b.include(at);
                for segment in &contour.segments {
                    let end = match *segment {
                        Segment::Line(p) => p,
                        Segment::Curve(c, p) => {
                            // the furthest point of the curve each way
                            let mut far = p;
                            for i in 0..2 {
                                let bend = at[i] - 2.0 * c[i] + p[i];
                                let t = if bend == 0.0 { 0.0 } else { ((at[i] - c[i]) / bend).clamp(0.0, 1.0) };
                                far[i] = (1.0 - t) * (1.0 - t) * at[i] + 2.0 * (1.0 - t) * t * c[i] + t * t * p[i];
                            }
                            b.include(far);
                            p
                        }
                    };
                    b.include(end);
                    at = end;
                }
            }
            let half = paint.stroke.map_or(0.0, |s| s.width / 2.0);
            bounds = bounds.union(&b.grow(half, half));
        }
        Drawing { id: fresh_id(), bounds, paints }
    }

    /// Whether a point is inside a filled area.
    pub fn hit(&self, [x, y]: [f32; 2]) -> bool {
        if !self.bounds.contains([x, y]) {
            return false;
        }
        self.paints.iter().filter(|p| p.stroke.is_none()).any(|paint| {
            let mut inside = false;
            let mut cross = |a: [f32; 2], b: [f32; 2]| {
                if (a[1] > y) != (b[1] > y) && x < (b[0] - a[0]) * (y - a[1]) / (b[1] - a[1]) + a[0] {
                    inside = !inside;
                }
            };
            for contour in &paint.contours {
                let mut at = contour.start;
                for segment in &contour.segments {
                    match *segment {
                        Segment::Line(p) => {
                            cross(at, p);
                            at = p;
                        }
                        Segment::Curve(c, p) => {
                            let from = at;
                            for i in 1..=8 {
                                let (t, u) = (i as f32 / 8.0, 1.0 - i as f32 / 8.0);
                                let next = if i == 8 {
                                    p
                                } else {
                                    [0, 1].map(|k| u * u * from[k] + 2.0 * u * t * c[k] + t * t * p[k])
                                };
                                cross(at, next);
                                at = next;
                            }
                        }
                    }
                }
                cross(at, contour.start);
            }
            inside
        })
    }
}

/// A drawing that changes into another one.
pub struct Morph {
    shape: swf::DefineMorphShape,
    pictures: Pictures,
    made: Mutex<HashMap<u16, Arc<Drawing>>>,
}

impl Morph {
    pub(crate) fn new(shape: swf::DefineMorphShape, pictures: &Pictures) -> Morph {
        let used = shape.start.fill_styles.iter().filter_map(|f| match f {
            FillStyle::Bitmap { id, .. } => pictures.get(id).map(|p| (*id, p.clone())),
            _ => None,
        });
        Morph { pictures: used.collect(), shape, made: Mutex::default() }
    }

    /// The drawing at `ratio` of 65535 on the way.
    pub fn at(&self, ratio: u16) -> Arc<Drawing> {
        let mut made = self.made.lock().unwrap();
        made.entry(ratio).or_insert_with(|| Arc::new(self.make(f64::from(ratio) / 65535.0))).clone()
    }

    fn make(&self, t: f64) -> Drawing {
        let (a, b) = (&self.shape.start, &self.shape.end);
        let fills: Vec<_> = a.fill_styles.iter().zip(&b.fill_styles).map(|(a, b)| mix_fill(a, b, t)).collect();
        let lines: Vec<_> = a.line_styles.iter().zip(&b.line_styles).map(|(a, b)| mix_line(a, b, t)).collect();
        Drawing::read(&fills, &lines, &mix_records(&a.shape, &b.shape, t), &self.pictures)
    }
}

fn mix(a: f64, b: f64, t: f64) -> f64 {
    a + (b - a) * t
}

fn mix_twips(a: swf::Twips, b: swf::Twips, t: f64) -> swf::Twips {
    swf::Twips::new(mix(f64::from(a.get()), f64::from(b.get()), t).round() as i32)
}

fn mix_color(a: &swf::Color, b: &swf::Color, t: f64) -> swf::Color {
    let m = |a: u8, b: u8| mix(f64::from(a), f64::from(b), t).round() as u8;
    swf::Color { r: m(a.r, b.r), g: m(a.g, b.g), b: m(a.b, b.b), a: m(a.a, b.a) }
}

fn mix_matrix(a: &swf::Matrix, b: &swf::Matrix, t: f64) -> swf::Matrix {
    let m = |a: swf::Fixed16, b: swf::Fixed16| swf::Fixed16::from_f64(mix(a.to_f64(), b.to_f64(), t));
    swf::Matrix {
        a: m(a.a, b.a),
        b: m(a.b, b.b),
        c: m(a.c, b.c),
        d: m(a.d, b.d),
        tx: mix_twips(a.tx, b.tx, t),
        ty: mix_twips(a.ty, b.ty, t),
    }
}

fn mix_fill(a: &FillStyle, b: &FillStyle, t: f64) -> FillStyle {
    let gradient = |a: &swf::Gradient, b: &swf::Gradient| swf::Gradient {
        matrix: mix_matrix(&a.matrix, &b.matrix, t),
        records: (a.records.iter().zip(&b.records))
            .map(|(a, b)| swf::GradientRecord {
                ratio: mix(f64::from(a.ratio), f64::from(b.ratio), t).round() as u8,
                color: mix_color(&a.color, &b.color, t),
            })
            .collect(),
        ..a.clone()
    };
    match (a, b) {
        (FillStyle::Color(a), FillStyle::Color(b)) => FillStyle::Color(mix_color(a, b, t)),
        (FillStyle::LinearGradient(a), FillStyle::LinearGradient(b)) => FillStyle::LinearGradient(gradient(a, b)),
        (FillStyle::RadialGradient(a), FillStyle::RadialGradient(b)) => FillStyle::RadialGradient(gradient(a, b)),
        (FillStyle::Bitmap { id, matrix, is_smoothed, is_repeating }, FillStyle::Bitmap { matrix: end, .. }) => {
            FillStyle::Bitmap {
                id: *id,
                matrix: mix_matrix(matrix, end, t),
                is_smoothed: *is_smoothed,
                is_repeating: *is_repeating,
            }
        }
        _ => a.clone(),
    }
}

fn mix_line(a: &LineStyle, b: &LineStyle, t: f64) -> LineStyle {
    a.clone().with_width(mix_twips(a.width(), b.width(), t)).with_fill_style(mix_fill(a.fill_style(), b.fill_style(), t))
}

/// The two halves list the same edges, but each moves its pen where it needs to, and only the first one names styles.
fn mix_records(a: &[ShapeRecord], b: &[ShapeRecord], t: f64) -> Vec<ShapeRecord> {
    let mut out = Vec::with_capacity(a.len());
    let (mut pen_a, mut pen_b) =
        (swf::Point::new(swf::Twips::ZERO, swf::Twips::ZERO), swf::Point::new(swf::Twips::ZERO, swf::Twips::ZERO));
    let mut pen = (0, 0);
    let (mut a, mut b) = (a.iter().peekable(), b.iter().peekable());
    let spot = |a: &swf::Point<swf::Twips>, b: &swf::Point<swf::Twips>| {
        swf::Point::new(mix_twips(a.x, b.x, t), mix_twips(a.y, b.y, t))
    };
    loop {
        let mut change = None;
        if let Some(ShapeRecord::StyleChange(c)) = a.peek() {
            pen_a = c.move_to.unwrap_or(pen_a);
            change = Some((**c).clone());
            a.next();
        }
        if let Some(ShapeRecord::StyleChange(c)) = b.peek()
            && (change.as_ref().is_none_or(|c| c.move_to.is_some()) || c.move_to.is_none())
        {
            pen_b = c.move_to.unwrap_or(pen_b);
            b.next();
            change.get_or_insert(swf::StyleChangeData {
                move_to: None,
                fill_style_0: None,
                fill_style_1: None,
                line_style: None,
                new_styles: None,
            });
        }
        if let Some(mut change) = change {
            let to = spot(&pen_a, &pen_b);
            pen = (to.x.get(), to.y.get());
            change.move_to = Some(to);
            out.push(ShapeRecord::StyleChange(Box::new(change)));
            continue;
        }
        let (Some(from), Some(to)) = (a.next(), b.next()) else { break };
        // both as curves, in places instead of steps
        let step = |r: &ShapeRecord, pen: &mut swf::Point<swf::Twips>| {
            let (control, end) = match r {
                ShapeRecord::CurvedEdge { control_delta: c, anchor_delta: e } => {
                    let control = swf::Point::new(pen.x + c.dx, pen.y + c.dy);
                    (control, swf::Point::new(control.x + e.dx, control.y + e.dy))
                }
                ShapeRecord::StraightEdge { delta } => {
                    let half = |v: swf::Twips| swf::Twips::new(v.get() / 2);
                    (
                        swf::Point::new(pen.x + half(delta.dx), pen.y + half(delta.dy)),
                        swf::Point::new(pen.x + delta.dx, pen.y + delta.dy),
                    )
                }
                ShapeRecord::StyleChange(_) => (*pen, *pen),
            };
            *pen = end;
            (control, end)
        };
        let straight = matches!((from, to), (ShapeRecord::StraightEdge { .. }, ShapeRecord::StraightEdge { .. }));
        let (ca, ea) = step(from, &mut pen_a);
        let (cb, eb) = step(to, &mut pen_b);
        let (control, end) = (spot(&ca, &cb), spot(&ea, &eb));
        let delta = |x: i32, y: i32| swf::PointDelta::new(swf::Twips::new(x), swf::Twips::new(y));
        out.push(if straight {
            ShapeRecord::StraightEdge { delta: delta(end.x.get() - pen.0, end.y.get() - pen.1) }
        } else {
            ShapeRecord::CurvedEdge {
                control_delta: delta(control.x.get() - pen.0, control.y.get() - pen.1),
                anchor_delta: delta(end.x.get() - control.x.get(), end.y.get() - control.y.get()),
            }
        });
        pen = (end.x.get(), end.y.get());
    }
    out
}

#[cfg(test)]
mod tests {
    use super::*;

    fn edge(from: Spot, to: Spot) -> Edge {
        Edge { from, control: None, to }
    }

    #[test]
    fn loose_edges_make_one_closed_contour() {
        let got = join(&[edge((0, 0), (20, 0)), edge((20, 20), (0, 0)), edge((20, 0), (20, 20))]);
        assert_eq!(got.len(), 1);
        assert!(got[0].is_closed());
        assert_eq!(got[0].segments, [Segment::Line([1.0, 0.0]), Segment::Line([1.0, 1.0]), Segment::Line([0.0, 0.0])]);
    }

    fn square(size: i32) -> Vec<ShapeRecord> {
        let side = |x, y| ShapeRecord::StraightEdge { delta: swf::PointDelta::new(swf::Twips::new(x), swf::Twips::new(y)) };
        let start = swf::StyleChangeData {
            move_to: Some(swf::Point::new(swf::Twips::ZERO, swf::Twips::ZERO)),
            fill_style_0: None,
            fill_style_1: Some(1),
            line_style: None,
            new_styles: None,
        };
        vec![ShapeRecord::StyleChange(Box::new(start)), side(size, 0), side(0, size), side(-size, 0), side(0, -size)]
    }

    #[test]
    fn a_point_is_inside_the_area_and_not_beside_it() {
        let d = Drawing::read(&[FillStyle::Color(swf::Color::BLACK)], &[], &square(200), &HashMap::new());
        assert_eq!(d.bounds, Rect::new(0.0, 0.0, 10.0, 10.0));
        assert!(d.hit([5.0, 5.0]));
        assert!(!d.hit([11.0, 5.0]));
    }

    #[test]
    fn half_way_between_two_squares_is_the_square_between() {
        let half = mix_records(&square(200), &square(400), 0.5);
        let d = Drawing::read(&[FillStyle::Color(swf::Color::BLACK)], &[], &half, &HashMap::new());
        assert_eq!(d.bounds, Rect::new(0.0, 0.0, 15.0, 15.0));
    }
}
