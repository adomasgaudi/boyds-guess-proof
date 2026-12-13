# Structured key families (float, NOT rigorous).  Price every family member against the cyclotomic LP's dual measure,
# then add the best-priced ones (and iterate twice).  usage: python structured.py n k d xf [nt]
# Families:
#  R  "rotated grids": a z^(2j) - b z^j + a  (all roots on |z| = 1 at angles (+-psi + 2 pi m)/j, cos psi = b/2a),
#     non-cyclotomic for b/2a not in {0, +-1/2, +-1}; cost: log|Res| contains d log a, i.e. Mahler measure a.
#  B  Boyd-family factors z^(3j) + z^(2j) - 1, their reversals and z -> -z twists.
#  T  trinomials z^a + e1 z^b + e2 (a <= 30), non-cyclotomic irreducible factors (contains Pisot x^n - x - 1 etc.).
#  S  small Salem / Lehmer-type: Lehmer's polynomial and its z^j images.
import sys, numpy as np, sympy as sp
from keys_lp import Setup, logQ
from colgen import is_cyclo
x = sp.symbols('x')
def nc_factors(cs):
    out = []
    for f, _ in sp.factor_list(sp.Poly(cs, x).as_expr())[1]:
        c = [int(v) for v in sp.Poly(f, x).all_coeffs()]
        if len(c) >= 2 and not is_cyclo(c) and c not in ([1, 0], [-1, 0]):
            out.append(c if c[0] > 0 else [-v for v in c])
    return out
def fam_R(dmax):
    out = []
    for a in range(2, 7):
        for b in range(0, 2 * a):
            if sp.gcd(a, b) != 1: continue
            if sp.Rational(b, 2 * a) in (0, sp.Rational(1, 2), 1): continue
            for j in range(1, dmax // 2 + 1):
                c = [0] * (2 * j + 1); c[0] = a; c[j] = -b; c[2 * j] = a; out.append(('R', c))
                if b: c2 = list(c); c2[j] = b; out.append(('R', c2))
    return out
def fam_B(dmax):
    out = []
    for j in range(1, dmax // 3 + 1):
        p = [0] * (3 * j + 1); p[0] = 1; p[j] = 1; p[3 * j] = -1          # z^3j + z^2j - 1
        for c in (p, p[::-1]):
            out.append(('B', c)); out.append(('B', [v * (-1) ** (len(c) - 1 - i) for i, v in enumerate(c)]))
    return out
def fam_T(amax):
    out = []; seen = set()
    for a in range(2, amax + 1):
        for b in range(1, a):
            for e1 in (1, -1):
                for e2 in (1, -1):
                    c = [0] * (a + 1); c[0] = 1; c[a - b] = e1; c[a] = e2
                    for f in nc_factors(c):
                        if tuple(f) not in seen: seen.add(tuple(f)); out.append(('T', f))
    return out
def fam_S(dmax):
    leh = [1, 1, 0, -1, -1, -1, -1, -1, 0, 1, 1]; out = []
    for j in range(1, dmax // 10 + 1):
        c = [0] * (10 * j + 1)
        for i, v in enumerate(leh): c[i * j] = v
        out.append(('S', c)); out.append(('S', [v * (-1) ** (len(c) - 1 - i) for i, v in enumerate(c)]))
    return out
if __name__ == "__main__":
    n, k, d = map(int, sys.argv[1:4]); xf = float(sys.argv[4]); nt = int(sys.argv[5]) if len(sys.argv) > 5 else 400
    dmax = d - 1                     # deg Q < d0: Res(P, Q) != 0 automatically
    S = Setup(n, k, d, xf=xf, nt=nt); sol = S.solve(); v0 = sol['val']
    print('n %d k %d d %d xf %.2f cyclotomic LP %.5f g %.5f' % (n, k, d, xf, v0, 2 * np.sinh(S.x0) + v0 / n), flush=True)
    fams = fam_R(dmax) + fam_B(dmax) + fam_T(min(30, dmax)) + fam_S(dmax)
    print('family sizes:', {f: sum(1 for t, _ in fams if t == f) for f in 'RBTS'}, flush=True)
    keys = []
    for it in range(3):
        _, _, fp = S.price_fn(sol)
        pr = sorted([(fp(c), t, c) for t, c in fams if c not in keys])
        for f in 'RBTS':
            b = [p for p in pr if p[1] == f][:1]
            print('  it %d best %s: reduced cost %.5f  %s' % (it, f, b[0][0], b[0][2][:12]) if b else '', flush=True)
        neg = [p for p in pr if p[0] < -1e-9]
        if not neg: print('  no family member has negative reduced cost'); break
        # add the 10 best of each family
        for f in 'RBTS': keys += [c for r, t, c in neg if t == f][:10]
        sol = S.solve(keys)
        act = [(nm[1][:8], round(wt, 4)) for nm, wt in zip(sol['names'], sol['w']) if nm[0] == 'key' and wt > 1e-6]
        print('  LP %.5f (gain %.3f%%) g %.5f  #keys %d active %s' % (sol['val'], 100 * (1 - sol['val'] / v0), 2 * np.sinh(S.x0) + sol['val'] / n, len(keys), act), flush=True)
