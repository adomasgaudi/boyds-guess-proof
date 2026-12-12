# Fork 3 margin budget (float, NOT rigorous): at degree d (far end of stage) and x near top, zero-remainder sum
# 2 sinh x + B_m/m per m (max over signs), and the float worst g_m with remainder (pipe.fscan).
import sys, json, numpy as np
from pipe import fromjson, L0, fscan
fn, k, d = sys.argv[1], int(sys.argv[2]), int(sys.argv[3])
certs = [fromjson(c) for c in json.load(open(fn))]
L = float(L0); s = 1.0 / d; xt = L * (1 - k * s)
out = []
for x in (xt, 0.97 * xt, 0.93 * xt, 0.85 * xt):
    row = []
    for m in range(1, k + 1):
        b = 0
        for sig in (1, -1):
            best = 1e9
            for c in certs:
                if c['n'] != m or c['sig'] != sig or s * c['d0'] > 1 + 1e-12: continue
                a, lam, w0, w1 = float(c['a']), float(c['lam']), float(c['w0']), float(c['w1'])
                best = min(best, lam * x + L * max(0.0, a * (1 - k * s) + s * (k * w0 + w1 * x)))
            b = max(b, best)
        row.append(2 * np.sinh(x) + b / m)
    out.append('x=%.4f: ' % x + ' '.join('%.4f' % v for v in row))
print(fn, 'd', d, '| zero-remainder sums per m:'); print('\n'.join(out))
print('float worst g_m with remainder (x >= 0.25):', ' '.join('%.4f' % v for v in fscan(certs, k, d)))
