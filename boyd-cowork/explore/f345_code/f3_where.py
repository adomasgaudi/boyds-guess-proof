# Fork 3 (float, NOT rigorous): g_5 profile over x for a cert file at degree d.
import sys, json, numpy as np
from pipe import fromjson, L0
from schurf import box_sup
fn, k, d = sys.argv[1], int(sys.argv[2]), int(sys.argv[3]); certs = [fromjson(c) for c in json.load(open(fn))]
L = float(L0); s = 1.0 / d; xt = L * (1 - k * s)
for x in np.linspace(float(sys.argv[4]), float(sys.argv[5]), int(sys.argv[6])):
    B = {}
    for n in range(1, k + 1):
        for sig in (1, -1):
            best = 2 * n * x * np.sinh(n * L * s) / (n * L * s)
            for c in certs:
                if c['n'] != n or c['sig'] != sig or s * c['d0'] > 1 + 1e-12: continue
                a, lam, w0, w1 = float(c['a']), float(c['lam']), float(c['w0']), float(c['w1'])
                best = min(best, lam * x + L * max(0.0, a * (1 - k * s) + s * (k * w0 + w1 * x)))
            B[(n, sig)] = best
    m = k; Bp = [B[(n, 1)] for n in range(1, m)]; Bm = [B[(n, -1)] for n in range(1, m)]
    g = [(box_sup(m, x, Bp, Bm, sg, refine=False)[0] + B[(m, sg)]) / m for sg in (1, -1)]
    print('x %.4f (x/top %.3f)  g5+ %.4f  g5- %.4f   zero-rem %.4f' % (x, x / xt, g[0], g[1], 2 * np.sinh(x) + max(B[(m, 1)], B[(m, -1)]) / m))
