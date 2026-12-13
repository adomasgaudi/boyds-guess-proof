# K4-GAS diagnostics: best LLL key value per degree on the extremal measure; sanity check of the pricing on a planted
# measure (atoms = roots of a known integer polynomial, where the answer is -inf); potential of sigma on the circles.
import sys, numpy as np
from k4GAS_lll import *
S = setup(4, 4, 41, 400); rows = [keyrow_cyc(S, q) for q in keyset(4)]
v, X = solve(S, rows); at = atoms(S, X)
print('LP %.5f; atoms %d, total root count %.3f' % (v, len(at), sum(m for _, m in at)))
for e in (4, 8, 12, 16, 20, 24, 30, 36, 40):
    best = min(min(price(S, X, e, power=p, eps=eps)[:3]) for p in (1.0, 0.5) for eps in (1e-6, 1e-3))
    print('deg %2d: best int log|Q| dsigma (root units) = %+.4f  Q=%s' % (e, best[0], best[1][:12]), flush=True)
# potential (root units) of sigma at points of the three circles
th = S['th']
for r in (1.0, S['R1'], S['r2']):
    z = r * np.exp(1j * th)
    U = np.array([sum(m * np.log(abs(zz - w) + 1e-300) for w, m in at) for zz in z])
    print('circle r=%.4f: potential min %.3f, max %.3f, fraction of circle with U<0: %.3f' % (r, U.min(), U.max(), np.mean(U < 0)))
