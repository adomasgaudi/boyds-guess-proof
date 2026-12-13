# K4-TESTS (FLOAT): CURIOSITY R5.2. Coupled value V(g) (exact inside roots, O_n = -I_n) along the PICK ridge directions,
# without and with the parity-forced real outer root (max over the two branches).  Excess = max_t V - V(0).
import os; os.environ['OMP_NUM_THREADS'] = '1'
import numpy as np, warnings, time; warnings.filterwarnings('ignore')
from k4OPUC_lp import Prob, g_of
import k4T_lp as T
DIRS = {1: [(-1, 0.096, 1.035), (1, 0.056, -1.056)], -1: [(-1, -0.388, -0.993), (1, 0.225, 1.091)]}
T0 = time.time()
for d in (41, 33):
    for xf in (1.0, 0.96):
        for sig in (1, -1):
            def V(g, par):
                P = Prob(4, d, xf, sig=sig, nt=1200, inside='exact', gs=list(g))
                if np.max(np.abs(P.roots)) >= 1: return None
                eq = {n: -P.I[n - 1] for n in (1, 2, 3)}
                sg = [P.tau] if xf == 1.0 else list(np.linspace(P.tau / 60, P.tau, 30))
                if not par: v = T.solve(P, eq); return None if v is None else g_of(P, v)
                vs = [T.solve(P, eq, parity=(th, sg)) for th in (0.0, np.pi)]
                vs = [g_of(P, v) for v in vs if v is not None]
                return max(vs) if vs else None
            for par in (False, True):
                v0 = V((0, 0, 0), par); row = []; best = (v0 if v0 is not None else -9, 0, None)
                for u in DIRS[sig]:
                    for t in np.arange(0.01, 0.101, 0.01):
                        v = V(np.array(u) * t, par)
                        if v is not None and v > best[0]: best = (v, t, u)
                        row.append('%.2f:%s' % (t, '-' if v is None else '%+.5f' % (v - (v0 or 0))))
                print('[%4.0fs] d %d x %.2f sig %+d parity %-5s V(0) %s | max along ridges %.5f (t %.2f dir %s) excess %s'
                      % (time.time() - T0, d, xf, sig, par, 'infeas' if v0 is None else '%.5f' % v0, best[0], best[1], best[2],
                         '-' if v0 is None else '%+.5f' % (best[0] - v0)), flush=True)
                print('      ', ' '.join(row), flush=True)
