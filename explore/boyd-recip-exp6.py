"""
boyd-recip-exp6.py -- what a sharp three-length hedgehog bound ("Conjecture A3", BOYD-RECIPROCAL.md
section 5) would give. Equally spaced directions; k spikes R^4, k spikes R^2, 2u unit spikes
(n = 2k + u = 40). For each kappa: the largest n log cap over 13 orders (even interleave,
blocks, alternating-then-units, 10 random), and the threshold c* = n log R at which that
largest capacity equals 1 (bisection). Boyd needs c* >= B0 = 0.4218. Theorem K (proved, given J)
gives c(kappa).  Also c* when the unit spikes are lengthened to R^2 (two-length, unequal counts).
[Computed, numerical; panel method with Richardson extrapolation]
"""
import os; os.environ.setdefault("OPENBLAS_NUM_THREADS", "1")
import numpy as np
D = os.path.dirname(os.path.abspath(__file__))
h = {'__file__': os.path.join(D, 'boyd-recip-hedge.py'), '__name__': 'lib'}
exec(open(os.path.join(D, 'boyd-recip-hedge.py')).read(), h)
B0 = 1.5 * np.log(1.324717957244746)
def B(codes, n, c):
    R = np.exp(c / n); L = {4: R ** 4, 2: R ** 2, 0: 1.0}
    m = len(codes)
    segs = [(0j, L[x] * np.exp(2j * np.pi * j / m)) for j, x in enumerate(codes)]
    b1 = n * np.log(h['capacity'](segs, 24)); b2 = n * np.log(h['capacity'](segs, 48))
    return (4 * b2 - b1) / 3
def orders(k, u, rng):
    out = {}
    items = [(i / k, 4) for i in range(k)] + [((i + 0.5) / k, 2) for i in range(k)] + [((j + 0.25) / max(1, 2 * u), 0) for j in range(2 * u)]
    out['even'] = [x for _, x in sorted(items)]
    out['blocks'] = [4] * k + [2] * k + [0] * (2 * u)
    out['alt+units'] = sum([[4, 2] for _ in range(k)], []) + [0] * (2 * u)
    base = [4] * k + [2] * k + [0] * (2 * u)
    for r in range(10):
        p = list(base); rng.shuffle(p); out['rand%d' % r] = p
    return out
def thresh(codes, n):
    lo, hi = 0.2, 1.0
    for _ in range(25):
        mid = (lo + hi) / 2
        if B(codes, n, mid) < 0: lo = mid
        else: hi = mid
    return (lo + hi) / 2
Kc = {0.5: 0.379, 0.45: 0.391, 0.4: 0.405, 0.35: 0.4218}
n = 40; rng = np.random.default_rng(0)
print('kappa  worst-order  B(at B0)  c*(worst)   c*(units->R^2, even)   Theorem K c(kappa)')
for k in (20, 18, 16, 15, 14):
    u = n - 2 * k
    ords = orders(k, u, rng)
    vals = {nm: B(o, n, B0) for nm, o in ords.items()}
    worst = max(vals, key=vals.get)
    cs = thresh(ords[worst], n)
    lifted = [4 if x == 4 else 2 for x in ords['even']]
    cl = thresh(lifted, n)
    print('%.3f  %-10s  %.4f   %.4f      %.4f                 %s' % (k / n, worst, vals[worst], cs, cl, Kc.get(round(k / n, 3), '-')), flush=True)
