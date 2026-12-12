# Insight fork B (float): k = n = 1 threshold, cyclotomic dual vs the Serre-type barrier (pot3), and the
# arithmetic-free value; g_1 = 2 sinh x0 + B_1 at the top x0 = LB (1 - 1/d).
import sys, numpy as np
from fB_dual import solve
from flp import LB
for d in [int(a) for a in sys.argv[1:]]:
    x0 = LB * (1 - 1.0 / d); out = []
    for mode in ('cyclo', 'pot3'):
        v, X = solve(1, 1, d, sig=-1, mode=mode, nt=400)
        out.append(v)
    print('d %3d  2 sinh x0 %.4f | B_1 cyclo %.4f -> g_1 %.4f | barrier B_1 %.4f -> g_1 %.4f' % (d, 2 * np.sinh(x0), out[0], 2 * np.sinh(x0) + out[0], out[1], 2 * np.sinh(x0) + out[1]), flush=True)
