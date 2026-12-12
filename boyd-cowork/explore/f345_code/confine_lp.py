# Float experiment (NOT rigorous): gain in the certificate for O_k (case m = k) if the k inside roots are known to lie in
# an annulus e^{-u2} <= |z| <= e^{-u1} (they are the zeros of a Blaschke product whose Schur parameters gamma_1..gamma_{k-1}
# are small; see confine_explore.py).  Inside condition of Lemma 5' replaced by
#     W(e^{-u} e^{i th}) <= w0 + w1 u   for u = u1 and u = u2   (W - w0 - w1 log(1/|z|) is subharmonic on the annulus).
# usage: python confine_lp.py n k d u1 u2
import sys, numpy as np
sys.path.insert(0, '../f_code')
from flp import L0, LB, radii, kappa, keyset, logPhi
from scipy.optimize import linprog
def solve(n, k, d, u1, u2, sig=-1, nt=3001):
    s = 1.0 / d; x0 = LB * (1 - k * s); R1, r2, Lam = radii(d); kap = float(kappa(n, d)); L = float(L0)
    TH = (np.arange(nt) + 0.5) * np.pi / nt; keys = keyset(n)
    F0 = np.maximum(np.array([logPhi(q, 1.0, TH) for q in keys]).T, -60); F1 = np.array([logPhi(q, float(R1), TH) for q in keys]).T
    Fa = np.array([logPhi(q, np.exp(-u1), TH) for q in keys]).T; Fb = np.array([logPhi(q, np.exp(-u2), TH) for q in keys]).T
    c = sig * np.cos(n * TH); t1 = 2 * n * (kap * np.maximum(c, 0) + np.minimum(c, 0))
    nN = len(keys); one = np.ones((nt, 1)); zer = np.zeros((nt, 1))
    A = np.vstack([np.hstack([F0, -one, zer, zer, zer]), np.hstack([F1, -one, -one, zer, zer]),
                   np.hstack([Fa, zer, zer, -one, -u1 * one]), np.hstack([Fb, zer, zer, -one, -u2 * one])])
    b = np.r_[np.zeros(nt), -t1, np.zeros(2 * nt)]
    obj = np.r_[np.zeros(nN), L * (1 - k * s), x0, L * s * k, L * s * x0]
    res = linprog(obj, A_ub=A, b_ub=b, bounds=[(0, None)] * nN + [(0, None), (None, None), (None, None), (None, None)], method='highs')
    return res.fun
if __name__ == "__main__":
    n, k, d = int(sys.argv[1]), int(sys.argv[2]), int(sys.argv[3]); u1, u2 = float(sys.argv[4]), float(sys.argv[5])
    v = solve(n, k, d, u1, u2)
    print('n %d k %d d %d inside roots in e^-%.3f <= |z| <= e^-%.3f : LP value %.5f, B_n/n = %.5f' % (n, k, d, u2, u1, v, v / n), flush=True)
