//! Letters: fonts inside a movie, text laid out by the editor, and text fields, which are laid out here.
use crate::{Drawing, Matrix, Node, Rect, Tint};
use std::{collections::HashMap, sync::Arc};

pub struct Glyph {
    pub code: u16,
    /// To the next letter, for a font 1 pixel high.
    pub advance: f32,
    pub drawing: Arc<Drawing>,
}

pub struct Font {
    pub name: String,
    pub bold: bool,
    pub italic: bool,
    /// From the height of a letter in pixels to the scale of its drawing.
    pub unit: f32,
    /// Both for a font 1 pixel high.
    pub ascent: f32,
    pub descent: f32,
    pub leading: f32,
    pub glyphs: Vec<Glyph>,
    codes: HashMap<u16, usize>,
    kerning: HashMap<(u16, u16), f32>,
}

impl Font {
    pub(crate) fn read(f: &swf::Font, name: String) -> Font {
        // Newer fonts are stored 20 times as fine.
        let em = if f.version >= 3 { 20480.0 } else { 1024.0 };
        let none = HashMap::new();
        let glyphs: Vec<_> = (f.glyphs.iter())
            .map(|g| Glyph {
                code: g.code,
                advance: f32::from(g.advance) / em,
                drawing: Arc::new(Drawing::read(&[swf::FillStyle::Color(swf::Color::WHITE)], &[], &g.shape_records, &none)),
            })
            .collect();
        let layout = f.layout.as_ref();
        Font {
            bold: f.flags.contains(swf::FontFlag::IS_BOLD),
            italic: f.flags.contains(swf::FontFlag::IS_ITALIC),
            ascent: layout.map_or(0.9, |l| f32::from(l.ascent) / em),
            descent: layout.map_or(0.2, |l| f32::from(l.descent) / em),
            leading: layout.map_or(0.0, |l| f32::from(l.leading) / em),
            kerning: (layout.iter().flat_map(|l| &l.kerning))
                .map(|k| ((k.left_code, k.right_code), k.adjustment.get() as f32 / em))
                .collect(),
            ..Font::new(name, 20.0 / em, glyphs)
        }
    }

    pub fn new(name: String, unit: f32, glyphs: Vec<Glyph>) -> Font {
        let codes = glyphs.iter().enumerate().rev().map(|(i, g)| (g.code, i)).collect();
        let (bold, italic) = (false, false);
        Font { name, bold, italic, unit, ascent: 0.9, descent: 0.2, leading: 0.0, glyphs, codes, kerning: HashMap::new() }
    }

    pub fn glyph(&self, code: u16) -> Option<&Glyph> {
        self.codes.get(&code).map(|i| &self.glyphs[*i])
    }

    fn kern(&self, left: u16, right: u16) -> f32 {
        self.kerning.get(&(left, right)).copied().unwrap_or(0.0)
    }
}

/// A letter in its place. Its drawing is white; `color` colours it.
#[derive(Clone)]
pub struct Letter {
    pub drawing: Arc<Drawing>,
    pub matrix: Matrix,
    pub color: [u8; 4],
}

impl Letter {
    pub fn node(&self, matrix: &Matrix, tint: &Tint) -> Node {
        Node::Draw { drawing: self.drawing.clone(), matrix: self.matrix.then(matrix), tint: Tint::color(self.color).then(tint) }
    }
}

/// Text whose letters the editor has put in their places.
pub struct Label {
    pub bounds: Rect,
    pub letters: Vec<Letter>,
}

impl Label {
    pub(crate) fn read(t: &swf::Text, fonts: impl Fn(u16) -> Option<Arc<Font>>) -> Label {
        let whole = Matrix::from(&t.matrix);
        let (mut font, mut color, mut height) = (None, [0, 0, 0, 255], 12.0);
        let (mut x, mut y) = (0.0, 0.0);
        let mut letters = Vec::new();
        for r in &t.records {
            if let Some(id) = r.font_id {
                font = fonts(id);
            }
            if let Some(c) = &r.color {
                color = [c.r, c.g, c.b, c.a];
            }
            height = r.height.map_or(height, |v| v.to_pixels() as f32);
            x = r.x_offset.map_or(x, |v| v.to_pixels() as f32);
            y = r.y_offset.map_or(y, |v| v.to_pixels() as f32);
            for g in &r.glyphs {
                if let Some(font) = &font
                    && let Some(glyph) = font.glyphs.get(g.index as usize)
                {
                    let size = height * font.unit;
                    let matrix = Matrix([size, 0.0, 0.0, size, x, y]).then(&whole);
                    letters.push(Letter { drawing: glyph.drawing.clone(), matrix, color });
                }
                x += g.advance as f32 / 20.0;
            }
        }
        Label { bounds: Rect::from(&t.bounds).through(&whole), letters }
    }
}

