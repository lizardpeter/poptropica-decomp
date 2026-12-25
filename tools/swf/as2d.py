#!/usr/bin/env python3
"""ActionScript 2 decompiler: the mirror image of as2c.py.

    python3 tools/swf/as2d.py <original.tsv from tools/swf/Extract.java> <movie> <script>

It knows exactly the patterns Macromedia's compiler wrote, so it recovers things general decompilers lose: switch, else
after return, casts, variables set to undefined. Byte code that does not follow the patterns is an error.
"""
import re
import struct
import sys

from as2c import LEVEL, PROPERTIES, RESERVED, Code, Error, count_registers

IDENTIFIER = re.compile(r"[A-Za-z_$\u00a7][\w$]*\Z")
BINARY = {0x47: "+", 0x21: "add", 0x0B: "-", 0x0C: "*", 0x0D: "/", 0x3F: "%", 0x49: "==", 0x66: "===", 0x48: "<", 0x67: ">", 0x60: "&",
          0x61: "|", 0x62: "^", 0x63: "<<", 0x64: ">>", 0x65: ">>>", 0x54: "instanceof", 0x10: "and", 0x11: "or"}
TURNED = {"==": "!=", "===": "!==", ">": "<=", "<": ">="}
VALUES = {v: k for k, v in Code.VALUES.items()}
ACTIONS = {v: k for k, v in Code.ACTIONS.items()}
BARE = ("function", "lambda")


class Ins:
    __slots__ = ("op", "data", "items", "target", "at", "parts")


def read(b, encoding):
    """Instructions with jump targets as instruction numbers. One entry per pushed item, so pushes need no splitting."""
    u16 = lambda p: struct.unpack_from("<H", b, p)[0]
    out, where, p, pool, starts = [], {}, 0, [], []
    ends = {}
    while p < len(b):
        where[p] = len(out)
        op = b[p]
        end = p + 1 if op < 0x80 else p + 3 + u16(p + 1)
        data = b[p + 3:end]
        if op == 0x88:
            pool = [s.decode(encoding, "surrogateescape") for s in data[2:].split(b"\0")[:u16(p + 3)]]
            if out:
                raise Error("second constant pool")
        elif op == 0x96:
            q = p + 3
            while q < end:
                i = Ins()
                i.op, i.at = 0x96, p
                t = b[q]
                if t == 0:
                    e = b.index(0, q + 1)
                    i.data, q = ("string", b[q + 1:e].decode(encoding, "surrogateescape")), e + 1
                else:
                    n = {1: 5, 2: 1, 3: 1, 4: 2, 5: 2, 6: 9, 7: 5, 8: 2, 9: 3}[t]
                    v, q = b[q + 1:q + n], q + n
                    i.data = (("null",) if t == 2 else ("undefined",) if t == 3 else ("float", int(struct.unpack("<f", v)[0])) if t == 1 else ("register", v[0]) if t == 4
                              else ("bool", v[0]) if t == 5 else ("number", struct.unpack("<d", v[4:] + v[:4])[0]) if t == 6
                              else ("number", struct.unpack("<i", v)[0]) if t == 7
                              else ("string", pool[v[0] if t == 8 else struct.unpack("<H", v)[0]]))
                    if t == 6 and i.data[1] == 0:
                        i.data = ("number", 0)
                    elif t == 7 and i.data[1] == 0:
                        raise Error("integer zero")
                out.append(i)
        else:
            i = Ins()
            i.op, i.data, i.at, i.target = op, data, p, None
            if op in (0x99, 0x9D):
                i.target = end + struct.unpack("<h", data)[0]
            elif op in (0x94, 0x9B, 0x8E):
                i.target = end + struct.unpack("<H", data[-2:])[0]
            elif op == 0x8F:
                sizes = struct.unpack_from("<HHH", data, 1)
                i.parts = [end + sum(sizes[:n + 1]) for n in range(3)]
            out.append(i)
        p = end
    where[len(b)] = len(out)
    # In a class of more than 32 KB the jump over it takes two steps: undo that
    for k, i in enumerate(out[:-1]):
        j = out[k + 1]
        if i.op == j.op == 0x99 and i.target == j.at + 5 and j.target - j.at > 5:
            for x in out[:k]:
                if x.op == 0x9D and x.target == j.at and j.at - x.at > 30000:
                    x.target = j.target
                    del out[k:k + 2]
                    moved = {a: n if n <= k else n - 2 for a, n in where.items()}
                    return resolve(out, moved)
    return resolve(out, where)


def resolve(out, where):
    for i in out:
        if i.op == 0x8F:
            if any(t not in where for t in i.parts):
                raise Error("try outside")
            i.parts = [where[t] for t in i.parts]
        if i.op != 0x96 and i.target is not None:
            if i.target not in where:
                raise Error("jump outside")
            i.target = where[i.target]
    return out


