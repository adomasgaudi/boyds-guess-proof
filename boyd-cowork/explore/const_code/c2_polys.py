# W7 constants audit, part 2: the named polynomials. G, M, k, flatness, j, Res(P,P*), minimal polynomial of house^2.
import sympy as sp
from mpmath import mp, mpf, polyroots, log, sqrt, findroot, mpc
mp.dps = 40
x = sp.symbols('x')
theta = findroot(lambda t: t**3 - t - 1, 1.3); B = theta**1.5; phi = (1 + sqrt(5))/2

def info(P, name, pairpoly=False):
    P = sp.Poly(P, x); d = P.degree(); co = [int(c) for c in P.all_coeffs()]
    rts = polyroots(co, maxsteps=2000, extraprec=600)
    mods = sorted([abs(r) for r in rts])
    k = sum(1 for m in mods if m < 1 - mpf(10)**-25); on = sum(1 for m in mods if abs(m - 1) <= mpf(10)**-25)
    n = d - k - on
    H = mods[-1]; G = H**d
    M = mpf(1)
    for m in mods:
        if m > 1: M *= m
    eps = co[-1]
    Ps = sp.Poly(list(reversed(co)), x)
    U = P - eps*Ps
    j = None
    asc = list(reversed(U.all_coeffs())) if U != 0 else []
    for i, c in enumerate(asc):
        if c != 0: j = i; cj = int(c); break
    res = sp.resultant(P.as_expr(), Ps.as_expr(), x)
    real_house = any(abs(abs(r) - H) < mpf(10)**-25 and abs(r.imag) < mpf(10)**-25 for r in rts)
    flat = G / M**(mpf(d)/n)
    print("%s\n   d=%d k=%d on=%d n=%d  G=%s  M=%s" % (name, d, k, on, n, mp.nstr(G, 32), mp.nstr(M, 32)))
    print("   G/M^(d/n) = %s (1 = flat)   house real: %s   j=%s c_j=%s   Res(P,P*)=%s   M-1/M=%s" %
          (mp.nstr(flat, 12), real_house, j, cj if j is not None else None, res, mp.nstr(M - 1/M, 12)))
    if j is not None:
        W = sp.Poly(sp.cancel(U.as_expr()/x**j), x)
        print("   W = (P - eps P*)/x^j =", sp.factor(W.as_expr()))
    print("   log G/log theta = %s   log G/log B = %s   log M/log theta = %s   M vs B^(1-t): %s" %
          (mp.nstr(log(G)/log(theta), 12), mp.nstr(log(G)/log(B), 12), mp.nstr(log(M)/log(theta), 12),
           mp.nstr(M / B**(1 - mpf(k)/d), 12)))
    if pairpoly and not real_house:
        # polynomial whose roots are a_i a_j (i<j): from Res_y(P(y), y^d P(x/y)) = prod (x - a_i a_j) over all i,j
        y = sp.symbols('y')
        R = sp.resultant(P.as_expr().subs(x, y), sp.expand(y**d * P.as_expr().subs(x, x/y)), y)
        fac = sp.factor_list(sp.Poly(R, x).as_expr())[1]
        H2 = H*H
        for f, mult in fac:
            fp = sp.Poly(f, x)
            val = abs(sum(mpf(int(c))*H2**i for i, c in enumerate(reversed(fp.all_coeffs()))))
            if val < mpf(10)**-20:
                print("   house^2 is a root of:", fp.as_expr(), "  (so G = that root^(%d/2))" % d)
    return G, M, k

Q5 = x**5 - x**3 - x**2 + x + 1
print("=== Boyd family and edge")
info(x**3 + x**2 - 1, "Boyd cubic x^3+x^2-1")
info(x**6 + x**4 - 1, "x^6+x^4-1")
info(x**9 + x**6 - 1, "x^9+x^6-1")
print("=== wedge minimum and friends")
G5, M5, _ = info(Q5, "Q = x^5-x^3-x^2+x+1 (wedge minimum is Q(x^m), m>=2)", pairpoly=True)
info(x**5 - x**4 - x**3 + x**2 - 1, "Pisot quintic x^5-x^4-x^3+x^2-1 (reverse of Q(-x))")
info(x**8 - x**7 + x**4 - x**2 + 1, "x^8-x^7+x^4-x^2+1 (smallest primitive wedge)", pairpoly=True)
info(x**4 - x + 1, "x^4-x+1 (d=4 minimum)", pairpoly=True)
info(x**4 - x**3 - 1, "x^4-x^3-1 (Pisot 1.3803)")
info(x**7 - x**6 + x**3 - x + 1, "d=7 minimum", pairpoly=True)
info(x**11 - x**10 + x**7 - x**6 + x**4 - x**2 + 1, "d=11 minimum P11")
info(x**13 - x**11 + x**9 - x**7 - x**6 + x**5 + x**4 - x**3 - x**2 + x + 1, "d=13 minimum P13")
info(x**5 - x**4 + x**2 - x + 1, "x^5-x^4+x^2-x+1 (2nd smallest non-reciprocal measure 1.3497?)")
print("=== Stankov family P_d = (x^(d+2) - x^2 - 1)/(x^2 - x + 1), d = 5 mod 6")
for d in (5, 11, 17, 23, 29, 41, 47):
    Pd = sp.cancel((x**(d + 2) - x**2 - 1)/(x**2 - x + 1))
    info(Pd, "Stankov P_%d" % d)
print("=== x^10+x^8-x^7-x^5-x^3+x^2+1 (RECIP R8)")
info(x**10 + x**8 - x**7 - x**5 - x**3 + x**2 + 1, "reciprocal height-1 minimum d=10")
