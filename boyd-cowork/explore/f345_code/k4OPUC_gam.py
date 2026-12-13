# k4OPUC: profile of the coupled bound E2(gamma) = (sig I_4(gamma) + LP(gamma))/4 away from gamma = 0 (float).
# python k4OPUC_gam.py nt d sig xf
import sys; sys.path.insert(0, '.')
import numpy as np, time, warnings; warnings.filterwarnings('ignore')
from k4OPUC_lp import Prob, g_of
from scipy.optimize import minimize
nt, d, sig, xf = int(sys.argv[1]), int(sys.argv[2]), int(sys.argv[3]), float(sys.argv[4]); T0 = time.time()
def E2(g):
    P = Prob(4, d, xf, sig=sig, nt=nt, inside='exact', gs=list(g), K=4)
    v = P.solve({n: -P.I[n-1] for n in range(1, 4)})
    rem = (sig*P.I[3] - 8*np.sinh(P.x))/4
    return (None if v is None else g_of(P, v)), rem, np.abs(P.roots)
for ax in range(3):
    row = []
    for t in (0.02, 0.05, 0.1, 0.2, 0.3):
        for s in (1, -1):
            g = [0, 0, 0]; g[ax] = s*t; v, rem, r = E2(g)
            row.append('%+.2f:%s(rem %+.4f)' % (s*t, 'infeas' if v is None else '%.4f' % v, rem))
    print('[%4.0fs] gamma_%d' % (time.time()-T0, ax+1), ' '.join(row), flush=True)
rng = np.random.default_rng(5); best = (-1, None)
for t in range(24):
    g = rng.uniform(-0.25, 0.25, 3); v, rem, r = E2(g)
    if v is not None and v > best[0]: best = (v, g, rem)
print('[%4.0fs] random |gamma_j|<=0.25 (24 pts): max %.5f at %s (rem part %+.4f)' % (time.time()-T0, best[0], np.round(best[1], 3), best[2]), flush=True)
def f(g):
    if max(abs(g)) > 0.9: return 10
    v, _, _ = E2(g); return 10 if v is None else -v
r = minimize(f, best[1], method='Nelder-Mead', options=dict(maxfev=50))
print('[%4.0fs] Nelder-Mead from it: %.5f at %s' % (time.time()-T0, -r.fun, np.round(r.x, 4)), flush=True)