#[derive(Clone, Copy, Debug, PartialEq, Eq)]
pub enum Align {
    Left,
    Right,
    Center,
    Justify,
}

/// How a piece of text looks.
#[derive(Clone, Debug, PartialEq)]
pub struct Style {
    /// Empty for the field's own font.
    pub face: String,
    pub bold: bool,
    pub italic: bool,
    pub underline: bool,
    pub size: f32,
    pub color: [u8; 4],
    pub align: Align,
    pub left_margin: f32,
    pub right_margin: f32,
    pub indent: f32,
    pub leading: f32,
}

/// A text field as the editor made it.
pub struct Field {
    pub bounds: Rect,
    pub font: Option<Arc<Font>>,
    pub style: Style,
    pub text: String,
    pub variable: String,
    pub html: bool,
    pub multiline: bool,
    pub wraps: bool,
    pub password: bool,
    pub editable: bool,
    pub selectable: bool,
    pub border: bool,
    pub auto_size: bool,
    pub max_length: Option<u16>,
}

impl Field {
    pub(crate) fn read(t: &swf::EditText, font: Option<Arc<Font>>, encoding: &'static swf::Encoding) -> Field {
        let layout = t.layout().cloned().unwrap_or_default();
        let px = |t: swf::Twips| t.to_pixels() as f32;
        Field {
            bounds: Rect::from(t.bounds()),
            style: Style {
                face: String::new(),
                bold: font.as_ref().is_some_and(|f| f.bold),
                italic: font.as_ref().is_some_and(|f| f.italic),
                underline: false,
                size: t.height().map_or(12.0, px),
                color: t.color().map_or([0, 0, 0, 255], |c| [c.r, c.g, c.b, c.a]),
                align: match layout.align {
                    swf::TextAlign::Left => Align::Left,
                    swf::TextAlign::Right => Align::Right,
                    swf::TextAlign::Center => Align::Center,
                    swf::TextAlign::Justify => Align::Justify,
                },
                left_margin: px(layout.left_margin),
                right_margin: px(layout.right_margin),
                indent: px(layout.indent),
                leading: px(layout.leading),
            },
            font,
            text: t.initial_text().map(|s| s.to_string_lossy(encoding)).unwrap_or_default(),
            variable: t.variable_name().to_string_lossy(encoding),
            html: t.is_html(),
            multiline: t.is_multiline(),
            wraps: t.is_word_wrap(),
            password: t.is_password(),
            editable: !t.is_read_only(),
            selectable: t.is_selectable(),
            border: t.has_border(),
            auto_size: t.is_auto_size(),
            max_length: t.max_length(),
        }
    }

    /// The text in styled pieces. A piece ends with a line feed where a paragraph does.
    pub fn pieces(&self, text: &str) -> Vec<(Style, String)> {
        if self.html {
            pieces(text, &self.style)
        } else {
            vec![(self.style.clone(), text.replace("\r\n", "\n").replace('\r', "\n"))]
        }
    }

