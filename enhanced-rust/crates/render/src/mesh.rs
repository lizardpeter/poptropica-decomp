//! Drawings as triangles.
use crate::PictureKey;
use lyon_tessellation::{
    BuffersBuilder, FillOptions, FillTessellator, FillVertex, LineCap, LineJoin, StrokeOptions, StrokeTessellator,
    StrokeVertex, VertexBuffers, math::point, path::Path,
};
use poptropica_movie::{Cap, Contour, Drawing, Fill, Join, Matrix, Segment, Spread, Stroke};

#[repr(C)]
#[derive(Clone, Copy, Debug, bytemuck::Pod, bytemuck::Zeroable)]
pub struct Vertex {
    pub pos: [f32; 2],
    pub uv: [f32; 2],
    pub color: [u8; 4],
    pub info: [f32; 4],
}

pub const PLAIN: f32 = 0.0;
pub const PICTURE: f32 = 3.0;

/// Triangles that share a texture.
pub struct Part {
    pub indices: std::ops::Range<u32>,
    pub picture: PictureKey,
}

#[derive(Default)]
pub struct Triangles {
    pub vertices: Vec<Vertex>,
    pub indices: Vec<u32>,
    pub parts: Vec<Part>,
    /// Rows of 256 colours, one for each gradient.
    pub ramps: Vec<u8>,
}

fn path(contours: &[Contour], close: bool) -> Path {
    let mut path = Path::builder();
    let p = |[x, y]: [f32; 2]| point(x, y);
    for c in contours {
        path.begin(p(c.start));
        for s in &c.segments {
            match *s {
                Segment::Line(to) => path.line_to(p(to)),
                Segment::Curve(control, to) => path.quadratic_bezier_to(p(control), p(to)),
            };
        }
        path.end(close || c.is_closed());
    }
    path.build()
}

fn options(stroke: &Stroke, scale: f32, tolerance: f32) -> StrokeOptions {
    let cap = |c| match c {
        Cap::Round => LineCap::Round,
        Cap::Butt => LineCap::Butt,
        Cap::Square => LineCap::Square,
    };
    // no line is thinner than a pixel of the screen
    let width = if stroke.scales { stroke.width.max(1.0 / scale) } else { stroke.width.max(1.0) / scale };
    let base = StrokeOptions::tolerance(tolerance)
        .with_line_width(width)
        .with_start_cap(cap(stroke.start))
        .with_end_cap(cap(stroke.end));
    match stroke.join {
        Join::Round => base.with_line_join(LineJoin::Round),
        Join::Bevel => base.with_line_join(LineJoin::Bevel),
        Join::Miter(limit) => base.with_line_join(LineJoin::Miter).with_miter_limit(limit.max(1.0)),
    }
}

/// 256 colours from one end of a gradient to the other, multiplied by their alpha.
fn ramp(stops: &[(u8, [u8; 4])], out: &mut Vec<u8>) {
    for i in 0..=255u8 {
        let after = stops.iter().position(|(at, _)| *at >= i);
        let color = match after {
            None => stops.last().map_or([0.0; 4], |s| s.1.map(f32::from)),
            Some(0) => stops[0].1.map(f32::from),
            Some(n) => {
                let ((a, from), (b, to)) = (stops[n - 1], stops[n]);
                let t = f32::from(i - a) / f32::from(b - a);
                std::array::from_fn(|k| f32::from(from[k]) + (f32::from(to[k]) - f32::from(from[k])) * t)
            }
        };
        out.extend([0, 1, 2].map(|k| (color[k] * color[3] / 255.0).round() as u8));
        out.push(color[3].round() as u8);
    }
}

