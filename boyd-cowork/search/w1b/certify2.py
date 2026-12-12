#!/usr/bin/env python3
"""Exact certification of the survivors of one completed run.
Every survivor is factored over Z (PARI, exact).  Factors x and cyclotomic factors (PARI poliscyclo, exact) are
dropped.  Every other irreducible factor is analysed by exact.py: roots on the circle by Sturm, roots inside by the
Cauchy index (exact rational arithmetic), cross-checked with certified complex balls (python-flint); G and M as
certified balls.  Results are stored PER IRREDUCIBLE FACTOR, never per survivor.
usage: certify2.py d B units  -> runs/<run>/certified2.json"""
import sys, os, json
sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import exact
from exact import pari
import flint
HERE = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))

def record(co):
    e = len(co) - 1
    r = exact.analyse(co)
    M = exact.mahler(co)
    j = None
    for i in range(1, e + 1):
        if co[i] != co[e] * co[e - i]:
            j = i; break
    recip = co == co[::-1] or co == [-c for c in co[::-1]]
    m = 0
    for i, c in enumerate(co):
        if c:
            from math import gcd
            m = gcd(m, i)
    G = r["G"]
    return dict(deg=e, coef=co, P0=co[-1], recip=recip, kin=r["kin"], kon=r["kon"], kout=r["kout"], m=m, j=j,
                G=G.str(25, radius=False), G_hi=float(G.upper()) , G_lo=float(G.lower()), G_rad=float(G.rad()),
                M=M.str(20, radius=False), M_rad=float(M.rad()))

def main(d, B, u):
    rd = os.path.join(HERE, "runs", f"d{d}_B{B}_u{u}")
    seen = {}; nsurv = 0; mult = {}
    for line in open(os.path.join(rd, "survivors.txt")):
        a = [1] + [int(t) for t in line.split()]
        nsurv += 1
        fa = pari.factor(pari.Pol(a))
        nf = len(fa[0])
        for i in range(nf):
            f = fa[0][i]
            if f == pari("x") or pari.poliscyclo(f):
                continue
            key = tuple(int(x) for x in pari.Vec(f))
            if key not in seen:
                seen[key] = record(list(key))
    out = sorted(seen.values(), key=lambda r: (r["deg"], r["G_lo"]))
    with open(os.path.join(rd, "certified2.json.tmp"), "w") as fh:
        json.dump(dict(d=d, B=B, units=u, nsurv=nsurv, factors=out), fh)
    os.replace(os.path.join(rd, "certified2.json.tmp"), os.path.join(rd, "certified2.json"))
    full = [r for r in out if r["deg"] == d and r["G_hi"] <= float(B)]
    amb = [r for r in out if r["deg"] == d and r["G_lo"] <= float(B) < r["G_hi"]]
    print(f"d={d} B={B}: survivors={nsurv}, distinct non-cyclotomic irreducible factors={len(out)}, of degree d with G<=B: {len(full)} (ambiguous at B: {len(amb)})"
          + (f"; min G={full[0]['G'][:16]} coef={full[0]['coef']}" if full else ""))

if __name__ == "__main__":
    main(int(sys.argv[1]), sys.argv[2], int(sys.argv[3]))
