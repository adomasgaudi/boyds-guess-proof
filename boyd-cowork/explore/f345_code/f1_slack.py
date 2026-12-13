# fork 1 helper (float, NOT rigorous): slack T - remainder for m = 3 at single degree D near the top of x
import json, sys, numpy as np
from fractions import Fraction as Fr
from pipe import cell_B, sinh_up, R, fromjson
from schurf import box_sup
fn, D = sys.argv[1], int(sys.argv[2]); xs = [float(v) for v in sys.argv[3:]]
certs = [fromjson(c) for c in json.load(open(fn))]; s = Fr(1, D)
for xf in xs:
    x2 = Fr(xf).limit_denominator(10**6); x1 = x2 - Fr(1, 10**5)
    B = cell_B(certs, 3, s, s, x1, x2); sh = float(R(sinh_up(x2)))
    for sig in (1, -1):
        T = 3 - float(B[(3, sig)]) - 6 * sh
        rem = box_sup(3, float(x2), [float(B[(n, 1)]) for n in (1, 2)], [float(B[(n, -1)]) for n in (1, 2)], sig)[0] - 6 * np.sinh(float(x2))
        print('x %.5f sig %+d room %.5f remainder %.5f slack %+.5f  B+ %s B- %s' % (xf, sig, T, rem, T - rem, [round(float(B[(n, 1)]), 5) for n in (1, 2, 3)], [round(float(B[(n, -1)]), 5) for n in (1, 2, 3)]))
