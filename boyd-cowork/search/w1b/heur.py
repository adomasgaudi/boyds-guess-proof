#!/usr/bin/env python3
"""HEURISTIC (not exhaustive) upper bounds for min G at degree d: non-cyclotomic parts of height-1 polynomials with
3, 4 (and 5) terms.  Float roots only; winners are re-certified exactly elsewhere.  Output: best few per degree."""
import numpy as np, itertools, sys, json
NMAX = int(sys.argv[1]); N5 = int(sys.argv[2])
best = {}
def consider(co, tag):
    r = np.roots(co); a = np.abs(r)
    noncyc = a[np.abs(a - 1) > 1e-7]
    dd = len(noncyc)
    if dd < 20 or dd == 0: return
    G = noncyc.max() ** dd
    if G < 2.02:
        best.setdefault(dd, []).append((float(G), tag))
for n in range(20, NMAX + 1):
    for a in range(1, n):
        for s in itertools.product((1, -1), repeat=2):
            co = np.zeros(n + 1); co[0] = 1; co[n - a] += s[0]; co[n] += s[1]
            consider(co, ("3", n, a, s))
        for b in range(1, a):
            for s in itertools.product((1, -1), repeat=3):
                co = np.zeros(n + 1); co[0] = 1; co[n - a] += s[0]; co[n - b] += s[1]; co[n] += s[2]
                consider(co, ("4", n, a, b, s))
            if n <= N5:
                for c in range(1, b):
                    for s in itertools.product((1, -1), repeat=4):
                        co = np.zeros(n + 1); co[0] = 1; co[n - a] += s[0]; co[n - b] += s[1]; co[n - c] += s[2]; co[n] += s[3]
                        consider(co, ("5", n, a, b, c, s))
out = {d: sorted(v)[:6] for d, v in best.items()}
json.dump(out, open(f"heur_{NMAX}_{N5}.json", "w"))
for d in sorted(out): print(d, [(round(g, 6), t) for g, t in out[d][:3]])
