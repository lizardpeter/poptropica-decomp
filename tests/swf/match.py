#!/usr/bin/env python3
"""Compile the ActionScript 2 sources and compare them byte for byte with every movie they appear in.

    FFDEC=/path/to/ffdec.jar python3 tests/swf/match.py check <build>     sources records/scripts.tsv calls `matches`
    FFDEC=/path/to/ffdec.jar python3 tests/swf/match.py promote <build>   also decompile all the others, move what matches
                                                                          to src/<build>/ and record it

A script counts as matching only if all its copies, in all movies, come out identical. FFDec only takes the byte code out
of the movies (tools/swf/Extract.java); decompiler and compiler are ours (tools/swf/as2d.py, tools/swf/as2c.py; docs/as2c.md).
"""
import sys
import threading
from collections import defaultdict
from pathlib import Path

ROOT = Path(__file__).resolve().parents[2]
sys.path[:0] = [str(ROOT / "tools/swf"), str(ROOT / "tools")]
from as2c import compile_script  # noqa: E402
from as2d import decompile  # noqa: E402
from bytecode import originals  # noqa: E402
from model import read_tsv  # noqa: E402

BUILD = sys.argv[2]
SWF, SOURCE, RECORDS = ROOT / "analysis/swf" / BUILD, ROOT / "src" / BUILD, ROOT / "records/scripts.tsv"


def problem(source, places, code):
    """Why the source does not give the byte code of all these places, or None."""
    compiled = {}
    for place in places:
        if place not in code:
            return f"{place}: no byte code"
        version, original = code[place]
        if version not in compiled:
            try:
                compiled[version] = compile_script(source, version)
            except Exception as e:  # any failure is a mismatch, and is reported
                return f"{place}: {type(e).__name__}: {e}"
        # The end marker is not a part of the code: some scripts have none
        if original not in (compiled[version], compiled[version][:-1]):
            return f"{place}: different code"
    return None


def main():
    promote = sys.argv[1] == "promote"
    code = originals(BUILD)
    copies = defaultdict(list)
    for r in read_tsv(SWF / "index.tsv"):
        if not r["library"] and (r["movie"], r["script"]) in code:
            copies[r["stored_as"]].append((r["movie"], r["script"]))
    others = [r for r in read_tsv(RECORDS) if r["build"] != BUILD]
    records = {r["swf"] + "/" + r["script"]: r for r in read_tsv(RECORDS) if r["build"] == BUILD}
    claimed = {k for k, r in records.items() if r["status"] in ("matches", "integrated")}
    if claimed - set(copies):
        sys.exit(f"records name unknown scripts: {sorted(claimed - set(copies))[:5]}")
    good, why = set(), {}
    for stored, places in copies.items():
        if stored in claimed:
            why[stored] = problem((ROOT / records[stored]["src"]).read_text(errors="surrogateescape"), places, code)
        elif promote:
            version, original = code[places[0]]
            try:
                source = decompile(original, version)
            except Exception as e:
                why[stored] = f"{places[0]}: decompiler: {type(e).__name__}: {e}"
                continue
            why[stored] = problem(source, places, code)
            if why[stored] is None:
                target = SOURCE / stored
                target.parent.mkdir(parents=True, exist_ok=True)
                target.write_text(source, errors="surrogateescape")
                movie = places[0][0]
                records[stored] = {"build": BUILD, "swf": movie, "script": stored[len(movie) + 1:], "status": "matches",
                                   "src": target.relative_to(ROOT).as_posix(), "note": ""}
        else:
            continue
        if why[stored] is None:
            good.add(stored)
    tested = sum(len(copies[s]) for s in why)
    print(f"{len(good):,} of {len(why):,} scripts tested match in all their copies ({tested:,} copies compared)")
    for s in sorted(set(why) - good - claimed):
        print(f"does not match yet: {s}: {why[s][:200]}")
    broken = sorted(claimed - good)
    for s in broken[:20]:
        print(f"NO LONGER MATCHES {s}: {why[s][:200]}")
    if promote:
        with open(RECORDS, "w") as f:
            columns = ("build", "swf", "script", "status", "src", "note")
            f.write("\t".join(columns) + "\n")
            f.writelines("\t".join(r[k] for k in columns) + "\n" for r in
                         sorted(others + list(records.values()), key=lambda r: (r["build"], r["swf"], r["script"])))
    global result
    result = bool(broken)


if __name__ == "__main__":
    # Long chains of + and else-if are deeply nested
    result = True
    sys.setrecursionlimit(100000)
    threading.stack_size(1 << 29)
    t = threading.Thread(target=main)
    t.start()
    t.join()
    sys.exit(result)
