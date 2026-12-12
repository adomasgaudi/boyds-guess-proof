# Float experiment (NOT rigorous) for task 3, "ratio method" (BOYD-F345.md section 7).
# Theorem R:  for 0 < rho < 1/house and Lam >= max_{|z|=rho} log(1/|B_out(z)|):   |S_m|/m <= rho^(-m) * 2 sinh(Lam)  for EVERY m.
# log(1/|B_out(z)|) = sum over outside roots of psi_z(a),  psi_z(a) = log|a - z| - log|1 - conj(a) z|  (harmonic in a on
# 1 <= |a| < 1/rho, zero on |a| = 1), so the certificate lemma applies with psi_z in place of sig Re(a^n - conj(a)^-n):
#   (C0) W <= min(A, w0) on |a| = 1;  (C1) sup_{0<t<=tau0} psi_z(e^{t+i th})/t + W(R1 e^{i th}) <= A + lam;  (C2) W(r2 e^{i th}) <= w0 + w1 Lam2
#   =>  log(1/|B_out(z)|) <= lam x + (L0/d) max(0, A (d-k) + k w0 + w1 x).
# This script solves the float LP for one z = rho e^{i alpha} and prints the bound at x = top and the resulting
#   m* = log(1/(2 sinh Lam)) / log(1/rho)   (the method covers every m < m*, hence every k < m*).
# usage: python ratio_lp.py d0 k delta_times_d alpha_frac [N]     (rho = exp(-delta), delta = delta_times_d / d0;
#        alpha = alpha_frac * 2 pi / d0)
import sys, numpy as np
sys.path.insert(0, '../f_code')
from flp import L0, LB, radii, logPhi
from scipy.optimize import linprog
from math import gcd
def mobius(n):
    r = 1; p = 2
    while p * p <= n:
        if n % p == 0:
            n //= p
            if n % p == 0: return 0
            r = -r
        p += 1
    return -r if n > 1 else r
def logPhi_fast(q, r, th):
    out = np.zeros(th.shape)
    for e in range(1, q + 1):
        if q % e == 0:
            mu = mobius(q // e)
            if mu: out += mu * 0.5 * np.log(np.maximum(r ** (2 * e) - 2 * r ** e * np.cos(e * th) + 1, 1e-300))
    return out
if __name__ == "__main__":
    d0 = int(sys.argv[1]); k = int(sys.argv[2]); dd = float(sys.argv[3]); af = float(sys.argv[4]); N = int(sys.argv[5]) if len(sys.argv) > 5 else 2 * d0
    delta = dd / d0; rho = np.exp(-delta); alpha = af * 2 * np.pi / d0; L = float(L0); s = 1.0 / d0; x0 = LB * (1 - k * s)
    R1, r2, Lam2 = radii(d0); tau0 = L / d0
    nt = max(6000, 24 * d0)
    TH = -np.pi + (np.arange(nt) + 0.5) * 2 * np.pi / nt                      # full circle (z is not real in general)
    z = rho * np.exp(1j * alpha)
    def psi(t, th):
        a = np.exp(t + 1j * th); return np.log(abs(a - z)) - np.log(abs(1 - np.conj(a) * z))
    t1 = np.max([psi(t, TH) / t for t in tau0 * np.linspace(0.05, 1.0, 12)], axis=0)
    keys = list(range(1, N + 1))
    F0 = np.maximum(np.array([logPhi_fast(q, 1.0, TH) for q in keys]).T, -60)
    F1 = np.array([logPhi_fast(q, float(R1), TH) for q in keys]).T
    F2 = np.array([logPhi_fast(q, float(r2), TH) for q in keys]).T
    nN = len(keys); one = np.ones((nt, 1)); zer = np.zeros((nt, 1))
    A = np.vstack([np.hstack([F0, -one, zer, zer, zer]), np.hstack([F0, zer, zer, -one, zer]),
                   np.hstack([F1, -one, -one, zer, zer]), np.hstack([F2, zer, zer, -one, -float(Lam2) * one])])
    b = np.r_[np.zeros(2 * nt), -t1, np.zeros(nt)]
    obj = np.r_[np.zeros(nN), L * (1 - k * s), x0, L * s * k, L * s * x0]
    res = linprog(obj, A_ub=A, b_ub=b, bounds=[(0, None)] * nN + [(0, None), (None, None), (0, None), (None, 0)], method='highs')
    Lam = res.fun; two_sinh = 2 * np.sinh(Lam)
    mstar = np.log(1 / two_sinh) / delta if two_sinh < 1 else 0.0
    ideal = (2 * L / np.pi) * np.arctan((1 + rho) / (1 - rho) * np.tan(np.pi * x0 / (2 * L)))
    print('d0 %d k %d  -log rho = %.4f (= %.1f/d0, %.2f root spacings)  alpha = %.2f spacings : LP bound Lam = %.5f  (ideal continuous value %.5f, L0 = %.5f)  2 sinh Lam = %.4f  m* = %.2f  max q used %d'
          % (d0, k, delta, dd, delta / (2 * np.pi / d0), af, Lam, ideal, L, two_sinh, mstar, max(q for q, v in zip(keys, res.x[:nN]) if v > 1e-8)), flush=True)
