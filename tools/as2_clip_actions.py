#!/usr/bin/env python3
from __future__ import annotations

import argparse
import json
import struct
from pathlib import Path
from typing import Any

import as2_avm1_census as avm

EVENT_FLAGS = {
    1 << 0: "Load",
    1 << 1: "EnterFrame",
    1 << 2: "Unload",
    1 << 3: "MouseMove",
    1 << 4: "MouseDown",
    1 << 5: "MouseUp",
    1 << 6: "KeyDown",
    1 << 7: "KeyUp",
    1 << 8: "Data",
    1 << 9: "Initialize",
    1 << 10: "Press",
    1 << 11: "Release",
    1 << 12: "ReleaseOutside",
    1 << 13: "RollOver",
    1 << 14: "RollOut",
    1 << 15: "DragOver",
    1 << 16: "DragOut",
    1 << 17: "KeyPress",
    1 << 18: "Construct",
}

class BitCursor:
    def __init__(self, data: bytes, byte_offset: int):
        self.data = data
        self.bit_offset = byte_offset * 8

    def read(self, width: int) -> int:
        value = 0
        for _ in range(width):
            byte = self.data[self.bit_offset // 8]
            shift = 7 - (self.bit_offset % 8)
            value = (value << 1) | ((byte >> shift) & 1)
            self.bit_offset += 1
        return value

    def skip(self, width: int) -> None:
        self.bit_offset += width

    def align(self) -> None:
        self.bit_offset = ((self.bit_offset + 7) // 8) * 8

    @property
    def byte_offset(self) -> int:
        return self.bit_offset // 8

def skip_matrix(data: bytes, pos: int) -> int:
    bits = BitCursor(data, pos)
    if bits.read(1):
        width = bits.read(5)
        bits.skip(width * 2)
    if bits.read(1):
        width = bits.read(5)
        bits.skip(width * 2)
    width = bits.read(5)
    bits.skip(width * 2)
    bits.align()
    return bits.byte_offset

def skip_cxform_with_alpha(data: bytes, pos: int) -> int:
    bits = BitCursor(data, pos)
    has_add = bits.read(1)
    has_mult = bits.read(1)
    width = bits.read(4)
    if has_mult:
        bits.skip(width * 4)
    if has_add:
        bits.skip(width * 4)
    bits.align()
    return bits.byte_offset

def parse_place_object2(data: bytes, tag: dict[str, Any], swf_version: int) -> dict[str, Any] | None:
    pos, end = tag["data_offset"], tag["end_offset"]
    if pos + 3 > end:
        return None
    flags = data[pos]
    pos += 1
    depth = struct.unpack_from("<H", data, pos)[0]
    pos += 2

    character_id = None
    instance_name = None
    if flags & 0x02:
        if pos + 2 > end:
            return None
        character_id = struct.unpack_from("<H", data, pos)[0]
        pos += 2
    if flags & 0x04:
        pos = skip_matrix(data, pos)
    if flags & 0x08:
        pos = skip_cxform_with_alpha(data, pos)
    if flags & 0x10:
        pos += 2
    if flags & 0x20:
        instance_name, pos = avm.cstr(data, pos)
    if flags & 0x40:
        pos += 2

    records = []
    if not (flags & 0x80):
        return {
            "flags": flags,
            "depth": depth,
            "character_id": character_id,
            "instance_name": instance_name,
            "records": records,
        }

    if pos + 2 > end:
        return None
    pos += 2
    event_width = 4 if swf_version >= 6 else 2
    if pos + event_width > end:
        return None
    all_flags = int.from_bytes(data[pos:pos + event_width], "little")
    pos += event_width

    while pos + event_width <= end:
        event_flags = int.from_bytes(data[pos:pos + event_width], "little")
        pos += event_width
        if event_flags == 0:
            break
        if pos + 4 > end:
            break
        record_size = struct.unpack_from("<I", data, pos)[0]
        pos += 4
        action_start = pos
        key_code = None
        if event_flags & (1 << 17):
            if pos >= end:
                break
            key_code = data[pos]
            pos += 1
        action_size = record_size - (1 if key_code is not None else 0)
        action_end = min(pos + action_size, end)
        actions = avm.parse_action_block(data[pos:action_end], pos)
        pos = action_end
        records.append({
            "events": [name for bit, name in EVENT_FLAGS.items() if event_flags & bit],
            "event_flags": event_flags,
            "key_code": key_code,
            "record_size": record_size,
            "action_offset": action_start + (1 if key_code is not None else 0),
            "actions": actions,
        })

    return {
        "flags": flags,
        "depth": depth,
        "character_id": character_id,
        "instance_name": instance_name,
        "all_event_flags": all_flags,
        "records": records,
    }

def literal_assignments(actions: list[dict[str, Any]]) -> dict[str, Any]:
    stack: list[Any] = []
    variables: dict[str, Any] = {}
    for action in actions:
        name = action["name"]
        if name == "Push":
            stack.extend(v.get("resolved") for v in action.get("values", []))
        elif name == "InitArray":
            if not stack:
                continue
            count = stack.pop()
            if not isinstance(count, int) or count < 0 or count > len(stack):
                stack.append(None)
                continue
            values = [stack.pop() for _ in range(count)]
            stack.append(values)
        elif name == "SetVariable" and len(stack) >= 2:
            value = stack.pop()
            variable = stack.pop()
            if isinstance(variable, str):
                variables[variable] = value
        elif name == "GetVariable" and stack:
            variable = stack.pop()
            stack.append(variables.get(variable, {"variable": variable}))
    return variables

def analyze(path: Path, exits_only: bool = False) -> dict[str, Any]:
    raw = path.read_bytes()
    logical, compression, swf_version, declared = avm.logical_swf(raw)
    header_end = avm.rect_end(logical)
    tags = avm.parse_tags(logical, header_end + 4)
    records = []

    for tag in avm.flatten_tags(tags):
        if tag["code"] != 26:
            continue
        placed = parse_place_object2(logical, tag, swf_version)
        if not placed or not placed["records"]:
            continue
        for record in placed["records"]:
            variables = literal_assignments(record["actions"])
            if exits_only and not any(k in variables for k in ("desc", "leftExit", "rightExit", "scene")):
                continue
            records.append({
                "owner_sprite_id": tag.get("owner_sprite_id"),
                "frame_index": tag.get("frame_index", 0),
                "place_depth": placed["depth"],
                "character_id": placed["character_id"],
                "instance_name": placed["instance_name"],
                "events": record["events"],
                "event_flags": record["event_flags"],
                "action_offset": record["action_offset"],
                "action_count": sum(1 for _ in avm.walk_actions(record["actions"])),
                "literal_variables": variables,
            })

    return {
        "schema_version": 1,
        "source": {"name": path.name, "size_bytes": len(raw)},
        "swf": {
            "version": swf_version,
            "compression": compression,
            "declared_uncompressed_length": declared,
            "actual_uncompressed_length": len(logical),
        },
        "clip_action_records": records,
    }

def main() -> None:
    parser = argparse.ArgumentParser(description="Decode AVM1 PlaceObject2 clip actions from SWF files")
    parser.add_argument("swf", nargs="+", type=Path)
    parser.add_argument("-o", "--output", type=Path)
    parser.add_argument("--exits-only", action="store_true")
    args = parser.parse_args()

    docs = [analyze(path, args.exits_only) for path in args.swf]
    result: Any = docs[0] if len(docs) == 1 else {"schema_version": 1, "files": docs}
    payload = json.dumps(result, indent=2, sort_keys=True, ensure_ascii=False) + "\n"
    if args.output:
        args.output.parent.mkdir(parents=True, exist_ok=True)
        args.output.write_text(payload, encoding="utf-8")
    else:
        print(payload, end="")

if __name__ == "__main__":
    main()
