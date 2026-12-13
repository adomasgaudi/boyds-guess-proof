# Congruence / gap input for cyclotomic keys (float test, NOT rigorous).
# [A] For q >= 3, Res(P, Phi_q) = prod |P(zeta)|^2 over conjugate pairs > 0, and for every prime p | q,
# Phi_q = Phi_{q'}^{phi(p^a)} mod p (q = q' p^a), so Res(P, Phi_q) = Res(P, Phi_q')^{p^{a-1}(p-1)} = 0 or 1 mod p (Fermat).
# Hence Res(P, Phi_q) in {1} u [N_q, inf), N_q = least n > 1 with n mod p in {0, 1} for all p | q.
# Dual form: sum_roots log|Phi_q| in {0} u [log N_q, inf), i.e. int log|Phi_q| dmu in {0} u [tau log N_q, inf).
# If the LP's extremal dual measure already satisfies this disjunction for every key, no branch gains anything.
import sys, numpy as np
from keys_lp import Setup
from sympy import primefactors
def Nq(q):
    if q <= 2: return 2
    ps = primefactors(q); n = 2
    while not all(n % p in (0, 1) for p in ps): n += 1
    return n
if __name__ == "__main__":
    n, k, d = map(int, sys.argv[1:4]); xf = float(sys.argv[4]); nt = int(sys.argv[5]) if len(sys.argv) > 5 else 600
    S = Setup(n, k, d, xf=xf, nt=nt, qmax=300); sol = S.solve(); tau = S.L / d
    z, w = S.dual_points(sol)
    bad = []
    import sympy as sp
    x = sp.symbols('x')
    rows = []
    for q in range(1, 301):
        cs = [float(c) for c in sp.Poly(sp.cyclotomic_poly(q, x), x).all_coeffs()]
        vals = np.log(np.maximum(np.abs(np.polyval(cs, z)), 1e-300))
        r = float(np.sum(w * np.maximum(vals, -60)))
        g = tau * np.log(Nq(q))
        rows.append((q, r, g))
        if 1e-7 < r < g: bad.append((q, round(r, 6), round(g, 6)))
    print('n %d k %d d %d xf %.2f LP %.5f tau %.5f' % (n, k, d, xf, sol['val'], tau))
    print('keys with slack in the forbidden gap (0, tau log N_q):', bad)
    act = [q for q, r, g in rows if abs(r) <= 1e-7]
    print('active (slack 0) q:', act)
    print('smallest positive slacks / gap:', sorted([(round(r / g, 3), q) for q, r, g in rows if r > 1e-7])[:8])
