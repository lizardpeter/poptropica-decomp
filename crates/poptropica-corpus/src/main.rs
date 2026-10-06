use std::{
    env,
    fs::{self, File},
    io::{self, BufReader, Read},
    path::{Path, PathBuf},
    time::{SystemTime, UNIX_EPOCH},
};

use poptropica_swf::SwfSummary;
use serde::Serialize;
use sha2::{Digest, Sha256};
use walkdir::WalkDir;

const MANIFEST_VERSION: u32 = 1;

#[derive(Debug, Serialize)]
struct Manifest {
    manifest_version: u32,
    generated_unix_seconds: u64,
    root: String,
    file_count: usize,
    total_bytes: u64,
    files: Vec<FileRecord>,
}

#[derive(Debug, Serialize)]
struct FileRecord {
    path: String,
    size: u64,
    sha256: String,
    kind: FileKind,
    #[serde(skip_serializing_if = "Option::is_none")]
    swf: Option<SwfSummary>,
    #[serde(skip_serializing_if = "Option::is_none")]
    analysis_error: Option<String>,
}

#[derive(Debug, Clone, Copy, Serialize)]
#[serde(rename_all = "snake_case")]
enum FileKind {
    Swf,
    ZipLike,
    WindowsPe,
    MachO,
    Elf,
    Png,
    Jpeg,
    Gif,
    Ogg,
    Mp3,
    Wav,
    Json,
    Xml,
    Html,
    Javascript,
    Css,
    Text,
    Unknown,
}

fn main() {
    if let Err(error) = run() {
        eprintln!("error: {error}");
        std::process::exit(1);
    }
}

fn run() -> Result<(), Box<dyn std::error::Error>> {
    let mut args = env::args_os().skip(1);
    let root = args.next().map(PathBuf::from).ok_or(
        "usage: poptropica-corpus <corpus-root> [output-manifest.json]",
    )?;
    let output = args
        .next()
        .map(PathBuf::from)
        .unwrap_or_else(|| PathBuf::from("corpus-manifest.json"));

    if args.next().is_some() {
        return Err("too many arguments".into());
    }
    if !root.is_dir() {
        return Err(format!("corpus root is not a directory: {}", root.display()).into());
    }

    let mut paths = WalkDir::new(&root)
        .follow_links(false)
        .into_iter()
        .filter_map(Result::ok)
        .filter(|entry| entry.file_type().is_file())
        .map(|entry| entry.into_path())
        .collect::<Vec<_>>();
    paths.sort();

    let mut files = Vec::with_capacity(paths.len());
    let mut total_bytes = 0u64;

    for path in paths {
        let record = inspect_file(&root, &path)?;
        total_bytes = total_bytes.saturating_add(record.size);
        files.push(record);
    }

    let generated_unix_seconds = SystemTime::now()
        .duration_since(UNIX_EPOCH)
        .unwrap_or_default()
        .as_secs();

    let manifest = Manifest {
        manifest_version: MANIFEST_VERSION,
        generated_unix_seconds,
        root: root.to_string_lossy().into_owned(),
        file_count: files.len(),
        total_bytes,
        files,
    };

    if let Some(parent) = output.parent().filter(|p| !p.as_os_str().is_empty()) {
        fs::create_dir_all(parent)?;
    }
    let serialized = serde_json::to_vec_pretty(&manifest)?;
    fs::write(&output, serialized)?;

    println!(
        "wrote {} files / {} bytes to {}",
        manifest.file_count,
        manifest.total_bytes,
        output.display()
    );
    Ok(())
}

fn inspect_file(root: &Path, path: &Path) -> Result<FileRecord, Box<dyn std::error::Error>> {
    let metadata = fs::metadata(path)?;
    let size = metadata.len();
    let sha256 = hash_file(path)?;

    let mut prefix = [0u8; 64];
    let mut file = File::open(path)?;
    let prefix_len = file.read(&mut prefix)?;
    let prefix = &prefix[..prefix_len];

    let kind = classify(path, prefix);
    let (swf, analysis_error) = if matches!(kind, FileKind::Swf) {
        let bytes = fs::read(path)?;
        match poptropica_swf::inspect(&bytes) {
            Ok(summary) => (Some(summary), None),
            Err(error) => (None, Some(error.to_string())),
        }
    } else {
        (None, None)
    };

    let relative = path.strip_prefix(root).unwrap_or(path);
    Ok(FileRecord {
        path: normalize_path(relative),
        size,
        sha256,
        kind,
        swf,
        analysis_error,
    })
}

fn hash_file(path: &Path) -> io::Result<String> {
    let file = File::open(path)?;
    let mut reader = BufReader::new(file);
    let mut hasher = Sha256::new();
    let mut buffer = [0u8; 1024 * 128];

    loop {
        let read = reader.read(&mut buffer)?;
        if read == 0 {
            break;
        }
        hasher.update(&buffer[..read]);
    }

    Ok(hex::encode(hasher.finalize()))
}

fn normalize_path(path: &Path) -> String {
    path.components()
        .map(|component| component.as_os_str().to_string_lossy())
        .collect::<Vec<_>>()
        .join("/")
}

fn classify(path: &Path, prefix: &[u8]) -> FileKind {
    if prefix.starts_with(b"FWS") || prefix.starts_with(b"CWS") || prefix.starts_with(b"ZWS") {
        return FileKind::Swf;
    }
    if prefix.starts_with(b"PK\x03\x04")
        || prefix.starts_with(b"PK\x05\x06")
        || prefix.starts_with(b"PK\x07\x08")
    {
        return FileKind::ZipLike;
    }
    if prefix.starts_with(b"MZ") {
        return FileKind::WindowsPe;
    }
    if prefix.starts_with(b"\x7fELF") {
        return FileKind::Elf;
    }
    if prefix.starts_with(&[0xfe, 0xed, 0xfa, 0xce])
        || prefix.starts_with(&[0xce, 0xfa, 0xed, 0xfe])
        || prefix.starts_with(&[0xfe, 0xed, 0xfa, 0xcf])
        || prefix.starts_with(&[0xcf, 0xfa, 0xed, 0xfe])
        || prefix.starts_with(&[0xca, 0xfe, 0xba, 0xbe])
    {
        return FileKind::MachO;
    }
    if prefix.starts_with(b"\x89PNG\r\n\x1a\n") {
        return FileKind::Png;
    }
    if prefix.starts_with(&[0xff, 0xd8, 0xff]) {
        return FileKind::Jpeg;
    }
    if prefix.starts_with(b"GIF87a") || prefix.starts_with(b"GIF89a") {
        return FileKind::Gif;
    }
    if prefix.starts_with(b"OggS") {
        return FileKind::Ogg;
    }
    if prefix.starts_with(b"RIFF") && prefix.get(8..12) == Some(b"WAVE") {
        return FileKind::Wav;
    }
    if prefix.starts_with(b"ID3")
        || prefix
            .windows(2)
            .next()
            .is_some_and(|w| w[0] == 0xff && (w[1] & 0xe0) == 0xe0)
    {
        return FileKind::Mp3;
    }

    match path
        .extension()
        .and_then(|x| x.to_str())
        .map(str::to_ascii_lowercase)
        .as_deref()
    {
        Some("json") => FileKind::Json,
        Some("xml") => FileKind::Xml,
        Some("html" | "htm") => FileKind::Html,
        Some("js" | "mjs" | "cjs") => FileKind::Javascript,
        Some("css") => FileKind::Css,
        Some("txt" | "md" | "csv" | "ini" | "cfg" | "properties") => FileKind::Text,
        _ => FileKind::Unknown,
    }
}
