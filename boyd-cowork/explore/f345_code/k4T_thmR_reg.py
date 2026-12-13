# K4-TESTS Theorem R test, decoupled worst case (FLOAT).  python k4T_thmR_reg.py N d...
# Region R(x) (FABLE-B section 4, but with the MEASURED certificate values instead of assumed omegas):
#   -B_n^+ <= I_n(g) <= B_n^-  (n = 1, 2, 3),   |I_4(g)| >= 4 - B_4^(sign),   eps = gamma_4 = +-1,
# where B_n^{+-} bound +-O_n (SplitLP, untilted, unconfined).  On R(x):
#   max |S_n|/n <= sup_R |I_n|/n + B_n/n  (n = 5, 6, 7; need < 1),   min S_8 >= inf_R I_8 - B_8^-  (need > -12).
import os; os.environ['OMP_NUM_THREADS'] = '1'
import sys, time, numpy as np, warnings; warnings.filterwarnings('ignore')
from k4T_split import SplitLP, L
from k4OPUC_lp import cin_data
from scipy.optimize import minimize
T0 = time.time(); N = int(sys.argv[1]); rng = np.random.default_rng(3)
for d in map(int, sys.argv[2:]):
    for xf in (1.0, 0.96, 0.93, 0.9, 0.85, 0.8):
        x = xf * L * (1 - 4 / d)
        Bp = {n: SplitLP(n, 4, d, x, nt=max(2400, 601 * n))(1) for n in range(1, 9)}
        Bm = {n: SplitLP(n, 4, d, x, nt=max(2400, 601 * n))(-1) for n in range(1, 9)}
        def inR(I):
            if any(I[n - 1] < -Bp[n] - 1e-12 or I[n - 1] > Bm[n] + 1e-12 for n in (1, 2, 3)): return False
            return (I[3] >= 4 - Bp[4]) or (-I[3] >= 4 - Bm[4])     # S_4 = +4 needs O_4 = 4 - I_4 <= B_4^+, S_4 = -4 needs -O_4 <= B_4^-
        def viol(I):
            v = sum(max(0, -Bp[n] - I[n - 1]) + max(0, I[n - 1] - Bm[n]) for n in (1, 2, 3))
            return v + min(max(0, 4 - Bp[4] - I[3]), max(0, 4 - Bm[4] + I[3]))
        best = {n: (-1.0, None) for n in (5, 6, 7)}; b8 = (99.0, None); cnt = 0; hits = []
        G = np.vstack([rng.uniform(-0.6, 0.6, (N, 3)), rng.uniform(-0.15, 0.15, (N // 4, 3)), np.zeros((1, 3))])
        for g in G:
            for e in (1, -1):
                _, I = cin_data(x, list(g), e, 8)
                if not inR(I): continue
                cnt += 1; hits.append((g, e))
                for n in (5, 6, 7):
                    if abs(I[n - 1]) / n > best[n][0]: best[n] = (abs(I[n - 1]) / n, (tuple(np.round(g, 3)), e))
                if I[7] < b8[0]: b8 = (I[7], (tuple(np.round(g, 3)), e))
        # local refinement (penalised) from the best hits
        for n in (5, 6, 7, 8):
            starts = [best[n][1]] if n < 8 else [b8[1]]
            for st in starts:
                if st is None: continue
                g0, e = np.array(st[0]), st[1]
                def f(g):
                    _, I = cin_data(x, list(g), e, 8)
                    val = (abs(I[n - 1]) / n) if n < 8 else -I[7]
                    return -val + 100 * viol(I)
                r = minimize(f, g0, method='Nelder-Mead', options={'maxfev': 300, 'xatol': 1e-5, 'fatol': 1e-7})
                _, I = cin_data(x, list(r.x), e, 8)
                if inR(I) or viol(I) < 1e-6:
                    if n < 8 and abs(I[n - 1]) / n > best[n][0]: best[n] = (abs(I[n - 1]) / n, (tuple(np.round(r.x, 3)), e))
                    if n == 8 and I[7] < b8[0]: b8 = (I[7], (tuple(np.round(r.x, 3)), e))
        if cnt == 0:
            print('[%5.0fs] d %d x %.2f top: region EMPTY in %d samples (B_1..4/4-scaled: %s)' % (time.time() - T0, d, xf, 2 * len(G),
                  ' '.join('%.4f' % (max(Bp[n], Bm[n]) / n) for n in (1, 2, 3, 4))), flush=True); continue
        tot = {n: best[n][0] + max(Bp[n], Bm[n]) / n for n in (5, 6, 7)}
        s8 = b8[0] - Bm[8]
        print('[%5.0fs] d %d x %.2f top: %d region hits | n: sup|I_n|/n + B_n/n = total (need < 1; FABLE threshold on B_n/n = 1 - sup|I_n|/n): %s | S_8 >= inf I_8 - B_8^- = %.3f - %.3f = %.3f (need > -12; threshold on B_8/8: %.4f, measured %.4f)'
              % (time.time() - T0, d, xf, cnt, ' ; '.join('n%d %.4f + %.4f = %.4f (thr %.4f)' % (n, best[n][0], max(Bp[n], Bm[n]) / n, tot[n], 1 - best[n][0]) for n in (5, 6, 7)),
                 b8[0], Bm[8], s8, (12 + b8[0]) / 8, Bm[8] / 8), flush=True)
