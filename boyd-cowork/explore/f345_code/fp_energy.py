# fp_energy.py  (new-idea fork, FLOAT ONLY, not rigorous).  Does a discriminant / Res(P,P*) energy constraint lower the
# certificate-LP value?  Dual LP of flp.design (as in fB_dual.py, mode 'cyclo') + convex energy cuts (Kelley).
#
# Valid lemma behind the cut (derived in fp_IDEAS.md sec. 1, [P]):
#  Let T(th) = b0 + sum_{k=1}^K b_k cos(k th) with b_k <= 0 (k >= 1) and T >= h_R on [0, 2pi], where
#    h_R(th) = (1/2) log( 4 R^2 sin^2(th/2) + (R-1)^2 ),   R = e^tau.
#  For the N = d - k outer roots (radii in [1, R], angles th_j, conjugation-closed):  log|a_i - a_j| <= h_R(th_i - th_j), so
#    sum_{i != j, outer} log|a_i - a_j| <= b0 N(N-1) + sum_k b_k (p_k^2 - N),   p_k = sum_j cos(k th_j)  (real).
#  |disc P| >= 1 gives  0 <= (outer-outer) + (pairs involving an inner root);  the inner part is bounded by a constant E_in.
#  So  F_b(nu) := b0 N(N-1) + sum_k b_k (p_k(nu)^2 - N) + E_in >= 0   for the angle-count measure nu of the outer roots:
#  a concave function of nu (b_k <= 0) => a convex constraint; tangent cuts are valid outer approximations.
#  RES mode (Res(P,P*) != 0):  log|1 - a_i a_j| <= hres(th_i + th_j) over ALL ordered pairs incl. i = j, which gives
#    b0 N^2 + sum_k b_k p_k^2 + E_in' >= 0   (no diagonal subtraction).
import sys, numpy as np
sys.path.insert(0, '../f_code')
from flp import L0, LB, radii, kappa, keyset, logPhi
from scipy.optimize import linprog
def majorant(hfun, K, pk2_minus, N2, ngrid=12000, bmax=3.0, fine=400001):
    """min over T = b0 + sum b_k cos k th >= h, -bmax <= b_k <= 0, of  N2*b0 + sum_k b_k * pk2_minus[k-1].
    The LP uses a grid; afterwards T >= h is re-checked on a much finer grid and b0 is raised by the largest violation,
    so the returned T is a majorant up to the fine-grid resolution (coefficients are bounded, so the derivative of T is
    at most sum k |b_k| and the remaining error is reported).  Returns (val, b0, b)."""
    th = np.linspace(0, np.pi, ngrid)
    H = hfun(th)
    C = np.cos(np.outer(th, np.arange(1, K + 1)))
    A = np.hstack([-np.ones((ngrid, 1)), -C]); bub = -H
    obj = np.r_[N2, pk2_minus]
    bnds = [(-10, 10)] + [(-bmax, 0)] * K
    r = linprog(obj, A_ub=A, b_ub=bub, bounds=bnds, method='highs')
    if r.status != 0: return None
    b0, b = r.x[0], r.x[1:]
    tf = np.linspace(0, np.pi, fine); viol = 0.0
    for i in range(0, fine, 50000):
        t = tf[i:i + 50000]
        Tv = b0 + np.cos(np.outer(t, np.arange(1, K + 1))) @ b
        viol = max(viol, float(np.max(hfun(t) - Tv)))
    if viol > 0: b0 += viol
    return N2 * b0 + pk2_minus @ b, b0, b
