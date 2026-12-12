"""
boyd-conjh-curve.py -- the threshold curve of the generalised Jensen method (Theorem J_G):
for given kappa, the largest c = (1/4) log x such that the LP of boyd-conjh-lp.py still finds G with
C(G) < 2 pi (bisection on x). Compare Theorem K's c(kappa) (single log test function).
usage: python boyd-conjh-curve.py kappa      [Computed, numerical; LP on grids, D = 16, T = 192]
"""
import os; os.environ.setdefault("OPENBLAS_NUM_THREADS", "1")
os.environ.setdefault('LAMS', '2'); os.environ.setdefault('NTH', '0'); os.environ.setdefault('CBOUND', '1e6')
import numpy as np, sys
D = os.path.dirname(os.path.abspath(__file__))
g = {'__file__': os.path.join(D, 'boyd-conjh-lp.py'), '__name__': 'lib'}
exec(open(os.path.join(D, 'boyd-conjh-lp.py')).read(), g)
kappa = float(sys.argv[1])
lo, hi = 0.36, 0.56       # c = n log R
for _ in range(8):
    c = (lo + hi) / 2; x = np.exp(4 * c)
    res, B = g['solve'](kappa, x, 16, 192, 20)
    ok = res.status == 0 and res.fun < 2 * np.pi
    if ok: lo = c
    else: hi = c
print('kappa=%.3f  J_G threshold c in [%.4f, %.4f]   (LP on coarse grid; Theorem K: see KAPPA-BOUND)' % (kappa, lo, hi), flush=True)
