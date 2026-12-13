# K4-PICK (FLOAT): explore the ridge gamma_3 ~ -gamma_1 where the coupled value exceeds the pull-back value.
import sys, time, numpy as np
from scipy.optimize import minimize
from k4pick_cpl import Coupled, L
d = int(sys.argv[1]); xf = float(sys.argv[2]); sig = int(sys.argv[3])
x = xf * L * (1 - 4 / d); t = time.time(); C = Coupled(d, x, sig, nt=1200); v0 = C.V([0, 0, 0])
print('d %d x %.4f sig %+d V(0) %.5f' % (d, x, sig, v0), flush=True)
for s in (1, -1):
    for tt in (0.02, 0.04, 0.06, 0.08, 0.1, 0.12):
        g = [tt, 0.0, -s * tt]; v = C.V(g); print('  g %s V-V(0) %s' % (g, v if v is None else '%+.5f' % (v - v0)), flush=True)
def f(gg):
    v = C.V(list(gg)); return 9.0 if (v is None or not np.isfinite(v)) else -(v - v0)
best = None
for g0 in ([0.06, 0.0, -0.06], [0.08, 0.01, -0.08], [-0.06, 0.0, 0.06], [0.06, 0, 0.06]):
    r = minimize(f, np.array(g0, float), method='Nelder-Mead', options={'maxfev': 70, 'xatol': 1e-4, 'fatol': 1e-6})
    v, info = C.V(list(r.x), ret=True)
    print('  NM from %s: V-V(0) %+.5f at %s | I %s |roots| %s mu %s [%.0fs]' % (g0, -r.fun, np.round(r.x, 4), np.round(info['I'], 4),
          np.round(np.sort(np.abs(info['roots'])), 4), np.round(info['mu'], 3), time.time() - t), flush=True)
