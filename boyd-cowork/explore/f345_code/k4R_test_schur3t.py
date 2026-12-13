# K4R tests of k4R_schur3t.prove_remainder_t (no annuli): must prove float sup + tol, must NOT prove sup - tol (m = 3),
# and Boyd's family tightness, as unified/test_schur.py.
import sys, os, time, numpy as np
sys.path.insert(0, os.path.join(os.path.dirname(os.path.abspath(__file__)), '..', 'unified'))
from fractions import Fraction as Fr
from k4R_schur3t import prove_remainder_t
from spec_schur import prove_remainder
from schurf import box_sup
for x, B in ((0.39, [0.15, 0.35]), (0.37, [0.2, 0.5])):
    for sig in (1, -1):
        fs = box_sup(3, x, B, B, sig, ngrid=7)[0] - 6 * np.sinh(x); r = []
        for tol in (0.006, -0.006):
            st = {}; t = time.time()
            ok = prove_remainder_t(3, sig, Fr(x) - Fr(1, 1000), Fr(x), [-Fr(b) for b in B], [Fr(b) for b in B], Fr(fs) + Fr(tol), [], stats=st, maxboxes=60000 if tol > 0 else 3000)
            ok2 = prove_remainder(3, sig, Fr(x) - Fr(1, 1000), Fr(x), [-Fr(b) for b in B], [Fr(b) for b in B], Fr(fs) + Fr(tol), cap=False, maxboxes=60000 if tol > 0 else 3000)
            r.append('%s/%s (%d boxes, %.1fs)' % (ok, ok2, st['boxes'], time.time() - t))
        print('x %.2f sig %+d sup-6sinh %.5f | +tol: t-version/spec_schur %s | -tol: %s' % (x, sig, fs, r[0], r[1]), flush=True)
th = 1.3247179572447460260; x = Fr(np.log(th)).limit_denominator(10**9); z = [Fr(0)] * 2; e = Fr(1, 10**6)
print('Boyd m=3: < +1e-6:', prove_remainder_t(3, -1, x, x, z, z, e, []), '; < -1e-6:', prove_remainder_t(3, -1, x, x, z, z, -e, [], maxboxes=2000))
