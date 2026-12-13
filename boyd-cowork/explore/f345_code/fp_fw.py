# fp_fw.py (FLOAT ONLY).  Decisive form of the energy test: over the set of OPTIMAL dual measures of the certificate LP
# (value >= v* - eps), minimise the energy functional sum_k w_k p_k^2 (convex) by Frank-Wolfe, with w from the majorant.
# If some optimal measure satisfies the energy constraint, the energy input cannot lower the LP value at all.
import sys, numpy as np
from fp_energy import *
def build(n, k, d, sig, nt=400):
    s = 1.0 / d; x0 = LB * (1 - k * s); R1, r2, Lam = radii(d); R1 = float(R1); r2 = float(r2); Lam = float(Lam)
    kap = float(kappa(n, d)); L = float(L0)
    h = np.pi / nt; th = (np.arange(nt) + 0.5) * h
    c = sig * np.cos(n * th); t1 = 2 * n * (kap * np.maximum(c, 0) + np.minimum(c, 0))
    obj = -np.r_[np.zeros(nt), np.zeros(nt), t1, np.zeros(nt)]
    A_ub = []; b_ub = []; e = np.ones(nt); z = np.zeros(nt)
    A_eq = [np.r_[z, z, e, z]]; b_eq = [x0]
    A_ub.append(np.r_[e, z, e, z]); b_ub.append(L * (1 - k * s))
    A_ub.append(np.r_[z, e, z, e]); b_ub.append(L * s * k)
    A_ub.append(-Lam * np.r_[z, z, z, e]); b_ub.append(-L * s * x0)
    for q in keyset(n):
        row = np.r_[logPhi(q, 1.0, th), logPhi(q, 1.0, th), logPhi(q, R1, th), logPhi(q, r2, th)]
        A_ub.append(-np.maximum(row, -60)); b_ub.append(0.0)
    return obj, A_ub, b_ub, A_eq, b_eq, th, x0
def main(n, k, d, sig, mode, K, iters, slack, ein_scale=1.0):
    obj, A_ub, b_ub, A_eq, b_eq, th, x0 = build(n, k, d, sig)
    nt = len(th); NV = 4 * nt; N = d - k; tau = x0 / N; R = np.exp(tau)
    lp = lambda o, Au, bu: linprog(o, A_ub=np.array(Au), b_ub=np.array(bu), A_eq=np.array(A_eq), b_eq=np.array(b_eq), bounds=[(0, None)] * NV, method='highs')
    r = lp(obj, A_ub, b_ub); vstar = -r.fun; X = r.x
    Ck = np.cos(np.outer(np.arange(1, K + 1), th)) / tau
    if mode == 'disc':
        hfun = lambda t: 0.5 * np.log(4 * R * R * np.sin(t / 2) ** 2 + (R - 1) ** 2); N2 = N * (N - 1); diag = N; Ein = k * (k - 1) * np.log(2) + 2 * k * N * tau
    else:
        hfun = lambda t: 0.5 * np.log(4 * R ** 2 * np.sin(t / 2) ** 2 + (R * R - 1) ** 2); N2 = N * N; diag = 0; Ein = k * k * np.log(2) + 2 * k * N * tau
    Ein = Ein * ein_scale
    Au = A_ub + [obj]; bu = b_ub + [-(vstar - slack)]          # value >= v* - slack
    def energy(X, b0b=None):
        p = Ck @ X[2 * nt:3 * nt]
        mj = majorant(hfun, K, p ** 2 - diag, N2) if b0b is None else None
        return p, mj
    p, mj = energy(X); _, b0, b = mj; w = -b; C = b0 * N2 - diag * np.sum(b) + Ein
    print('Ein (allowance for pairs with an inner root) = %.3f' % Ein)
    print('n %d k %d d %d sig %+d mode %s: LP optimum %.5f; at the LP vertex energy margin F = %.3f' % (n, k, d, sig, mode, vstar, mj[0] + Ein), flush=True)
    for it in range(iters):
        p = Ck @ X[2 * nt:3 * nt]; f = np.sum(w * p * p)
        grad_mu1 = (2 * w * p) @ Ck
        gfull = np.r_[np.zeros(nt), np.zeros(nt), grad_mu1, np.zeros(nt)]
        rs = lp(gfull, Au, bu); S = rs.x; D = S - X
        pd = Ck @ D[2 * nt:3 * nt]; a = np.sum(w * pd * pd); bq = 2 * np.sum(w * p * pd)
        gam = 1.0 if a <= 0 else min(1.0, max(0.0, -bq / (2 * a)))
        X = X + gam * D
        if it % 10 == 0 or it == iters - 1:
            pn = Ck @ X[2 * nt:3 * nt]; mj2 = majorant(hfun, K, pn ** 2 - diag, N2)
            print('  FW %3d  sum w p^2 = %.2f  (allowed C = %.2f for the fixed majorant)   re-optimised majorant margin F = %.3f   value %.5f' % (it, np.sum(w * pn * pn), C, mj2[0] + Ein, -obj @ X), flush=True)
            if mj2[0] + Ein >= 0: print('  -> an OPTIMAL dual measure satisfies the energy constraint: energy cannot lower the LP value.'); return
    print('  -> not decided within the iteration budget')
if __name__ == "__main__":
    n, k, d, sig = map(int, sys.argv[1:5]); mode = sys.argv[5]; K = int(sys.argv[6]) if len(sys.argv) > 6 else 80
    main(n, k, d, sig, mode, K, int(sys.argv[7]) if len(sys.argv) > 7 else 150, float(sys.argv[9]) if len(sys.argv) > 9 else 1e-5, float(sys.argv[8]) if len(sys.argv) > 8 else 1.0)
