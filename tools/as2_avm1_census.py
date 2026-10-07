#!/usr/bin/env python3
from __future__ import annotations

import argparse
import hashlib
import json
import re
import struct
import zlib
from collections import Counter
from pathlib import Path
from typing import Any

ACTION_NAMES = {
    0x00:"End",0x04:"NextFrame",0x05:"PreviousFrame",0x06:"Play",0x07:"Stop",0x08:"ToggleQuality",0x09:"StopSounds",
    0x0A:"Add",0x0B:"Subtract",0x0C:"Multiply",0x0D:"Divide",0x0E:"Equals",0x0F:"Less",0x10:"And",0x11:"Or",0x12:"Not",
    0x13:"StringEquals",0x14:"StringLength",0x15:"StringExtract",0x17:"Pop",0x18:"ToInteger",0x1C:"GetVariable",0x1D:"SetVariable",
    0x20:"SetTarget2",0x21:"StringAdd",0x22:"GetProperty",0x23:"SetProperty",0x24:"CloneSprite",0x25:"RemoveSprite",0x26:"Trace",
    0x27:"StartDrag",0x28:"EndDrag",0x29:"StringLess",0x2A:"Throw",0x2B:"CastOp",0x2C:"ImplementsOp",0x30:"RandomNumber",
    0x31:"MBStringLength",0x32:"CharToAscii",0x33:"AsciiToChar",0x34:"GetTime",0x35:"MBStringExtract",0x36:"MBCharToAscii",
    0x37:"MBAsciiToChar",0x3A:"Delete",0x3B:"Delete2",0x3C:"DefineLocal",0x3D:"CallFunction",0x3E:"Return",0x3F:"Modulo",
    0x40:"NewObject",0x41:"DefineLocal2",0x42:"InitArray",0x43:"InitObject",0x44:"TypeOf",0x45:"TargetPath",0x46:"Enumerate",
    0x47:"Add2",0x48:"Less2",0x49:"Equals2",0x4A:"ToNumber",0x4B:"ToString",0x4C:"PushDuplicate",0x4D:"StackSwap",
    0x4E:"GetMember",0x4F:"SetMember",0x50:"Increment",0x51:"Decrement",0x52:"CallMethod",0x53:"NewMethod",0x54:"InstanceOf",
    0x55:"Enumerate2",0x60:"BitAnd",0x61:"BitOr",0x62:"BitXor",0x63:"BitLShift",0x64:"BitRShift",0x65:"BitURShift",
    0x66:"StrictEquals",0x67:"Greater",0x68:"StringGreater",0x69:"Extends",0x81:"GotoFrame",0x83:"GetURL",0x87:"StoreRegister",
    0x88:"ConstantPool",0x8A:"WaitForFrame",0x8B:"SetTarget",0x8C:"GoToLabel",0x8D:"WaitForFrame2",0x8E:"DefineFunction2",
    0x8F:"Try",0x94:"With",0x96:"Push",0x99:"Jump",0x9A:"GetURL2",0x9B:"DefineFunction",0x9D:"If",0x9E:"Call",0x9F:"GotoFrame2",
}

def cstr(buf: bytes, pos: int) -> tuple[str, int]:
    end = buf.find(b"\0", pos)
    if end < 0:
        return buf[pos:].decode("utf-8", "replace"), len(buf)
    return buf[pos:end].decode("utf-8", "replace"), end + 1

def logical_swf(raw: bytes) -> tuple[bytes, str, int, int]:
    if len(raw) < 8:
        raise ValueError("truncated SWF header")
    sig = raw[:3]
    version = raw[3]
    declared = struct.unpack_from("<I", raw, 4)[0]
    if sig == b"FWS":
        return raw, "none", version, declared
    if sig == b"CWS":
        return b"FWS" + raw[3:8] + zlib.decompress(raw[8:]), "zlib", version, declared
    if sig == b"ZWS":
        raise ValueError("ZWS/LZMA is not supported by this census tool yet")
    raise ValueError(f"not an SWF: {sig!r}")

