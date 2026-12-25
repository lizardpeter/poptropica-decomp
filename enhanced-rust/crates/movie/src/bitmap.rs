//! Pictures inside a movie. They are decoded when first used.
use crate::drawing::fresh_id;
use std::{io::Read, sync::OnceLock};

/// Red, green, blue and alpha, with the colours already multiplied by the alpha.
#[derive(Clone, Debug, PartialEq)]
pub struct Pixels {
    pub width: u32,
    pub height: u32,
    pub rgba: Vec<u8>,
}

#[derive(Debug)]
enum Stored {
    /// JPEG, PNG or GIF, with the alpha of a JPEG packed separately.
    File {
        data: Vec<u8>,
        alpha: Vec<u8>,
    },
    Lossless {
        version: u8,
        format: swf::BitmapFormat,
        width: u32,
        height: u32,
        data: Vec<u8>,
    },
    Ready,
}

#[derive(Debug)]
pub struct Bitmap {
    pub id: u64,
    stored: Stored,
    pixels: OnceLock<Pixels>,
}

impl Bitmap {
    fn make(stored: Stored) -> Bitmap {
        Bitmap { id: fresh_id(), stored, pixels: OnceLock::new() }
    }

    pub fn new(pixels: Pixels) -> Bitmap {
        let out = Bitmap::make(Stored::Ready);
        let _ = out.pixels.set(pixels);
        out
    }

    pub(crate) fn file(tables: &[u8], data: &[u8], alpha: &[u8]) -> Bitmap {
        // Old pictures keep their tables apart: end marker off the one, start marker off the other.
        let whole = match tables.strip_suffix(&[0xFF, 0xD9]) {
            Some(tables) if !tables.is_empty() => [tables, data.strip_prefix(&[0xFF, 0xD8]).unwrap_or(data)].concat(),
            _ => data.to_vec(),
        };
        Bitmap::make(Stored::File { data: whole, alpha: alpha.to_vec() })
    }

    pub(crate) fn lossless(b: &swf::DefineBitsLossless) -> Bitmap {
        let (width, height) = (b.width.into(), b.height.into());
        Bitmap::make(Stored::Lossless { version: b.version, format: b.format, width, height, data: b.data.to_vec() })
    }

    pub fn pixels(&self) -> &Pixels {
        self.pixels.get_or_init(|| self.decode().unwrap_or(Pixels { width: 1, height: 1, rgba: vec![0; 4] }))
    }

    /// None if the picture is damaged.
    pub fn decode(&self) -> Option<Pixels> {
        match &self.stored {
            Stored::Ready => self.pixels.get().cloned(),
            Stored::File { data, alpha } => decode_file(data, alpha),
            Stored::Lossless { version, format, width, height, data } => lossless(*version, *format, *width, *height, data),
        }
    }
}

fn unpack(data: &[u8]) -> Vec<u8> {
    let mut out = Vec::new();
    // what comes before damage is still good
    let _ = flate2::read::ZlibDecoder::new(data).read_to_end(&mut out);
    out
}

fn decode_file(data: &[u8], alpha: &[u8]) -> Option<Pixels> {
    // Flash writes an end and a start marker between the tables and the picture, which other readers take for the end.
    let mut clean = data;
    let joined;
    if data.starts_with(&[0xFF, 0xD9, 0xFF, 0xD8]) {
        clean = &data[4..];
    } else if data.starts_with(&[0xFF, 0xD8])
        && let Some(at) = data.windows(4).position(|w| w == [0xFF, 0xD9, 0xFF, 0xD8])
    {
        joined = [&data[..at], &data[at + 4..]].concat();
        clean = &joined;
    }
    let picture = image::load_from_memory(clean).ok()?.into_rgba8();
    let (width, height) = picture.dimensions();
    let mut rgba = picture.into_raw();
    let alpha = unpack(alpha);
    if alpha.len() >= (width * height) as usize {
        // The colours are stored multiplied already, but JPEG doesn't keep them exactly.
        for (p, a) in rgba.as_chunks_mut::<4>().0.iter_mut().zip(alpha) {
            *p = [p[0].min(a), p[1].min(a), p[2].min(a), a];
        }
    } else {
        for p in rgba.as_chunks_mut::<4>().0 {
            for c in 0..3 {
                p[c] = (u16::from(p[c]) * u16::from(p[3]) / 255) as u8;
            }
        }
    }
    Some(Pixels { width, height, rgba })
}

fn lossless(version: u8, format: swf::BitmapFormat, width: u32, height: u32, data: &[u8]) -> Option<Pixels> {
    let data = unpack(data);
    let (w, h) = (width as usize, height as usize);
    let clear = version == 2;
    let mut rgba = Vec::with_capacity(w * h * 4);
    match format {
        swf::BitmapFormat::ColorMap8 { num_colors } => {
            let each = if clear { 4 } else { 3 };
            let (palette, rows) = data.split_at_checked((usize::from(num_colors) + 1) * each)?;
            let row = w.next_multiple_of(4);
            for index in rows.chunks(row).take(h).flat_map(|r| &r[..w.min(r.len())]) {
                match palette.get(usize::from(*index) * each..).filter(|p| p.len() >= each) {
                    Some(p) => rgba.extend([p[0], p[1], p[2], if clear { p[3] } else { 255 }]),
                    None => rgba.extend([0, 0, 0, if clear { 0 } else { 255 }]),
                }
            }
        }
        swf::BitmapFormat::Rgb15 => {
            for px in data.chunks((w * 2).next_multiple_of(4)).take(h).flat_map(|r| r.as_chunks::<2>().0.iter().take(w)) {
                let v = u16::from_be_bytes(*px);
                let wide = |v: u16| ((v & 31) << 3 | (v & 31) >> 2) as u8;
                rgba.extend([wide(v >> 10), wide(v >> 5), wide(v), 255]);
            }
        }
        swf::BitmapFormat::Rgb32 => {
            for [a, r, g, b] in data.as_chunks::<4>().0.iter().take(w * h) {
                let a = if clear { *a } else { 255 };
                rgba.extend([*r.min(&a), *g.min(&a), *b.min(&a), a]);
            }
        }
    }
    (rgba.len() == w * h * 4).then_some(Pixels { width, height, rgba })
}

#[cfg(test)]
mod tests {
    use super::*;
    use std::io::Write;

    #[test]
    fn rows_of_a_palette_picture_are_padded_to_four_bytes() {
        let mut z = flate2::write::ZlibEncoder::new(Vec::new(), flate2::Compression::default());
        z.write_all(&[10, 20, 30, 40, 50, 60, 0, 9, 9, 9, 1, 9, 9, 9]).unwrap();
        let got = lossless(1, swf::BitmapFormat::ColorMap8 { num_colors: 1 }, 1, 2, &z.finish().unwrap()).unwrap();
        assert_eq!(got.rgba, [10, 20, 30, 255, 40, 50, 60, 255]);
    }
}
