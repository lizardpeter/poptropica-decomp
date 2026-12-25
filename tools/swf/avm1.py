#!/usr/bin/env python3
"""ActionScript 1/2 byte code as text, one instruction per line.

    python3 tools/swf/avm1.py <original.tsv from tools/swf/Extract.java> <movie> <script>
"""
import struct
import sys

OPS = {0x00: "end", 0x04: "nextFrame", 0x05: "prevFrame", 0x06: "play", 0x07: "stop", 0x08: "toggleQuality",
       0x09: "stopSounds", 0x0A: "add1", 0x0B: "sub", 0x0C: "mul", 0x0D: "div", 0x0E: "eq1", 0x0F: "lt1", 0x10: "and",
       0x11: "or", 0x12: "not", 0x13: "streq", 0x14: "strlen", 0x15: "substring", 0x17: "pop", 0x18: "toInteger",
       0x1C: "getVar", 0x1D: "setVar", 0x20: "setTarget2", 0x21: "stradd", 0x22: "getProperty", 0x23: "setProperty",
       0x24: "duplicateMovieClip", 0x25: "removeMovieClip", 0x26: "trace", 0x27: "startDrag", 0x28: "stopDrag",
       0x29: "strlt", 0x2A: "throw", 0x2B: "cast", 0x2C: "implements", 0x30: "random", 0x32: "ord", 0x33: "chr",
       0x34: "getTime", 0x3A: "delete", 0x3B: "delete2", 0x3C: "defineLocal", 0x3D: "callFunction", 0x3E: "return",
       0x3F: "mod", 0x40: "new", 0x41: "defineLocal2", 0x42: "initArray", 0x43: "initObject", 0x44: "typeof",
       0x45: "targetPath", 0x46: "enumerate", 0x47: "add", 0x48: "lt", 0x49: "eq", 0x4A: "toNumber", 0x4B: "toString",
       0x4C: "dup", 0x4D: "swap", 0x4E: "getMember", 0x4F: "setMember", 0x50: "inc", 0x51: "dec", 0x52: "callMethod",
       0x53: "newMethod", 0x54: "instanceOf", 0x55: "enumerate2", 0x60: "bitAnd", 0x61: "bitOr", 0x62: "bitXor",
       0x63: "shl", 0x64: "shr", 0x65: "ushr", 0x66: "strictEq", 0x67: "gt", 0x68: "strgt", 0x69: "extends",
       0x81: "gotoFrame", 0x83: "getURL", 0x87: "store", 0x88: "pool", 0x8A: "waitForFrame", 0x8B: "setTarget",
       0x8C: "gotoLabel", 0x8D: "waitForFrame2", 0x8E: "function2", 0x8F: "try", 0x94: "with", 0x96: "push",
       0x99: "jump", 0x9A: "getURL2", 0x9B: "function", 0x9D: "if", 0x9E: "call", 0x9F: "gotoFrame2"}


def disassemble(b):
    u16 = lambda p: struct.unpack_from("<H", b, p)[0]
    at, p = [], 0
    while p < len(b):
        at.append(p)
        p += 1 if b[p] < 0x80 else 3 + u16(p + 1)
    at.append(len(b))
    number = {a: i for i, a in enumerate(at)}
    label = lambda a: f"@{number[a]}" if a in number else f"@?{a}"
    pool, ends, out = [], [], []

    def text(p):
        e = b.index(0, p)
        return b[p:e].decode("latin-1"), e + 1

    for i, p in enumerate(at[:-1]):
        while ends and ends[-1] == p:
            ends.pop()
        pad = "  " * len(ends)
        op, end, q = b[p], at[i + 1], p + 3
        name = OPS.get(op, f"op{op:02X}")
        if op == 0x88:
            pool, q, n = [], p + 5, u16(p + 3)
            for _ in range(n):
                s, q = text(q)
                pool.append(s)
            arg = " " + " | ".join(pool)
        elif op == 0x96:
            items = []
            while q < end:
                t = b[q]
                if t == 0:
                    s, q = text(q + 1)
                    items.append(f"'{s}'")
                    continue
                size = {1: 5, 2: 1, 3: 1, 4: 2, 5: 2, 6: 9, 7: 5, 8: 2, 9: 3}[t]
                v = b[q + 1:q + size]
                items.append({1: lambda: f"{struct.unpack('<f', v)[0]}f", 2: lambda: "null", 3: lambda: "undefined",
                              4: lambda: f"r{v[0]}", 5: lambda: ("false", "true")[v[0]],
                              6: lambda: f"{struct.unpack('<d', v[4:] + v[:4])[0]}d",
                              7: lambda: str(struct.unpack("<i", v)[0]), 8: lambda: f'"{pool[v[0]]}"',
                              9: lambda: f'"{pool[u16(q + 1)]}"'}[t]())
                q += size
            arg = " " + ", ".join(items)
        elif op in (0x99, 0x9D):
            arg = " " + label(end + struct.unpack_from("<h", b, p + 3)[0])
        elif op in (0x8E, 0x9B):
            s, q = text(q)
            n, q = u16(q), q + 2
            extra = ""
            if op == 0x8E:
                flags, extra = u16(q + 1), f" regs={b[q]}"
                extra += "".join(" " + f for k, f in enumerate(("this", "-this", "args", "-args", "super", "-super", "_root",
                                                               "_parent", "_global")) if flags >> k & 1)
                q += 3
            params = []
            for _ in range(n):
                r = f"r{b[q]}:" if op == 0x8E else ""
                q += op == 0x8E
                a, q = text(q)
                params.append(r + a)
            arg = f" {s}({', '.join(params)}){extra}"
            ends.append(end + u16(end - 2))
        elif op == 0x87:
            arg = f" r{b[q]}"
        elif op == 0x94:
            arg = ""
            ends.append(end + u16(p + 3))
        elif op >= 0x80:
            arg = " " + repr(bytes(b[q:end]))[1:]
        else:
            arg = ""
        out.append(f"{i:5} {pad}{name}{arg}")
    return out


if __name__ == "__main__":
    for line in open(sys.argv[1]):
        movie, script, version, code = line.rstrip("\n").split("\t")
        if (movie, script) == (sys.argv[2], sys.argv[3]):
            print("version", version, *disassemble(bytes.fromhex(code)), sep="\n")
