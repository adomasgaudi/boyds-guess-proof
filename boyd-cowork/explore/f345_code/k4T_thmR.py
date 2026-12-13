# K4-TESTS "Theorem R test" (FLOAT, NOT rigorous).  FABLE-B Theorem R needs |S_5|<5, |S_6|<6, |S_7|<7, S_8>-12.
#  table d...      : certificate LP values B_n/n (untilted, unconfined, f9_tilt.CertLP form via k4T_split.SplitLP),
#                    k = 4, n = 1..8, both signs, x = top and 0.96 top.  B_n bounds sig*O_n for every admissible P.
#  sweep d xf N    : coupled per-g LP (measure form, exact inside roots of c_in(g, eps), O_1..O_3 = -I_n(g),
#                    O_4 = 4 a_4 - I_4(g), a_4 = +-1) at random g in FABLE-B's region (omega = .25,.25,.28,.30):
#                    ('free': no region filter; every g in [-0.6,0.6]^3, infeasible g dropped by the LP)
#                    max +-O_n and the resulting max |S_n| = |I_n + O_n| for n = 5..8 (and min S_8).
import os; os.environ['OMP_NUM_THREADS'] = '1'
import sys, time, numpy as np, warnings; warnings.filterwarnings('ignore')
from k4T_split import SplitLP, L
T0 = time.time()
if sys.argv[1] == 'table':
    for d in map(int, sys.argv[2:]):
        for xf in (1.0, 0.96):
            x = xf * L * (1 - 4 / d); row = []
            for n in range(1, 9):
                S = SplitLP(n, 4, d, x, nt=max(2400, 601 * n))
                bp, bm = S(1), S(-1)
                row.append('n%d +%.4f/-%.4f' % (n, bp / n, bm / n))
            print('[%5.0fs] d %d x %.2f top (x = %.4f): B_n/n (sig +1 / sig -1): %s' % (time.time() - T0, d, xf, x, ' | '.join(row)), flush=True)
    sys.exit()
from k4OPUC_lp import Prob
import k4T_lp as T
from k4OPUC_lp import cin_data, logPhi_c
d = int(sys.argv[2]); xf = float(sys.argv[3]); NG = int(sys.argv[4]); FREE = len(sys.argv) > 5 and sys.argv[5] == 'free'
om = (9.0, 9.0, 9.0, 0.0) if FREE else (0.25, 0.25, 0.28, 0.30)   # 'free': no omega region, feasibility decided by the coupled LP itself
rng = np.random.default_rng(7); x = xf * L * (1 - 4 / d)
# region check with eps = +-1 (c_in last parameter); keep g if region holds for some eps
P0 = {n: {e: Prob(4, d, xf, m=n, sig=e, nt=1200, inside='exact', gs=[0, 0, 0], K=8) for e in (1, -1)} for n in (5, 6, 7, 8)}
def setg(P, g, e):
    P.roots, P.I = cin_data(P.x, list(g), e, 8)
    P.inc = np.array([sum(logPhi_c(q, a) for a in P.roots) for q in P.keys])
pts = [np.zeros(3)]; tried = 0
while len(pts) < NG and tried < 200000:
    tried += 1; g = rng.uniform(-0.6, 0.6, 3)
    for e in (1, -1):
        _, I = cin_data(x, list(g), e, 4)
        if all(abs(I[n]) <= (n + 1) * om[n] for n in range(3)) and abs(I[3]) >= 4 * (1 - om[3]): pts.append(g); break
print('[%5.0fs] sweep d %d x %.2f top: %d region points from %d samples (+ g = 0)' % (time.time() - T0, d, xf, len(pts) - 1, tried), flush=True)
worst = {n: (0.0, None) for n in (5, 6, 7)}; worst8 = (99.0, None); worstO = {n: 0.0 for n in (5, 6, 7, 8)}; nfeas = 0
for g in pts:
    for e in (1, -1):
        for a4 in (1, -1):
            feas = False
            for n in (5, 6, 7, 8):
                P = P0[n][e]; setg(P, g, e)
                if abs(P.I[3]) < 4 * (1 - om[3]) or any(abs(P.I[j]) > (j + 1) * om[j] for j in range(3)): break
                eq = {1: -P.I[0], 2: -P.I[1], 3: -P.I[2], 4: 4 * a4 - P.I[3]}
                vals = {}
                for s in (1, -1):
                    P.sig = s; v = T.solve(P, eq); vals[s] = v
                P.sig = e
                if vals[1] is None: break
                feas = True
                Omax, Omin = vals[1], -vals[-1]
                worstO[n] = max(worstO[n], abs(Omax) / n, abs(Omin) / n)
                Smax, Smin = P.I[n - 1] + Omax, P.I[n - 1] + Omin
                if n < 8:
                    m_ = max(abs(Smax), abs(Smin)) / n
                    if m_ > worst[n][0]: worst[n] = (m_, (tuple(np.round(g, 3)), e, a4))
                elif Smin < worst8[0]: worst8 = (Smin, (tuple(np.round(g, 3)), e, a4))
            nfeas += feas
print('[%5.0fs] sweep d %d x %.2f top: %d feasible (g, eps, a4) cases | max |O_n|/n: %s | max |S_n|/n (need < 1): %s | min S_8 (need > -12): %.3f at %s'
      % (time.time() - T0, d, xf, nfeas, ' '.join('n%d %.4f' % (n, v) for n, v in worstO.items()),
         ' '.join('n%d %.4f at %s' % (n, v[0], v[1]) for n, v in worst.items()), worst8[0], worst8[1]), flush=True)