def run(n, k, d, sig=-1, mode='disc', K=None, nt=400, iters=60, Ein=None, verbose=True):
    s = 1.0 / d; x0 = LB * (1 - k * s); R1, r2, Lam = radii(d); R1 = float(R1); r2 = float(r2); Lam = float(Lam)
    kap = float(kappa(n, d)); L = float(L0); N = d - k; tau = x0 / N; R = np.exp(tau)
    K = K or 3 * d
    h = np.pi / nt; th = (np.arange(nt) + 0.5) * h
    c = sig * np.cos(n * th); t1 = 2 * n * (kap * np.maximum(c, 0) + np.minimum(c, 0))
    NV = 4 * nt; obj = -np.r_[np.zeros(nt), np.zeros(nt), t1, np.zeros(nt)]
    A_ub = []; b_ub = []; e = np.ones(nt); z = np.zeros(nt)
    A_eq = [np.r_[z, z, e, z]]; b_eq = [x0]
    A_ub.append(np.r_[e, z, e, z]); b_ub.append(L * (1 - k * s))
    A_ub.append(np.r_[z, e, z, e]); b_ub.append(L * s * k)
    A_ub.append(-Lam * np.r_[z, z, z, e]); b_ub.append(-L * s * x0)
    for q in keyset(n):
        row = np.r_[logPhi(q, 1.0, th), logPhi(q, 1.0, th), logPhi(q, R1, th), logPhi(q, r2, th)]
        A_ub.append(-np.maximum(row, -60)); b_ub.append(0.0)
    Ck = np.cos(np.outer(np.arange(1, K + 1), th)) / tau        # p_k = Ck @ mu1  (count measure, symmetric split)
    if mode == 'disc':
        hfun = lambda t: 0.5 * np.log(4 * R * R * np.sin(t / 2) ** 2 + (R - 1) ** 2)
        N2 = N * (N - 1); diag = N
        if Ein is None: Ein = k * (k - 1) * np.log(2) + 2 * k * N * tau     # optimistic inner allowance (see fp_IDEAS.md)
    else:
        # |a_i a_j| in [1, R^2]:  |1 - a_i a_j|^2 <= (R^2 - 1)^2 + 4 R^2 sin^2(phi/2)   (same algebra)
        hfun = lambda t: 0.5 * np.log(4 * R ** 2 * np.sin(t / 2) ** 2 + (R * R - 1) ** 2)
        N2 = N * N; diag = 0
        if Ein is None: Ein = k * k * np.log(2) + 2 * k * N * tau
    cuts = 0; hist = []
    for it in range(iters):
        res = linprog(obj, A_ub=np.array(A_ub), b_ub=np.array(b_ub), A_eq=np.array(A_eq), b_eq=np.array(b_eq), bounds=[(0, None)] * NV, method='highs')
        if res.status != 0: print('LP failed', res.message); return None
        val = -res.fun; mu1 = res.x[2 * nt:3 * nt]; p = Ck @ mu1
        mj = majorant(hfun, K, p ** 2 - diag, N2)
        F = mj[0] + Ein
        hist.append((val, F))
        if verbose: print('  iter %2d  LP value %.5f   energy margin F = %.3f  (cuts %d)' % (it, val, F, cuts), flush=True)
        if F >= -1e-6: break
        _, b0, b = mj
        # For this majorant the constraint is the ellipsoid  sum_k w_k p_k^2 <= C,  w = -b >= 0,
        # C = b0 N2 - diag*sum(b) ... written generally:  F_b = b0 N2 + sum b_k (p_k^2 - diag) + Ein >= 0.
        w = -b; C = b0 * N2 - diag * np.sum(b) + Ein          # sum w p^2 <= C
        if C <= 0: print('  empty energy set for this majorant: C =', C); C = 0.0
        # supporting hyperplane of the ellipsoid in the direction of the violating point:  u . (sqrt(w) p) <= sqrt(C)
        sw = np.sqrt(w); v = sw * p; u = v / np.linalg.norm(v)
        g = (u * sw) @ Ck                                     # linear functional of mu1
        A_ub.append(np.r_[z, z, g, z]); b_ub.append(np.sqrt(C)); cuts += 1
    return hist
if __name__ == "__main__":
    n, k, d = int(sys.argv[1]), int(sys.argv[2]), int(sys.argv[3]); sig = int(sys.argv[4]) if len(sys.argv) > 4 else -1
    mode = sys.argv[5] if len(sys.argv) > 5 else 'disc'; K = int(sys.argv[6]) if len(sys.argv) > 6 else None
    print('n %d k %d d %d sig %d mode %s K %s' % (n, k, d, sig, mode, K), flush=True)
    h = run(n, k, d, sig, mode, K)
    if h: print('RESULT n %d k %d d %d sig %d mode %s: LP value without energy %.5f -> with energy %.5f  (B_n/n %.5f -> %.5f)' % (n, k, d, sig, mode, h[0][0], h[-1][0], h[0][0] / n, h[-1][0] / n), flush=True)