def rect_end(data: bytes, off: int = 8) -> int:
    bit = off * 8
    def read_bits(n: int) -> int:
        nonlocal bit
        value = 0
        for _ in range(n):
            value = (value << 1) | ((data[bit // 8] >> (7 - bit % 8)) & 1)
            bit += 1
        return value
    nbits = read_bits(5)
    for _ in range(4):
        read_bits(nbits)
    return (bit + 7) // 8

def parse_tags(data: bytes, start: int, end: int | None = None, depth: int = 0, owner_sprite_id: int | None = None) -> list[dict[str, Any]]:
    end = len(data) if end is None else end
    pos = start
    frame_index = 0
    out: list[dict[str, Any]] = []
    while pos + 2 <= end:
        header_off = pos
        rh = struct.unpack_from("<H", data, pos)[0]
        pos += 2
        code, short_len = rh >> 6, rh & 0x3F
        length = short_len
        if short_len == 0x3F:
            if pos + 4 > end:
                break
            length = struct.unpack_from("<I", data, pos)[0]
            pos += 4
        data_off = pos
        data_end = data_off + length
        if data_end > end:
            break
        rec = {"code": code, "header_offset": header_off, "data_offset": data_off, "end_offset": data_end, "depth": depth, "owner_sprite_id": owner_sprite_id, "frame_index": frame_index}
        if code == 39 and length >= 4:
            sid, frames = struct.unpack_from("<HH", data, data_off)
            rec["sprite_id"] = sid
            rec["frame_count"] = frames
            rec["children"] = parse_tags(data, data_off + 4, data_end, depth + 1, sid)
        out.append(rec)
        pos = data_end
        if code == 1:
            frame_index += 1
        if code == 0:
            break
    return out

def flatten_tags(tags: list[dict[str, Any]]):
    for tag in tags:
        yield tag
        yield from flatten_tags(tag.get("children", []))

def export_assets(data: bytes, tag: dict[str, Any]) -> list[tuple[int, str]]:
    pos, end = tag["data_offset"], tag["end_offset"]
    if pos + 2 > end:
        return []
    count = struct.unpack_from("<H", data, pos)[0]
    pos += 2
    out = []
    for _ in range(count):
        if pos + 2 > end:
            break
        cid = struct.unpack_from("<H", data, pos)[0]
        pos += 2
        name, pos = cstr(data, pos)
        out.append((cid, name))
    return out

def parse_push(payload: bytes, pool: list[str]) -> list[dict[str, Any]]:
    pos, out = 0, []
    while pos < len(payload):
        kind = payload[pos]
        pos += 1
        value: Any = None
        resolved: Any = None
        if kind == 0:
            value, pos = cstr(payload, pos); resolved = value
        elif kind == 1 and pos + 4 <= len(payload):
            value = struct.unpack_from("<f", payload, pos)[0]; pos += 4; resolved = value
        elif kind == 2:
            resolved = None
        elif kind == 3:
            resolved = "undefined"
        elif kind == 4 and pos < len(payload):
            value = payload[pos]; pos += 1; resolved = {"register": value}
        elif kind == 5 and pos < len(payload):
            value = bool(payload[pos]); pos += 1; resolved = value
        elif kind == 6 and pos + 8 <= len(payload):
            raw = payload[pos:pos+8]; pos += 8
            value = struct.unpack("<d", raw[4:8] + raw[0:4])[0]; resolved = value
        elif kind == 7 and pos + 4 <= len(payload):
            value = struct.unpack_from("<i", payload, pos)[0]; pos += 4; resolved = value
        elif kind == 8 and pos < len(payload):
            value = payload[pos]; pos += 1; resolved = pool[value] if value < len(pool) else None
        elif kind == 9 and pos + 2 <= len(payload):
            value = struct.unpack_from("<H", payload, pos)[0]; pos += 2; resolved = pool[value] if value < len(pool) else None
        else:
            break
        out.append({"type": kind, "value": value, "resolved": resolved})
    return out

def parse_action_block(buf: bytes, base: int = 0, inherited_pool: list[str] | None = None) -> list[dict[str, Any]]:
    pos = 0
    pool: list[str] = list(inherited_pool or [])
    out: list[dict[str, Any]] = []
    while pos < len(buf):
        start = pos
        op = buf[pos]; pos += 1
        if op == 0:
            out.append({"opcode": 0, "name": "End", "offset": base + start})
            break
        length = 0
        if op >= 0x80:
            if pos + 2 > len(buf):
                break
            length = struct.unpack_from("<H", buf, pos)[0]; pos += 2
        if pos + length > len(buf):
            break
        payload = buf[pos:pos+length]; pos += length
        rec: dict[str, Any] = {"opcode": op, "name": ACTION_NAMES.get(op, f"Op_{op:02X}"), "offset": base + start, "payload_length": length}
        if op == 0x88 and len(payload) >= 2:
            count = struct.unpack_from("<H", payload, 0)[0]
            p, values = 2, []
            for _ in range(count):
                s, p = cstr(payload, p); values.append(s)
            pool = values
            rec["constants"] = values
        elif op == 0x96:
            rec["values"] = parse_push(payload, pool)
        elif op == 0x87 and payload:
            rec["register"] = payload[0]
        elif op in (0x9B, 0x8E):
            p = 0
            fn_name, p = cstr(payload, p)
            if p + 2 <= len(payload):
                nparams = struct.unpack_from("<H", payload, p)[0]; p += 2
                params = []
                if op == 0x8E and p + 3 <= len(payload):
                    rec["register_count"] = payload[p]; p += 1
                    rec["flags"] = struct.unpack_from("<H", payload, p)[0]; p += 2
                    for _ in range(nparams):
                        if p >= len(payload): break
                        reg = payload[p]; p += 1
                        name, p = cstr(payload, p)
                        params.append({"register": reg, "name": name})
                else:
                    for _ in range(nparams):
                        name, p = cstr(payload, p)
                        params.append({"name": name})
                if p + 2 <= len(payload):
                    size = struct.unpack_from("<H", payload, p)[0]
                    rec["function_name"] = fn_name
                    rec["parameters"] = params
                    rec["code_size"] = size
                    if pos + size <= len(buf):
                        rec["body"] = parse_action_block(buf[pos:pos+size], base + pos, pool)
                        pos += size
        elif op == 0x94 and len(payload) >= 2:
            size = struct.unpack_from("<H", payload, 0)[0]
            rec["code_size"] = size
            if pos + size <= len(buf):
                rec["body"] = parse_action_block(buf[pos:pos+size], base + pos, pool)
                pos += size
        out.append(rec)
    return out

def walk_actions(actions: list[dict[str, Any]]):
    for action in actions:
        yield action
        yield from walk_actions(action.get("body", []))

def resolved_push_strings(action: dict[str, Any]) -> list[str]:
    return [v["resolved"] for v in action.get("values", []) if isinstance(v.get("resolved"), str)]

def infer_methods(actions: list[dict[str, Any]], class_name: str) -> list[dict[str, Any]]:
    simple = class_name.rsplit(".", 1)[-1]
    methods = []
    for i, action in enumerate(actions):
        if action["name"] not in ("DefineFunction", "DefineFunction2"):
            continue
        assigned = action.get("function_name") or ""
        if not assigned and i and actions[i-1]["name"] == "Push":
            strings = resolved_push_strings(actions[i-1])
            if strings:
                assigned = strings[-1]
        if not assigned:
            continue
        body = action.get("body", [])
        ops = Counter(a["name"] for a in walk_actions(body))
        params = [p.get("name", "") for p in action.get("parameters", [])]
        methods.append({
            "name": "<constructor>" if assigned == simple else assigned,
            "assigned_name": assigned,
            "parameters": params,
            "code_size": action.get("code_size", 0),
            "action_count": sum(ops.values()),
            "opcode_counts": dict(sorted(ops.items())),
        })
    seen, unique = set(), []
    for method in methods:
        key = (method["name"], tuple(method["parameters"]), method["code_size"])
        if key not in seen:
            seen.add(key)
            unique.append(method)
    return unique

def analyze(path: Path) -> dict[str, Any]:
    raw = path.read_bytes()
    logical, compression, version, declared = logical_swf(raw)
    header_end = rect_end(logical)
    frame_rate_raw = struct.unpack_from("<H", logical, header_end)[0]
    frame_count = struct.unpack_from("<H", logical, header_end + 2)[0]
    tags = parse_tags(logical, header_end + 4)
    flat = list(flatten_tags(tags))
    exports: dict[int, str] = {}
    for tag in flat:
        if tag["code"] == 56:
            exports.update(export_assets(logical, tag))

    streams, classes = [], []
    total_ops = Counter()
    endpoints, string_pool = set(), set()
    for tag in flat:
        kind, cid, start, body = None, None, None, None
        if tag["code"] == 12:
            kind, start = "DoAction", tag["data_offset"]
            body = logical[start:tag["end_offset"]]
        elif tag["code"] == 59 and tag["data_offset"] + 2 <= tag["end_offset"]:
            kind, cid = "DoInitAction", struct.unpack_from("<H", logical, tag["data_offset"])[0]
            start = tag["data_offset"] + 2
            body = logical[start:tag["end_offset"]]
        if body is None:
            continue
        actions = parse_action_block(body, start)
        ops = Counter(a["name"] for a in walk_actions(actions))
        total_ops.update(ops)
        strings = []
        for action in walk_actions(actions):
            strings.extend(action.get("constants", []))
            strings.extend(resolved_push_strings(action))
        string_pool.update(strings)
        endpoints.update(s for s in strings if re.search(r"(^|/)\w[\w./-]*\.php(?:\?|$)", s, re.I))
        export_name = exports.get(cid) if cid is not None else None
        stream_functions = []
        for i, action in enumerate(actions):
            if action["name"] not in ("DefineFunction", "DefineFunction2"):
                continue
            assigned = action.get("function_name") or ""
            if not assigned and i and actions[i-1]["name"] == "Push":
                names = resolved_push_strings(actions[i-1])
                assigned = names[-1] if names else ""
            if assigned:
                stream_functions.append(assigned)
        streams.append({
            "kind": kind, "character_id": cid, "export_name": export_name, "offset": start,
            "owner_sprite_id": tag.get("owner_sprite_id"), "frame_index": tag.get("frame_index", 0),
            "action_count": sum(ops.values()), "opcode_counts": dict(sorted(ops.items())),
            "defined_functions": stream_functions,
            "endpoint_strings": sorted({s for s in strings if re.search(r"(^|/)\\w[\\w./-]*\\.php(?:\\?|$)", s, re.I)}),
        })
        if kind == "DoInitAction" and export_name and export_name.startswith("__Packages."):
            class_name = export_name[len("__Packages."):]
            methods = infer_methods(actions, class_name)
            classes.append({
                "character_id": cid, "export_name": export_name, "class_name": class_name,
                "is_poptropica": class_name.startswith("com.poptropica."),
                "action_count": sum(ops.values()), "method_count": len(methods), "methods": methods,
                "endpoint_strings": sorted({s for s in strings if re.search(r"(^|/)\w[\w./-]*\.php(?:\?|$)", s, re.I)}),
            })

    classes.sort(key=lambda c: c["class_name"])
    tag_counts = Counter(tag["code"] for tag in flat)
    return {
        "schema_version": 1,
        "source": {"name": path.name, "size_bytes": len(raw), "sha256": hashlib.sha256(raw).hexdigest()},
        "swf": {
            "version": version, "compression": compression, "declared_uncompressed_length": declared,
            "actual_uncompressed_length": len(logical), "frame_rate": frame_rate_raw / 256.0,
            "frame_count": frame_count, "recursive_tag_count": len(flat),
            "define_sprite_count": tag_counts[39], "export_assets_tag_count": tag_counts[56],
        },
        "avm1": {
            "do_action_stream_count": sum(1 for s in streams if s["kind"] == "DoAction"),
            "do_init_action_stream_count": sum(1 for s in streams if s["kind"] == "DoInitAction"),
            "action_count": sum(total_ops.values()), "opcode_counts": dict(sorted(total_ops.items())),
            "exported_class_count": len(classes), "poptropica_class_count": sum(c["is_poptropica"] for c in classes),
            "class_method_count": sum(c["method_count"] for c in classes), "unique_string_count": len(string_pool),
            "endpoint_strings": sorted(endpoints), "action_streams": streams, "classes": classes,
        },
    }

def main() -> None:
    ap = argparse.ArgumentParser(description="Deterministic AVM1/AS2 census for Poptropica SWFs")
    ap.add_argument("swf", nargs="+", type=Path)
    ap.add_argument("-o", "--output", type=Path)
    args = ap.parse_args()
    docs = [analyze(p) for p in args.swf]
    result: Any = docs[0] if len(docs) == 1 else {"schema_version": 1, "files": docs}
    payload = json.dumps(result, indent=2, sort_keys=True, ensure_ascii=False) + "\n"
    if args.output:
        args.output.parent.mkdir(parents=True, exist_ok=True)
        args.output.write_text(payload, encoding="utf-8")
    else:
        print(payload, end="")

if __name__ == "__main__":
    main()
