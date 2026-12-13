# k4OPUC: the m = 3 condition for k = 4 (float, NOT rigorous).  python k4OPUC_m3c.py nt d ...
# (a) current method: boxes for I_1, I_2 from the LPs for +-O_1, +-O_2, exact Schur remainder (schurf.box_sup), plus B_3.
# (b) coupled point estimate: c_in with Verblunsky parameters (e^-x, 0, 0, gamma_3, eps), gamma_3 = sig (1 - delta),
#     eps = +-1 (gamma_4); exact inside roots in the LP, O_1 = O_2 = 0;  g = (sig I_3 + max sig O_3)/3.
import os; os.environ['OMP_NUM_THREADS'] = '1'
import sys; sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import numpy as np, time, warnings; warnings.filterwarnings('ignore')
from k4OPUC_lp import Prob, g_of, cin_data, logPhi_c
import schurf
nt = int(sys.argv[1]); T0 = time.time()
for d in map(int, sys.argv[2:]):
    for xf in (1.0, 0.96):
        B = {}
        for n in (1, 2, 3):
            for s in (1, -1):
                B[n, s] = Prob(4, d, xf, m=n, sig=s, nt=nt).solve()
        P = Prob(4, d, xf, m=3, sig=-1, nt=nt); x = P.x
        for sig in (-1, 1):
            Bp = [B[1, 1], B[2, 1]]; Bm = [B[1, -1], B[2, -1]]
            F, arg = schurf.box_sup(3, x, Bp, Bm, sig)
            g0 = (6*np.sinh(x) + B[3, sig])/3; g = (F + B[3, sig])/3
            print('[%4.0fs] d %d xf %.2f sig %+d current: zero-rem %.5f, with exact remainder %.5f (rem/3 %.5f); boxes B1 +%.3f/-%.3f B2 +%.3f/-%.3f'
                  % (time.time()-T0, d, xf, sig, g0, g, (F - 6*np.sinh(x))/3, B[1, 1], B[1, -1], B[2, 1], B[2, -1]), flush=True)
        sig = -1; out = []
        for eps in (1, -1):
            for delta in (0.002, 0.02, 0.1, 0.3):
                P = Prob(4, d, xf, m=3, sig=sig, nt=nt)
                P.inside = 'exact'; P.roots, P.I = cin_data(x, [0, 0, sig*(1 - delta)], eps, 4)
                P.inc = np.array([sum(logPhi_c(q, a) for a in P.roots) for q in P.keys])
                v = P.solve({1: -P.I[0], 2: -P.I[1]})
                out.append('eps %+d delta %.3f: %s (depths %s)' % (eps, delta, 'infeas' if v is None else '%.5f' % g_of(P, v),
                           np.round(np.sort(-np.log(np.abs(P.roots))), 3)))
        print('   coupled point g1 = g2 = 0, sig -1:', '; '.join(out), flush=True)