    /// Puts the letters of `text` in their places. `fonts` finds the font for a style that names one, or one to stand in for a
    /// font whose letters are not in the movie.
    pub fn lay_out(&self, text: &str, fonts: &dyn Fn(&Style) -> Option<Arc<Font>>) -> Vec<Letter> {
        // Flash keeps 2 pixels free on every side.
        const GUTTER: f32 = 2.0;
        struct Item {
            code: u16,
            style: usize,
            font: Arc<Font>,
            advance: f32,
        }
        let pieces = self.pieces(text);
        let mut items = Vec::new();
        for (i, (style, text)) in pieces.iter().enumerate() {
            let own =
                || self.font.clone().filter(|f| style.face.is_empty() && f.bold == style.bold && f.italic == style.italic);
            let Some(font) = own().filter(|f| !f.glyphs.is_empty()).or_else(|| fonts(style)) else { continue };
            for code in text.encode_utf16() {
                let code = if self.password && code != 10 { u16::from(b'*') } else { code };
                let advance = font.glyph(code).map_or(0.0, |g| g.advance) * style.size;
                items.push(Item { code, style: i, font: font.clone(), advance });
            }
        }

        let mut out = Vec::new();
        let mut y = self.bounds.min[1] + GUTTER;
        let mut start = 0;
        let mut first = true;
        while start < items.len() {
            let style = &pieces[items[start].style].0;
            let indent = style.left_margin + if first { style.indent } else { 0.0 };
            let room = self.bounds.width() - 2.0 * GUTTER - indent - style.right_margin;
            // how much fits: up to the paragraph's end, or back to the last space
            let (mut end, mut width, mut space) = (start, 0.0, None);
            let mut ended = false;
            while end < items.len() {
                let item = &items[end];
                if item.code == 10 {
                    ended = true;
                    break;
                }
                if item.code == 32 {
                    space = Some(end);
                } else if self.wraps && width + item.advance > room + 0.01 && end > start {
                    end = space.map_or(end, |s| s + 1);
                    break;
                }
                width += item.advance + items.get(end + 1).map_or(0.0, |n| item.font.kern(item.code, n.code)) * style.size;
                end += 1;
            }
            let line = &items[start..end];
            let kern = |i: usize| match (line.get(i), line.get(i + 1)) {
                (Some(a), Some(b)) => a.font.kern(a.code, b.code) * pieces[a.style].0.size,
                _ => 0.0,
            };
            // spaces at the end don't count
            let solid = line.iter().rposition(|i| i.code != 32).map_or(0, |i| i + 1);
            let width: f32 = (0..solid).map(|i| line[i].advance + if i + 1 < solid { kern(i) } else { 0.0 }).sum();
            let spare = room - width;
            let gaps = line[..solid].iter().filter(|i| i.code == 32).count();
            let last = ended || end == items.len();
            let mut x = self.bounds.min[0] + GUTTER + indent;
            let mut stretch = 0.0;
            match style.align {
                Align::Left => {}
                Align::Right => x += spare,
                Align::Center => x += spare / 2.0,
                Align::Justify if !last && gaps > 0 => stretch = spare / gaps as f32,
                Align::Justify => {}
            }
            let measure = |of: fn(&Font) -> f32| {
                let ender = ended.then(|| &items[end]);
                line.iter().chain(ender).map(|i| of(&i.font) * pieces[i.style].0.size).fold(0.0, f32::max)
            };
            let (ascent, descent) = (measure(|f| f.ascent), measure(|f| f.descent));
            for (i, item) in line.iter().enumerate() {
                let style = &pieces[item.style].0;
                let size = style.size * item.font.unit;
                if let Some(glyph) = item.font.glyph(item.code).filter(|g| !g.drawing.paints.is_empty()) {
                    let matrix = Matrix([size, 0.0, 0.0, size, x, y + ascent]);
                    out.push(Letter { drawing: glyph.drawing.clone(), matrix, color: style.color });
                }
                x += item.advance + kern(i) + if item.code == 32 { stretch } else { 0.0 };
            }
            y += ascent + descent + style.leading;
            first = ended;
            start = end + usize::from(ended);
            if !self.multiline && !self.wraps {
                break;
            }
        }
        out
    }
}

fn entity(name: &str) -> Option<char> {
    Some(match name {
        "lt" => '<',
        "gt" => '>',
        "amp" => '&',
        "quot" => '"',
        "apos" => '\'',
        "nbsp" => '\u{a0}',
        _ => {
            let n = name.strip_prefix('#')?;
            let n = n.strip_prefix(['x', 'X']).map_or_else(|| n.parse().ok(), |hex| u32::from_str_radix(hex, 16).ok())?;
            char::from_u32(n)?
        }
    })
}

