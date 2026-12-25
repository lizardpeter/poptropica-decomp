#!/usr/bin/env python3
"""ActionScript 2 compiler that writes the byte code Macromedia's compiler wrote for this game.

    python3 tools/swf/as2c.py <file.as> [<Flash version>]        prints the byte code as text

The rules were read off the original movies; tests/swf/match.py proves them by comparing every byte. docs/as2c.md
describes them. Source it does not understand is an error, never a guess.
"""
import re
import struct
import sys

TOKEN = re.compile(r'''(?P<skip>[ \t\r\n\ufeff]+|//[^\n]*|/\*(?!:).*?\*/)|(?P<hint>/\*:.*?\*/)|(?P<num>0[xX][0-9a-fA-F]+|(?:\d+\.?\d*|\.\d+)(?:[eE][+-]?\d+)?)
|(?P<name>[A-Za-z_$\u00a7][\w$]*)|(?P<str>"(?:[^"\\]|\\.)*"|'(?:[^'\\]|\\.)*')
|(?P<op>>>>=|<<=|>>=|>>>|===|!==|\+\+|--|\+=|-=|\*=|/=|%=|&=|\|=|\^=|==|!=|<=|>=|&&|\|\||<<|>>|[-+*/%<>=!?:;,.(){}\[\]&|^~@#])''', re.S | re.X)
RESERVED = {"function", "var", "if", "else", "for", "while", "do", "new", "true", "false", "null", "undefined", "return",
            "break", "continue", "switch", "case", "default", "in", "delete", "typeof", "instanceof", "throw", "try",
            "catch", "finally", "with", "class", "extends", "implements", "static", "interface", "void"}
LEVEL = {"||": 1, "&&": 2, "|": 3, "^": 4, "&": 5, "==": 6, "!=": 6, "===": 6, "!==": 6, "<": 7, ">": 7, "<=": 7, ">=": 7,
         "instanceof": 7, "<<": 8, ">>": 8, ">>>": 8, "+": 9, "-": 9, "*": 10, "/": 10, "%": 10,
         "and": 2, "or": 1, "add": 9}
CODE = {"add": 0x21, "and": 0x10, "or": 0x11, "|": 0x61, "^": 0x62, "&": 0x60, "==": 0x49, "===": 0x66, "<": 0x48, ">": 0x67, "instanceof": 0x54, "<<": 0x63,
        ">>": 0x64, ">>>": 0x65, "+": 0x47, "-": 0x0B, "*": 0x0C, "/": 0x0D, "%": 0x3F}
NEGATED = {"!=": "==", "!==": "===", "<=": ">", ">=": "<"}
PROPERTIES = ["_x", "_y", "_xscale", "_yscale", "_currentframe", "_totalframes", "_alpha", "_visible", "_width", "_height",
              "_rotation", "_target", "_framesloaded", "_name", "_droptarget", "_url", "_highquality", "_focusrect",
              "_soundbuftime", "_quality", "_xmouse", "_ymouse"]

class Error(Exception):
    pass


