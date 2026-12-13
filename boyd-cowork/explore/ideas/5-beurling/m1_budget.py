# Idea area 5, test 1 (FLOAT, not rigorous). Ceiling for "Beurling-Selberg / Vaaler majorants of log|z - zeta|" as
# auxiliary functions: any positive combination of log|z - zeta| over zeta on |z| = 1 is dominated by the 'pot1' dual of
# fB_dual.py (constraint: potential >= 0 at EVERY point of the circle). 'cyclo' = the existing certificate LP.
# Budget (zero Schur remainder) at x0 = top:  2 sinh x0 + B_k/k ; the method needs < 1.
import sys, os, numpy as np
H = os.path.dirname(os.path.abspath(__file__)); E = os.path.normpath(os.path.join(H, '..', '..'))
sys.path.insert(0, os.path.join(E, 'f_code')); sys.path.insert(0, os.path.join(E, 'f345_code'))
from fB_dual import solve
from flp import LB
cases = [(4, 41), (5, 60)] + [tuple(map(int, a.split(','))) for a in sys.argv[1:]]
for (k, d) in cases:
    x0 = LB * (1 - k / d)
    for sig in (-1, 1):
        out = []
        for mode in ('cyclo', 'pot1'):
            v, X = solve(k, k, d, sig=sig, mode=mode, nt=400)
            out.append(v)
        print('k %d d %d sig %+d  2sinh x0 %.4f  B/k cyclo %.4f pot1 %.4f  budget cyclo %.4f  pot1 %.4f  (BS gain ceiling %.4f)' %
              (k, d, sig, 2 * np.sinh(x0), out[0] / k, out[1] / k, 2 * np.sinh(x0) + out[0] / k, 2 * np.sinh(x0) + out[1] / k, (out[0] - out[1]) / k), flush=True)
