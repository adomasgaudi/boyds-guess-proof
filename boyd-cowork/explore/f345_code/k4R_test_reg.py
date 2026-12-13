# K4R self-tests for k4R_reg.I_vec / enclose against the float cin_data of k4OPUC_lp (independent root finding).
import numpy as np, sys
from fractions import Fraction as Fr
from k4R_reg import enclose, I_vec
from k4OPUC_lp import cin_data
rng = np.random.default_rng(1); worst = 0; bad = 0
for t in range(200):
    x = rng.uniform(0.25, 0.39); g = rng.uniform(-0.99, 0.99, 3); s = int(rng.choice([1, -1]))
    _, I = cin_data(x, list(g), s, 8)
    lo = [Fr(x).limit_denominator(10**9)] + [Fr(v).limit_denominator(10**9) for v in g]; hi = [v + Fr(1, 10**7) for v in lo]
    E = enclose(lo, hi, s)
    for n in range(8):
        l, u = float(E[n][0].mid()), float(E[n][1].mid())
        if not (l - 1e-5 <= I[n] <= u + 1e-5): bad += 1
        worst = max(worst, u - l)
print('point tests: bad', bad, 'max width %.2e' % worst)
# Boyd-type check: g = 0 gives I_4 = -sigma 8 sinh x?  (FABLE-B section 3: I_4 = -+8 sinh x for s = +-1), I_8 = -8 sinh 2x
for s in (1, -1):
    x = Fr(37, 100); E = enclose([x, Fr(0), Fr(0), Fr(0)], [x, Fr(0), Fr(0), Fr(0)], s)
    print('g=0 s=%+d: I_4 in [%.6f, %.6f] (8 sinh x = %.6f), I_8 in [%.6f, %.6f] (-8 sinh 2x = %.6f), I_1 %.2e' % (s, float(E[3][0].mid()), float(E[3][1].mid()), 8*np.sinh(.37), float(E[7][0].mid()), float(E[7][1].mid()), -8*np.sinh(.74), float(E[0][1].mid())))
# wide box: enclosure must contain sampled values
lo = [Fr(30, 100), Fr(-1, 10), Fr(0), Fr(1, 5)]; hi = [Fr(32, 100), Fr(0), Fr(1, 10), Fr(3, 10)]
E = enclose(lo, hi, -1); ok = True
for t in range(2000):
    v = [rng.uniform(float(a), float(b)) for a, b in zip(lo, hi)]; _, I = cin_data(v[0], v[1:], -1, 8)
    ok &= all(float(E[n][0].mid()) - 1e-9 <= I[n] <= float(E[n][1].mid()) + 1e-9 for n in range(8))
print('box containment', ok, 'widths', ['%.3f' % (float(E[n][1].mid()) - float(E[n][0].mid())) for n in range(8)])
