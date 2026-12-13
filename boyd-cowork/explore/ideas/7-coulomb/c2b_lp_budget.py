# c2b_lp_budget.py (FLOAT, not rigorous).  Faster version of c2: certificate-LP dual value B_n at x0 = top under
#   ALD_out(e):  S_out = sum_{i != j outer} log|a_i - a_j| >= N log N - e N.
# Valid relaxation (fp_IDEAS.md 1.1): for a cosine majorant T = b0 + sum b_k cos k th >= h_R (b_k <= 0),
#   S_out <= b0 N(N-1) + sum_k b_k (p_k^2 - N),  so ALD_out(e) => sum_k w_k p_k^2 <= C := b0 N(N-1) + N sum w_k - N log N + e N,  w = -b.
# Kelley tangent cuts on this ellipsoid with the majorant FIXED; the majorant is re-optimised (fp_energy.majorant) at
# most `outer` times at the current point.  Every majorant gives a valid constraint, so the value is an upper bound
# for the LP + ALD_out(e) problem restricted to this majorant family.
import sys, time, numpy as np
sys.path.insert(0, '../../f345_code'); sys.path.insert(0, '../../f_code')
import fp_energy as fe
from fp_fw import build
from scipy.optimize import linprog
def run(n, k, d, e, sig=-1, K=None, outer=3, inner=60, nt=400):
    obj, A_ub, b_ub, A_eq, b_eq, th, x0 = build(n, k, d, sig, nt)
    nt = len(th); NV = 4 * nt; N = d - k; tau = x0 / N; R = np.exp(tau); K = K or 3 * d
    z = np.zeros(nt)
    lp = lambda Au, bu: linprog(obj, A_ub=np.array(Au), b_ub=np.array(bu), A_eq=np.array(A_eq), b_eq=np.array(b_eq), bounds=[(0, None)] * NV, method='highs')
    Ck = np.cos(np.outer(np.arange(1, K + 1), th)) / tau
    hfun = lambda t: 0.5 * np.log(4 * R * R * np.sin(t / 2) ** 2 + (R - 1) ** 2)
    r = lp(A_ub, b_ub); v0 = -r.fun; X = r.x; Au = list(A_ub); bu = list(b_ub)
    for o in range(outer):
        p = Ck @ X[2 * nt:3 * nt]
        mj = fe.majorant(hfun, K, p ** 2 - N, N * (N - 1)); _, b0, b = mj
        w = -b; C = b0 * N * (N - 1) + N * np.sum(w) - N * np.log(N) + e * N
        if C <= 0: return v0, None, 'ellipsoid empty (C=%.2f)' % C
        sw = np.sqrt(w)
        for it in range(inner):
            p = Ck @ X[2 * nt:3 * nt]; f = np.sum(w * p * p)
            if f <= C * (1 + 1e-6): break
            v = sw * p; u = v / np.linalg.norm(v); g = (u * sw) @ Ck
            Au.append(np.r_[z, z, g, z]); bu.append(np.sqrt(C))
            r = lp(Au, bu)
            if r.status != 0: return v0, None, 'LP failed'
            X = r.x
        val = -r.fun if 'r' in dir() else v0
    return v0, -obj @ X, 'ok (C=%.1f, |w|=%.2f, f/C=%.3f)' % (C, np.sum(w), np.sum(w * (Ck @ X[2 * nt:3 * nt]) ** 2) / C)
if __name__ == "__main__":
    from flp import LB
    n, k, d = map(int, sys.argv[1:4]); es = [float(t) for t in sys.argv[4].split(',')]
    x0 = LB * (1 - k / d)
    for e in es:
        t = time.time(); v0, v, msg = run(n, k, d, e)
        if v is None: print('(n,k,d)=(%d,%d,%d) e %.2f: %s' % (n, k, d, e, msg), flush=True); continue
        print('(n,k,d)=(%d,%d,%d) e %5.2f  B_n %.5f -> %.5f   2sinh(x0)+B_n/n: %.4f -> %.4f   [%s, %.0fs]' % (n, k, d, e, v0, v, 2 * np.sinh(x0) + v0 / n, 2 * np.sinh(x0) + v / n, msg, time.time() - t), flush=True)
