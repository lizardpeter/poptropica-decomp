//! Fonts to stand in for those that the original expects Windows to have.
use poptropica_movie::{Contour, Drawing, Fallback, Fill, Font, Glyph, Paint, Segment, Style};
use std::sync::{Arc, OnceLock};
use ttf_parser::{Face, OutlineBuilder};

#[derive(Default)]
struct Outline(Vec<Contour>);

impl Outline {
    fn add(&mut self, segment: Segment) {
        if let Some(c) = self.0.last_mut() {
            c.segments.push(segment);
        }
    }
}

// In a font up is positive, in a movie down is.
impl OutlineBuilder for Outline {
    fn move_to(&mut self, x: f32, y: f32) {
        self.0.push(Contour { start: [x, -y], segments: Vec::new() });
    }

    fn line_to(&mut self, x: f32, y: f32) {
        self.add(Segment::Line([x, -y]));
    }

    fn quad_to(&mut self, cx: f32, cy: f32, x: f32, y: f32) {
        self.add(Segment::Curve([cx, -cy], [x, -y]));
    }

    fn curve_to(&mut self, ax: f32, ay: f32, bx: f32, by: f32, x: f32, y: f32) {
        // TrueType has none of these; one bend is close enough.
        self.add(Segment::Curve([(ax + bx) / 2.0, -(ay + by) / 2.0], [x, -y]));
    }

    fn close(&mut self) {}
}

/// Reads the letters of western European languages.
fn read(name: &str, file: &[u8]) -> Option<Font> {
    let face = Face::parse(file, 0).ok()?;
    let em = f32::from(face.units_per_em());
    let codes = (0x20..0x180u16).chain(0x2010..0x2040).chain([0x20AC, 0x2122]);
    let glyphs = codes.filter_map(|code| {
        let id = face.glyph_index(char::from_u32(code.into())?)?;
        let mut outline = Outline::default();
        let _ = face.outline_glyph(id, &mut outline);
        let paint = Paint { fill: Fill::Color([255; 4]), stroke: None, contours: outline.0 };
        let paints = if paint.contours.is_empty() { Vec::new() } else { vec![paint] };
        let advance = f32::from(face.glyph_hor_advance(id)?) / em;
        Some(Glyph { code, advance, drawing: Arc::new(Drawing::new(paints)) })
    });
    let mut font = Font::new(name.to_string(), 1.0 / em, glyphs.collect());
    font.ascent = f32::from(face.ascender()) / em;
    font.descent = -f32::from(face.descender()) / em;
    Some(font)
}

fn shipped(serif: bool, bold: bool) -> Option<Arc<Font>> {
    static FONTS: [OnceLock<Option<Arc<Font>>>; 3] = [const { OnceLock::new() }; 3];
    let (i, name, file): (_, _, &[u8]) = match (serif, bold) {
        (true, _) => (0, "Liberation Serif", include_bytes!("../assets/LiberationSerif-Regular.ttf")),
        (false, false) => (1, "Liberation Sans", include_bytes!("../assets/LiberationSans-Regular.ttf")),
        (false, true) => (2, "Liberation Sans Bold", include_bytes!("../assets/LiberationSans-Bold.ttf")),
    };
    FONTS[i].get_or_init(|| read(name, file).map(Arc::new)).clone()
}

pub fn fallback() -> Fallback {
    Arc::new(|style: &Style| {
        let face = style.face.to_lowercase();
        let serif = ["times", "_serif", "garamond", "bookman", "janson", "georgia"].iter().any(|n| face.contains(n));
        let bold = style.bold || face.contains("black") || face.contains("impact");
        shipped(serif, bold)
    })
}

#[cfg(test)]
mod tests {
    use super::*;

    #[test]
    fn the_shipped_fonts_have_letters_the_right_way_up() {
        for (serif, bold) in [(true, false), (false, false), (false, true)] {
            let font = shipped(serif, bold).unwrap();
            let l = font.glyph(u16::from(b'L')).unwrap();
            assert!(l.drawing.bounds.min[1] < 0.0 && l.drawing.bounds.max[1].abs() < 1.0);
            // the foot of an L is at its bottom right
            let [w, _] = l.drawing.bounds.max;
            assert!(l.drawing.hit([w * 0.9, -l.drawing.bounds.height() * 0.05]));
        }
    }
}
