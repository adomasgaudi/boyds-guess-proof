"""Measure the generated Lean closure of the 29-row native theorem."""
import json, re, sys
from collections import Counter, defaultdict
from pathlib import Path
OLD = Path(__file__).resolve().parent.parent / "Below-certificates-29"
GEN = OLD / "generated"
SH = OLD.parent / "Below-certificates"
INTEG = OLD.parent / "Below-integration"
SGEN = (SH / "generated", SH / "factors")
EMITTED_FACTORS = re.compile(r"IntegerFactors|ModP|FactorIrreducibility")
def is_gen(m, p):
    return p.parent in (GEN, SH / "generated") or (p.parent == SH / "factors" and EMITTED_FACTORS.search(m))
def src(m):
    for p in (OLD / f"{m}.lean", GEN / f"{m}.lean", SH / f"{m}.lean", *(d / f"{m}.lean" for d in SGEN), INTEG / f"{m}.lean"):
        if p.is_file(): return p
def closure(root):
    seen, stack = {}, [root]
    while stack:
        m = stack.pop()
        if m in seen: continue
        p = src(m)
        if not p: continue
        seen[m] = p
        stack += re.findall(r"^import (\w+)", p.read_text(encoding="utf-8"), re.M)
    return seen
def kind(m):
    pats = [(r"Arithmetic(Native)?$|PartN?\d*Native$|Part\d+Native$", "circle arithmetic packs"),
            (r"Taylor.*Pack\d+$|TKR\d+C\d+$|TKR\d+Pack\d+$|Harmonic$", "cap wrappers"),
            (r"CirclesNative$|Circles$", "row circle bundles"),
            (r"Inward", "inward"), (r"Factors$|Factor|ModP|Primitivity", "factors/exclusions"),
            (r"Scalar$", "scalar/head"), (r"AuxData|Rows$|R\d\dData", "row data"),
            (r"R\d\dNative$|Coverage|certificates29|Certificates29", "assembly")]
    for pat, k in pats:
        if re.search(pat, m): return k
    return "other"
NUM = re.compile(r"(?<![\w.])-?(0x[0-9a-fA-F]+|\d+)")
def split(text):
    nums = sum(len(x.group(0)) for x in NUM.finditer(text))
    ws = sum(1 for c in text if c.isspace())
    imports = sum(len(l) + 1 for l in text.splitlines() if l.startswith("import "))
    return nums, ws, imports
cl = closure("BelowCertificates29Native")
gen = {m: p for m, p in cl.items() if is_gen(m, p)}
hand = {m: p for m, p in cl.items() if not is_gen(m, p)}
rows = defaultdict(lambda: [0, 0]); kinds = defaultdict(lambda: [0, 0, 0, 0, 0, 0])
tot = [0, 0, 0, 0, 0, 0]
for m, p in gen.items():
    t = p.read_text(encoding="utf-8"); n, w, i = split(t)
    v = [1, len(t), t.count("\n"), n, w, i]
    k = kinds[kind(m)]
    for j in range(6): k[j] += v[j]; tot[j] += v[j]
    r = re.search(r"R(\d\d)", m)
    if r: rows[r.group(1)][0] += 1; rows[r.group(1)][1] += len(t)
out = {"generated": tot, "kinds": kinds, "rows": rows,
       "hand": {m: len(p.read_text(encoding="utf-8")) for m, p in hand.items()},
       "files": {m: len(p.read_text(encoding="utf-8")) for m, p in gen.items()}}
json.dump(out, open(Path(__file__).parent / "measure-old.json", "w"), indent=1)
print("files chars lines numeric whitespace imports")
print("TOTAL", tot)
for k, v in sorted(kinds.items(), key=lambda x: -x[1][1]): print(k, v)
print("hand", len(out["hand"]), sum(out["hand"].values()))
