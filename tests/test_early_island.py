#!/usr/bin/env python3
"""evidence/early-island.json says what the verified source says: room numbers, names, limits and exits.

    python3 tests/test_early_island.py
"""
import json
import re
import sys
from pathlib import Path

ROOT = Path(__file__).resolve().parents[1]
sys.path.insert(0, str(ROOT / "tools"))
from model import read_tsv  # noqa: E402

LIMITS = {"gravity": "gravity", "baseGround": "base_ground", "leftLimit": "left", "rightLimit": "right", "upLimit": "up",
          "downLimit": "down"}


def main():
    model = json.loads((ROOT / "evidence" / "early-island.json").read_text())
    index = read_tsv(ROOT / "analysis" / "swf" / "as2" / "index.tsv")
    wrong, code = [], {}
    for room in model["rooms"]:
        texts = [(ROOT / "src" / "as2" / r["stored_as"]).read_text(errors="replace") for r in index
                 if r["movie"] == room["source_swf"] and r["stored_as"] and (ROOT / "src/as2" / r["stored_as"]).exists()]
        code[room["key"]] = "\n".join(texts)
        # The script that sets up a scene is the one with its number
        setup = [t for t in texts if re.search(rf"^roomNo = {room['room_no']};", t, re.M)]
        if len(setup) != 1 or f'roomName = "{room["display_name"]}";' not in setup[0]:
            wrong.append(f"{room['key']}: number or name")
            continue
        wrong += [f"{room['key']}: {name}" for name, key in LIMITS.items()
                  if f"\n{name} = {room['physics'][key]};" not in setup[0]]
    for t in model["transitions"]:
        if f'["{t["to"]}", {t["spawn"][0]}, {t["spawn"][1]}]' not in code[t["from"]]:
            wrong.append(f"exit {t['from']} -> {t['to']}")
    print(f"{len(model['rooms'])} rooms, {len(model['transitions'])} exits checked, {len(wrong)} wrong", *wrong, sep="\n")
    return bool(wrong)


if __name__ == "__main__":
    sys.exit(main())
