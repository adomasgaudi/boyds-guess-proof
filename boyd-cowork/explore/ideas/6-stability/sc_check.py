# sc_check.py  (idea area 6, Schur-Cohn).  Exact integer checks, no floats in the claims except eigenvalue counts.
# H = coefficient matrix of K(z,w) = (P*(z)P*(w) - P(z)P(w)) / (1 - z w),  H_ij = sum_{l<=min(i,j)} (s_{i-l}s_{j-l} - p_{i-l}p_{j-l}),
# s_t = a_{d-t} (coeffs of P*), p_t = a_t.  Claims checked:
#   (1) H is an integer symmetric matrix, H_00 = a_d^2 - a_0^2 = 0 for a unit;
#   (2) det H = +-Res(P, P*)   (so the determinant input IS the Res(P,P*) energy input);
#   (3) inertia: #positive eigenvalues = d - k (roots outside), #negative = k;
#   (4) leading minors D_j = det(I - C_j C_j^T), C_j = Toeplitz of the integer series P/P*: D_j = 0 for j <= m (first index);
#   (5) |Res(P,P*)| along Boyd's family x^{3k} + x^{2k} - 1 (is |det H| >= 1 tight there?).
import sys, numpy as np, sympy as sp
z = sp.symbols('z')
def SC(a):                      # a = [a_0..a_d]
    d = len(a) - 1; s = a[::-1]; p = a
    H = sp.zeros(d, d)
    for i in range(d):
        for j in range(d):
            H[i, j] = sum(s[i - l] * s[j - l] - p[i - l] * p[j - l] for l in range(min(i, j) + 1))
    return H
def check(a, name):
    d = len(a) - 1
    P = sp.Poly(list(reversed(a)), z); Ps = sp.Poly(a, z)        # Poly takes highest degree first
    H = SC(a); detH = H.det(); R = sp.resultant(P.as_expr(), Ps.as_expr(), z)
    ev = np.linalg.eigvalsh(np.array(H.tolist(), dtype=float))
    rts = np.roots(list(reversed(a))); k = int(np.sum(np.abs(rts) < 1)); house = np.max(np.abs(rts))
    # leading minors (first 2m+2)
    mins = [H[:j, :j].det() for j in range(1, min(d, 12) + 1)]
    print('%-22s d=%2d k=%2d  house^d=%.5f  detH=%s  Res(P,P*)=%s  #ev+=%d #ev-=%d  min|ev|=%.3g  leading minors %s'
          % (name, d, k, house ** d, detH, R, int(np.sum(ev > 0)), int(np.sum(ev < 0)), np.min(np.abs(ev)), mins))
    return detH, R, k
if __name__ == "__main__":
    print('theta^(3/2) =', float(sp.nsolve(z**3 - z - 1, 1.3)) ** 1.5)
    for k in range(1, 7):
        a = [0] * (3 * k + 1); a[0] = -1; a[2 * k] = 1; a[3 * k] = 1
        check(a, 'x^%d+x^%d-1' % (3 * k, 2 * k))
    # a few other non-reciprocal units (k=1 Pisot-like and mixed)
    for coeffs, nm in [([-1, -1, 0, 1], 'x^3-x-1'), ([-1, 1, 0, 0, 1, 1], 'x^5+x^4+x-1'), ([1, 0, 1, 0, 0, 0, 0, 1], 'x^7+x^2+1'),
                       ([-1, -1, 0, 0, 1], 'x^4-x-1'), ([1, 1, 0, 0, 0, 0, 0, 0, 0, 1, 1, 0, 1], 'rnd12')]:
        try: check(coeffs, nm)
        except Exception as e: print(nm, e)
