# K4-TESTS test 1 (N3, parity-forced real outer root), FLOAT.  python k4T_parity.py nt k:d:m ...
# For d - k odd a real P has a real outer root b with 1 < |b| <= e^(L/d): add it (angle 0 or pi, both branches) to the
# measure LP; the bound is the max over the two branches.  Reported: g_m = (2 m sinh x + max sig O_m)/m (relaxed inside,
# zero remainder) and, for m = k = 4, the coupled point g = 0 (exact inside roots, O_n = -I_n, n < 4).
import os; os.environ['OMP_NUM_THREADS'] = '1'
import sys, time, numpy as np, warnings; warnings.filterwarnings('ignore')
from k4OPUC_lp import Prob, g_of
import k4T_lp as T
nt = int(sys.argv[1]); T0 = time.time()
for spec in sys.argv[2:]:
    k, d, m = map(int, spec.split(':'))
    for xf in (1.0, 0.96, 0.9):
        modes = ['relaxed'] + (['exact'] if m == k == 4 else [])
        for ins in modes:
            for sig in (-1, 1):
                P = Prob(k, d, xf, m=m, sig=sig, nt=nt, inside=ins, gs=[0.0] * (k - 1))
                eq = {n: -P.I[n - 1] for n in range(1, m)} if ins == 'exact' else None
                base = T.solve(P, eq)
                sg = [P.tau] if xf == 1.0 else list(np.linspace(P.tau / 60, P.tau, 30))
                br = {}
                for name, th0 in (('+1', 0.0), ('-1', np.pi)):
                    v = T.solve(P, eq, parity=(th0, sg), full=True)
                    if v[0] is None: br[name] = (None, None); continue
                    val, info = v; s0, ln = info['cols']['y']; y = info['x'][s0:s0 + ln]
                    br[name] = (g_of(P, val), float(np.dot(y, sg)) / P.tau)
                vals = [b[0] for b in br.values() if b[0] is not None]
                gb = g_of(P, base); gp = max(vals) if vals else None
                print('[%4.0fs] k %d d %d m %d xf %.2f %-7s sig %+d | g base %.5f | parity b~+1: %s (s/tau %s) b~-1: %s (s/tau %s) | max %s GAIN %s'
                      % (time.time() - T0, k, d, m, xf, ins, sig, gb,
                         *[('%.5f' % br[n][0]) if br[n][0] is not None else 'infeas' for n in ('+1',)],
                         ('%.2f' % br['+1'][1]) if br['+1'][1] is not None else '-',
                         ('%.5f' % br['-1'][0]) if br['-1'][0] is not None else 'infeas',
                         ('%.2f' % br['-1'][1]) if br['-1'][1] is not None else '-',
                         '%.5f' % gp if gp is not None else '-', '%.5f' % (gb - gp) if gp is not None else '-'), flush=True)
