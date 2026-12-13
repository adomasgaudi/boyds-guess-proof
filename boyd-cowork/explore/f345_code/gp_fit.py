# GAP-PATTERN analysis of run1.log (FLOAT). P(D) = k=1 top value at degree D; delta = z_k(d) - P(d/k); r = g_k - z_k.
import json, numpy as np, sys
rows = [json.loads(l) for l in open(sys.argv[1] if len(sys.argv) > 1 else 'gp_run1.log') if l.startswith('{')]
k1 = sorted((r['d'], r['z1']) for r in rows if r['k'] == 1)
lD = np.log([d for d, _ in k1]); P1 = np.array([v for _, v in k1])
P = lambda D: float(np.interp(np.log(D), lD, P1))
L = 0.4218069; th = 1.324717957244746
print('P(D)-2sinh(L(1-1/D)) * sqrt(D):', ' '.join('%d:%.3f' % (d, (v - 2*np.sinh(L*(1-1/d))) * np.sqrt(d)) for d, v in k1))
for k in range(2, 8):
    R = sorted((r for r in rows if r['k'] == k), key=lambda r: r['d'])
    if not R: continue
    print('k', k)
    for r in R:
        d = r['d']; D = d / k
        zs = ' '.join('z%d=%.4f' % (m, r['z%d' % m]) for m in range(1, k + 1))
        gs = ' '.join('g%d=%.4f' % (m, r['g%d' % m]) for m in range(2, k + 1) if 'g%d' % m in r)
        bind = max(range(2, k + 1), key=lambda m: r.get('g%d' % m, 0))
        print('  d %3d D %5.1f | P(D) %.4f delta %.4f rem/k %.4f | g_k %.4f | binding m %d | %s' % (
            d, D, P(D), r['z%d' % k] - P(D), r['g%d' % k] - r['z%d' % k], r['g%d' % k], bind, gs))
    g = [(r['d'], max(r.get('g%d' % m, r['z%d' % m]) for m in range(1, k + 1))) for r in R]
    for (d1, a), (d2, b) in zip(g, g[1:]):
        if a >= 1 > b: print('  float threshold (max_m g_m = 1 at top): d* = %.1f, d*/k = %.2f' % (d1 + (a - 1) / (a - b) * (d2 - d1), (d1 + (a - 1) / (a - b) * (d2 - d1)) / k))
