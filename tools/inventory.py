#!/usr/bin/env python3
"""List every file of a build with its size, sha256, what it really is (from its bytes) and where it comes from.

    python3 tools/inventory.py <build-id>

Writes analysis/inventory/<build>.tsv. Reads files only; nothing is executed. The last column says what docs/builds.md
explains: `package` as found, `restored` an original put back in place of Flashpoint's edited copy, `edited` still
Flashpoint's version, `server` a stand-in for a page of the old web server (never an original).
"""
import hashlib
import struct
import sys
import zlib
from collections import Counter

from fetch_originals import build, fetch
from model import ROOT

MAGIC = [(b"PK\x03\x04", "zip"), (b"MSCF", "cabinet"), (b"ISc(", "InstallShield cabinet"),
         (b"\xD0\xCF\x11\xE0\xA1\xB1\x1A\xE1", "OLE compound (MSI or similar)"), (b"Rar!", "rar"),
         (b"7z\xBC\xAF\x27\x1C", "7z"), (b"\x89PNG", "png"), (b"\xFF\xD8\xFF", "jpeg"), (b"GIF8", "gif"),
         (b"BM", "bmp"), (b"FLV\x01", "flv"), (b"ID3", "mp3"), (b"OggS", "ogg"), (b"SQLite format 3", "sqlite")]


def swf(b):
    """Flash movie: version, and which virtual machine its code needs."""
    if b[:3] == b"CWS":
        body = zlib.decompress(b[8:])
    elif b[:3] == b"FWS":
        body = b[8:]
    else:
        return f"swf v{b[3]}, LZMA"
    p = (5 + 4 * (body[0] >> 3) + 7) // 8
    fps, frames = body[p + 1] + body[p] / 256, struct.unpack_from("<H", body, p + 2)[0]
    p += 4
    as2 = as3 = 0
    while p + 2 <= len(body):
        head = struct.unpack_from("<H", body, p)[0]
        code, n, p = head >> 6, head & 63, p + 2
        if n == 63:
            n, p = struct.unpack_from("<I", body, p)[0], p + 4
        as2 += code in (12, 59) or code == 39 and b"\x96" in body[p:p + n]
        as3 += code in (72, 82)
        p += n
        if code == 0:
            break
    vm = "AVM2" if as3 else "AVM1" if as2 else "no code"
    return f"swf v{b[3]}, {vm}, {frames} frames, {fps:g} fps"


def identify(b):
    try:
        if b[:3] in (b"FWS", b"CWS", b"ZWS"):
            return swf(b)
    except (struct.error, zlib.error, IndexError, ValueError, OverflowError) as e:
        return f"damaged {b[:3]!r}: {e}"
    if len(b) > 3 and b[0] == 0xFF and b[1] & 0xE6 == 0xE2:
        return "mp3"
    if b[:4] == b"\0\0\1\0":
        return "ico"
    if b[:4] == b"RIFF":
        return "riff " + b[8:12].decode("latin-1").strip().lower()
    for magic, name in MAGIC:
        if b.startswith(magic):
            return name
    head = b[:4096]
    if not head:
        return "empty"
    if b"\0" not in head and sum(c < 9 for c in head) == 0 and sum(c > 126 for c in head) < len(head) / 4:
        return "xml" if head.lstrip(b"\xEF\xBB\xBF \r\n\t").startswith(b"<") else "text"
    return "data " + b[:8].hex()


def main():
    b = build(sys.argv[1])
    top = fetch(b)
    restored, edited = set((top.parent / "restored").read_text().splitlines()), set(b["edited"])
    rows = []
    for f in sorted(p for p in top.rglob("*") if p.is_file()):
        data, path = f.read_bytes(), f.relative_to(top).as_posix()
        origin = ("restored" if path in restored else "edited" if path in edited
                  else "server" if path.endswith(".php") else "package")
        rows.append((path, len(data), hashlib.sha256(data).hexdigest(), identify(data), origin))
    if edited - {r[0] for r in rows}:
        sys.exit("target.toml names edited files that the package does not have")
    out = ROOT / "analysis" / "inventory" / f"{b['id']}.tsv"
    out.parent.mkdir(parents=True, exist_ok=True)
    clean = lambda s: str(s).replace("\t", " ").replace("\n", " ")
    out.write_text("path\tsize\tsha256\tidentified_as\torigin\n"
                   + "".join("\t".join(map(clean, r)) + "\n" for r in rows))
    kinds = Counter((lambda p: p[1] if p[0].startswith("swf") else p[0])(r[3].split(", ")) for r in rows)
    print(f"{b['id']}: {len(rows):,} files; " + ", ".join(f"{n:,} {k}" for k, n in kinds.most_common()))


if __name__ == "__main__":
    main()
