"""
boyd-recip-exp3.py -- one pair of circle roots (u = 2), the rest off the circle and spread evenly
(jittered). Scan the circle-root angle phi and print n*log t_w(E) at the Boyd radius
(negative = extended Pritsker argument works for that configuration). Also: the same with
the off-circle angles chosen adversarially near the arcs.  [Computed, numerical]
"""
import os; os.environ.setdefault("OPENBLAS_NUM_THREADS", "1")
import numpy as np, sys
D = os.path.dirname(os.path.abspath(__file__))
g = {'__file__': os.path.join(D, 'boyd-recip-exp1.py'), '__name__': 'lib'}
exec(open(os.path.join(D, 'boyd-recip-exp1.py')).read(), g)
nlogtw, B0 = g['nlogtw'], g['B0']
T = np.exp(B0)
for n in (20, 40, 80):
    kc = (n - 2 - 2) // 4            # complex off-circle directions (upper half)
    nreal = (n - 2) // 2 - 2 * kc    # real off-circle pairs
    rng = np.random.default_rng(3)
    print('n=%d: %d complex off-circle quadruples, %d real pairs, u=2' % (n, kc, nreal))
    for phi_frac in (0.05, 0.1, 0.15, 0.2, 0.24, 0.3, 0.35, 0.4, 0.45):
        vals = []
        for rep in range(3):
            up = (np.arange(kc) + 0.5 + 0.8 * (rng.random(kc) - 0.5)) / kc * np.pi
            psis = list(up) + list(-up) + [0.0 if j % 2 == 0 else np.pi for j in range(nreal)]
            phi = phi_frac * np.pi
            v, arcl, C = nlogtw(psis, [phi, -phi], n, T, 16)
            vals.append(v)
        print('  phi=%.2f pi  arcs total %.3f   n log t_w: %s' % (phi_frac, arcl, ' '.join('%.4f' % x for x in vals)), flush=True)