class Decompiler:
    def __init__(self, code, version, encoding="utf-8"):
        self.i, self.version, self.encoding = code, version, encoding
        self.started = {}  # loops being read: their start and end
        self.back = {}  # loop starts: the jumps back to each
        for k, x in enumerate(code):
            if x.op in (0x99, 0x9D) and x.target <= k:
                self.back.setdefault(x.target, []).append(k)
        self.names, self.exits, self.r0, self.failed, self.leave = {}, [], None, set(), None

    def op(self, k):
        return self.i[k].op if k < len(self.i) else None

    def register(self, n):
        return ("name", self.names.get(n) or f"_loc{n}_")

    # blocks
    def block(self, k, end, leftover=False):
        """Statements of the instructions k..end. With `leftover` the values still on the stack are returned as well."""
        out, stack = [], []
        while k < end:
            k = self.step(k, end, out, stack)
        if k != end:
            raise Error("block does not end where it should")
        if leftover:
            return out, stack
        if stack:
            raise Error("values left on the stack")
        return out

    def value(self, k, end):
        """The instructions k..end as one expression."""
        if (k, end) in self.failed:
            raise Error("not an expression")
        try:
            out, stack = self.block(k, end, True)
            if out or len(stack) != 1:
                raise Error("not an expression")
        except (Error, IndexError):
            self.failed.add((k, end))
            raise
        return stack[0]

    def step(self, k, end, out, stack):
        x = self.i[k]
        if k in self.back and self.is_unwind(k) and not stack:
            # return or break out of for..in: the names not visited yet are taken off the stack, for each such loop
            n = sum(e[2] == "forin" for e in self.exits)
            j, times = k + 4, 1
            while j in self.back and self.is_unwind(j):
                j, times = j + 4, times + 1
            self.unwound = n, times, j
            return j
        if k in self.back:
            inner = self.started.get(k)
            ends = [e for e in self.back[k] if e < end and (inner is None or e < inner and self.op(e) == 0x9D)]
            if ends:
                self.started[k] = ends[-1]
                try:
                    return self.loop(k, end, out, stack, ends[-1])
                finally:
                    self.started[k] = inner
            if inner is None:
                raise Error("loop past the end of its block")
        op = x.op
        if op == 0x96:
            if x.data[0] == "register":
                if x.data[1] == 0:
                    if self.r0 is None:
                        raise Error("register 0")
                    stack.append(self.r0)
                    self.r0 = None
                else:
                    stack.append(self.register(x.data[1]))
            else:
                stack.append(x.data)
            return k + 1
        if op == 0x4C:
            return self.logic(k, stack)
        if op == 0x9D:
            return self.condition(k, end, out, stack)
        if op == 0x99:
            return self.jump(k, out, stack)
        if op == 0x55 or op == 0x46:
            return self.forin(k, out, stack)
        if op == 0x87:
            n = x.data[0]
            if n:
                stack.append(("set", self.register(n), stack.pop()))
            elif self.is_case(k):
                return self.switch(k, end, out, stack, True)
            else:
                stack.append(("kept", stack.pop()))
            return k + 1
        if op in (0x8E, 0x9B):
            return self.function(k, out, stack)
        if op == 0x94:
            e = stack.pop()
            out.append(("with", e, self.block(k + 1, x.target)))
            return x.target
        if op == 0x8F:
            return self.attempt(k, out, stack)
        if op in BINARY:
            b, a = stack.pop(), stack.pop()
            stack.append(("binary", BINARY[op], a, b))
            if op == 0x66 and self.op(k + 1) == 0x9D and not self.is_choice(k + 1):
                return self.switch(k, end, out, stack, False)
            return k + 1
        self.simple(k, out, stack)
        if op in (0x8C, 0x81) and self.op(k + 1) == 0x06:
            f = out.pop()
            out.append(("expr", ("call", ("name", "gotoAndPlay"), f[1][2])))
            return k + 2
        return k + 1

    def attempt(self, k, out, stack):
        """try with catch(e), or with one or more catch(e:Type), which test the type of what register 0 holds."""
        x = self.i[k]
        flags, (first, end, last) = x.data[0], x.parts
        leaves = lambda at: self.op(at) == 0x99 and self.i[at].target == end
        if flags not in (1, 5) or last != end or not leaves(first - 1) or flags == 5 and x.data[7:] != b"\0":
            raise Error("form of try")
        body, catches = self.block(k + 1, first - 1), []
        if flags == 1:
            name = x.data[7:-1].decode(self.encoding, "surrogateescape")
            catches.append(("item", name, None, self.block(first, end)))
        else:
            p, r0 = first, ("register", 0)
            while [self.op(p), self.op(p + 1)] != [0x96, 0x2A] or self.i[p].data != r0:
                q = p
                while self.op(q + 1) != 0x2B:
                    if q >= end:
                        raise Error("catch without a type")
                    q += 1
                shape = [self.op(q + n) for n in range(9)]
                if shape != [0x96, 0x2B, 0x4C, 0x96, 0x49, 0x9D, 0x96, 0x4D, 0x3C] or self.i[q].data != r0 or \
                        self.i[q + 3].data != ("null",):
                    raise Error("form of catch")
                kind, e = [], self.value(p, q)
                while e[0] == "member":
                    kind.insert(0, e[2])
                    e = e[1]
                other = self.i[q + 5].target
                if e[0] != "name" or not leaves(other - 1) or self.op(other) != 0x17:
                    raise Error("form of catch")
                catches.append(("item", self.i[q + 6].data[1], [e[1], *kind], self.block(q + 9, other - 1)))
                p = other + 1
            if p + 2 != end:
                raise Error("end of catch")
        self.statement(("try", body, catches, None), out, stack)
        return end

    def is_unwind(self, k):
        return [self.op(k + n) for n in range(4)] == [0x96, 0x49, 0x12, 0x9D] and self.i[k].data == ("null",) and \
            self.i[k + 3].target == k

    def statement(self, s, out, stack):
        """A finished statement. In the middle of an expression only x++ and x-- can be one."""
        if not stack:
            out.append(s)
        elif s[0] == "expr" and s[1][0] == "after" and stack[-1] == s[1][1]:
            stack[-1] = s[1]
        else:
            raise Error("statement inside an expression")

    def assigned(self, target, v, out, stack, kind="set"):
        kept = v[0] == "kept"
        if kept:
            v = v[1]
        if v[0] in ("inc", "dec"):
            if v[1] != target:
                raise Error("increment of something else")
            e = ("before" if kept else "after", target, "++" if v[0] == "inc" else "--")
        else:
            e = ("set", target, v)
        if kept:
            self.r0 = e
        elif kind == "var":
            if e[0] != "set":
                raise Error("var with ++")
            self.statement(("var", [("item", target[1], v)]), out, stack)
        else:
            self.statement(("expr", e), out, stack)

    def variable(self, e):
        if e[0] == "string" and IDENTIFIER.match(e[1]) and e[1] not in RESERVED:
            return ("name", e[1])
        return None

    def arguments(self, stack):
        n = stack.pop()
        if n[0] != "number":
            raise Error("argument count")
        return [stack.pop() for _ in range(n[1])]

    def member(self, e, n):
        if n[0] == "string" and IDENTIFIER.match(n[1]):
            return ("member", e, n[1])
        return ("index", e, n)

    def call(self, name, *args):
        return ("call", ("name", name), list(args))

    def simple(self, k, out, stack):
        x = self.i[k]
        op, pop = x.op, stack.pop
        words = [s.decode(self.encoding, "surrogateescape") for s in x.data.split(b"\0")[:-1]] if op in (0x83, 0x8C) else []
        if op == 0x17 and not stack and out and out[-1][0] == "return" and out[-1][1]:
            out[-1] = ("setter_end", out[-1][1])
        elif op == 0x17:
            e = pop()
            if e[0] == "set" and e[1][0] == "name" and e[2][0] in ("inc", "dec"):
                if e[2][1] != e[1]:
                    raise Error("increment of something else")
                e = ("after", e[1], "++" if e[2][0] == "inc" else "--")
            self.statement(("expr", e), out, stack)
        elif op == 0x1C:
            e = pop()
            stack.append(self.variable(e) or self.call("eval", e))
        elif op == 0x1D:
            v, n = pop(), pop()
            if self.variable(n):
                self.assigned(self.variable(n), v, out, stack)
            else:
                self.statement(("expr", self.call("set", n, v)), out, stack)
        elif op == 0x3C:
            v, n = pop(), pop()
            if n[0] == "string" and re.fullmatch(r"\w+:\w+", n[1]):
                self.statement(("var", [("item", n[1], v)]), out, stack)
                return
            if not self.variable(n):
                raise Error("name of a local variable")
            self.assigned(self.variable(n), v, out, stack, "var")
        elif op == 0x41:
            self.statement(("var", [("item", pop()[1], None)]), out, stack)
        elif op == 0x4E:
            n = pop()
            stack.append(self.member(pop(), n))
        elif op == 0x4F:
            v, n = pop(), pop()
            self.assigned(self.member(pop(), n), v, out, stack)
        elif op == 0x3D:
            n = pop()
            if n[0] == "name":  # eval("f")()
                n = self.call("eval", ("string", n[1]))
            elif not self.variable(n):
                raise Error(f"call of {n}")
            stack.append(("call", self.variable(n) or n, self.arguments(stack)))
        elif op == 0x52:
            n, e = pop(), pop()
            f = e if n == ("undefined",) else self.member(e, n)
            stack.append(("call", f, self.arguments(stack)))
        elif op == 0x40:
            n = pop()
            if not self.variable(n) and n[0] != "lambda":
                raise Error("new of an expression")
            stack.append(("new", self.variable(n) or n, self.arguments(stack)))
        elif op == 0x53:
            n, e = pop(), pop()
            stack.append(("new", self.member(e, n), self.arguments(stack)))
        elif op == 0x42:
            stack.append(("array", self.arguments(stack)))
        elif op == 0x43:
            n, pairs = pop(), []
            for _ in range(n[1]):
                v, key = pop(), pop()
                if key[0] != "string":
                    raise Error("object key")
                pairs.insert(0, ("item", key[1], v))
            stack.append(("object", pairs))
        elif op == 0x12:
            stack.append(("not", pop()))
        elif op in (0x50, 0x51):
            stack.append(("inc" if op == 0x50 else "dec", pop()))
        elif op == 0x44:
            stack.append(("typeof", pop()))
        elif op in VALUES:
            stack.append(self.call(VALUES[op], pop()))
        elif op == 0x34:
            stack.append(self.call("getTimer"))
        elif op == 0x2B:
            e, kind = pop(), pop()
            stack.append(("cast", kind, e))
        elif op == 0x3A:
            n = pop()
            stack.append(("delete", self.member(pop(), n)))
        elif op == 0x3B:
            n = pop()
            stack.append(("delete", self.variable(n) or n))
        elif op == 0x3E:
            e = pop()
            self.statement(("return", None if e == ("undefined",) else e), out, stack)
        elif op == 0x2A:
            self.statement(("throw", pop()), out, stack)
        elif op == 0x22:
            n, e = pop(), pop()
            p = ("name", PROPERTIES[n[1]])
            stack.append(p if e == ("string", "") else self.call("getProperty", e, p))
        elif op == 0x23:
            v, n, e = pop(), pop(), pop()
            if (n[0] == "float") == (e == ("string", "")):
                raise Error("float for a property")
            p = ("name", PROPERTIES[n[1]])
            if e == ("string", ""):
                self.assigned(p, v, out, stack)
            else:
                self.statement(("expr", self.call("setProperty", e, p, v)), out, stack)
        elif op == 0x26:
            self.statement(("expr", self.call("trace", pop())), out, stack)
        elif op in ACTIONS:
            self.statement(("expr", self.call(ACTIONS[op])), out, stack)
        elif op == 0x81:
            self.statement(("expr", self.call("gotoAndStop", ("number", struct.unpack("<H", x.data)[0] + 1))), out, stack)
        elif op == 0x8C:
            self.statement(("expr", self.call("gotoAndStop", ("string", words[0]))), out, stack)
        elif op == 0x9F and x.data in (b"\0", b"\1"):
            self.statement(("expr", self.call("gotoAndPlay" if x.data[0] else "gotoAndStop", pop())), out, stack)
        elif op == 0x83:
            name = "fscommand" if words[0].startswith("FSCommand:") else "getURL"
            words[0] = words[0].removeprefix("FSCommand:")
            self.statement(("expr", self.call(name, *[("string", w) for w in words if w or w is words[0]])), out, stack)
        elif op == 0x9A and x.data == b"\0":
            b, a = pop(), pop()
            name = "getURL"
            if a[0] == "string" and a[1].startswith("FSCommand:"):
                name, a = "fscommand", ("string", a[1][10:])
            elif a[0] == "binary" and a[1] == "add" and a[2] == ("string", "FSCommand:"):
                name, a = "fscommand", a[3]
            self.statement(("expr", self.call(name, a, b)), out, stack)
        elif op == 0x9A and x.data[0] & 0x80:
            b, a = pop(), pop()
            method = {0: [], 1: [("string", "GET")], 2: [("string", "POST")]}[x.data[0] & 3]
            name = "loadVariables"
            if not x.data[0] & 0x40:  # into a level instead of a clip
                level = re.fullmatch(r"_level(0|[1-9]\d*)", b[1]) if b[0] == "string" else None
                if not level:
                    raise Error("level of loadVariablesNum")
                name, b = "loadVariablesNum", ("number", int(level[1]))
            self.statement(("expr", self.call(name, a, b, *method)), out, stack)
        elif op == 0x9A and x.data in (b"\1", b"\2"):
            b, a = pop(), pop()
            self.statement(("expr", self.call("getURL", a, b, ("string", ("GET", "POST")[x.data[0] - 1]))), out, stack)
        elif op == 0x9A and x.data == b"\x40":
            b, a = pop(), pop()
            self.statement(("expr", self.call("unloadMovie", b) if a == ("string", "") else self.call("loadMovie", a, b)),
                           out, stack)
        elif op == 0x25:
            self.statement(("expr", self.call("removeMovieClip", pop())), out, stack)
        elif op == 0x24:
            d, b, a = pop(), pop(), pop()
            if d[0] != "binary" or d[2] != ("number", 16384):
                raise Error("depth of duplicateMovieClip")
            self.statement(("expr", self.call("duplicateMovieClip", a, b, d[3])), out, stack)
        elif op == 0x27:
            a, lock, limits = pop(), pop(), pop()
            more = [pop() for _ in range(4)][::-1] if limits != ("number", 0) else []
            self.statement(("expr", self.call("startDrag", a, *([lock] if more or lock != ("number", 0) else []), *more)),
                           out, stack)
        elif op == 0x69:
            b, a = pop(), pop()
            self.statement(("extends", a, b), out, stack)
        elif op == 0x2C:
            c = pop()
            self.statement(("implements", c, self.arguments(stack)[::-1]), out, stack)
        else:
            raise Error(f"instruction {op:02X}")

    # control flow
    def logic(self, k, stack):
        """a; dup; [not]; if end; pop; b; end:"""
        a = stack.pop()
        op = "||" if self.op(k + 1) == 0x9D else "&&"
        j = k + (1 if op == "||" else 2)
        if self.op(j) != 0x9D or self.op(j + 1) != 0x17 or op == "&&" and self.op(k + 1) != 0x12:
            raise Error("dup")
        end = self.i[j].target
        stack.append(("binary", op, a, self.value(j + 2, end)))
        return end

    def is_choice(self, k):
        """Is the `if` at k the start of a ? b : c, coded as a; if b; c; jump end; b; end:"""
        t = self.i[k].target
        if t <= k + 1 or self.op(t - 1) != 0x99 or self.i[t - 1].target <= t or self.i[t - 1].target == self.leave:
            return False
        saved = self.r0
        try:
            self.value(k + 1, t - 1)
            self.value(t, self.i[t - 1].target)
            return True
        except (Error, IndexError):
            return False
        finally:
            self.r0 = saved

    def condition(self, k, end, out, stack):
        t, c = self.i[k].target, stack.pop()
        if self.is_choice(k):
            e = self.i[t - 1].target
            other = self.value(k + 1, t - 1)
            stack.append(("choose", c, self.value(t, e), other))
            return e
        if c[0] == "bool":  # the `not` of a constant is worked out by the compiler
            c = ("not", ("bool", 1 - c[1]))
        if c[0] != "not":
            raise Error("if without not")
        if stack:
            raise Error("if inside an expression")
        if t > end:
            raise Error("if past the end of its block")
        c, no, after = c[1], None, t
        # A jump to just behind itself is an empty else, of the innermost statement that ends there
        own = t - 1 > k and self.op(t - 1) == 0x99 and not self.leaves(t - 1) and t <= self.i[t - 1].target <= end
        if own and self.i[t - 1].target == t:
            own = not any(x.op in (0x99, 0x9D) and x.target == t for x in self.i[k + 1:t - 1])
        if own:
            after = self.i[t - 1].target
            yes = self.block(k + 1, t - 1)
            no = self.block(t, after)
        else:
            yes = self.block(k + 1, t)
        out.append(("if", c, yes, no))
        return after

    def leaves(self, k):
        """Is the jump at k a break or continue?"""
        t = self.i[k].target
        for depth, (stop, again, kind, _) in enumerate(reversed(self.exits)):
            if t == stop and depth == 0:
                return "break"
            if again is not None:
                return "continue" if t == again else None
        return None

    def jump(self, k, out, stack):
        if self.i[k].target == self.leave:
            if not self.gives and not stack:
                out.append(("return", None))
                return k + 1
            if len(stack) != 1:
                raise Error("return")
            out.append(("return", stack.pop()))
            return k + 1
        if stack:
            raise Error("jump inside an expression")
        what = self.leaves(k)
        if not what:
            raise Error("jump that is not break or continue")
        out.append((what,))
        return k + 1

    def loop(self, k, end, out, stack, last):
        if stack:
            raise Error("loop inside an expression")
        after = last + 1
        if self.op(last) == 0x9D:  # do..while: the condition starts where a continue goes, or anywhere
            for c in range(last - 1, k - 1, -1):
                if self.i[c].op == 0x96 or c == k:
                    try:
                        e = self.value(c, last)
                    except (Error, IndexError):
                        continue
                    self.exits.append((after, c, "do", k))
                    try:
                        body = self.block(k, c)
                    except (Error, IndexError):
                        continue
                    finally:
                        self.exits.pop()
                    out.append(("do", e, body))
                    return after
            raise Error("do..while")
        # while: the first `if` that leaves the loop ends the condition
        cond, start = None, k
        for c in range(k, last):
            if self.i[c].op == 0x9D and self.i[c].target == after and self.i[c - 1].op in (0x12, 0x96):
                try:
                    cond, start = self.value_from(k, c), c + 1
                except (Error, IndexError):
                    cond = None
                break
        jumps = sorted({x.target for x in self.i[start:last] if x.op == 0x99 and start < x.target <= last}, reverse=True)
        for again in [k, *jumps]:  # a continue in a for loop goes to its step
            self.exits.append((after, again, "loop", k))
            try:
                if again == k:
                    s = ("while", cond or ("bool", 1), self.block(start, last))
                    if cond is None:
                        s = ("for", [], None, [], s[2])
                else:
                    body, step = self.block(start, again), self.block(again, last)
                    if not all(x[0] == "expr" for x in step) or not step:
                        raise Error("step of a for loop")
                    s = ("for", [], cond, step, body)
                out.append(s)
                return after
            except (Error, IndexError) as e:
                problem = e
            finally:
                self.exits.pop()
        raise problem

    def value_from(self, k, c):
        """The condition of a loop that starts at k: the instructions up to the `not` before the `if` at c."""
        self.exits.append((None, None, "none", k))
        try:
            e = self.value(k, c)
        finally:
            self.exits.pop()
        if e[0] == "bool":
            return ("bool", 1 - e[1])
        if e[0] != "not":
            raise Error("loop condition")
        return e[1]

    def forin(self, k, out, stack):
        top = k + 1
        i = self.i
        if [self.op(top + n) for n in range(4)] != [0x87, 0x96, 0x49, 0x9D] or i[top + 1].data != ("null",):
            raise Error("for..in")
        e, end, last = stack.pop(), i[top + 3].target, self.back.get(top, [None])[-1]
        if self.op(k) == 0x46:
            raise Error("enumerate")
        stop = last is not None and last + 1
        if last is not None and end == last + 5 and stop in self.back and self.is_unwind(stop):
            pass  # a break takes the other names off the stack behind the loop
        elif stack or last is None or end != stop:
            raise Error("for..in end")
        p, inner, declared = top + 4, [], False
        self.r0 = ("item name",)
        while not inner:
            declared = self.op(p) == 0x3C
            p = self.step(p, last, inner, stack)
        s = inner[0]
        target = ("name", s[1][0][1]) if s[0] == "var" else s[1][1]
        self.exits.append((stop, top, "forin", top))
        body = self.block(p, last)
        self.exits.pop()
        out.append(("forin", target, declared, e, body))
        return end

    def is_case(self, k):
        """store r0 of a switch: followed by a value, ===, if."""
        for c in range(k + 1, len(self.i)):
            if self.i[c].op == 0x66:
                if self.op(c + 1) != 0x9D:
                    return False
                saved = self.r0
                try:
                    self.value(k + 1, c)
                    return True
                except (Error, IndexError):
                    return False
                finally:
                    self.r0 = saved
            if self.i[c].op in (0x4F, 0x1D, 0x3C, 0x17, 0x99, 0x3E):
                return False
        return False

    def switch(self, k, end, out, stack, several):
        """e; [store r0]; v1; ===; if case1; push r0; v2; ===; if case2; ...; jump default or end; bodies; end:"""
        cases = []
        if several:
            e, k = stack.pop(), k + 1
            while True:
                c = next(c for c in range(k, len(self.i)) if self.i[c].op == 0x66)
                cases.append((self.value(k, c), self.i[c + 1].target))
                k = c + 2
                if self.op(k) == 0x99:
                    break
                if self.op(k) != 0x96 or self.i[k].data != ("register", 0):
                    raise Error("switch")
                k += 1
        else:
            _, _, e, v = stack.pop()
            cases.append((v, self.i[k + 1].target))
            k += 2
            if self.op(k) != 0x99:
                raise Error("switch with one case")
        if stack:
            raise Error("switch inside an expression")
        first, other = k + 1, self.i[k].target
        starts = sorted({t for _, t in cases} | {first})
        if starts[0] != first or other < starts[-1] and other not in starts and other < first:
            raise Error("switch bodies")
        # The end: where the breaks go. Without any break it is the target of the last jump, with no default
        inside = [x.target for x in self.i[first:end] if x.op == 0x99 and x.target is not None]
        ends = sorted({t for t in inside if max(starts[-1], other) <= t <= end} | {other} | {end})
        problem = None
        for stop in ends:
            if stop < starts[-1]:
                continue
            default = other if other != stop else None
            marks = sorted({t for _, t in cases} | ({default} if default is not None else set()))
            self.exits.append((stop, None, "switch", None))
            try:
                items = []
                for n, m in enumerate(marks):
                    body = self.block(m, marks[n + 1] if n + 1 < len(marks) else stop)
                    labels = [v for v, t in cases if t == m] + ([None] if default == m else [])
                    items += [("item", v, []) for v in labels[:-1]] + [("item", labels[-1], body)]
                out.append(("switch", e, items))
                return stop
            except (Error, IndexError) as x:
                problem = x
            finally:
                self.exits.pop()
        raise problem or Error("switch")

    def function(self, k, out, stack):
        x = self.i[k]
        d, q = x.data, x.data.index(0) + 1
        name = d[:q - 1].decode(self.encoding, "surrogateescape")
        n, q = struct.unpack_from("<H", d, q)[0], q + 2
        names, count, flags = {}, 0, None
        if x.op == 0x8E:
            count, flags = d[q], struct.unpack_from("<H", d, q + 1)[0]
            q += 3
            r = 1
            for special, on, _ in Code.PRELOAD:
                if flags & on:
                    names[r] = special
                    r += 1
        params, slots = [], []
        for _ in range(n):
            if x.op == 0x8E:
                slots.append(d[q])
                q += 1
            else:
                slots.append(0)
            e = d.index(0, q)
            params.append(d[q:e].decode(self.encoding, "surrogateescape"))
            if slots[-1]:
                names[slots[-1]] = params[-1]
            q = e + 1
        saved = self.names, self.exits, self.r0, self.leave
        self.names, self.exits, self.r0, self.leave = names, [], None, None
        first, last = k + 1, x.target
        n = self.saved(first, last) if x.op == 0x9B else 0
        if n:  # Flash 6: a function puts back the registers it used
            first, last = first + n, last - 2 * n
            self.leave, self.gives = last, False
            if self.op(x.target - 1) == 0x3E:
                last -= 5
                self.leave, self.gives = last + 1, True
                if self.op(last) != 0x96 or self.i[last].data != ("undefined",):
                    raise Error("end of a function")
        body = self.block(first, last)
        self.names, self.exits, self.r0, self.leave = saved
        hint = [count, *slots]
        if x.op == 0x9B or hint == count_registers(params, body)[0]:
            hint = None
        body = declare(body)
        if name:
            self.statement(("function", name, params, hint, body), out, stack)
        else:
            stack.append(("lambda", params, hint, body))
        return x.target

    def saved(self, first, end):
        """How many registers a Flash 6 function saves: push r1, r2, ...; body; ...; store r2; pop; store r1; pop."""
        if self.op(end - 1) == 0x3E:
            if self.i[end - 2].op != 0x96 or self.i[end - 2].data != ("register", 0):
                return 0
            end -= 2
        n = 0
        while end - 2 * n - 2 >= first and self.op(end - 2 * n - 1) == 0x17 and self.op(end - 2 * n - 2) == 0x87 and \
                self.i[end - 2 * n - 2].data[0] == n + 1:
            n += 1
        while n and [(x.op, x.data) for x in self.i[first:first + n]] != [(0x96, ("register", r + 1)) for r in range(n)]:
            n -= 1
        return n

    # classes
    def script(self):
        end = len(self.i)
        while end and self.op(end - 1) == 0:
            end -= 1
        if len(self.i) - end > 1:
            raise Error("several ends")
        k = self.global_check(0)
        if k:
            try:
                return [self.klass(end)]
            except Error as e:  # not a class after all, or one that is not understood
                self.names = {}
                try:
                    return self.block(0, end)
                except Error:
                    raise e from None
        return self.block(0, end)

    def global_check(self, k):
        """_global.a.b...; not; not; if end: the path and where the `if` is."""
        if self.op(k) != 0x96 or self.i[k].data != ("string", "_global") or self.op(k + 1) != 0x1C:
            return None
        path, k = [], k + 2
        while self.op(k) == 0x96 and self.i[k].data[0] == "string" and self.op(k + 1) == 0x4E:
            path.append(self.i[k].data[1])
            k += 2
        if path and [self.op(k), self.op(k + 1), self.op(k + 2)] == [0x12, 0x12, 0x9D]:
            return path, k + 2
        return None

    def klass(self, end):
        k = 0
        while True:
            path, j = self.global_check(k) or (None, None)
            if path is None:
                raise Error("class check")
            stop = self.i[j].target
            if stop + 1 == end:
                break
            k = stop + 1  # a package
        self.names = {1: "\1class", 2: "\1proto"}
        out, stack = self.block(j + 1, stop, True)
        name, r1, r2 = path[-1], ("name", "\1class"), ("name", "\1proto")
        s = out.pop(0)
        if s[0] != "expr" or s[1][0] != "set" or s[1][1][-1] != name:
            raise Error("class start")
        v = s[1][2]
        base, faces, members, props = None, [], [], {}
        whole = lambda e: self.dotted(e)
        if v[0] == "lambda":
            if v[1:] != ([], None, []) or stack or len(out) > 1:
                raise Error("interface")
            if out:
                base = whole(out[0][2][0])[1:]
            return ("interface", path, base, [], [])
        if v[0] != "set" or v[1] != r1:
            raise Error("class constructor")
        members.append(("method", False, name, v[2][1:]))
        for s in out:
            if s[0] == "extends":
                base = whole(s[2])
            elif s[0] == "implements":
                faces = [whole(f)[1:] for f in s[2]]
            elif s == ("expr", ("set", r2, ("member", r1, "prototype"))):
                pass
            elif s[0] == "expr" and s[1][0] == "set" and s[1][1][0] == "member" and s[1][1][1] in (r1, r2):
                static, n, v = s[1][1][1] == r1, s[1][1][2], s[1][2]
                kind = "var"
                if v[0] == "lambda":
                    kind, v = "method", v[1:]
                    m = re.match(r"__(get|set)__(.+)", n)
                    if m:
                        kind, n = m[1], m[2]
                        props[n] = True
                        if kind == "set":
                            if not v[2] or v[2][-1][0] != "setter_end":
                                raise Error("setter")
                            v = (v[0], v[1], v[2][:-1])  # the compiler adds `return this.x`
                members.append((kind, static, n, v))
            else:
                raise Error("class member")
        if len(stack) != len(props) + 1:
            raise Error("class end")
        return ("class", path, base, faces, members)

    def dotted(self, e):
        out = []
        while e[0] == "member":
            out.insert(0, e[2])
            e = e[1]
        if e[0] != "name":
            raise Error("class name")
        return [e[1], *out]


