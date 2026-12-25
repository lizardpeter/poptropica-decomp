#!/usr/bin/env python3
"""Get the original game packages, check them, and lay out the files as Poptropica shipped them. Nothing is executed.

    python3 tools/fetch_originals.py [<build-id> ...]      all when none is named

Writes .work/originals/<build>/files/ (the web site's folder). Where Flashpoint edited a file and kept the original, the
original takes its place; Flashpoint's own support folder is left out. Files listed as `edited` in target.toml have no
original to put back.
"""
import hashlib
import shutil
import sys
import time
import urllib.request
import zipfile
from concurrent.futures import ThreadPoolExecutor

from model import ROOT, config

WORK = ROOT / ".work" / "originals"
PART = 4 << 20


def sha256(path):
    with open(path, "rb") as f:
        return hashlib.file_digest(f, "sha256").hexdigest()


def download(url, size, target):
    """In parallel parts: the Internet Archive is slow per connection."""
    def part(start):
        end = min(start + PART, size) - 1
        head = {"User-Agent": "poptropica-decomp", "Range": f"bytes={start}-{end}"}
        for attempt in range(6):
            try:
                with urllib.request.urlopen(urllib.request.Request(url, headers=head), timeout=120) as r:
                    data = r.read()
                if r.status != 206 or len(data) != end - start + 1:
                    raise OSError(f"short or full answer at {start}")
                break
            except OSError:
                if attempt == 5:
                    raise
                time.sleep(5 * (attempt + 1))
        with open(target, "r+b") as f:
            f.seek(start)
            f.write(data)

    with open(target, "wb") as f:
        f.truncate(size)
    with ThreadPoolExecutor(16) as pool:
        list(pool.map(part, range(0, size, PART)))


def restored(build, names):
    """Paths, relative to the site, that Flashpoint edited and kept the original of."""
    prefix = f"{build['root']}/{build['originals']}/"
    return {n.removeprefix(prefix) for n in names if n.startswith(prefix) and not n.endswith("/")}


def fetch(build):
    top = WORK / build["id"]
    done = top / "complete"
    if done.exists() and done.read_text() == build["sha256"]:
        return top / "files"
    WORK.mkdir(parents=True, exist_ok=True)
    package = WORK / f"{build['id']}.zip"
    if not (package.exists() and sha256(package) == build["sha256"]):
        download(build["url"], build["size"], package)
        if sha256(package) != build["sha256"]:
            sys.exit(f"{build['id']}: sha256 mismatch")
    shutil.rmtree(top, ignore_errors=True)
    files = (top / "files").resolve()
    root, support = build["root"] + "/", f"{build['root']}/{build['support']}/"
    with zipfile.ZipFile(package) as z:
        names = [n for n in z.namelist() if not n.endswith("/")]
        back = restored(build, names)
        for name in names:
            if name.startswith(support):
                path = name.removeprefix(f"{build['root']}/{build['originals']}/")
                if path == name:
                    continue
            elif name.startswith(root):
                path = name.removeprefix(root)
                if path in back:
                    continue
            else:
                continue
            target = (files / path).resolve()
            if not target.is_relative_to(files):
                sys.exit(f"unsafe path in package: {name}")
            target.parent.mkdir(parents=True, exist_ok=True)
            with z.open(name) as r, open(target, "wb") as f:
                shutil.copyfileobj(r, f, 1 << 20)
    (top / "restored").write_text("".join(p + "\n" for p in sorted(back)))
    done.write_text(build["sha256"])
    return top / "files"


def build(ident):
    return next((b for b in config()["build"] if b["id"] == ident), None) or sys.exit(f"{ident} is not in target.toml")


if __name__ == "__main__":
    for b in config()["build"]:
        if b["id"] in sys.argv[1:] or not sys.argv[1:]:
            print(fetch(b))
