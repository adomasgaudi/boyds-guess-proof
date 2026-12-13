# c2_lp_budget.py (FLOAT, not rigorous).  Certificate-LP dual value B_n under an ARITHMETIC-LD energy budget on the
# outer roots:   S_out := sum_{i != j outer} log|a_i - a_j|  >=  N log N - e N        (ALD_out(e))
# |Disc| >= 1 corresponds to e ~ log N + (inner allowance)/N (fp_energy 'disc'); a beta-ensemble-typical
# configuration has e = O(1).  Uses fp_energy.run (Kelley cuts from a cosine majorant of log|a_i - a_j|), with
# Ein := e N - N log N.  Prints the zero-remainder budget  2 sinh x0 + B_n/n  (must be < 1 to certify at (k, d)).
import sys, numpy as np
sys.path.insert(0, '../../f345_code'); sys.path.insert(0, '../../f_code')
import fp_energy as fe
from flp import LB
def point(n, k, d, es, sig=-1, iters=80):
    N = d - k; x0 = LB * (1 - k / d)
    for e in es:
        Ein = e * N - N * np.log(N)
        h = fe.run(n, k, d, sig, 'disc', None, iters=iters, Ein=Ein, verbose=False)
        if h is None: print('  e %.2f: LP failed' % e, flush=True); continue
        v0, v = h[0][0], h[-1][0]; Fl = h[-1][1]
        print('  (n,k,d)=(%d,%d,%d) sig %+d  e %5.2f  B_n: %.5f -> %.5f  (last F %.2f, %d iters)   2sinh(x0)+B/n: %.4f -> %.4f' %
              (n, k, d, sig, e, v0, v, Fl, len(h), 2 * np.sinh(x0) + v0 / n, 2 * np.sinh(x0) + v / n), flush=True)
if __name__ == "__main__":
    n, k, d = map(int, sys.argv[1:4]); es = [float(t) for t in sys.argv[4].split(',')]
    sig = int(sys.argv[5]) if len(sys.argv) > 5 else -1
    point(n, k, d, es, sig)
