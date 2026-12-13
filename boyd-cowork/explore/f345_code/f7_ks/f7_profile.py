# Float profile (NOT rigorous) of the FULL top-down search (same tree as rigor_search.js, Toeplitz test at
# radius 1/R on s_1..s_j; leaves extend the test to s_(d+1)..s_(2d)): node count per depth, and how many leaves
# have exactly k roots inside / are non-reciprocal.   usage: python f7_profile.py d
import sys, numpy as np
from f7_ksearch import coef_range, newton_s, TH, interval
d = int(sys.argv[1]); R = TH ** (1.5 / d); rho = 1 / R
a = [0] * (d + 1); a[0] = 1; s = [0] * (2 * d + 1); s[0] = d
prof = [0] * (d + 2); leaves = []
def rec(j):
    prof[j] += 1
    if j > d:
        r = np.roots(np.array(a, float))
        if np.max(abs(r)) <= R * (1 + 1e-9): leaves.append((tuple(a), int(np.sum(abs(r) < 1 - 1e-6)), int(np.sum(abs(abs(r) - 1) <= 1e-6))))
        return
    rng = coef_range(s, a, j, rho, d)
    if j == d: rng = [v for v in rng if v in (1, -1)]
    for v in rng:
        if j == 1 and v < 0: continue
        a[j] = v; s[j] = newton_s(a, s, j); rec(j + 1)
rec(1)
print('d', d, 'total nodes', sum(prof), 'per depth:', prof[1:])
rec_ = sum(1 for P, ki, kc in leaves if tuple(P) in ())
nonrec = [(P, ki, kc) for P, ki, kc in leaves if not (all(P[i] == P[d] * P[d - i] for i in range(d + 1)))]
print('leaves in disc', len(leaves), ' non-reciprocal', len(nonrec), ' inside-count distribution of non-reciprocal leaves:', np.bincount([ki for P, ki, kc in nonrec]) if nonrec else [])
