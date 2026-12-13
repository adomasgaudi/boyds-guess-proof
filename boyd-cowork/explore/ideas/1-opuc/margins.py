# 1-opuc (AI-only, FLOAT, not rigorous): zero-remainder top-row budget g = 2 sinh x + B_k(x)/k
# B_k^box = analytic sup of |O_k| for annulus-confined c_out (= best any pure OPUC/Verblunsky/model-space bound can give)
# B_k^LP  = existing cyclotomic certificate (f9_tilt.CertLP), for comparison.
import sys, time, numpy as np
sys.path.insert(0, '../../f345_code'); sys.path.insert(0, '../../f_code')
from f9_tilt import CertLP, L
def box(k, d, x):
    tau = L / d; nfull = int(x // tau); rem = x - nfull * tau
    return 2 * (nfull * np.sinh(k * tau) + np.sinh(k * rem))
for k, d in [(4, 41), (5, 60)]:
    top = L * (1 - k / d)
    for xf in (1.0, 0.96, 0.92):
        x = xf * top; t = time.time(); lp = CertLP(k, k, d, x)
        Bl = max(lp([0.0] * (k - 1) + [float(s)]) for s in (1, -1))
        print('k %d d %d x/top %.2f: 2sinh x %.4f | box g %.4f | LP g %.4f  [%.0fs]' % (
            k, d, xf, 2 * np.sinh(x), 2 * np.sinh(x) + box(k, d, x) / k, 2 * np.sinh(x) + Bl / k, time.time() - t), flush=True)
for kap in (1/38, 0.1, 0.2, 0.289, 1/3):
    g = max(2*np.sinh(xf*L*(1-kap)) + 2*xf*(1-kap)*np.sinh(kap*L)/kap for xf in np.linspace(0,1,101))
    print('d->inf, k = %.4f d: box g = %.4f' % (kap, g))
print('d->inf, k fixed: box g = %.4f' % (2*np.sinh(L) + 2*L))
