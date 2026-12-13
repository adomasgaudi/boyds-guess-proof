# Tests of spec_schur against a float estimate of the supremum: must prove sup + tol, must NOT prove sup - tol;
# and tightness at Boyd's family (all gamma_j = 0: sup of -I_m - 2 m sinh x over the zero box is exactly 0).
import sys, os, time, numpy as np
sys.path.insert(0, os.path.join(os.path.dirname(os.path.abspath(__file__)), '..', 'f345_code'))
from fractions import Fraction as Fr
from spec_schur import prove_remainder
from schurf import box_sup
for m, x, B in ((3, 0.39, [0.15, 0.35]), (4, 0.38, [0.17, 0.38, 0.62]), (4, 0.292, [0.292, 0.606, 0.9]), (5, 0.37, [0.19, 0.42, 0.68, 0.97])):
    for sig in (1, -1):
        fs = box_sup(m, x, B, B, sig, ngrid=7 if m <= 4 else 5)[0] - 2 * m * np.sinh(x); r = []
        for tol in (0.002 * m, -0.002 * m):
            st = {}; t = time.time()
            ok = prove_remainder(m, sig, Fr(x) - Fr(1, 1000), Fr(x), [-Fr(b) for b in B], [Fr(b) for b in B], Fr(fs) + Fr(tol), cap=False, stats=st, maxboxes=60000 if tol > 0 else 3000)
            r.append('%s (%d boxes, %.1fs)' % (ok, st['boxes'], time.time() - t))
        print('m %d sig %+d x %.3f: float sup - 2m sinh x = %.5f | sup+%.3f: %s | sup-%.3f: %s' % (m, sig, x, fs, 0.002 * m, r[0], 0.002 * m, r[1]), flush=True)
th = 1.3247179572447460260
for m in (3, 4, 5):     # Boyd's family x^(3m)+x^(2m)-1: I_n = 0 for n < m, x = log theta; remainder must be exactly 0 there
    x = Fr(np.log(th)).limit_denominator(10**9); z = [Fr(0)] * (m - 1); e = Fr(1, 10**6)
    print('Boyd m=%d: proved remainder < +1e-6 on the zero box: %s ; proved < -1e-6: %s' % (m, prove_remainder(m, -1, x, x, z, z, e, cap=False), prove_remainder(m, -1, x, x, z, z, -e, cap=False, maxboxes=2000)))
