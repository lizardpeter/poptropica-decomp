use std::io::Read;

use flate2::read::ZlibDecoder;
use serde::Serialize;
use thiserror::Error;

#[derive(Debug, Error)]
pub enum SwfError {
    #[error("file is shorter than an SWF header")]
    TooShort,
    #[error("unrecognized SWF signature {0:?}")]
    BadSignature([u8; 3]),
    #[error("ZWS/LZMA decompression is not implemented yet")]
    UnsupportedLzma,
    #[error("zlib decompression failed: {0}")]
    Zlib(#[from] std::io::Error),
    #[error("truncated SWF structure at logical offset {0}")]
    Truncated(usize),
    #[error("invalid RECT bit width {0}")]
    InvalidRectWidth(u8),
}

#[derive(Debug, Clone, Copy, Serialize)]
#[serde(rename_all = "lowercase")]
pub enum Compression {
    None,
    Zlib,
    Lzma,
}

#[derive(Debug, Clone, Serialize)]
pub struct Rect {
    pub x_min_twips: i32,
    pub x_max_twips: i32,
    pub y_min_twips: i32,
    pub y_max_twips: i32,
}

#[derive(Debug, Clone, Serialize)]
pub struct TagRecord {
    pub index: usize,
    pub code: u16,
    pub name: &'static str,
    pub header_offset: usize,
    pub data_offset: usize,
    pub data_len: u32,
    pub end_offset: usize,
}

#[derive(Debug, Default, Clone, Serialize)]
pub struct FeatureFlags {
    pub avm1_actions: bool,
    pub avm2_abc: bool,
    pub imports: bool,
    pub exports: bool,
    pub symbol_classes: bool,
    pub sprites: bool,
    pub images: bool,
    pub audio: bool,
    pub video: bool,
    pub fonts: bool,
    pub binary_data: bool,
}

#[derive(Debug, Clone, Serialize)]
pub struct SwfSummary {
    pub version: u8,
    pub compression: Compression,
    pub declared_uncompressed_len: u32,
    pub actual_uncompressed_len: usize,
    pub stage: Rect,
    pub frame_rate: f32,
    pub frame_count: u16,
    pub tags: Vec<TagRecord>,
    pub features: FeatureFlags,
}

pub fn inspect(bytes: &[u8]) -> Result<SwfSummary, SwfError> {
    if bytes.len() < 8 {
        return Err(SwfError::TooShort);
    }

    let signature = [bytes[0], bytes[1], bytes[2]];
    let compression = match &signature {
        b"FWS" => Compression::None,
        b"CWS" => Compression::Zlib,
        b"ZWS" => Compression::Lzma,
        _ => return Err(SwfError::BadSignature(signature)),
    };

    let version = bytes[3];
    let declared_uncompressed_len =
        u32::from_le_bytes([bytes[4], bytes[5], bytes[6], bytes[7]]);

    let logical = match compression {
        Compression::None => bytes.to_vec(),
        Compression::Zlib => {
            let mut decoder = ZlibDecoder::new(&bytes[8..]);
            let mut body = Vec::new();
            decoder.read_to_end(&mut body)?;

            let mut logical = Vec::with_capacity(body.len() + 8);
            logical.extend_from_slice(b"FWS");
            logical.push(version);
            logical.extend_from_slice(&bytes[4..8]);
            logical.extend_from_slice(&body);
            logical
        }
        Compression::Lzma => return Err(SwfError::UnsupportedLzma),
    };

    let mut bits = BitReader::new(&logical, 8);
    let rect_bits = bits.read_unsigned(5)? as u8;
    if rect_bits == 0 || rect_bits > 31 {
        return Err(SwfError::InvalidRectWidth(rect_bits));
    }

    let stage = Rect {
        x_min_twips: bits.read_signed(rect_bits)?,
        x_max_twips: bits.read_signed(rect_bits)?,
        y_min_twips: bits.read_signed(rect_bits)?,
        y_max_twips: bits.read_signed(rect_bits)?,
    };
    let mut cursor = bits.byte_aligned_offset();

    let frame_rate_raw = read_u16(&logical, cursor)?;
    cursor += 2;
    let frame_rate = frame_rate_raw as f32 / 256.0;

    let frame_count = read_u16(&logical, cursor)?;
    cursor += 2;

    let mut tags = Vec::new();
    let mut features = FeatureFlags::default();
    let mut index = 0usize;

    while cursor < logical.len() {
        let header_offset = cursor;
        let record_header = read_u16(&logical, cursor)?;
        cursor += 2;

        let code = record_header >> 6;
        let short_len = record_header & 0x3f;
        let data_len = if short_len == 0x3f {
            let len = read_u32(&logical, cursor)?;
            cursor += 4;
            len
        } else {
            short_len as u32
        };

        let data_offset = cursor;
        let end_offset = data_offset
            .checked_add(data_len as usize)
            .ok_or(SwfError::Truncated(data_offset))?;
        if end_offset > logical.len() {
            return Err(SwfError::Truncated(data_offset));
        }

        update_features(code, &mut features);
        tags.push(TagRecord {
            index,
            code,
            name: tag_name(code),
            header_offset,
            data_offset,
            data_len,
            end_offset,
        });

        index += 1;
        cursor = end_offset;
        if code == 0 {
            break;
        }
    }

    Ok(SwfSummary {
        version,
        compression,
        declared_uncompressed_len,
        actual_uncompressed_len: logical.len(),
        stage,
        frame_rate,
        frame_count,
        tags,
        features,
    })
}

fn read_u16(bytes: &[u8], offset: usize) -> Result<u16, SwfError> {
    let s = bytes
        .get(offset..offset + 2)
        .ok_or(SwfError::Truncated(offset))?;
    Ok(u16::from_le_bytes([s[0], s[1]]))
}

fn read_u32(bytes: &[u8], offset: usize) -> Result<u32, SwfError> {
    let s = bytes
        .get(offset..offset + 4)
        .ok_or(SwfError::Truncated(offset))?;
    Ok(u32::from_le_bytes([s[0], s[1], s[2], s[3]]))
}

struct BitReader<'a> {
    bytes: &'a [u8],
    bit_offset: usize,
}

