r"""Sanity check of the zero-structure rules [Computed]: genuine units with exactly two inside conjugates and
M in the violator window (theta0 <= M < e^{B0}) must NOT be excluded by the zero facts / Lemma-E prune of
boyd-n2-search.py when the tail budget is their true tail energy. Units: reversals of Garth's complex Pisot list."""
import importlib.util, math
import numpy as np, flint
from fractions import Fraction as Fr
spec = importlib.util.spec_from_file_location("srch", "boyd-n2-search.py")
S = importlib.util.module_from_spec(spec); spec.loader.exec_module(S)
garth = [[1, 0, -1, 1], [1, 0, -1, 0, 0, 0, 1], [1, -1, 0, 1, -1, 1], [1, 1, 0, -1, -1, 0, 1], [1, 0, -1, 0, 0, -1],
         [1, 0, 0, 0, 0, 0, -1, 1], [1, 0, 0, 0, 0, 0, -1, 0, -1], [1, 0, 0, 0, 0, -1, 1], [1, 0, 0, -1, 1], [1, 1, 0, 0, 1]]
K, MT = 80, 3000
bad = 0
for Pg in garth:
    Palpha = Pg[::-1]                      # alpha = 1/w has minimal polynomial = reversal (low -> high list)
    if Palpha[-1] < 0: Palpha = [-x for x in Palpha]
    Pstar = Palpha[::-1]
    if Pstar[0] != 1: Pstar = [-x for x in Pstar]; Palpha = [-x for x in Palpha]
    g = [0] * MT
    for m in range(MT):
        s_ = Palpha[m] if m < len(Palpha) else 0
        for i in range(1, min(m, len(Pstar) - 1) + 1): s_ -= Pstar[i] * g[m - i]
        g[m] = s_
    if g[0] == -1: g = [-x for x in g]
    rts = np.roots(Palpha[::-1]); ins = sorted(abs(r) for r in rts if abs(r) < 1)
    M = 1 / (ins[0] * ins[1])
    for case in ("A", "B"):
        if (case == "A") != (ins[1] < float(S.T_SPLIT)): continue
        G = g[:K + 1]
        rs = S.Search.__new__(S.Search); rs.rs = np.array([0.9, 0.93, 0.95, 0.96])
        tail = np.array([sum(float(x) ** 2 * r ** (2 * k) for k, x in enumerate(g) if k > K and abs(x) < 1e150) for r in rs.rs])
        E = [rs.tailE(s, K, tail * 1.0000001) for s in S.SGRID]
        facts = S.zero_facts(np.array(G, dtype=float), S.SGRID, E)
        ok = S.consistent(facts, case, float(S.T_SPLIT))
        bad += not ok
        print(f"  {Pg}: n={len(Pg)-1} M={M:.4f} beta={ins[0]:.4f},{ins[1]:.4f} case {case}: {len(facts)} facts, consistent={ok}")
print("false exclusions:", bad)
