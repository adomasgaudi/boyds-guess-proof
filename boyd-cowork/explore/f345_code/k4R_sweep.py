# K4R pre-check 6.1(d) (FLOAT): region sweep of K4-TESTS (k4T_thmR_reg/opt logic) with the bounds of the d0 = 33 certificate
# file applied at degree d.  Kill rule: max |S_n|/n > 0.9 (n = 5, 6, 7) or min S_8 < -11.  usage: file N d...
import os; os.environ['OMP_NUM_THREADS'] = '1'
import sys, json, numpy as np, warnings; warnings.filterwarnings('ignore')
from fractions import Fraction as Fr
from scipy.optimize import minimize
sys.path.insert(0, '../f_code'); from flp import fromjson, L0
from k4OPUC_lp import cin_data
C = [fromjson(c) for c in json.load(open(sys.argv[1]))]; N = int(sys.argv[2]); rng = np.random.default_rng(5)
def b(c, s, x): return float(c['lam'] * x + L0 * max(Fr(0), c['a'] * (1 - 4 * s) + s * (4 * c['w0'] + c['w1'] * x)))
for d in map(int, sys.argv[3:]):
    top = float(L0) * (1 - 4 / d); s = Fr(1, d)
    for xf in (1.0, 0.98, 0.96, 0.94, 0.92, 0.90, 0.88, 0.85):
        x = xf * top; xr = Fr(x).limit_denominator(10**8)
        Bp = {n: min([b(c, s, xr) for c in C if c['n'] == n and c['sig'] == 1]) for n in range(1, 9)}
        Bm = {n: min([b(c, s, xr) for c in C if c['n'] == n and c['sig'] == -1]) for n in range(1, 9)}
        def viol(I):
            v = sum(max(0, -Bp[n] - I[n - 1]) + max(0, I[n - 1] - Bm[n]) for n in (1, 2, 3))
            return v + min(max(0, 4 - Bp[4] - I[3]), max(0, 4 - Bm[4] + I[3]))
        def tot(I, n): return max(I[n - 1] + Bp[n], -I[n - 1] + Bm[n]) / n if n < 8 else I[7] - Bm[8]
        best = {n: -9.0 for n in (5, 6, 7)}; b8 = 99.0; cnt = 0; starts = []
        G = np.vstack([rng.uniform(-0.5, 0.5, (N, 3)), rng.uniform(-0.12, 0.12, (N, 3)), np.zeros((1, 3))])
        for g in G:
            for e in (1, -1):
                _, I = cin_data(x, list(g), e, 8)
                if viol(I) > 0: continue
                cnt += 1; starts.append((g, e))
                for n in (5, 6, 7): best[n] = max(best[n], tot(I, n))
                b8 = min(b8, tot(I, 8))
        for n in (5, 6, 7, 8):
            for g0, e in starts[:: max(1, len(starts) // 8)][:8]:
                f = lambda g: (-tot(cin_data(x, list(g), e, 8)[1], n) if n < 8 else tot(cin_data(x, list(g), e, 8)[1], 8)) + 100 * viol(cin_data(x, list(g), e, 8)[1])
                r = minimize(f, g0, method='Nelder-Mead', options={'maxfev': 300})
                I = cin_data(x, list(r.x), e, 8)[1]
                if viol(I) < 1e-9:
                    if n < 8: best[n] = max(best[n], tot(I, n))
                    else: b8 = min(b8, tot(I, 8))
        if cnt == 0: print('d %d x %.2f top: region EMPTY in %d samples' % (d, xf, 2 * len(G)), flush=True); continue
        kill = max(best.values()) > 0.9 or b8 < -11
        print('d %d x %.2f top: %d hits | max |S_n|/n n=5,6,7: %.4f %.4f %.4f | min S_8 %.3f%s' % (d, xf, cnt, best[5], best[6], best[7], b8, '  KILL' if kill else ''), flush=True)
