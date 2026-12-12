# W9 test 3: the limiting case s -> 1- (a bounded number of circle roots, arcs of macroscopic length).
# Homogenisation: gamma_1 ~ lam*gD + (1-lam)*gN, gamma_2 ~ (1-lam)*gD + lam*gN, so the binding constraint (lam = 1/2) is gD + gN >= 0
# for the local needle pattern.  Period of the pattern: k short needles (height c/k after folding) and k long (2c/k).
# Find the least c with sup over positions (gD + gN) >= 0.   Also the s = 1 threshold gN >= 0 for the same patterns.
import numpy as np, sys, itertools
from scipy.optimize import brentq, minimize
from comb import Comb, gamma_mixed
logB = 1.5*np.log(1.3247179572447460)
def vals(pos, kinds, c, k):
    Ls = [c/k if q == 's' else 2*c/k for q in kinds]
    C = Comb(pos, Ls, m=20); gN, gD, _ = gamma_mixed(C, [])
    return gD, gN
def thr(pos, kinds, k, which):
    f = (lambda c: sum(vals(pos, kinds, c, k))) if which == 'sum' else (lambda c: vals(pos, kinds, c, k)[1])
    return brentq(f, 0.05, 1.5, xtol=1e-10)
def ok(pos):
    p = np.sort(np.mod(pos, 2*np.pi)); return min(np.min(np.diff(p)), p[0] + 2*np.pi - p[-1]) > 0.02
for k in (1, 2, 3):
    n = 2*k; best = {}
    for kinds in set(itertools.permutations('s'*k + 'l'*k)):
        if kinds[0] != 'l': continue
        for which in ('sum', 'N'):
            def obj(free):
                pos = np.concatenate(([0.0], free))
                if not ok(pos) or np.any(np.diff(pos) <= 0) or pos[-1] >= 2*np.pi: return 9.0
                return thr(pos, kinds, k, which)
            x0 = 2*np.pi*np.arange(1, n)/n
            r = minimize(obj, x0, method='Nelder-Mead', options=dict(xatol=1e-6, fatol=1e-9, maxiter=400))
            key = which
            if key not in best or r.fun < best[key][0]: best[key] = (r.fun, kinds, np.concatenate(([0], r.x))/(2*np.pi))
    for which in ('sum', 'N'):
        v = best[which]
        print("k=%d  %-3s least c = %.6f  order %s  positions/2pi %s   (Boyd %.6f)" % (k, which, v[0], ''.join(v[1]), np.round(v[2], 4), logB))
    sys.stdout.flush()