/// Flash's small part of HTML.
fn pieces(html: &str, base: &Style) -> Vec<(Style, String)> {
    let mut out: Vec<(Style, String)> = Vec::new();
    let mut open: Vec<(String, Style)> = Vec::new();
    let mut style = base.clone();
    let mut rest = html;
    let mut push = |style: &Style, text: &str| match out.last_mut() {
        Some((s, t)) if s == style => t.push_str(text),
        _ => out.push((style.clone(), text.to_string())),
    };
    while let Some(c) = rest.chars().next() {
        if c == '<'
            && let Some(end) = rest.find('>')
        {
            let tag = &rest[1..end];
            rest = &rest[end + 1..];
            if let Some(name) = tag.strip_prefix('/') {
                let name = name.trim().to_ascii_lowercase();
                if name == "p" || name == "li" {
                    push(&style, "\n");
                }
                if let Some(at) = open.iter().rposition(|(n, _)| *n == name) {
                    style = open[at].1.clone();
                    open.truncate(at);
                }
                continue;
            }
            let (name, attributes) = tag.split_once(char::is_whitespace).unwrap_or((tag, ""));
            let name = name.trim_end_matches('/').to_ascii_lowercase();
            if name == "br" || name == "sbr" {
                push(&style, "\n");
                continue;
            }
            if !tag.ends_with('/') {
                open.push((name.clone(), style.clone()));
            }
            match name.as_str() {
                "b" => style.bold = true,
                "i" => style.italic = true,
                "u" => style.underline = true,
                _ => {}
            }
            for (key, value) in attribute_list(attributes) {
                let number = value.trim().parse::<f32>().ok();
                match (name.as_str(), key.as_str()) {
                    ("p", "align") => {
                        style.align = match value.to_ascii_lowercase().as_str() {
                            "right" => Align::Right,
                            "center" => Align::Center,
                            "justify" => Align::Justify,
                            _ => Align::Left,
                        }
                    }
                    ("font", "face") => style.face = value,
                    ("font", "size") => {
                        let step = value.starts_with(['+', '-']);
                        style.size = number.map_or(style.size, |n| if step { style.size + n } else { n });
                    }
                    ("font", "color") => {
                        if let Ok(v) = u32::from_str_radix(value.trim_start_matches('#'), 16) {
                            let [_, r, g, b] = v.to_be_bytes();
                            style.color = [r, g, b, style.color[3]];
                        }
                    }
                    ("textformat", "leftmargin") => style.left_margin = number.unwrap_or(0.0),
                    ("textformat", "rightmargin") => style.right_margin = number.unwrap_or(0.0),
                    ("textformat", "indent") => style.indent = number.unwrap_or(0.0),
                    ("textformat", "leading") => style.leading = number.unwrap_or(0.0),
                    _ => {}
                }
            }
        } else if c == '&'
            && let Some(end) = rest.find(';').filter(|e| *e < 10)
            && let Some(c) = entity(&rest[1..end])
        {
            push(&style, c.encode_utf8(&mut [0; 4]));
            rest = &rest[end + 1..];
        } else {
            if c != '\r' && c != '\n' {
                push(&style, c.encode_utf8(&mut [0; 4]));
            }
            rest = &rest[c.len_utf8()..];
        }
    }
    // the last paragraph ends with the text
    if let Some((_, text)) = out.last_mut()
        && text.ends_with('\n')
    {
        text.pop();
    }
    out.retain(|(_, text)| !text.is_empty());
    out
}

fn attribute_list(mut text: &str) -> Vec<(String, String)> {
    let mut out = Vec::new();
    while let Some((key, after)) = text.split_once('=') {
        let after = after.trim_start();
        let (value, rest) = match after.chars().next() {
            Some(q @ ('"' | '\'')) => after[1..].split_once(q).unwrap_or((&after[1..], "")),
            _ => after.split_once(char::is_whitespace).unwrap_or((after, "")),
        };
        out.push((key.trim().to_ascii_lowercase(), value.to_string()));
        text = rest;
    }
    out
}

#[cfg(test)]
mod tests {
    use super::*;

    fn style() -> Style {
        Style {
            face: String::new(),
            bold: false,
            italic: false,
            underline: false,
            size: 10.0,
            color: [0, 0, 0, 255],
            align: Align::Left,
            left_margin: 0.0,
            right_margin: 0.0,
            indent: 0.0,
            leading: 0.0,
        }
    }

    #[test]
    fn html_makes_styled_pieces() {
        let got =
            pieces("<P ALIGN=\"CENTER\"><FONT SIZE=\"20\" COLOR=\"#FF8000\">A&amp;B</FONT></P><p>c<b>d</b></p>", &style());
        let text: Vec<_> = got.iter().map(|(_, t)| t.as_str()).collect();
        assert_eq!(text, ["A&B", "\n", "c", "d"]);
        assert_eq!((got[0].0.size, got[0].0.color, got[0].0.align), (20.0, [255, 128, 0, 255], Align::Center));
        assert!(got[3].0.bold && !got[2].0.bold);
    }

    #[test]
    fn words_that_do_not_fit_go_to_the_next_line() {
        let area = Drawing::new(vec![crate::Paint { fill: crate::Fill::Color([255; 4]), stroke: None, contours: Vec::new() }]);
        let drawing = Arc::new(area);
        let glyph = |c: char| Glyph { code: c as u16, advance: 0.5, drawing: drawing.clone() };
        let font = Font::new("test".into(), 1.0, " abc".chars().map(glyph).collect());
        let field = Field {
            bounds: Rect::new(0.0, 0.0, 24.0, 100.0),
            font: Some(Arc::new(font)),
            style: style(),
            text: String::new(),
            variable: String::new(),
            html: false,
            multiline: true,
            wraps: true,
            password: false,
            editable: false,
            selectable: false,
            border: false,
            auto_size: false,
            max_length: None,
        };
        // four letters of 5 pixels fit into 20
        let at: Vec<_> = field.lay_out("aa bb c", &|_| None).iter().map(|l| (l.matrix.0[4], l.matrix.0[5])).collect();
        let (one, two) = (11.0, 22.0);
        assert_eq!(at, [(2.0, one), (7.0, one), (12.0, one), (2.0, two), (7.0, two), (12.0, two), (17.0, two)]);
    }
}
