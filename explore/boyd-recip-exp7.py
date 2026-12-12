"""
boyd-recip-exp7.py -- test of Conjecture A3: free (uncoupled) directions for k spikes R^4, k spikes R^2,
2u unit spikes; hill-climb n log cap(K) at the Boyd radius from random starts and from the even
equally spaced star. A3 predicts the maximum is the equally spaced star with the best order.
usage: n k seed   (BUDGET seconds)          [Computed, numerical; local search]
"""
import os; os.environ.setdefault("OPENBLAS_NUM_THREADS", "1")
import numpy as np, sys, time
D = os.path.dirname(os.path.abspath(__file__))
h = {'__file__': os.path.join(D, 'boyd-recip-hedge.py'), '__name__': 'lib'}
exec(open(os.path.join(D, 'boyd-recip-hedge.py')).read(), h)
B0 = 1.5 * np.log(1.324717957244746)
n, k, seed = (int(x) for x in sys.argv[1:4]); u = n - 2 * k
budget = float(os.environ.get('BUDGET', '300')); t0 = time.time()
R = np.exp(B0 / n)
lens = np.array([R ** 4] * k + [R ** 2] * k + [1.0] * (2 * u))
def Bv(ang, M=24, rich=False):
    segs = [(0j, L * np.exp(1j * a)) for a, L in zip(ang, lens)]
    if not rich: return n * np.log(h['capacity'](segs, M))
    b1 = n * np.log(h['capacity'](segs, 24)); b2 = n * np.log(h['capacity'](segs, 48)); return (4 * b2 - b1) / 3
m = len(lens)
# even interleave start
pos = np.concatenate([np.arange(k) / k, (np.arange(k) + 0.5) / k, (np.arange(2 * u) + 0.25) / max(1, 2 * u)]) * 2 * np.pi
rng = np.random.default_rng(seed)
print('n=%d k=%d u=%d kappa=%.3f  even star: B=%.4f' % (n, k, u, k / n, Bv(pos, rich=True)), flush=True)
best = -1e9; r = 0
while time.time() - t0 < budget:
    ang = pos.copy() + (0.05 * rng.normal(size=m) if r % 2 == 0 else rng.random(m) * 2 * np.pi)
    cur = Bv(ang); step = 0.2
    for s in range(200):
        if time.time() - t0 > budget: break
        a2 = ang.copy(); i = rng.integers(m); a2[i] += step * rng.normal()
        v = Bv(a2)
        if v > cur: ang, cur = a2, v
        if s % 50 == 49: step *= 0.6
    v = Bv(ang, rich=True); best = max(best, v)
    print('  start %s: local max B = %.4f' % ('near-even' if r % 2 == 0 else 'random', v), flush=True); r += 1
print('BEST %.4f' % best)
