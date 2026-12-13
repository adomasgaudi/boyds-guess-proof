# check_criterion.py: compare the closed-form m=2 criterion with direct FFT perturbation (verify2.run).
import numpy as np
from verify2 import run
def crit(L, xr):  # > 0 means pull-back NOT extremal (m=2, limit model)
    x = xr*L; return (L/np.pi)*np.tan(np.pi*xr/2) - 1/np.tanh(x/2)
agree = 0; tot = 0
for L in [0.2, 0.4218, 0.7, 1.0, 1.5, 2.0, 3.0]:
    for xr in [0.5, 0.7, 0.8, 0.85, 0.9, 0.93, 0.96, 0.98, 0.99]:
        best = -1
        for p in [1e-3, 3e-3]:
            for s1 in (1, -1):
                for s2 in (1, -1):
                    for sg in (1, -1):
                        try: v, pb, c1, r = run(xr, L, sg*p, s1, s2); best = max(best, v - pb)
                        except ValueError: pass
        c = crit(L, xr); tot += 1; ok = (best > 1e-12) == (c > 0); agree += ok
        if not ok or abs(c) < 0.3: print('L=%.3f x/L=%.2f crit %+.4f  FFT best excess %+.2e %s' % (L, xr, c, best, '' if ok else 'DISAGREE'))
print('agreement', agree, 'of', tot)
