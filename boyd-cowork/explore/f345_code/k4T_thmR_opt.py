# K4-TESTS Theorem R test: multi-start penalised maximisation of |I_n|/n (n = 5, 6, 7) and of -I_8 over the region R(x)
# of k4T_thmR_reg.py (the random sampling there hits R rarely).  python k4T_thmR_opt.py d xf nstart
import os; os.environ['OMP_NUM_THREADS'] = '1'
import sys, time, numpy as np, warnings; warnings.filterwarnings('ignore')
from k4T_split import SplitLP, L
from k4OPUC_lp import cin_data
from scipy.optimize import minimize
T0 = time.time(); d = int(sys.argv[1]); xf = float(sys.argv[2]); NS = int(sys.argv[3]); rng = np.random.default_rng(11)
x = xf * L * (1 - 4 / d)
Bp = {n: SplitLP(n, 4, d, x, nt=max(2400, 601 * n))(1) for n in range(1, 9)}
Bm = {n: SplitLP(n, 4, d, x, nt=max(2400, 601 * n))(-1) for n in range(1, 9)}
def viol(I):
    v = sum(max(0, -Bp[n] - I[n - 1]) + max(0, I[n - 1] - Bm[n]) for n in (1, 2, 3))
    return v + min(max(0, 4 - Bp[4] - I[3]), max(0, 4 - Bm[4] + I[3]))
out = []
for n in (5, 6, 7, 8):
    best = (-9, None)
    for e in (1, -1):
        for _ in range(NS):
            g0 = rng.uniform(-0.3, 0.3, 3)
            def f(g, n=n, e=e):
                if np.max(np.abs(g)) >= 0.999: return 1e3
                _, I = cin_data(x, list(g), e, 8)
                val = abs(I[n - 1]) / n if n < 8 else -I[7]
                return -val + 50 * viol(I)
            r = minimize(f, g0, method='Nelder-Mead', options={'maxfev': 400, 'xatol': 1e-6, 'fatol': 1e-8})
            _, I = cin_data(x, list(r.x), e, 8)
            if viol(I) < 1e-7:
                val = abs(I[n - 1]) / n if n < 8 else -I[7]
                if val > best[0]: best = (val, (tuple(np.round(r.x, 4)), e))
    out.append((n, best))
s = []
for n, (v, w) in out:
    if w is None: s.append('n%d: no feasible point' % n); continue
    if n < 8: s.append('n%d: sup|I_n|/n %.4f + B_n/n %.4f = %.4f (FABLE threshold on B_n/n: %.4f) at %s' % (n, v, max(Bp[n], Bm[n]) / n, v + max(Bp[n], Bm[n]) / n, 1 - v, w))
    else: s.append('S_8 >= %.3f - %.3f = %.3f (threshold on B_8/8: %.4f) at %s' % (-v, Bm[8], -v - Bm[8], (12 - v) / 8, w))
print('[%5.0fs] d %d x %.2f top, %d starts per sign: ' % (time.time() - T0, d, xf, NS) + ' | '.join(s), flush=True)