class Parser:
    """Nodes are tuples: (kind, ...)."""

    def __init__(self, text):
        self.t, p, line = [], 0, 1
        while p < len(text):
            m = TOKEN.match(text, p)
            if not m:
                raise Error(f"line {line}: unexpected {text[p]!r}")
            if m.lastgroup != "skip":
                self.t.append((m.lastgroup, m[0], line))
            line += m[0].count("\n")
            p = m.end()
        self.t.append(("end", "", line))
        self.p = 0

    def peek(self, k=0):
        return self.t[min(self.p + k, len(self.t) - 1)]

    def fail(self, what):
        raise Error(f"line {self.peek()[2]}: expected {what}, found {self.peek()[1]!r}")

    def at(self, *v):
        return self.peek()[0] in ("op", "name") and self.peek()[1] in v

    def take(self, *v):
        if self.at(*v):
            self.p += 1
            return self.t[self.p - 1][1]
        return None

    def need(self, v):
        if not self.take(v):
            self.fail(repr(v))

    def name(self):
        kind, v, _ = self.peek()
        if kind != "name":
            self.fail("a name")
        self.p += 1
        return v

    def path(self):
        out = [self.name()]
        while self.take("."):
            out.append(self.name())
        return out

    def program(self):
        out = []
        while self.peek()[0] != "end":
            out.append(self.statement())
        return out

    def block(self):
        self.need("{")
        out = []
        while not self.take("}"):
            out.append(self.statement())
        return out

    def body(self):
        return self.block() if self.at("{") else [self.statement()]

    def function(self):
        """After the name: parameters, an optional register hint, the body."""
        self.need("(")
        params = []
        while not self.take(")"):
            params.append(self.name())
            if self.take(":"):
                self.path()
            if not self.at(")"):
                self.need(",")
        if self.take(":"):
            self.path()
        hint = None
        if self.peek()[0] == "hint":
            hint = [int(x) for x in self.t[self.p][1][3:-2].split()]
            self.p += 1
        return params, hint, self.block()

    def statement(self):
        if self.at("{"):
            return ("group", self.block())
        if self.take(";"):
            return ("group", [])
        if self.at("class", "interface"):
            return self.klass()
        if self.at("function") and self.peek(1)[0] == "name":
            self.p += 1
            return ("function", self.name(), *self.function())
        if self.take("if"):
            self.need("(")
            c = self.expression()
            self.need(")")
            yes = self.body()
            return ("if", c, yes, self.body() if self.take("else") else None)
        if self.take("while"):
            self.need("(")
            c = self.expression()
            self.need(")")
            return ("while", c, self.body())
        if self.take("do"):
            b = self.body()
            self.need("while")
            self.need("(")
            c = self.expression()
            self.need(")")
            self.take(";")
            return ("do", c, b)
        if self.take("for"):
            return self.loop()
        if self.take("switch"):
            self.need("(")
            e = self.expression()
            self.need(")")
            self.need("{")
            cases = []
            while not self.take("}"):
                if self.take("default"):
                    value = None
                else:
                    self.need("case")
                    value = self.expression()
                self.need(":")
                b = []
                while not self.at("case", "default", "}"):
                    b.append(self.statement())
                cases.append(("item", value, b))
            return ("switch", e, cases)
        if self.take("with"):
            self.need("(")
            e = self.expression()
            self.need(")")
            return ("with", e, self.body())
        if self.take("try"):
            b = self.block()
            catches, last = [], None
            while self.take("catch"):
                self.need("(")
                n = self.name()
                kind = self.path() if self.take(":") else None
                self.need(")")
                catches.append(("item", n, kind, self.block()))
            if self.take("finally"):
                last = self.block()
            return ("try", b, catches, last)
        s = self.simple()
        if not self.take(";") and not self.at("}") and self.peek()[0] != "end":
            self.fail("';'")
        return s

    def loop(self):
        self.need("(")
        start = self.p
        declared = bool(self.take("var"))
        if self.peek()[0] == "name" and self.peek(1)[1] == "in" and self.peek(1)[0] == "name":
            n = self.name()
            self.p += 1
            e = self.expression()
            self.need(")")
            return ("forin", ("name", n), declared, e, self.body())
        self.p = start
        first = [] if self.at(";") else self.simples()
        self.need(";")
        c = None if self.at(";") else self.expression()
        self.need(";")
        step = [] if self.at(")") else self.simples()
        self.need(")")
        return ("for", first, c, step, self.body())

    def simples(self):
        out = [self.simple()]
        while self.take(","):
            out.append(self.simple())
        return out

    def simple(self):
        if self.take("var"):
            out = []
            while True:
                n = self.name()
                if self.take(":"):
                    kind = self.path()
                    if self.peek()[0] == "hint":  # Flash 5 syntax: the colon is a part of the name
                        self.p += 1
                        n += ":" + kind[0]
                out.append(("item", n, self.expression() if self.take("=") else None))
                if not self.take(","):
                    return ("var", out)
        if self.take("return"):
            return ("return", None if self.at(";", "}") else self.expression())
        if self.take("break"):
            return ("break",)
        if self.take("continue"):
            return ("continue",)
        if self.take("throw"):
            return ("throw", self.expression())
        return ("expr", self.expression())

    def klass(self):
        interface = self.next_() == "interface"
        name, base, faces, members = self.path(), None, [], []
        while not self.at("{"):
            if self.take("extends"):
                base = self.path()
            else:
                self.need("implements")
                faces.append(self.path())
                while self.take(","):
                    faces.append(self.path())
        self.need("{")
        while not self.take("}"):
            static = False
            while self.at("static", "private", "public", "dynamic"):
                static |= self.next_() == "static"
            if self.take("var"):
                n = self.name()
                if self.take(":"):
                    self.path()
                members.append(("var", static, n, self.expression() if self.take("=") else None))
                self.take(";")
            else:
                self.need("function")
                kind = "method"
                if self.at("get", "set") and self.peek(1)[0] == "name":
                    kind = self.next_()
                n = self.name()
                if interface:
                    self.need("(")
                    while not self.take(")"):
                        self.p += 1
                    if self.take(":"):
                        self.path()
                    self.take(";")
                else:
                    members.append((kind, static, n, self.function()))
        return ("interface" if interface else "class", name, base, faces, members)

    def next_(self):
        self.p += 1
        return self.t[self.p - 1][1]

    # expressions
    def expression(self):
        c = self.binary(0)
        if self.take("?"):
            a = self.expression()
            self.need(":")
            return ("choose", c, a, self.expression())
        if self.at("="):
            self.p += 1
            return ("set", self.target(c), self.expression())
        op = self.take("+=", "-=", "*=", "/=", "%=", "&=", "|=", "^=", "<<=", ">>=", ">>>=")
        if op:
            return ("update", self.target(c), op[:-1], self.expression())
        return c

    def target(self, e):
        if e[0] not in ("name", "member", "index"):
            self.fail("something that can be assigned before '='")
        return e

    def binary(self, level):
        a = self.unary()
        while self.peek()[0] in ("op", "name") and LEVEL.get(self.peek()[1], 0) > level:
            op = self.next_()
            a = ("binary", op, a, self.binary(LEVEL[op]))
        return a

    def unary(self):
        if self.take("!"):
            return ("not", self.unary())
        if self.take("-"):
            if self.peek()[0] == "num":
                e = self.postfix(self.primary())
                return ("number", -e[1]) if e[0] == "number" else ("negative", e)
            return ("negative", self.unary())
        if self.take("+"):
            return ("positive", self.unary())
        if self.take("~"):
            return ("invert", self.unary())
        op = self.take("++", "--")
        if op:
            return ("before", self.target(self.unary()), op)
        for word in ("typeof", "delete", "void"):
            if self.take(word):
                return (word, self.unary())
        return self.postfix(self.primary())

    def arguments(self):
        self.need("(")
        out = []
        while not self.take(")"):
            out.append(self.expression())
            if not self.at(")"):
                self.need(",")
        return out

    def primary(self):
        kind, v, _ = self.peek()
        if kind == "num":
            self.p += 1
            if v[:2] in ("0x", "0X"):
                return ("number", int(v, 16))
            return ("number", float(v) if any(c in v for c in ".eE") else int(v))
        if kind == "str":
            self.p += 1
            return ("string", unescape(v[1:-1]))
        if self.take("true"):
            return ("bool", 1)
        if self.take("false"):
            return ("bool", 0)
        if self.take("null"):
            return ("null",)
        if self.take("undefined"):
            return ("undefined",)
        if self.take("<"):  # <Type>(value): what Flash writes as Type(value), which looks like a call
            kind = ("name", self.name())
            while self.take("."):
                kind = ("member", kind, self.name())
            self.need(">")
            self.need("(")
            e = self.expression()
            self.need(")")
            return ("cast", kind, e)
        if self.take("("):
            e = self.expression()
            self.need(")")
            return ("group_", e) if e[0] in ("set", "update") else e
        if self.take("["):
            out = []
            while not self.take("]"):
                out.append(self.expression())
                if not self.at("]"):
                    self.need(",")
            return ("array", out)
        if self.take("{"):
            out = []
            while not self.take("}"):
                kind, v, _ = self.peek()
                self.p += 1
                key = unescape(v[1:-1]) if kind == "str" else v
                self.need(":")
                out.append(("item", key, self.expression()))
                if not self.at("}"):
                    self.need(",")
            return ("object", out)
        if self.take("function"):
            return ("lambda", *self.function())
        if self.take("new"):
            e = ("name", self.name()) if self.peek()[0] == "name" else self.primary()
            while self.at(".", "["):
                if self.take("."):
                    e = ("member", e, self.name())
                else:
                    self.need("[")
                    e = ("index", e, self.expression())
                    self.need("]")
            return ("new", e, self.arguments() if self.at("(") else [])
        if kind == "name" and v not in RESERVED:
            self.p += 1
            return ("name", v)
        self.fail("an expression")

    def postfix(self, e):
        while True:
            if self.take("."):
                e = ("member", e, self.name())
            elif self.take("["):
                e = ("index", e, self.expression())
                self.need("]")
            elif self.at("("):
                e = ("call", e, self.arguments())
            elif self.at("++", "--"):
                own = e[0] == "call" and e[1][0] == "member" and e[1][2].startswith("__get__")
                e = ("after", e if own else self.target(e), self.next_())
            else:
                return e