impl<'a> BitReader<'a> {
    fn new(bytes: &'a [u8], byte_offset: usize) -> Self {
        Self {
            bytes,
            bit_offset: byte_offset * 8,
        }
    }

    fn read_unsigned(&mut self, width: u8) -> Result<u32, SwfError> {
        let mut value = 0u32;
        for _ in 0..width {
            let byte_offset = self.bit_offset / 8;
            let bit_in_byte = 7 - (self.bit_offset % 8);
            let byte = *self
                .bytes
                .get(byte_offset)
                .ok_or(SwfError::Truncated(byte_offset))?;
            value = (value << 1) | u32::from((byte >> bit_in_byte) & 1);
            self.bit_offset += 1;
        }
        Ok(value)
    }

    fn read_signed(&mut self, width: u8) -> Result<i32, SwfError> {
        let raw = self.read_unsigned(width)?;
        let sign = 1u32 << (width - 1);
        if raw & sign == 0 {
            Ok(raw as i32)
        } else {
            let extended = raw | (!0u32 << width);
            Ok(extended as i32)
        }
    }

    fn byte_aligned_offset(&self) -> usize {
        self.bit_offset.div_ceil(8)
    }
}

fn update_features(code: u16, f: &mut FeatureFlags) {
    match code {
        12 | 59 => f.avm1_actions = true,
        82 => f.avm2_abc = true,
        57 | 71 => f.imports = true,
        56 => f.exports = true,
        76 => f.symbol_classes = true,
        39 => f.sprites = true,
        6 | 20 | 21 | 35 | 36 | 90 => f.images = true,
        14 | 15 | 18 | 19 | 45 | 89 => f.audio = true,
        60 | 61 => f.video = true,
        10 | 13 | 48 | 62 | 73 | 75 | 88 | 91 => f.fonts = true,
        87 => f.binary_data = true,
        _ => {}
    }
}

