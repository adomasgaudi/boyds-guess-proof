# K4R float exploration: which design points (sstar = 1/D, x0 = xf * top(D)) at d0 = 33 give good bounds at d = 33..43.
import os; os.environ['OMP_NUM_THREADS'] = '1'
import sys, numpy as np
sys.path.insert(0, '../f_code')
from flp import design, keyset, LB
L = 0.4218070
def bnd(c, d, x):
    s = 1 / d; return c['lam'] * x + L * max(0, c['a_lp'] * (1 - 4 * s) + s * (4 * c['w0_lp'] + c['w1'] * x))
n = int(sys.argv[1]); sig = int(sys.argv[2])
C = {}
for D in (33, 38, 43):
    for xf in (1.0, 0.93, 0.85):
        c = design(n, sig, 33, 4, 1 / D, xf * LB * (1 - 4 / D), keyset(n, mult=60 if n <= 4 else 40), nt=max(2399, 601 * n))
        c = {k: float(v) if not isinstance(v, dict) else v for k, v in c.items()}; C[(D, xf)] = c
        print('design D %d xf %.2f: LP/n %.4f' % (D, xf, c['val'] / n), flush=True)
for d in (33, 38, 43):
    for xf in (1.0, 0.96, 0.93, 0.85, 0.75, 0.67):
        x = xf * LB * (1 - 4 / d)
        row = ' '.join('%d/%.2f:%.4f' % (D, f, bnd(c, d, x) / n) for (D, f), c in C.items())
        best = min(bnd(c, d, x) for c in C.values()) / n
        print('d %d xf %.2f x %.4f | best %.4f | %s' % (d, xf, x, best, row), flush=True)