def unescape(s):
    plain = {"n": "\n", "r": "\r", "t": "\t", "b": "\b", "f": "\f", "0": "\0"}
    return re.sub(r"\\(x[0-9a-fA-F]{2}|u[0-9a-fA-F]{4}|.)", lambda m: chr(int(m[1][1:], 16)) if len(m[1]) > 1
                  else plain.get(m[1], m[1]), s, flags=re.S)


def used_names(node, out, nested=None):
    """Count names used in a function's own code; names used by functions inside it go to `nested`."""
    if isinstance(node, list):
        for x in node:
            used_names(x, out, nested)
    elif isinstance(node, tuple) and node:
        if node[0] in ("lambda", "function"):
            if nested is not None:
                used_names(node[-1], nested, nested)
            return
        if node[0] == "name":
            out[node[1]] = out.get(node[1], 0) + 1
        for x in node[1:]:
            used_names(x, out, nested)


class Label:
    at = None


def uses_names(t):
    """eval() and with need the variables of a function by name, so it gets no registers."""
    if isinstance(t, tuple) and (t[:2] == ("call", ("name", "eval")) and t[2][0][0] != "string" or t[:1] == ("with",)):
        return True
    return isinstance(t, (tuple, list)) and any(map(uses_names, t))


def own(t):
    """The body of a function without the functions inside it."""
    if isinstance(t, tuple) and t and t[0] in ("function", "lambda"):
        return ()
    return type(t)(map(own, t)) if isinstance(t, (tuple, list)) else t


def count_registers(params, body, known=None):
    """The registers of a function: [how many, one per parameter (0: none)], the special names, and all by name.

    `this` and the like come first. Variables called _loc7_ have the register in their name. Parameters get none if unused or
    needed by a function inside, else the free ones by how often they are used; where Flash chose otherwise, the source
    says so in a comment like /*: 8 3 0 2 */, passed here as `known`.
    """
    used, nested = {}, {}
    used_names(body, used, nested)
    registers = {}
    for special, _, _ in Code.PRELOAD:
        if special in used or special in nested:  # also when only a function inside uses it
            registers[special] = len(registers) + 1
    fixed = {n for n in used if re.fullmatch(r"_loc\d+_", n)} | \
        {v[1] for v in declared(body) if re.fullmatch(r"_loc\d+_", v[1])}
    registers.update((n, int(n[4:-1])) for n in fixed)
    if known:
        slots, count = known[1:], known[0]
    else:
        free = (r for r in range(1, 256) if r not in registers.values())
        wanted = [p for p in dict.fromkeys(params) if p in used and p not in nested]
        order = {p: next(free) for p in sorted(wanted, key=lambda p: -used[p])}
        slots = [order.get(p, 0) for p in params]
        count = max([0, *registers.values(), *slots]) + 1
    if len(slots) != len(params):
        raise Error("register comment does not fit the parameters")
    registers.update((p, r) for p, r in zip(params, slots) if r)
    return [count, *slots], registers


