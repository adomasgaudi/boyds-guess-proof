# Upper bound on the gain of the congruence/gap input (see gap_test.py): the branch b* where every key whose dual slack
# is below tau log N_q is in the equality branch (Res = 1: weight of either sign) and every other key is in the
# gap branch (Res >= N_q: gain tau c_q log N_q).  max over branches >= V(b*), so gain <= V0 - V(b*).
import sys, numpy as np, sympy as sp
from keys_lp import Setup
from gap_test import Nq
n, k, d = map(int, sys.argv[1:4]); xf = float(sys.argv[4]); nt = int(sys.argv[5]) if len(sys.argv) > 5 else 400
S = Setup(n, k, d, xf=xf, nt=nt, qmax=300); sol = S.solve(); v0 = sol['val']; tau = S.L / d
z, w, f = S.price_fn(sol); x = sp.symbols('x')
slack = []
for q in S.cyc:
    cs = [int(c) for c in sp.Poly(sp.cyclotomic_poly(q, x), x).all_coeffs()]
    slack.append(f(cs))
logN = np.array([np.log(Nq(q)) for q in S.cyc])
E = [i for i, r in enumerate(slack) if r < tau * logN[i]]
gain = np.where(np.isin(np.arange(len(S.cyc)), E), 0.0, logN)
sol2 = S.solve(gain=gain, free=E)
print('n %d k %d d %d xf %.2f V0 %.5f  branch b*: %d keys equality, %d gap; V(b*) %.5f  => gain <= %.3f%%' % (n, k, d, xf, v0, len(E), len(S.cyc) - len(E), sol2['val'], 100 * (1 - sol2['val'] / v0)))
sol3 = S.solve(gain=logN)
print('   all-gap branch (Res >= N_q for every key) V %.5f; all-equality branch V %.5f' % (sol3['val'], S.solve(free=list(range(len(S.cyc))))['val']))
