#!/usr/bin/env python3
"""Decompile the code of every Flash movie of one build with FFDec into analysis/swf/<build>/.

    FFDEC=/path/to/ffdec.jar python3 tools/swf/export.py <build-id> [reuse]

  index.tsv        every script of every movie: movie, script, sha256 of its text, sha256 of its byte code
                   (ActionScript 1/2 only), the file holding that text, library
  actionscript/    each distinct script once. The movies share most classes, so copies are only listed in the index. Two
                   scripts are the same if text and byte code are.
`reuse` skips FFDec's decompilation and indexes what the last run left in .work/.
Left out: movies without code, movies Flashpoint edited, and movies an earlier build in target.toml has as well (the later
client ships the classic one). Library classes are listed in the index, their text is not stored.
"""
import hashlib
import os
import shutil
import subprocess
import sys
from pathlib import Path

sys.path.insert(0, str(Path(__file__).resolve().parents[1]))
from bytecode import originals  # noqa: E402
from fetch_originals import build, fetch  # noqa: E402
from model import ROOT, library, movies  # noqa: E402


def decompile(game, folder, inside, source, dest):
    source.mkdir(parents=True, exist_ok=True)
    dest.mkdir(parents=True)
    staged = source / "_in"
    staged.mkdir()
    for m in inside:
        os.link(game / m, staged / Path(m).name)
    run = subprocess.run(["java", "-Djava.awt.headless=true", "-Xmx5g", "-jar", os.environ["FFDEC"], "-format",
                          "script:as", "-export", "script", str(dest), str(staged)], capture_output=True, text=True)
    if run.returncode or "Export finished" not in run.stdout:
        sys.exit(f"FFDec failed on {folder}\n{run.stdout[-2000:]}{run.stderr[-2000:]}")


def main():
    ident, reuse = sys.argv[1], sys.argv[2:] == ["reuse"]
    game = fetch(build(ident))
    out, work = ROOT / "analysis" / "swf" / ident, ROOT / ".work" / "swf" / ident
    if not reuse:
        shutil.rmtree(work, ignore_errors=True)
    names = movies(ident)
    exported = {}
    for folder in sorted({str(Path(m).parent) for m in names}):
        # One flat folder per run: FFDec does not look into subfolders
        source, dest = work / "in" / folder, work / "out" / folder / "_out"
        inside = [m for m in names if str(Path(m).parent) == folder]
        if not reuse:
            decompile(game, folder, inside, source, dest)
        for m in inside:
            # With a single movie in the folder FFDec writes straight into the target
            exported[m] = dest / Path(m).name if (dest / Path(m).name).is_dir() else dest
    lost = set(work.glob("out/**/*.as")) - {p for b in exported.values() for p in b.rglob("*.as")}
    if lost:
        sys.exit(f"{len(lost)} exported scripts belong to no movie, for example {min(lost)}")
    shutil.rmtree(out, ignore_errors=True)
    code = {k: hashlib.sha256(b).hexdigest() for k, (_, b) in originals(ident).items()}
    rows, stored = [], {}
    for movie, base in sorted(exported.items()):
        for path in sorted(base.rglob("*.as")):
            script = path.relative_to(base).as_posix().removeprefix("scripts/")
            text = path.read_bytes().replace(b"\r\n", b"\n")
            sha = hashlib.sha256(text).hexdigest()
            key = sha, code.get((movie, script), "")
            lib = library(script)
            if key not in stored:
                stored[key] = "" if lib else f"{movie}/{script}"
                if stored[key]:
                    target = out / "actionscript" / stored[key]
                    target.parent.mkdir(parents=True, exist_ok=True)
                    target.write_bytes(text)
            rows.append((movie, script, *key, stored[key], lib))
    out.mkdir(parents=True, exist_ok=True)
    with open(out / "index.tsv", "w") as f:
        f.write("movie\tscript\tsha256\tcode_sha256\tstored_as\tlibrary\n")
        f.writelines("\t".join(r) + "\n" for r in rows)
    print(f"{len(names)} movies, {len({r[0] for r in rows})} with code, {len(rows)} scripts, {len(stored)} distinct")


if __name__ == "__main__":
    main()
