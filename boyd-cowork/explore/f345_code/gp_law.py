# GAP-PATTERN: test the law d0(k) = k D*(k), D* from 2 sinh(L_B(1-1/D)) + (beta_1(D) + gam (k-1))/sqrt(D) = 1 (FLOAT).
import json, numpy as np
th = 1.324717957244746; LB = 1.5 * np.log(th)
rows = [json.loads(l) for l in open('gp_run1.log') if l.startswith('{')]
def G(r): return max(r.get('g%d' % m, r['z%d' % m]) for m in range(1, r['k'] + 1))
def beta(r): D = r['d'] / r['k']; return np.sqrt(D) * (G(r) - 2 * np.sinh(LB * (1 - 1 / D)))
b1 = sorted((r['d'], beta(r)) for r in rows if r['k'] == 1 and r['d'] <= 30)
B1 = lambda D: float(np.interp(D, [a for a, _ in b1], [b for _, b in b1]))
# decomposition at D = 10 and 12 (interpolated in d)
for D0 in (10.0, 12.0):
    out = []
    for k in range(1, 8):
        R = sorted((r for r in rows if r['k'] == k), key=lambda r: r['d'])
        if not R: continue
        Ds = [r['d'] / k for r in R]
        if not (Ds[0] <= D0 <= Ds[-1]): continue
        bk = np.interp(D0, Ds, [beta(r) for r in R])
        dl = np.interp(D0, Ds, [np.sqrt(r['d'] / k) * (r['z%d' % k] - B1(r['d'] / k) / np.sqrt(r['d'] / k) - 2 * np.sinh(LB * (1 - k / r['d']))) for r in R]) if k > 1 else 0
        rm = np.interp(D0, Ds, [np.sqrt(r['d'] / k) * (r.get('g%d' % k, r['z%d' % k]) - r['z%d' % k]) for r in R])
        out.append('k%d beta %.3f (excess %.3f = inside %.3f + rem %.3f)' % (k, bk, bk - B1(D0), dl, rm))
    print('D = %.0f: ' % D0 + ' | '.join(out))
# observed float thresholds
obs = {}
for k in range(1, 8):
    R = sorted((r for r in rows if r['k'] == k), key=lambda r: r['d'])
    g = [(r['d'], G(r)) for r in R]
    for (d1, a), (d2, b) in zip(g, g[1:]):
        if a >= 1 > b: obs[k] = d1 + (a - 1) / (a - b) * (d2 - d1); break
print('observed float d*:', {k: round(v, 1) for k, v in obs.items()})
def Dstar(gam, k):
    Ds = np.linspace(5, 30, 25001)
    f = np.array([2 * np.sinh(LB * (1 - 1 / D)) + (B1(D) + gam * (k - 1)) / np.sqrt(D) - 1 for D in Ds])
    i = np.where(f > 0)[0]; return Ds[i[-1]] if len(i) else None
for gam in (0.019, 0.020, 0.021, 0.022):
    print('gamma %.3f: predicted d0 = ' % gam + ' '.join('k%d %.1f' % (k, k * Dstar(gam, k)) for k in range(1, 8)))