class Code:
    """Instructions before addresses are known: (op, payload), pushes as (0x96, items), jumps as (op, Label)."""

    PRELOAD = [("this", 1, 2), ("arguments", 4, 8), ("super", 16, 32), ("_root", 64, 0), ("_parent", 128, 0),
               ("_global", 256, 0)]

    def __init__(self, version, encoding="utf-8"):
        self.version, self.encoding, self.out = version, encoding, []
        self.registers, self.inside, self.breaks, self.saved, self.leave = {}, False, [], 0, None
        self.within, self.gives = False, True

    # output
    def push(self, *items):
        if self.out and self.out[-1][0] == 0x96:
            self.out[-1][1].extend(items)
        else:
            self.out.append((0x96, list(items)))

    def text(self, s):
        self.push(s)

    def number(self, v):
        if isinstance(v, int) and v and -1 << 31 <= v < 1 << 31:
            self.push(b"\x07" + struct.pack("<i", v))
        else:  # zero, a zero argument count too, is written as a double
            d = struct.pack("<d", v)
            self.push(b"\x06" + d[4:] + d[:4])

    def property(self, name):
        n = PROPERTIES.index(name)
        self.push(b"\x01" + struct.pack("<f", n)) 

    def register(self, n):
        self.push(bytes([4, n]))

    def op(self, code, data=None):
        self.out.append((code, data))

    def store(self, n):
        self.op(0x87, bytes([n]))

    def branch(self, code, label):
        self.out.append((code, label))

    def land(self, label):
        self.out.append(("label", label))

    # expressions
    def expr(self, e):
        getattr(self, "e_" + e[0])(*e[1:])

    def e_number(self, v):
        self.number(v)

    def e_string(self, s):
        self.text(s)

    def e_bool(self, v):
        self.push(bytes([5, v]))

    def e_null(self):
        self.push(b"\x02")

    def e_undefined(self):
        self.push(b"\x03")

    def e_group_(self, e):
        self.expr(e)

    def e_name(self, n):
        if n in self.registers:
            self.register(self.registers[n])
        elif n in PROPERTIES and not self.within:
            self.text("")
            self.number(PROPERTIES.index(n))
            self.op(0x22)
        else:
            self.text(n)
            self.op(0x1C)

    def e_member(self, e, n):
        self.expr(e)
        self.text(n)
        self.op(0x4E)

    def e_index(self, e, i):
        self.expr(e)
        self.expr(i)
        self.op(0x4E)

    def e_binary(self, op, a, b):
        if op in ("&&", "||"):
            end = Label()
            self.expr(a)
            self.op(0x4C)
            if op == "&&":
                self.op(0x12)
            self.branch(0x9D, end)
            self.op(0x17)
            self.expr(b)
            self.land(end)
            return
        self.expr(a)
        self.expr(b)
        self.op(CODE[NEGATED.get(op, op)])
        if op in NEGATED:
            self.op(0x12)

    def e_not(self, e):
        self.expr(e)
        self.op(0x12)

    def e_negative(self, e):
        self.number(0)
        self.expr(e)
        self.op(0x0B)

    def e_positive(self, e):
        self.expr(e)
        self.op(0x4A)

    def e_invert(self, e):
        self.expr(e)
        self.number(-1)
        self.op(0x62)

    def e_typeof(self, e):
        self.expr(e)
        self.op(0x44)

    def e_void(self, e):
        self.expr(e)
        self.op(0x17)
        self.push(b"\x03")

    def e_delete(self, e):
        if e[0] == "name":
            self.text(e[1])
            self.op(0x3B)
        elif e[0] not in ("member", "index"):
            self.expr(e)
            self.op(0x3B)
        else:
            self.expr(e[1])
            self.text(e[2]) if e[0] == "member" else self.expr(e[2])
            self.op(0x3A)

    def e_choose(self, c, a, b):
        # The second value comes first; the condition jumps over it
        yes, end = Label(), Label()
        self.expr(c)
        self.branch(0x9D, yes)
        self.expr(b)
        self.branch(0x99, end)
        self.land(yes)
        self.expr(a)
        self.land(end)

    def e_cast(self, kind, e):
        self.expr(kind)
        self.expr(e)
        self.op(0x2B)

    def e_array(self, items):
        for x in reversed(items):
            self.expr(x)
        self.number(len(items))
        self.op(0x42)

    def e_object(self, items):
        for _, k, v in items:
            self.text(k)
            self.expr(v)
        self.number(len(items))
        self.op(0x43)

    def args(self, a):
        for x in reversed(a):
            self.expr(x)
        self.number(len(a))

    def e_new(self, e, a):
        self.args(a)
        if e[0] == "lambda":
            self.expr(e)
            self.op(0x40)
        elif e[0] == "name":
            self.text(e[1])
            self.op(0x40)
        else:
            self.expr(e[1])
            self.text(e[2]) if e[0] == "member" else self.expr(e[2])
            self.op(0x53)

    def e_call(self, f, a):
        if f[0] == "name" and self.builtin(f[1], a):
            return
        self.args(a)
        if f == ("name", "super"):
            self.expr(f)
            self.push(b"\x03")
            self.op(0x52)
        elif f[0] == "name":
            if f[1] in self.registers:
                self.register(self.registers[f[1]])
                self.push(b"\x03")
                self.op(0x52)
            else:
                self.text(f[1])
                self.op(0x3D)
        elif f[0] in ("member", "index"):
            self.expr(f[1])
            self.text(f[2]) if f[0] == "member" else self.expr(f[2])
            self.op(0x52)
        elif f[0] == "call" and f[1] == ("name", "eval"):
            self.expr(f)
            self.op(0x3D)
        else:
            self.expr(f)
            self.push(b"\x03")
            self.op(0x52)

    VALUES = {"String": 0x4B, "Number": 0x4A, "random": 0x30, "ord": 0x32, "chr": 0x33, "int": 0x18, "targetPath": 0x45, "length": 0x14}

    def builtin(self, n, a):
        """Functions with an instruction of their own that give a value."""
        if n in self.VALUES and len(a) == 1:
            self.expr(a[0])
            self.op(self.VALUES[n])
        elif n == "getTimer" and not a:
            self.op(0x34)
        elif n == "eval" and len(a) == 1:
            self.expr(a[0])
            self.op(0x1C)
        elif n == "getProperty" and len(a) == 2 and a[1][0] == "name":
            self.expr(a[0])
            self.number(PROPERTIES.index(a[1][1]))
            self.op(0x22)
        else:
            return False
        return True

    ACTIONS = {"play": 0x06, "stop": 0x07, "nextFrame": 0x04, "prevFrame": 0x05, "stopAllSounds": 0x09,
               "toggleHighQuality": 0x08, "stopDrag": 0x28}

    def action(self, n, a):
        """Functions with an instruction of their own that give none."""
        z = lambda *t: b"".join(x.encode(self.encoding) + b"\0" for x in t)
        words = [x[1] if x[0] == "string" else None for x in a]
        if n in self.ACTIONS and not a:
            self.op(self.ACTIONS[n])
        elif n == "trace" and len(a) == 1:
            self.expr(a[0])
            self.op(0x26)
        elif n in ("gotoAndPlay", "gotoAndStop") and len(a) == 1:
            if a[0][0] == "string":
                self.op(0x8C, z(words[0]))
                if n == "gotoAndPlay":
                    self.op(0x06)
            elif a[0][0] == "number" and isinstance(a[0][1], int) and a[0][1] > 0:
                self.op(0x81, struct.pack("<H", a[0][1] - 1))
                if n == "gotoAndPlay":
                    self.op(0x06)
            else:
                self.expr(a[0])
                self.op(0x9F, bytes([n == "gotoAndPlay"]))
        elif n == "getURL" and len(a) in (1, 2) and None not in words:
            self.op(0x83, z(words[0], words[1] if len(a) == 2 else ""))
        elif n == "fscommand" and len(a) in (1, 2) and None not in words:
            self.op(0x83, z("FSCommand:" + words[0], words[1] if len(a) == 2 else ""))
        elif n == "fscommand" and len(a) in (1, 2):
            if words[0] is not None:
                self.text("FSCommand:" + words[0])
            else:
                self.text("FSCommand:")
                self.expr(a[0])
                self.op(0x21)
            self.expr(a[1]) if len(a) == 2 else self.text("")
            self.op(0x9A, b"\0")
        elif n == "getURL" and len(a) in (1, 2):
            self.expr(a[0])
            self.expr(a[1]) if len(a) == 2 else self.text("")
            self.op(0x9A, b"\0")
        elif n == "getURL" and len(a) == 3 and words[2] in ("GET", "POST"):
            self.expr(a[0])
            self.expr(a[1])
            self.op(0x9A, bytes([1 + (words[2] == "POST")]))
        elif n == "loadVariables" and (len(a) == 2 or len(a) == 3 and words[2] in ("GET", "POST")):
            self.expr(a[0])
            self.expr(a[1])
            self.op(0x9A, bytes([0xC0 + (0 if len(a) == 2 else 1 + (words[2] == "POST"))]))
        elif n == "loadVariablesNum" and a[1:] and a[1][0] == "number" and (
                len(a) == 2 or len(a) == 3 and words[2] in ("GET", "POST")):
            self.expr(a[0])
            self.text(f"_level{int(a[1][1])}")
            self.op(0x9A, bytes([0x80 + (0 if len(a) == 2 else 1 + (words[2] == "POST"))]))
        elif n == "loadMovie" and len(a) == 2:
            self.expr(a[0])
            self.expr(a[1])
            self.op(0x9A, b"\x40")
        elif n == "unloadMovie" and len(a) == 1:
            self.text("")
            self.expr(a[0])
            self.op(0x9A, b"\x40")
        elif n == "removeMovieClip" and len(a) == 1:
            self.expr(a[0])
            self.op(0x25)
        elif n == "duplicateMovieClip" and len(a) == 3:
            self.expr(a[0])
            self.expr(a[1])
            self.number(16384)
            self.expr(a[2])
            self.op(0x47)
            self.op(0x24)
        elif n == "startDrag" and len(a) in (1, 2, 6):
            if len(a) == 6:
                for x in a[2:]:
                    self.expr(x)
                self.number(1)
            else:
                self.number(0)
            self.expr(a[1]) if len(a) > 1 else self.number(0)
            self.expr(a[0])
            self.op(0x27)
        elif n == "setProperty" and len(a) == 3 and a[1][0] == "name":
            self.expr(a[0])
            self.property(a[1][1])
            self.expr(a[2])
            self.op(0x23)
        elif n == "set" and len(a) == 2:
            self.expr(a[0])
            self.expr(a[1])
            self.op(0x1D)
        else:
            return False
        return True

    # assignment: `keep` leaves the value for an enclosing expression
    def assign(self, target, value, keep):
        if target[0] == "name" and target[1] in self.registers:
            value()
            self.store(self.registers[target[1]])
            if not keep:
                self.op(0x17)
            return
        if target[0] == "name" and target[1] in PROPERTIES and not self.within:
            self.text("")
            self.number(PROPERTIES.index(target[1]))
            last = 0x23
        elif target[0] == "name":
            self.text(target[1])
            last = 0x1D
        else:
            self.expr(target[1])
            self.text(target[2]) if target[0] == "member" else self.expr(target[2])
            last = 0x4F
        value()
        if keep:
            self.store(0)
        self.op(last)
        if keep:
            self.register(0)

    def e_set(self, t, v, keep=True):
        self.assign(t, lambda: self.expr(v), keep)

    def e_update(self, t, op, v, keep=True):
        self.assign(t, lambda: (self.expr(t), self.expr(v), self.op(CODE[op])), keep)

    def e_before(self, t, op, keep=True):
        self.assign(t, lambda: (self.expr(t), self.op(0x50 if op == "++" else 0x51)), keep)

    def e_after(self, t, op, keep=True):
        if t[0] == "call":  # __set__p(__get__p()++): what p++ on a property of a class becomes
            self.expr(t)
            self.op(0x50 if op == "++" else 0x51)
            return
        if keep:
            self.expr(t)
        self.assign(t, lambda: (self.expr(t), self.op(0x50 if op == "++" else 0x51)), False)

    def e_lambda(self, params, hint, body):
        self.function("", params, hint, body)

    # statements
    def body(self, statements):
        for s in statements:
            getattr(self, "s_" + s[0])(*s[1:])

    def s_group(self, b):
        self.body(b)

    def s_expr(self, e):
        if e[0] in ("set", "update", "before", "after"):
            getattr(self, "e_" + e[0])(*e[1:], keep=False)
        elif e[0] == "call" and e[1][0] == "name" and self.action(e[1][1], e[2]):
            pass
        else:
            self.expr(e)
            self.op(0x17)

    def s_var(self, names):
        for _, n, v in names:
            if re.fullmatch(r"_loc\d+_", n) and self.inside:
                if v is not None:
                    self.assign(("name", n), lambda: self.expr(v), False)
            elif v is None:
                self.text(n)
                self.op(0x41)
            else:
                self.text(n)
                self.expr(v)
                self.op(0x3C)

    def s_function(self, name, params, hint, body):
        self.function(name, params, hint, body)

    def s_return(self, e):
        for _, _, kind in self.breaks:
            if kind == "forin":
                self.unwind()
        if not self.leave or self.gives:
            self.expr(e or ("undefined",))
        self.branch(0x99, self.leave) if self.leave else self.op(0x3E)

    def s_throw(self, e):
        self.expr(e)
        self.op(0x2A)

    def unless(self, c, label):
        """Jump if the condition is false."""
        if c[0] == "bool":
            self.push(bytes([5, 1 - c[1]]))
        else:
            self.expr(c)
            self.op(0x12)
        self.branch(0x9D, label)

    def s_if(self, c, yes, no):
        other, end = Label(), Label()
        self.unless(c, other)
        self.body(yes)
        if no is not None:
            self.branch(0x99, end)
            self.land(other)
            self.body(no)
            self.land(end)
        else:
            self.land(other)

    def s_while(self, c, b):
        self.s_for([], c, [], b)

    def s_for(self, first, c, step, b):
        top, again, end = Label(), Label(), Label()
        self.body(first)
        self.land(top)
        if c is not None:
            self.unless(c, end)
        self.breaks.append((end, again if step else top, None))
        self.body(b)
        self.breaks.pop()
        self.land(again)
        self.body(step)
        self.branch(0x99, top)
        self.land(end)

    def s_do(self, c, b):
        top, again, end = Label(), Label(), Label()
        self.land(top)
        self.breaks.append((end, again, None))
        self.body(b)
        self.breaks.pop()
        self.land(again)
        self.expr(c)
        self.branch(0x9D, top)
        self.land(end)

    def s_forin(self, target, declared, e, b):
        top, end = Label(), Label()
        self.expr(e)
        self.op(0x55)
        self.land(top)
        self.store(0)
        self.push(b"\x02")
        self.op(0x49)
        self.branch(0x9D, end)
        if target[1] in self.registers:
            self.register(0)
            self.store(self.registers[target[1]])
            self.op(0x17)
        else:
            self.text(target[1])
            self.register(0)
            self.op(0x3C if declared else 0x1D)
        stop = Label()
        self.breaks.append((stop, top, "forin"))
        self.body(b)
        self.breaks.pop()
        self.branch(0x99, top)
        if any(x[0] == 0x99 and x[1] is stop for x in self.out):  # behind a break
            self.land(stop)
            self.unwind()
        self.land(end)

    def unwind(self):
        """Leaving a for..in early: take the names that were not visited off the stack."""
        top = Label()
        self.land(top)
        self.push(b"\x02")
        self.op(0x49)
        self.op(0x12)
        self.branch(0x9D, top)

    def s_break(self):
        self.branch(0x99, self.breaks[-1][0])

    def s_continue(self):
        self.branch(0x99, next(again for _, again, kind in reversed(self.breaks) if kind != "switch"))

    def s_switch(self, e, cases):
        end, labels = Label(), [Label() for _ in cases]
        self.expr(e)
        first, default = True, end
        for (_, value, _), label in zip(cases, labels):
            if value is None:
                default = label
                continue
            if not first:
                self.register(0)
            else:
                self.store(0)
            first = False
            self.expr(value)
            self.op(0x66)
            self.branch(0x9D, label)
        self.branch(0x99, default)
        self.breaks.append((end, None, "switch"))
        for (_, _, b), label in zip(cases, labels):
            self.land(label)
            self.body(b)
        self.breaks.pop()
        self.land(end)

    def s_with(self, e, b):
        end = Label()
        self.expr(e)
        self.out.append((0x94, end))
        outer, self.within = self.within, True  # _x and the like are plain variables here
        self.body(b)
        self.within = outer
        self.land(end)

    def s_try(self, b, catches, last):
        if last is not None or not catches or len(catches) > 1 and any(c[2] is None for c in catches):
            raise Error("this form of try is not supported")
        first, end = Label(), Label()
        typed = catches[0][2] is not None
        name = b"" if typed else catches[0][1].encode(self.encoding, "surrogateescape")
        self.out.append((0x8F, [5 if typed else 1, first, end, name + b"\0"]))
        self.body(b)
        self.branch(0x99, end)
        self.land(first)
        for _, n, kind, inside in catches:
            if kind is None:
                self.body(inside)
                continue
            other = Label()  # what was thrown is in register 0; a cast gives null if it has another type
            self.expr(self.path(kind))
            self.register(0)
            self.op(0x2B)
            self.op(0x4C)
            self.push(b"\x02")
            self.op(0x49)
            self.branch(0x9D, other)
            self.text(n)
            self.op(0x4D)
            self.op(0x3C)
            self.body(inside)
            self.branch(0x99, end)
            self.land(other)
            self.op(0x17)
        if typed:
            self.register(0)
            self.op(0x2A)
        self.land(end)

    # functions
    def function(self, name, params, hint, body):
        inner = Code(self.version, self.encoding)
        inner.inside = True
        raw = lambda n: n.encode(self.encoding, "surrogateescape") + b"\0"
        head, end = raw(name) + struct.pack("<H", len(params)), Label()
        count = 1
        if self.version >= 7 and not uses_names(body):
            (count, *slots), inner.registers = count_registers(params, body, hint)
        elif self.version < 7:
            count, inner.registers = 0, {n: int(n[4:-1]) for n in set(re.findall(r"'(_loc\d+_)'", repr(own(body))))}
            inner.saved = max([0, *inner.registers.values()])
        if count > 1:
            flags = sum(on if special in inner.registers else off for special, on, off in self.PRELOAD)
            head += struct.pack("<BH", count, flags) + b"".join(bytes([r]) + raw(p) for p, r in zip(params, slots))
            op = 0x8E
        else:  # a function without registers is written the old way
            head += b"".join(map(raw, params))
            op = 0x9B
        if inner.saved:  # Flash 6: a function puts back the registers it used
            for n in range(inner.saved):
                inner.register(n + 1)
            inner.land(Label())  # nothing is added to that push
            returns = re.search(r"\('return', \(", repr(own(body)))
            inner.leave, inner.gives = Label(), returns
            inner.body(body)
            if returns:
                inner.push(b"\x03")
            inner.land(inner.leave)
            if returns:
                inner.store(0)
                inner.op(0x17)
            for n in range(inner.saved, 0, -1):
                inner.store(n)
                inner.op(0x17)
            if returns:
                inner.register(0)
                inner.op(0x3E)
        else:
            inner.body(body)
        self.out.append((op, (head, end)))
        self.out += inner.out
        self.land(end)

    # classes
    def path(self, names, whole=False):
        """a.b.c as an expression; from _global when `whole`."""
        e = ("member", ("name", "_global"), names[0]) if whole else ("name", names[0])
        for n in names[1:]:
            e = ("member", e, n)
        return e

    def unless_exists(self, names, make):
        end = Label()
        self.expr(self.path(names, True))
        self.op(0x12)
        self.op(0x12)
        self.branch(0x9D, end)
        make()
        self.land(end)
        self.op(0x17)

    def packages(self, name):
        for i in range(1, len(name)):
            def make():
                self.expr(self.path(name[:i - 1], True) if i > 1 else ("name", "_global"))
                self.text(name[i - 1])
                self.number(0)
                self.text("Object")
                self.op(0x40)
                self.op(0x4F)
            self.unless_exists(name[:i], make)

    def s_interface(self, name, base, faces, members):
        def make():
            self.expr(self.path(name[:-1], True) if len(name) > 1 else ("name", "_global"))
            self.text(name[-1])
            self.function("", [], None, [])
            self.op(0x4F)
            if base:
                self.implement(name, [base])
        self.packages(name)
        self.unless_exists(name, make)

    def implement(self, name, faces):
        for f in faces:
            self.expr(self.path(f, True))
        self.number(len(faces))
        self.expr(self.path(name, True))
        self.op(0x2C)

    def s_class(self, name, base, faces, members):
        def make():
            build = next((m[3] for m in members if m[0] == "method" and m[2] == name[-1] and not m[1]), ([], None, []))
            whole = len(name) == 1
            self.expr(self.path(name[:-1]) if len(name) > 1 else ("name", "_global"))
            self.text(name[-1])
            self.function("", *build)
            self.store(1)
            self.op(0x4F)
            if base:
                self.expr(self.path(name, whole))
                self.expr(self.path(base))
                self.op(0x69)
            self.register(1)
            self.text("prototype")
            self.op(0x4E)
            self.store(2)
            self.op(0x17)
            if faces:
                self.implement(name, faces)
            both = {}
            for kind, static, n, what in members:
                if kind == "var" or kind == "method" and n == name[-1] and not static:
                    continue
                params, hint, body = what
                self.register(1 if static else 2)
                if kind == "method":
                    self.text(n)
                else:
                    self.text(f"__{kind}__{n}")
                    both.setdefault(n, {"static": static})[kind] = True
                    if kind == "set":
                        get = ("call", ("member", self.path(name) if static else ("name", "this"), "__get__" + n), [])
                        body = body + [("setter_end", get)]
                self.function("", params, hint, body)
                self.op(0x4F)
                self.out.append(("bridge", None))
            for kind, static, n, what in members:
                if kind == "var" and what is not None:
                    self.register(1 if static else 2)
                    self.text(n)
                    self.expr(what)
                    self.op(0x4F)
            for n, has in sorted(both.items()):
                r = 1 if has["static"] else 2
                for kind in ("set", "get"):
                    if kind in has:
                        self.register(r)
                        self.text(f"__{kind}__{n}")
                        self.op(0x4E)
                    else:
                        self.function("", [], None, [])
                self.text(n)
                self.number(3)
                self.register(r)
                self.text("addProperty")
                self.op(0x52)
            self.number(1)
            self.push(b"\x02")
            self.expr(("member", self.path(name, whole), "prototype"))
            self.number(3)
            self.text("ASSetPropFlags")
            self.op(0x3D)
        self.packages(name)
        self.unless_exists(name, make)

    def s_setter_end(self, get):
        self.expr(get)
        self.op(0x3E)
        self.op(0x17)

    def finish(self):
        """Resolve labels and the constant pool, and write the bytes."""
        uses = {}
        for op, data in self.out:
            if op == 0x96:
                for s in data:
                    if isinstance(s, str):
                        uses[s] = uses.get(s, 0) + 1
        # All strings, in order of first use, as soon as one is used twice
        pool = {s: i for i, s in enumerate(uses)} if any(n > 1 for n in uses.values()) else {}
        size = 2
        for s, i in list(pool.items()):
            size += len(self.raw(s)) + 1
            if size > 0xFFFF:  # what does not fit is written where it is used
                del pool[s]
        self.bridges(pool)
        out, jumps, tries = bytearray(), [], []
        if pool:
            data = struct.pack("<H", len(pool)) + b"".join(self.raw(s) + b"\0" for s in pool)
            out += b"\x88" + struct.pack("<H", len(data)) + data
        for op, data in self.out:
            if op == "label":
                data.at = len(out)
                continue
            if op == 0x96:
                items = bytearray()
                for s in data:
                    if isinstance(s, bytes):
                        items += s
                    elif s in pool:
                        items += bytes([8, pool[s]]) if pool[s] < 256 else b"\x09" + struct.pack("<H", pool[s])
                    else:
                        items += b"\0" + self.raw(s) + b"\0"
                out += b"\x96" + struct.pack("<H", len(items)) + items
                continue
            out.append(op)
            if op == 0x8F:
                flags, first, end, name = data
                out += struct.pack("<HBHHH", 7 + len(name), flags, 0, 0, 0) + name
                tries.append((len(out), len(out) - len(name) - 6, first, end))
            elif isinstance(data, Label):
                out += b"\x02\0\0\0"
                jumps.append((len(out), data))
            elif isinstance(data, tuple):
                out += struct.pack("<H", len(data[0]) + 2) + data[0] + b"\0\0"
                jumps.append((len(out), data[1]))
            elif data is not None:
                out += struct.pack("<H", len(data)) + data
        for at, label in jumps:
            struct.pack_into("<H", out, at - 2, (label.at - at) & 0xFFFF)
        for start, at, first, end in tries:
            struct.pack_into("<HH", out, at, first.at - start, end.at - first.at)
        return bytes(out + b"\0")

    def bridges(self, pool):
        """A jump reaches 32 KB. In a longer class the check at its start jumps to a second jump between two methods."""
        if len(self.out) < 5000 or all(op != "bridge" for op, _ in self.out):
            self.out = [x for x in self.out if x[0] != "bridge"]
            return
        def size(op, data):
            if op == "label" or op == "bridge":
                return 0
            if op == 0x96:
                return 3 + sum(len(x) if isinstance(x, bytes) else (2 if pool[x] < 256 else 3) if x in pool
                               else len(self.raw(x)) + 2 for x in data)
            if op == 0x8F:
                return 10 + len(data[3])
            return 1 if data is None else 5 if isinstance(data, Label) else 5 + len(data[0]) if isinstance(data, tuple) \
                else 3 + len(data)
        marks, p = [], 0
        for i, (op, data) in enumerate(self.out):
            p += size(op, data)
            if op == "bridge":
                marks.append((i, p))
        end = next(d for o, d in reversed(self.out) if o == "label")
        i, p, _ = next((i, sum(size(*x) for x in self.out[:i + 1]), 0) for i, x in enumerate(self.out)
                       if x[0] == 0x9D and x[1] is end)
        far = [m for m in marks if m[1] + 5 - p <= 0x7FFF]
        if sum(size(*x) for x in self.out[i + 1:]) > 0x7FFF and far:
            middle, over = Label(), Label()
            m = far[-1][0]
            self.out[i] = (0x9D, middle)
            self.out[m:m + 1] = [(0x99, over), ("label", middle), (0x99, end), ("label", over)]
        self.out = [x for x in self.out if x[0] != "bridge"]

    def raw(self, s):
        return s.encode(self.encoding, "surrogateescape")


def declared(node):
    """Variables declared with var in a function's own code."""
    if isinstance(node, list):
        for x in node:
            yield from declared(x)
    elif isinstance(node, tuple) and node and node[0] not in ("lambda", "function"):
        if node[0] == "var" and isinstance(node[1], list):
            yield from node[1]
        for x in node[1:]:
            yield from declared(x)


def compile_script(text, version=8):
    linkage = re.match(r'#linkage "(.*?)" (\S+)\n', text)
    p = Parser(text[linkage.end():] if linkage else text)
    c = Code(version)
    c.body(p.program())
    out = c.finish()
    if linkage:  # what Flash adds to connect a library symbol with its class
        c = Code(version)
        c.text(linkage[2])
        c.op(0x1C)
        c.text(linkage[1])
        c.number(2)
        c.text("Object")
        c.op(0x1C)
        c.text("registerClass")
        c.op(0x52)
        c.op(0x17)
        out = out[:-1] + c.finish()
    return out


if __name__ == "__main__":
    from avm1 import disassemble
    print(*disassemble(compile_script(open(sys.argv[1], encoding="utf-8").read(),
                                      int(sys.argv[2]) if len(sys.argv) > 2 else 8)), sep="\n")