pub fn tag_name(code: u16) -> &'static str {
    match code {
        0 => "End",
        1 => "ShowFrame",
        2 => "DefineShape",
        4 => "PlaceObject",
        5 => "RemoveObject",
        6 => "DefineBits",
        7 => "DefineButton",
        8 => "JPEGTables",
        9 => "SetBackgroundColor",
        10 => "DefineFont",
        11 => "DefineText",
        12 => "DoAction",
        13 => "DefineFontInfo",
        14 => "DefineSound",
        15 => "StartSound",
        18 => "SoundStreamHead",
        19 => "SoundStreamBlock",
        20 => "DefineBitsLossless",
        21 => "DefineBitsJPEG2",
        22 => "DefineShape2",
        26 => "PlaceObject2",
        28 => "RemoveObject2",
        32 => "DefineShape3",
        33 => "DefineText2",
        34 => "DefineButton2",
        35 => "DefineBitsJPEG3",
        36 => "DefineBitsLossless2",
        37 => "DefineEditText",
        39 => "DefineSprite",
        43 => "FrameLabel",
        45 => "SoundStreamHead2",
        46 => "DefineMorphShape",
        48 => "DefineFont2",
        56 => "ExportAssets",
        57 => "ImportAssets",
        58 => "EnableDebugger",
        59 => "DoInitAction",
        60 => "DefineVideoStream",
        61 => "VideoFrame",
        62 => "DefineFontInfo2",
        64 => "EnableDebugger2",
        65 => "ScriptLimits",
        69 => "FileAttributes",
        70 => "PlaceObject3",
        71 => "ImportAssets2",
        73 => "DefineFontAlignZones",
        74 => "CSMTextSettings",
        75 => "DefineFont3",
        76 => "SymbolClass",
        77 => "Metadata",
        78 => "DefineScalingGrid",
        82 => "DoABC",
        83 => "DefineShape4",
        84 => "DefineMorphShape2",
        86 => "DefineSceneAndFrameLabelData",
        87 => "DefineBinaryData",
        88 => "DefineFontName",
        89 => "StartSound2",
        90 => "DefineBitsJPEG4",
        91 => "DefineFont4",
        93 => "EnableTelemetry",
        _ => "Unknown",
    }
}

#[cfg(test)]
mod tests {
    use std::io::Write;

    use flate2::{Compression as FlateCompression, write::ZlibEncoder};

    use super::*;

    fn minimal_fws(extra_tags: &[u8]) -> Vec<u8> {
        // RECT: Nbits=1 and all four coordinates=0.
        let mut body = vec![
            0x08, 0x00, // FrameSize RECT.
            0x00, 0x0c, // 12.0 fps, FIXED8 little-endian.
            0x01, 0x00, // One frame.
        ];
        body.extend_from_slice(extra_tags);
        body.extend_from_slice(&[0x00, 0x00]); // End tag.

        let total_len = (8 + body.len()) as u32;
        let mut swf = Vec::with_capacity(total_len as usize);
        swf.extend_from_slice(b"FWS");
        swf.push(10);
        swf.extend_from_slice(&total_len.to_le_bytes());
        swf.extend_from_slice(&body);
        swf
    }

    #[test]
    fn rejects_non_swf() {
        assert!(matches!(
            inspect(b"not an swf"),
            Err(SwfError::BadSignature(_))
        ));
    }

    #[test]
    fn parses_minimal_fws() {
        let swf = minimal_fws(&[]);
        let summary = inspect(&swf).expect("minimal FWS should parse");

        assert_eq!(summary.version, 10);
        assert_eq!(summary.declared_uncompressed_len, swf.len() as u32);
        assert_eq!(summary.frame_rate, 12.0);
        assert_eq!(summary.frame_count, 1);
        assert_eq!(summary.tags.len(), 1);
        assert_eq!(summary.tags[0].code, 0);
    }

    #[test]
    fn parses_cws_to_same_logical_structure() {
        let fws = minimal_fws(&[]);

        let mut encoder = ZlibEncoder::new(Vec::new(), FlateCompression::default());
        encoder.write_all(&fws[8..]).unwrap();
        let compressed_body = encoder.finish().unwrap();

        let mut cws = Vec::new();
        cws.extend_from_slice(b"CWS");
        cws.push(fws[3]);
        cws.extend_from_slice(&fws[4..8]);
        cws.extend_from_slice(&compressed_body);

        let summary = inspect(&cws).expect("CWS should decompress and parse");
        assert!(matches!(summary.compression, Compression::Zlib));
        assert_eq!(summary.actual_uncompressed_len, fws.len());
        assert_eq!(summary.frame_rate, 12.0);
    }

    #[test]
    fn detects_avm2_tag() {
        // DoABC tag code 82 with a zero-length payload. The structural scanner
        // only inventories the tag at this stage; ABC validation is a later layer.
        let do_abc_header = ((82u16) << 6).to_le_bytes();
        let swf = minimal_fws(&do_abc_header);
        let summary = inspect(&swf).unwrap();

        assert!(summary.features.avm2_abc);
        assert_eq!(summary.tags[0].code, 82);
        assert_eq!(summary.tags[1].code, 0);
    }

    #[test]
    fn names_script_tags() {
        assert_eq!(tag_name(12), "DoAction");
        assert_eq!(tag_name(82), "DoABC");
    }
}
