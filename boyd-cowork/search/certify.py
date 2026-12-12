#!/usr/bin/env python3
"""Exact / high-precision post-processing of the survivors of one run (PARI via cypari2).
For each survivor: factor over Z (exact), drop x and cyclotomic factors (exact), and for every other
irreducible factor f compute roots to 60 digits: house, G = house^deg, numbers of roots inside / on /
outside the unit circle, reciprocity (exact), P(0), first j with a_j != P(0) a_(deg-j).
usage: certify.py d B units   -> runs/<run>/certified.json"""
import sys, os, json
import cypari2
pari = cypari2.Pari()
pari.allocatemem(512 * 10**6, silent=True)
pari.set_real_precision(60)
HERE = os.path.dirname(os.path.abspath(__file__))

def analyse(f):
    """f: pari irreducible non-cyclotomic polynomial"""
    e = int(pari.poldegree(f))
    co = [int(x) for x in pari.Vec(f)]            # leading first: a_0..a_e
    rec = pari.polrecip(f)
    recip = (rec == f) or (rec == -f)
    ab = pari.abs(pari.polroots(f))
    house = pari.vecmax(ab)
    G = house ** e
    one = pari("1"); tol = pari("1e-40")
    kin = sum(1 for x in ab if x < one - tol)
    kout = sum(1 for x in ab if x > one + tol)
    kon = e - kin - kout
    if not recip and kon:
        raise RuntimeError("non-reciprocal irreducible with root on circle?")
    j = None
    for i in range(1, e + 1):
        if co[i] != co[e] * co[e - i]:
            j = i; break
    return dict(deg=e, coef=co, G=str(G)[:32], recip=bool(recip), kin=kin, kon=kon, kout=kout, P0=co[e], j=j)

def main(d, B, u):
    rd = os.path.join(HERE, "runs", f"d{d}_B{B}_u{u}")
    seen = {}
    nsurv = 0
    for line in open(os.path.join(rd, "survivors.txt")):
        a = [1] + [int(t) for t in line.split()]
        nsurv += 1
        P = pari.Pol(a)
        fa = pari.factor(P)
        for f in fa[0]:
            e = int(pari.poldegree(f))
            if f == pari("x") or pari.poliscyclo(f):
                continue
            key = tuple(int(x) for x in pari.Vec(f))
            if key not in seen:
                seen[key] = analyse(f)
            seen[key].setdefault("from_deg_d", 0)
    out = sorted(seen.values(), key=lambda r: (r["deg"], float(r["G"])))
    with open(os.path.join(rd, "certified.json.tmp"), "w") as fh:
        json.dump(dict(d=d, B=B, units=u, nsurv=nsurv, factors=out), fh)
    os.replace(os.path.join(rd, "certified.json.tmp"), os.path.join(rd, "certified.json"))
    full = [r for r in out if r["deg"] == d and float(r["G"]) <= float(B)]
    print(f"d={d} B={B}: survivors={nsurv} distinct non-cyclotomic irreducible factors={len(out)}; degree-d with G<=B: {len(full)}"
          + (f"; min G={full[0]['G'][:14]} coef={full[0]['coef']}" if full else ""))

if __name__ == "__main__":
    main(int(sys.argv[1]), sys.argv[2], int(sys.argv[3]))