def declare(body):
    """Turn the first assignment of each register variable, where possible, into a declaration."""
    seen = set()
    out = []
    for s in body:
        if s[0] == "expr" and s[1][0] == "set" and s[1][1][0] == "name" and re.fullmatch(r"_loc\d+_", s[1][1][1]):
            n = s[1][1][1]
            if n not in seen:
                seen.add(n)
                s = ("var", [("item", n, s[1][2])])
        else:
            seen |= set(re.findall(r"'(_loc\d+_)'", repr(s)))
        out.append(s)
    return out


# printing
class Printer:
    ONE = "   "

    def __init__(self):
        self.lines = []

    def quote(self, s):
        out = s.replace("\\", "\\\\").replace('"', '\\"').replace("\n", "\\n").replace("\r", "\\r").replace("\t", "\\t")
        return '"' + re.sub(r"[\x00-\x1f\x7f\x85\u2028\u2029]", lambda m: f"\\u{ord(m[0]):04x}", out) + '"'

    def e(self, e, level=0, depth=0):
        """An expression; in parentheses if it binds less than `level`. Postfix operands ask for 12, unary ones for 11."""
        text, own = getattr(self, "e_" + e[0])(*e[1:], depth=depth)
        return f"({text})" if own < level else text

    def list(self, items, depth):
        return ", ".join(self.e(x, 0.5, depth) for x in items)

    def e_number(self, v, depth):
        if isinstance(v, float):
            if v != v or v in (float("inf"), float("-inf")):
                raise Error("number")
            t = repr(v)
        else:
            t = str(v)
        return t, 11 if t[0] == "-" else 13

    def e_string(self, s, depth):
        return self.quote(s), 13

    def e_bool(self, v, depth):
        return "true" if v else "false", 13

    def e_null(self, depth):
        return "null", 13

    def e_undefined(self, depth):
        return "undefined", 13

    def e_name(self, n, depth):
        return n, 13

    def e_member(self, e, n, depth):
        if n in RESERVED:
            return f"{self.e(e, 12, depth)}[{self.quote(n)}]", 13
        return f"{self.operand(e, depth)}.{n}", 13

    def operand(self, e, depth):
        return f"({self.e(e, 0, depth)})" if e[0] in ("number", "lambda", "object") else self.e(e, 12, depth)

    def e_index(self, e, i, depth):
        return f"{self.operand(e, depth)}[{self.e(i, 0, depth)}]", 13

    def e_call(self, f, a, depth):
        return f"{self.operand(f, depth)}({self.list(a, depth)})", 13

    def e_cast(self, kind, e, depth):
        return f"<{self.e(kind, 12, depth)}>({self.e(e, 0, depth)})", 13

    def e_new(self, f, a, depth):
        t = self.e(f, 12, depth)
        return f"new {f'({t})' if '(' in t and t[0] != '(' else t}({self.list(a, depth)})", 13

    def e_array(self, items, depth):
        return f"[{self.list(items, depth)}]", 13

    def e_object(self, items, depth):
        key = lambda k: k if re.fullmatch(r"[A-Za-z_$][\w$]*", k) else self.quote(k)
        return "{" + ", ".join(f"{key(k)}: {self.e(v, 0.5, depth)}" for _, k, v in items) + "}", 13

    def e_binary(self, op, a, b, depth):
        if op == "-" and a == ("number", 0) and b[0] not in ("number", "binary", "choose", "set", "not"):
            return "-" + self.e(b, 12, depth), 11
        n = LEVEL[op]
        return f"{self.e(a, n, depth)} {op} {self.e(b, n + 0.5, depth)}", n

    def e_not(self, e, depth):
        if e[0] == "binary" and e[1] in TURNED:
            return self.e_binary(TURNED[e[1]], e[2], e[3], depth)
        return "!" + self.e(e, 11, depth), 11

    def e_typeof(self, e, depth):
        return "typeof " + self.e(e, 11, depth), 11

    def e_delete(self, e, depth):
        return "delete " + self.e(e, 11, depth), 11

    def e_choose(self, c, a, b, depth):
        return f"{self.e(c, 1, depth)} ? {self.e(a, 0.5, depth)} : {self.e(b, 0.5, depth)}", 0.5

    def e_set(self, t, v, depth):
        if v[0] in ("inc", "dec") and v[1] == t:
            return self.e_before(t, "++" if v[0] == "inc" else "--", depth)
        if v[0] == "binary" and v[1] in CODES and v[2] == t:
            return f"{self.e(t, 12, depth)} {v[1]}= {self.e(v[3], 0, depth)}", 0.2
        return f"{self.e(t, 12, depth)} = {self.e(v, 0, depth)}", 0.2

    def e_after(self, t, op, depth):
        return self.e(t, 12, depth) + op, 11.5

    def e_inc(self, e, depth):  # p++ on a property: __set__p(__get__p()++)
        if e[0] != "call":
            raise Error("++ of a value")
        return self.e(e, 12, depth) + "++", 11.5

    def e_dec(self, e, depth):
        if e[0] != "call":
            raise Error("-- of a value")
        return self.e(e, 12, depth) + "--", 11.5

    def e_before(self, t, op, depth):
        return op + self.e(t, 12, depth), 11

    def e_lambda(self, params, hint, body, depth):
        inner = Printer()
        inner.block(body, depth)
        return f"function({', '.join(params)}){self.hint(hint)}\n" + "\n".join(inner.lines), 13

    def hint(self, hint):
        return f" /*: {' '.join(map(str, hint))} */" if hint else ""

    def out(self, depth, text):
        self.lines.append(self.ONE * depth + text)

    def block(self, body, depth):
        self.out(depth, "{")
        self.body(body, depth + 1)
        self.out(depth, "}")

    def body(self, body, depth):
        body = list(body)
        while body:
            s = body.pop(0)
            # var i = 0; while(i < n) { ...; i++; } without a continue is a for loop
            if body and body[0][0] == "while" and self.counts(s, body[0]):
                w = body.pop(0)
                s = ("for", [s], w[1], [w[2][-1]], w[2][:-1])
            getattr(self, "s_" + s[0])(*s[1:], depth=depth)

    @staticmethod
    def counts(s, w):
        n = s[1][0][1] if s[0] == "var" and len(s[1]) == 1 and s[1][0][2] else \
            s[1][1][1] if s[0] == "expr" and s[1][0] == "set" and s[1][1][0] == "name" else None
        last = w[2][-1] if w[2] else ("",)
        return n and last[0] == "expr" and last[1][0] in ("after", "set") and last[1][1] == ("name", n) and \
            f"'{n}'" in repr(w[1]) and "('continue',)" not in repr(w[2])

    def simple(self, s, depth):
        if s[0] == "var":
            return "var " + ", ".join(
                n if v is None else f"{n}{' /*: name */' if ':' in n else ''} = {self.e(v, 0, depth)}" for _, n, v in s[1])
        return self.e(s[1], 0, depth)

    def s_expr(self, e, depth):
        t = self.e(e, 0, depth)
        self.out(depth, (f"({t})" if e[0] in ("lambda", "object") else t) + ";")

    def s_var(self, items, depth):
        self.out(depth, self.simple(("var", items), depth) + ";")

    def s_function(self, name, params, hint, body, depth):
        self.out(depth, f"function {name}({', '.join(params)}){self.hint(hint)}")
        self.block(body, depth)

    def s_return(self, e, depth):
        self.out(depth, "return;" if e is None else f"return {self.e(e, 0, depth)};")

    def s_throw(self, e, depth):
        self.out(depth, f"throw {self.e(e, 0, depth)};")

    def s_break(self, depth):
        self.out(depth, "break;")

    def s_continue(self, depth):
        self.out(depth, "continue;")

    def s_if(self, c, yes, no, depth, word="if"):
        self.out(depth, f"{word}({self.e(c, 0, depth)})")
        self.block(yes, depth)
        if no is not None:
            if len(no) == 1 and no[0][0] == "if":
                self.s_if(*no[0][1:], depth=depth, word="else if")
            else:
                self.out(depth, "else")
                self.block(no, depth)

    def s_while(self, c, body, depth):
        self.out(depth, f"while({self.e(c, 0, depth)})")
        self.block(body, depth)

    def s_do(self, c, body, depth):
        self.out(depth, "do")
        self.block(body, depth)
        self.out(depth, f"while({self.e(c, 0, depth)});")

    def s_for(self, first, c, step, body, depth):
        part = lambda x: ", ".join(self.simple(s, depth) for s in x)
        self.out(depth, f"for({part(first)}; {'' if c is None else self.e(c, 0, depth)}; {part(step)})")
        self.block(body, depth)

    def s_forin(self, target, declared, e, body, depth):
        if target[0] != "name":
            raise Error("target of for..in")
        var = "var " if declared or target[1].startswith("_loc") else ""
        self.out(depth, f"for({var}{target[1]} in {self.e(e, 0, depth)})")
        self.block(body, depth)

    def s_switch(self, e, cases, depth):
        self.out(depth, f"switch({self.e(e, 0, depth)})")
        self.out(depth, "{")
        for _, v, body in cases:
            self.out(depth + 1, "default:" if v is None else f"case {self.e(v, 0, depth + 1)}:")
            self.body(body, depth + 2)
        self.out(depth, "}")

    def s_with(self, e, body, depth):
        self.out(depth, f"with({self.e(e, 0, depth)})")
        self.block(body, depth)

    def s_try(self, body, catches, last, depth):
        self.out(depth, "try")
        self.block(body, depth)
        for _, name, kind, inside in catches:
            self.out(depth, f"catch({name}" + (f":{'.'.join(kind)}" if kind else "") + ")")
            self.block(inside, depth)

    def s_interface(self, name, base, faces, members, depth):
        self.out(depth, f"interface {'.'.join(name)}" + (f" extends {'.'.join(base)}" if base else ""))
        self.block([], depth)

    def s_class(self, name, base, faces, members, depth):
        self.out(depth, f"class {'.'.join(name)}" + (f" extends {'.'.join(base)}" if base else "")
                 + (f" implements {', '.join('.'.join(f) for f in faces)}" if faces else ""))
        self.out(depth, "{")
        for kind, static, n, v in sorted(members, key=lambda m: m[0] != "var"):
            word = "static " if static else ""
            if kind == "var":
                self.out(depth + 1, f"{word}var {n} = {self.e(v, 0, depth + 1)};")
            else:
                params, hint, body = v
                self.out(depth + 1, f"{word}function {kind + ' ' if kind != 'method' else ''}{n}({', '.join(params)})"
                         + self.hint(hint))
                self.block(body, depth + 1)
        self.out(depth, "}")


CODES = ("+", "-", "*", "/", "%", "&", "|", "^", "<<", ">>", ">>>")


LINKAGE = re.compile(rb"\x96..\x00([^\0]+)\0\x1c\x96..\x00([^\0]+)\0\x07\x02\0\0\0\x00Object\0\x1c\x96..\x00registerClass\0\x52\x17\0\Z", re.S)


def decompile(b, version=8):
    p = Printer()
    m = LINKAGE.search(b)
    if m:  # added by Flash to connect a library symbol with its class
        b = b[:m.start()] + b"\0"
        p.lines.append(f'#linkage "{m[2].decode()}" {m[1].decode()}')
    p.body(Decompiler(read(b, "utf-8"), version).script(), 0)
    return "\n".join(p.lines) + "\n"


if __name__ == "__main__":
    for line in open(sys.argv[1]):
        movie, script, version, code = line.rstrip("\n").split("\t")
        if (movie, script) == (sys.argv[2], sys.argv[3]):
            print(decompile(bytes.fromhex(code), int(version)), end="")
