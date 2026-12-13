# K4-TESTS test 1 extras (FLOAT): (a) grid check nt = 2400 at the binding sign; (b) k = 5: forced REAL inside root
# (odd k), alone and together with the forced real outer root (d - k odd).  Max over the angle branches.
import os; os.environ['OMP_NUM_THREADS'] = '1'
import sys, time, itertools, numpy as np, warnings; warnings.filterwarnings('ignore')
from k4OPUC_lp import Prob, g_of, L0
import k4T_lp as T
T0 = time.time(); TH = (0.0, np.pi)
for k, d, m, sig in ((4, 41, 4, -1), (4, 33, 4, -1)):
    P = Prob(k, d, 1.0, m=m, sig=sig, nt=2400); b = T.solve(P)
    p = max(T.solve(P, parity=(t, [P.tau])) for t in TH)
    print('[%4.0fs] nt 2400 k %d d %d m %d top sig %+d relaxed: base %.5f parity %.5f GAIN %.5f' % (time.time()-T0, k, d, m, sig, g_of(P, b), g_of(P, p), g_of(P, b) - g_of(P, p)), flush=True)
ug = list(np.linspace(0.004, L0, 40))
for m in (5, 4):
    for xf in (1.0, 0.96):
        for sig in (-1, 1):
            P = Prob(5, 60, xf, m=m, sig=sig, nt=1200); b = g_of(P, T.solve(P))
            sg = [P.tau] if xf == 1.0 else list(np.linspace(P.tau / 60, P.tau, 30))
            vin = max(g_of(P, T.solve(P, inatom=(t, ug))) for t in TH)
            vboth = max(g_of(P, T.solve(P, parity=(t1, sg), inatom=(t2, ug))) for t1, t2 in itertools.product(TH, TH))
            print('[%4.0fs] k 5 d 60 m %d xf %.2f sig %+d relaxed: base %.5f | real inside root %.5f (gain %.5f) | + real outer root %.5f (gain %.5f)'
                  % (time.time()-T0, m, xf, sig, b, vin, b - vin, vboth, b - vboth), flush=True)
