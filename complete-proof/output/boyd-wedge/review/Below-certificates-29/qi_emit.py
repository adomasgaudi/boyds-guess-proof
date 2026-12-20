"""Helpers to emit QI (Mathlib-free inward) data from generated KR part modules."""
import json, re
from fractions import Fraction
from pathlib import Path
HERE = Path(__file__).resolve().parent
GEN = HERE / "generated"

def frac(s):
    return Fraction(s) if "/" in str(s) else Fraction(str(s))

def rat(q):
    q = Fraction(q)
    return f"({q.numerator} / {q.denominator} : Rat)" if q.denominator != 1 else f"({q.numerator} : Rat)"

def row_literal(index):
    r = json.loads((HERE / "columns-29.json").read_text(encoding="utf-8"))[index - 1]
    f = {k: frac(r[k]) for k in ("left", "upper", "tilt", "head", "anchor", "a", "aSlope", "b")}
    return ("{ left := %s, upper := %s, width := %d, tilt := %s, head := %s, anchor := %s, "
            "a := %s, aSlope := %s, b := %s }") % (rat(f["left"]), rat(f["upper"]), r["width"],
            rat(f["tilt"]), rat(f["head"]), rat(f["anchor"]), rat(f["a"]), rat(f["aSlope"]), rat(f["b"]))

def tree_term(data):
    stack = []
    for t in data:
        if t == ".":
            stack.append(".leaf")
        else:
            right, left = stack.pop(), stack.pop()
            stack.append(f"(.split{'U' if t == 'u' else 'Y'} {left} {right})")
    assert len(stack) == 1
    return stack[0]

GROUP = re.compile(r"private theorem (g\d+_\d+) : StripChecked row29_\d\d \(\((.*?)\), \((.*?)\)\) \(\((.*?)\), \((.*?)\)\) "
                   r"\((.*?)\) \((.*?)\) \((.*?)\) \((.*?)\) :=\n.*?\n\s+\"([.uy]*)\"", re.S)

def groups(part):
    text = (GEN / f"{part}.lean").read_text(encoding="utf-8")
    return [dict(name=m[1], a=(m[2], m[3]), b=(m[4], m[5]), box=(m[6], m[7], m[8], m[9]), data=m[10])
            for m in GROUP.finditer(text)]
