#!/usr/bin/env python3
from __future__ import annotations

import argparse
import json
import struct
from pathlib import Path
from typing import Any

import as2_avm1_census as avm

EVENT_FLAGS = {
    1 << 0: "Load", 1 << 1: "EnterFrame", 1 << 2: "Unload",
    1 << 3: "MouseMove", 1 << 4: "MouseDown", 1 << 5: "MouseUp",
    1 << 6: "KeyDown", 1 << 7: "KeyUp", 1 << 8: "Data",
    1 << 9: "Initialize", 1 << 10: "Press", 1 << 11: "Release",
    1 << 12: "ReleaseOutside", 1 << 13: "RollOver", 1 << 14: "RollOut",
    1 << 15: "DragOver", 1 << 16: "DragOut", 1 << 17: "KeyPress",
    1 << 18: "Construct",
}

class BitCursor:
    def __init__(self, data: bytes, byte_offset: int):
        self.data = data
        self.bit_offset = byte_offset * 8

    def read_unsigned(self, width: int) -> int:
        value = 0
        for _ in range(width):
            byte = self.data[self.bit_offset // 8]
            shift = 7 - self.bit_offset % 8
            value = (value << 1) | ((byte >> shift) & 1)
            self.bit_offset += 1
        return value

    def read_signed(self, width: int) -> int:
        if width == 0:
            return 0
        value = self.read_unsigned(width)
        sign = 1 << (width - 1)
        return value - (1 << width) if value & sign else value

    def skip(self, width: int) -> None:
        self.bit_offset += width

    def align(self) -> None:
        self.bit_offset = ((self.bit_offset + 7) // 8) * 8

    @property
    def byte_offset(self) -> int:
        return self.bit_offset // 8

def read_matrix(data: bytes, pos: int) -> tuple[dict[str, float | int], int]:
    bits = BitCursor(data, pos)
    sx = sy = 1.0
    r0 = r1 = 0.0
    if bits.read_unsigned(1):
        width = bits.read_unsigned(5)
        sx = bits.read_signed(width) / 65536.0
        sy = bits.read_signed(width) / 65536.0
    if bits.read_unsigned(1):
        width = bits.read_unsigned(5)
        r0 = bits.read_signed(width) / 65536.0
        r1 = bits.read_signed(width) / 65536.0
    width = bits.read_unsigned(5)
    tx = bits.read_signed(width)
    ty = bits.read_signed(width)
    bits.align()
    return {
        "scale_x": sx, "scale_y": sy,
        "rotate_skew_0": r0, "rotate_skew_1": r1,
        "translate_x_twips": tx, "translate_y_twips": ty,
        "x": tx / 20.0, "y": ty / 20.0,
    }, bits.byte_offset

def skip_cxform_with_alpha(data: bytes, pos: int) -> int:
    bits = BitCursor(data, pos)
    has_add = bits.read_unsigned(1)
    has_mult = bits.read_unsigned(1)
    width = bits.read_unsigned(4)
    if has_mult:
        bits.skip(width * 4)
    if has_add:
        bits.skip(width * 4)
    bits.align()
    return bits.byte_offset

def skip_filter_list(data: bytes, pos: int) -> int:
    count = data[pos]
    pos += 1
    for _ in range(count):
        filter_id = data[pos]
        pos += 1
        if filter_id == 0:          # DropShadowFilter
            pos += 23
        elif filter_id == 1:        # BlurFilter
            pos += 9
        elif filter_id == 2:        # GlowFilter
            pos += 15
        elif filter_id == 3:        # BevelFilter
            pos += 27
        elif filter_id in (4, 7):   # GradientGlow / GradientBevel
            colors = data[pos]
            pos += 1 + colors * 5 + 19
        elif filter_id == 5:        # ConvolutionFilter
            matrix_x = data[pos]
            matrix_y = data[pos + 1]
            pos += 2 + 4 + 4 + matrix_x * matrix_y * 4 + 4 + 1
        elif filter_id == 6:        # ColorMatrixFilter
            pos += 80
        else:
            raise ValueError(f"unknown SWF filter id {filter_id}")
    return pos

def parse_clip_actions(
    data: bytes, pos: int, end: int, version: int
) -> tuple[list[dict[str, Any]], int]:
    if pos + 2 > end:
        return [], pos
    pos += 2
    width = 4 if version >= 6 else 2
    if pos + width > end:
        return [], pos
    all_event_flags = int.from_bytes(data[pos:pos + width], "little")
    pos += width
    records = []
    while pos + width <= end:
        event_flags = int.from_bytes(data[pos:pos + width], "little")
        pos += width
        if event_flags == 0:
            break
        if pos + 4 > end:
            break
        record_size = struct.unpack_from("<I", data, pos)[0]
        pos += 4
        key_code = None
        if event_flags & (1 << 17):
            key_code = data[pos]
            pos += 1
            record_size -= 1
        action_end = min(pos + record_size, end)
        actions = avm.parse_action_block(data[pos:action_end], pos)
        records.append({
            "events": [name for bit, name in EVENT_FLAGS.items() if event_flags & bit],
            "event_flags": event_flags,
            "all_event_flags": all_event_flags,
            "key_code": key_code,
            "action_offset": pos,
            "action_end": action_end,
            "actions": actions,
        })
        pos = action_end
    return records, pos

def parse_place_object2(
    data: bytes, tag: dict[str, Any], version: int
) -> dict[str, Any] | None:
    pos, end = tag["data_offset"], tag["end_offset"]
    if pos + 3 > end:
        return None
    flags = data[pos]
    pos += 1
    depth = struct.unpack_from("<H", data, pos)[0]
    pos += 2

    character_id = None
    instance_name = None
    matrix = None
    if flags & 0x02:
        character_id = struct.unpack_from("<H", data, pos)[0]
        pos += 2
    if flags & 0x04:
        matrix, pos = read_matrix(data, pos)
    if flags & 0x08:
        pos = skip_cxform_with_alpha(data, pos)
    if flags & 0x10:
        pos += 2
    if flags & 0x20:
        instance_name, pos = avm.cstr(data, pos)
    if flags & 0x40:
        pos += 2

    records = []
    if flags & 0x80:
        records, pos = parse_clip_actions(data, pos, end, version)

    return {
        "tag": "PlaceObject2",
        "flags": flags,
        "depth": depth,
        "character_id": character_id,
        "instance_name": instance_name,
        "matrix": matrix,
        "clip_actions": records,
    }

def parse_place_object3(
    data: bytes, tag: dict[str, Any], version: int
) -> dict[str, Any] | None:
    pos, end = tag["data_offset"], tag["end_offset"]
    if pos + 4 > end:
        return None

    flags1 = data[pos]
    flags2 = data[pos + 1]
    pos += 2
    depth = struct.unpack_from("<H", data, pos)[0]
    pos += 2

    has_clip_actions = bool(flags1 & 0x80)
    has_clip_depth = bool(flags1 & 0x40)
    has_name = bool(flags1 & 0x20)
    has_ratio = bool(flags1 & 0x10)
    has_cxform = bool(flags1 & 0x08)
    has_matrix = bool(flags1 & 0x04)
    has_character = bool(flags1 & 0x02)

    has_image = bool(flags2 & 0x10)
    has_class_name = bool(flags2 & 0x08)
    has_cache = bool(flags2 & 0x04)
    has_blend = bool(flags2 & 0x02)
    has_filters = bool(flags2 & 0x01)

    class_name = None
    character_id = None
    instance_name = None
    matrix = None

    if has_class_name or (has_image and has_character):
        class_name, pos = avm.cstr(data, pos)
    if has_character:
        character_id = struct.unpack_from("<H", data, pos)[0]
        pos += 2
    if has_matrix:
        matrix, pos = read_matrix(data, pos)
    if has_cxform:
        pos = skip_cxform_with_alpha(data, pos)
    if has_ratio:
        pos += 2
    if has_name:
        instance_name, pos = avm.cstr(data, pos)
    if has_clip_depth:
        pos += 2
    if has_filters:
        pos = skip_filter_list(data, pos)
    if has_blend:
        pos += 1
    if has_cache:
        pos += 1

    records = []
    if has_clip_actions:
        records, pos = parse_clip_actions(data, pos, end, version)

    return {
        "tag": "PlaceObject3",
        "flags1": flags1,
        "flags2": flags2,
        "depth": depth,
        "class_name": class_name,
        "character_id": character_id,
        "instance_name": instance_name,
        "matrix": matrix,
        "clip_actions": records,
    }

def literal_assignments(actions: list[dict[str, Any]]) -> dict[str, Any]:
    stack: list[Any] = []
    variables: dict[str, Any] = {}
    for action in actions:
        name = action["name"]
        if name == "Push":
            stack.extend(v.get("resolved") for v in action.get("values", []))
        elif name == "InitArray":
            if stack and isinstance(stack[-1], int):
                count = stack.pop()
                if 0 <= count <= len(stack):
                    stack.append([stack.pop() for _ in range(count)])
        elif name in ("SetVariable", "DefineLocal") and len(stack) >= 2:
            value = stack.pop()
            key = stack.pop()
            if isinstance(key, str):
                variables[key] = value
        elif name == "GetVariable" and stack:
            key = stack.pop()
            stack.append(variables.get(key, {"variable": key}))
    return variables

def analyze(path: Path) -> dict[str, Any]:
    raw = path.read_bytes()
    logical, compression, version, declared = avm.logical_swf(raw)
    header_end = avm.rect_end(logical)
    tags = avm.parse_tags(logical, header_end + 4)

    placements = []
    clip_actions = []

    for tag in avm.flatten_tags(tags):
        placed = None
        if tag["code"] == 26:
            placed = parse_place_object2(logical, tag, version)
        elif tag["code"] == 70:
            placed = parse_place_object3(logical, tag, version)
        if not placed:
            continue

        base = {
            "tag": placed["tag"],
            "owner_sprite_id": tag.get("owner_sprite_id"),
            "frame_index": tag.get("frame_index", 0),
            "depth": placed["depth"],
            "character_id": placed.get("character_id"),
            "instance_name": placed.get("instance_name"),
            "matrix": placed.get("matrix"),
        }
        placements.append(base)

        for record in placed["clip_actions"]:
            clip_actions.append({
                **base,
                "events": record["events"],
                "event_flags": record["event_flags"],
                "key_code": record["key_code"],
                "action_offset": record["action_offset"],
                "action_count": sum(1 for _ in avm.walk_actions(record["actions"])),
                "literal_variables": literal_assignments(record["actions"]),
                "actions": record["actions"],
            })

    return {
        "schema_version": 1,
        "source": {"name": path.name, "size_bytes": len(raw)},
        "swf": {
            "version": version,
            "compression": compression,
            "declared_uncompressed_length": declared,
        },
        "placements": placements,
        "clip_action_records": clip_actions,
    }

def main() -> None:
    parser = argparse.ArgumentParser(
        description="Decode AS2 PlaceObject2/3 placements and clip actions"
    )
    parser.add_argument("swf", nargs="+", type=Path)
    parser.add_argument("-o", "--output", type=Path)
    args = parser.parse_args()

    docs = [analyze(path) for path in args.swf]
    result: Any = (
        docs[0]
        if len(docs) == 1
        else {"schema_version": 1, "files": docs}
    )
    payload = json.dumps(result, indent=2, sort_keys=True, ensure_ascii=False) + "\n"
    if args.output:
        args.output.parent.mkdir(parents=True, exist_ok=True)
        args.output.write_text(payload, encoding="utf-8")
    else:
        print(payload, end="")

if __name__ == "__main__":
    main()
