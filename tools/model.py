"""What the other tools share: the repo's root, target.toml, the tables, the status ladder.

Status ladder (see AGENTS.md):
    located -> named -> typed -> decompiled -> compiles -> matches -> integrated
"""
import csv
import tomllib
from pathlib import Path

ROOT = Path(__file__).resolve().parents[1]
LADDER = ["located", "named", "typed", "decompiled", "compiles", "matches", "integrated"]
# Code that others wrote: listed, not reconstructed
LIBRARIES = {
    "mx/": "Macromedia components", "fl/": "Adobe components", "com/adobe/": "Adobe corelib",
    "com/greensock/": "GreenSock", "caurina/": "Tweener", "JSON.as": "JSON", "asLib/JSON.as": "JSON",
    "com/smartfoxserver/": "SmartFoxServer", "org/flintparticles/": "Flint", "nape/": "Nape", "zpp_nape/": "Nape",
    "de/polygonal/": "polygonal", "de/polygonal2/": "polygonal", "org/assetloader/": "AssetLoader",
    "org/as3commons/": "AS3Commons", "org/swiftsuspenders/": "Swiftsuspenders", "org/osflash/": "AS3 Signals",
    "ash/": "Ash", "deng/fzip/": "FZip", "com/hurlant/": "as3crypto",
}
csv.field_size_limit(1 << 30)


def read_tsv(path: Path):
    if not path.exists():
        return []
    with open(path, newline="") as f:
        return list(csv.DictReader(f, delimiter="\t", quoting=csv.QUOTE_NONE))


def config():
    return tomllib.loads((ROOT / "target.toml").read_text())


def library(script):
    cls = script.removeprefix("__Packages/")
    return next((n for p, n in LIBRARIES.items() if cls.startswith(p)), "")


def movies(ident, machines=("AVM1", "AVM2")):
    """The movies of a build whose code is original and not already in an earlier build."""
    seen = set()
    for b in config()["build"]:
        rows = [r for r in read_tsv(ROOT / "analysis" / "inventory" / f"{b['id']}.tsv")
                if r["origin"] in ("package", "restored") and any(m in r["identified_as"] for m in ("AVM1", "AVM2"))]
        if b["id"] == ident:
            return sorted(r["path"] for r in rows
                          if (r["path"], r["sha256"]) not in seen and any(m in r["identified_as"] for m in machines))
        seen |= {(r["path"], r["sha256"]) for r in rows}
    raise SystemExit(f"{ident} is not in target.toml")
