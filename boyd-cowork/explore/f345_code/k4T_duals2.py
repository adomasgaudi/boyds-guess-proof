# K4-TESTS test 3b (FLOAT): same ridge direction at both x (top and 0.96 top), both directions (+t and -t), so that
# the q = 1 / q = 2 weights can be compared at equal g.  Uses k4T_duals.solve.
import os; os.environ['OMP_NUM_THREADS'] = '1'
import sys, numpy as np, warnings; warnings.filterwarnings('ignore')
import k4T_duals as D
from k4pick_cpl import Coupled, L
d = 41
for sig, dirs in ((1, [(-0.0343, 0.0033, 0.0355), (0.054, 0.003, -0.057)]), (-1, [(-0.042, -0.0163, -0.0417), (0.0766, 0.0172, 0.0836)])):
    for xf in (1.0, 0.96):
        C = Coupled(d, xf * L * (1 - 4 / d), sig, nt=1200); v0 = D.solve(C, [0, 0, 0])[0]
        for g0 in dirs:
            u = np.array(g0) / abs(g0[0])
            row = []
            for t in np.arange(0.01, 0.111, 0.01):
                o = D.solve(C, list(u * t))
                if isinstance(o, str) or o is None: row.append('%.2f:inf' % t); continue
                c = o[1]; row.append('%.2f:%+.5f[c1 %.2f c2 %.2f]' % (t, o[0] - v0, c[C.keys.index(1)], c[C.keys.index(2)]))
            print('sig %+d x %.2f top dir %s | V0 %.5f |' % (sig, xf, np.round(u, 3), v0), ' '.join(row), flush=True)