/// Makes the triangles for a drawing that is shown about `scale` times its size.
pub fn triangles(drawing: &Drawing, scale: f32) -> Triangles {
    let mut out = Triangles::default();
    let tolerance = 0.1 / scale;
    let gradients = drawing.paints.iter().filter(|p| matches!(p.fill, Fill::Gradient { .. })).count() as f32;
    let mut row = 0.0;
    for paint in &drawing.paints {
        let (kind, color, matrix, info, picture) = match &paint.fill {
            Fill::Color(c) => (PLAIN, *c, Matrix::IDENTITY, [0.0; 3], None),
            Fill::Gradient { radial, focal, spread, stops, matrix } => {
                ramp(stops, &mut out.ramps);
                row += 1.0;
                let spread = match spread {
                    Spread::Pad => 0.0,
                    Spread::Reflect => 1.0,
                    Spread::Repeat => 2.0,
                };
                let info = [(row - 0.5) / gradients, focal.clamp(-0.98, 0.98), spread];
                (if *radial { 2.0 } else { 1.0 }, [255; 4], *matrix, info, Some(PictureKey::Ramps))
            }
            Fill::Picture { bitmap, matrix, repeat } => {
                let p = bitmap.pixels();
                let matrix = matrix.then(&Matrix::scale(1.0 / p.width as f32, 1.0 / p.height as f32));
                let key = PictureKey::Bitmap { bitmap: bitmap.clone(), repeat: *repeat };
                (PICTURE, [255; 4], matrix, [0.0; 3], Some(key))
            }
        };
        let vertex = |p: lyon_tessellation::math::Point| Vertex {
            pos: [p.x, p.y],
            uv: matrix.apply([p.x, p.y]),
            color,
            info: [kind, info[0], info[1], info[2]],
        };
        let mut buffers: VertexBuffers<Vertex, u32> = VertexBuffers::new();
        // Neither fails on finite numbers; a drawing that is broken anyway just lacks this area.
        let _ = match &paint.stroke {
            None => FillTessellator::new().tessellate_path(
                &path(&paint.contours, true),
                &FillOptions::even_odd().with_tolerance(tolerance),
                &mut BuffersBuilder::new(&mut buffers, |v: FillVertex| vertex(v.position())),
            ),
            Some(s) => StrokeTessellator::new().tessellate_path(
                &path(&paint.contours, false),
                &options(s, scale, tolerance),
                &mut BuffersBuilder::new(&mut buffers, |v: StrokeVertex| vertex(v.position())),
            ),
        };
        let (base, start) = (out.vertices.len() as u32, out.indices.len() as u32);
        out.vertices.append(&mut buffers.vertices);
        out.indices.extend(buffers.indices.iter().map(|i| i + base));
        let end = out.indices.len() as u32;
        if start == end {
            continue;
        }
        // plain colours go along with whatever texture is there
        match (out.parts.last_mut(), picture) {
            (Some(last), None) => last.indices.end = end,
            (Some(last), Some(key)) if last.picture == key => last.indices.end = end,
            (Some(last), Some(key)) if last.picture == PictureKey::None => (last.indices.end, last.picture) = (end, key),
            (_, key) => out.parts.push(Part { indices: start..end, picture: key.unwrap_or(PictureKey::None) }),
        }
    }
    out
}

#[cfg(test)]
mod tests {
    use super::*;
    use poptropica_movie::Paint;

    #[test]
    fn a_square_becomes_two_triangles_and_its_line_more() {
        let side = [[10.0, 0.0], [10.0, 10.0], [0.0, 10.0], [0.0, 0.0]].map(Segment::Line).to_vec();
        let square = Contour { start: [0.0, 0.0], segments: side };
        let stroke = Stroke { width: 0.0, scales: true, start: Cap::Round, end: Cap::Round, join: Join::Miter(3.0) };
        let paint = |stroke| Paint { fill: Fill::Color([1, 2, 3, 255]), stroke, contours: vec![square.clone()] };
        let got = triangles(&Drawing::new(vec![paint(None), paint(Some(stroke))]), 2.0);
        assert_eq!(got.parts.len(), 1);
        assert!(got.indices.len() > 6);
        // a line without width is one pixel wide, which is half a unit here
        let left = got.vertices.iter().map(|v| v.pos[0]).fold(0.0, f32::min);
        assert_eq!(left, -0.25);
    }

    #[test]
    fn a_gradient_goes_from_its_first_stop_to_its_last() {
        let mut out = Vec::new();
        ramp(&[(0, [0, 0, 0, 255]), (255, [255, 255, 255, 0])], &mut out);
        assert_eq!((out.len(), &out[..4], &out[1020..]), (1024, &[0, 0, 0, 255][..], &[0, 0, 0, 0][..]));
    }
}
