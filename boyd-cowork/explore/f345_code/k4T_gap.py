# K4-TESTS test 4 (N5, norm-gap windows), FLOAT.  python k4T_gap.py nt d
# At the measure-LP optimum (m = k = 4, x = top; relaxed inside = current zero-remainder LP; exact = coupled point g = 0),
# list E_q = log|Res(P, Phi_q)| (raw units: masses count roots) for q <= 40 and compare with the gap log n_q
# (E_q = 0 or E_q >= log n_q).  In the tau-normalised units of explain/Explore.MassGap.md both sides are multiplied by
# tau = L0/d.  Then the decisive check: for every key q <= 40 with c_q = 0, re-solve with E_q = 0 and with
# E_q >= log n_q; the bound under the dichotomy is the max of the two branches.
import os; os.environ['OMP_NUM_THREADS'] = '1'
import sys, time, numpy as np, warnings; warnings.filterwarnings('ignore')
from sympy import primerange, n_order, factorint
from k4OPUC_lp import Prob, g_of
import k4T_lp as T
def nq_lower(q):
    """smallest prime-ideal norm in Z[zeta_q] (= n_q when the class number is 1, a lower bound otherwise)"""
    best = None
    for p in primerange(2, 400):
        a = factorint(q).get(p, 0); qq = q // p ** a
        f = 1 if qq == 1 else n_order(p, qq)
        v = p ** f; best = v if best is None else min(best, v)
    return best
H_NOT_1 = {23, 29, 31, 37, 39}
nt = int(sys.argv[1]); d = int(sys.argv[2]); T0 = time.time(); QMAX = 40
for ins in ('relaxed', 'exact'):
    for sig in (-1, 1):
        P = Prob(4, d, 1.0, sig=sig, nt=nt, inside=ins, gs=[0.0, 0.0, 0.0]); tau = P.tau
        eq = {n: -P.I[n - 1] for n in (1, 2, 3)} if ins == 'exact' else None
        val, info = T.solve(P, eq, full=True); g0 = g_of(P, val)
        print('[%4.0fs] d %d top %s sig %+d: g_4 = %.5f (tau = %.5f)' % (time.time() - T0, d, ins, sig, g0, tau), flush=True)
        rows = []; inwin = []
        for q in range(1, QMAX + 1):
            i = P.keys.index(q); E = info['E'][i]; c = info['c'][i]; n = nq_lower(q); ln = np.log(n)
            st = 'ACTIVE' if c > 1e-7 else ('IN-WINDOW' if 1e-7 < E < ln else ('zero-slack' if E <= 1e-7 else 'outside'))
            if c <= 1e-7: inwin.append((q, ln))
            rows.append('q %2d n_q %s%-4d c_q %7.4f  E_q %8.4f  (tau E_q %.5f vs tau log n_q %.5f)  %s'
                        % (q, '>=' if q in H_NOT_1 else '  ', n, c, E, tau * E, tau * ln, st))
        print('\n'.join('   ' + r for r in rows), flush=True)
        # branch every inactive key: E_q = 0  or  E_q >= log n_q
        out = []
        for q, ln in inwin:
            v0 = T.solve(P, eq, gap=[(q, 'zero', ln)]); v1 = T.solve(P, eq, gap=[(q, 'ge', ln)])
            vs = [g_of(P, v) for v in (v0, v1) if v is not None]
            new = max(vs) if vs else -np.inf
            out.append((g0 - new, q, None if v0 is None else g_of(P, v0), None if v1 is None else g_of(P, v1)))
        out.sort(reverse=True)
        print('   dichotomy branches (gain = g_4 - max(branch E_q = 0, branch E_q >= log n_q)), largest first:', flush=True)
        for gain, q, a, b in out[:12]:
            print('     q %2d: E=0 -> %s, E>=log n -> %s, gain %.6f' % (q, 'infeas' if a is None else '%.5f' % a, 'infeas' if b is None else '%.5f' % b, gain), flush=True)
        print('   max single-key gain: %.6f  [%.0fs]' % (out[0][0] if out else 0.0, time.time() - T0), flush=True)
