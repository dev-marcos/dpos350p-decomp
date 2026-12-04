#!/usr/bin/env python3
"""Replace raw accesses to a RAM global in nonmatching/*.c by its name.

    python3 tools/name_globals.py [--dry] <table>...

A table is a header that defines the names, with one line per global:
    #define <name> (*(volatile <type> *)0x<address>u)   ...
or, for a block, its base address:
    #define <name> 0x<address>u   ...
The tool rewrites, in code (never in comments or strings):
  * the constant 0x<address>u of a block -> <name> (only with the u suffix: the type stays);
  * (*(volatile <type> *)0x<address>u) and the access macros of shared/access.h of the same
    width and signedness (B8, SB8, H16, W32, F32, D64, S64) -> <name>;
  * a local `#define X <one of those>` -> the line is dropped and X becomes <name> in that file.
Any other use (a different type, address arithmetic) is left as it is and listed, so the type
of the global is never changed by the rewrite. Files that change get `#include "<header>"`
after their last #include. The rewrite must leave every object unchanged: compare the
build/nonmatching/*.bin hashes before and after (docs/CONTRIBUTING.md, "Naming globals").
"""
import re
import sys
from pathlib import Path

ROOT = Path(__file__).resolve().parents[1]
INC = ROOT / "include"

TYPES = {   # canonical type -> spellings in the C, access macro
    "u8": (("unsigned char", "u8"), "B8"),
    "s8": (("signed char", "s8"), "SB8"),
    "u16": (("unsigned short", "u16"), "H16"),
    "s16": (("short", "signed short", "s16"), None),
    "u32": (("u32", "unsigned int", "unsigned long"), "W32"),
    "s32": (("int", "s32", "signed int"), None),
    "f32": (("float",), "F32"),
    "f64": (("double",), "D64"),
    "s64": (("long long", "s64"), "S64"),
    "u64": (("unsigned long long", "u64"), None),
}
DEF = re.compile(r"^#define (\w+) \(\*\(volatile ([\w ]+?) \*\)0x([0-9A-Fa-f]{8})u\)", re.M)
BASE = re.compile(r"^#define (\w+)[ \t]+0x([0-9A-Fa-f]{8})u[ \t]*(?:/\*.*\*/)?[ \t]*$", re.M)
TOK = re.compile(r'/\*.*?\*/|//[^\n]*|"(?:\\.|[^"\\])*"|\'(?:\\.|[^\'\\])*\'|[^/"\']+|.', re.S)


def canon(t):
    t = " ".join(t.split())
    for k, (sp, _) in TYPES.items():
        if t in sp:
            return k
    raise SystemExit(f"unknown type {t!r}")


def load(tables):
    out = []
    for t in tables:
        p = Path(t).resolve()
        hdr = p.relative_to(INC).as_posix()
        text = p.read_text()
        for m in DEF.finditer(text):
            out.append((m.group(1), canon(m.group(2)), int(m.group(3), 16), hdr))
        for m in BASE.finditer(text):
            out.append((m.group(1), "base", int(m.group(2), 16), hdr))
    seen, table = set(), []
    for e in sorted(out, key=lambda e: e[1] == "base"):     # accesses first, then base addresses
        if (e[1], e[2]) not in seen:                        # the first name of an address wins
            seen.add((e[1], e[2]))
            table.append(e)
    return table


def forms(ty, addr):
    """regex alternatives that mean exactly 'the <ty> at addr'"""
    a = rf"0x0*{addr:X}u?"
    sp, mac = TYPES[ty]
    words = [r"\s+".join(map(re.escape, s.split())) for s in sp]
    alts = [rf"\(\s*\*\s*\(\s*volatile\s+{w}\s*\*\s*\)\s*{a}\s*\)" for w in words]
    # bare '*(volatile T *)0x...u', where the * cannot be a multiplication (no operand before it)
    # and nothing binds tighter after it
    op = r"[=(,;?:!~&|^<>+\-*/%{\[]"
    alts += [rf"(?:(?<={op})|(?<={op}\s)|(?<=return\s))\*\s*\(\s*volatile\s+{w}\s*\*\s*\)\s*{a}(?!\s*[\[(.]|\s*->|\s*\+\+|\s*--)"
             for w in words]
    if mac:
        alts.append(rf"\b{mac}\(\s*{a}\s*\)")
    return re.compile("|".join(alts), re.I)


def lead_forms(ty, addr):
    """'(*(volatile <ty> *)0x<addr>u + ...': the dereference is the left operand"""
    words = [r"\s+".join(map(re.escape, s.split())) for s in TYPES[ty][0]]
    return re.compile("|".join(rf"\(\s*\*\s*\(\s*volatile\s+{w}\s*\*\s*\)\s*0x0*{addr:X}u?(?=\s*[-+*/&|^<>])"
                               for w in words), re.I)


def code_sub(s, fn):
    return "".join(fn(t) if not t.startswith(("/*", "//", '"', "'")) else t for t in (m.group(0) for m in TOK.finditer(s)))


def main():
    args = sys.argv[1:]
    dry = "--dry" in args
    table = load([a for a in args if a != "--dry"])
    files, left = {}, []
    for f in sorted((ROOT / "nonmatching").glob("**/*.c")):
        s = orig = f.read_text(encoding="utf-8")
        need = set()
        for name, ty, addr, hdr in table:
            if ty == "base":                # the same unsigned constant, so no type changes
                s2 = code_sub(s, lambda t, a=addr, n=name: re.sub(rf"\b0x0*{a:X}u\b", n, t, flags=re.I))
                if s2 != s:
                    need.add(hdr)
                    s = s2
                continue
            rx = forms(ty, addr)
            for m in list(re.finditer(rf"^#define (\w+)[ \t]+({rx.pattern})[ \t]*(?:/\*.*?\*/)?[ \t]*\n", s, re.M | re.I)):
                local = m.group(1)
                s = s.replace(m.group(0), "", 1)
                s = code_sub(s, lambda t, l=local, n=name: re.sub(rf"\b{l}\b", n, t))
                need.add(hdr)
            lx = lead_forms(ty, addr)
            s2 = code_sub(s, lambda t, r=rx, q=lx, n=name: q.sub("(" + n, r.sub(n, t)))
            if s2 != s:
                need.add(hdr)
                s = s2
        for addr in sorted({e[2] for e in table}):
            for m in re.finditer(rf"0x0*{addr:X}u?\b", s, re.I):
                line = s.count("\n", 0, m.start()) + 1
                text = s.splitlines()[line - 1]
                if not text.lstrip().startswith(("*", "/*")):
                    left.append(f"{f.relative_to(ROOT)}:{line}: {text.strip()}")
        if s != orig:
            for hdr in sorted(need):
                if f'#include "{hdr}"' not in s:
                    incs = list(re.finditer(r'^#include "[^"]+"\n', s, re.M))
                    pos = incs[-1].end() if incs else 0
                    s = s[:pos] + f'#include "{hdr}"\n' + s[pos:]
            files[f] = s
    for f, s in files.items():
        if not dry:
            f.write_text(s, encoding="utf-8", newline="")
    print(f"{len(files)} files {'would change' if dry else 'changed'}")
    if left:
        print(f"{len(left)} uses left as they are (other type or arithmetic):")
        print("\n".join("  " + x for x in left))


if __name__ == "__main__":
    main()
