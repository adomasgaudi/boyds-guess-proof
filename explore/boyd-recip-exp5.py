"""
boyd-recip-exp5.py -- Dimitrov hedgehog WITHOUT the angle coupling (the setting of Theorem K):
k spikes of length R^4, k of length R^2, 2u of length 1, placed freely. Equally spaced
directions with several interleavings, at the Boyd radius R^n = theta0^{3/2}.
Compare with the coupled configurations of exp4 (spikes at 2psi and 4psi of the same psi).
Prints B = n log cap(K) (Richardson M = 24, 48).  [Computed, numerical]
"""
import os; os.environ.setdefault("OPENBLAS_NUM_THREADS", "1")
import numpy as np
D = os.path.dirname(os.path.abspath(__file__))
h = {'__file__': os.path.join(D, 'boyd-recip-hedge.py'), '__name__': 'lib'}
exec(open(os.path.join(D, 'boyd-recip-hedge.py')).read(), h)
B0 = 1.5 * np.log(1.324717957244746)
def B(lengths, n):
    m = len(lengths)
    segs = [(0j, L * np.exp(2j * np.pi * j / m)) for j, L in enumerate(lengths)]
    b1 = n * np.log(h['capacity'](segs, 24)); b2 = n * np.log(h['capacity'](segs, 48))
    return (4 * b2 - b1) / 3
for n, u in ((20, 0), (20, 2), (20, 4), (40, 0), (40, 4), (40, 8), (40, 12)):
    k = (n - u) // 2
    R = np.exp(B0 / n)
    L4, L2, L1 = [R ** 4] * k, [R ** 2] * k, [1.0] * (2 * u)
    pats = {}
    pats['blocks'] = L4 + L2 + L1
    alt = []
    for i in range(k): alt += [R ** 4, R ** 2]
    pats['alt 4,2 then units'] = alt + L1
    # spread: interleave as evenly as possible by sorting fractional positions
    items = [(i / k, R ** 4) for i in range(k)] + [((i + 0.5) / k, R ** 2) for i in range(k)] + [((j + 0.25) / max(1, 2 * u), 1.0) for j in range(2 * u)]
    pats['even interleave'] = [L for _, L in sorted(items)]
    pats['all long (Dimitrov worst)'] = [R ** 4] * (2 * k + 2 * u)
    print('n=%d u=%d kappa=%.3f  ' % (n, u, k / n) + '  '.join('%s: %.4f' % (nm, B(p, n)) for nm, p in pats.items()), flush=True)
