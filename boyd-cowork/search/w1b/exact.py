#!/usr/bin/env python3
"""Exact / certified analysis of one irreducible integer polynomial (no floating-point decisions).
 - factoring: PARI (exact).
 - roots on the unit circle: exact.  For irreducible f: if f* != +-f there are none (a root with |a|=1 has
   1/a = conj(a) as a conjugate, so f* would share a root with f, hence f* = +-f).  If f is reciprocal of even
   degree 2n, f(x) = x^n g(x + 1/x) with g in Z[y] (exact division), and the roots on the circle are the roots
   x + 1/x = y in [-2, 2] of g, two per root y in (-2,2): counted by Sturm (PARI polsturm, exact).
 - roots inside / outside: certified complex balls (python-flint acb, rigorous enclosures): every root ball must
   lie strictly inside, strictly outside, or belong to the exactly counted circle roots; the counts must add up.
   Cross-check: independent exact count by the Cauchy index (Routh-Hurwitz after a Moebius map), see kin_exact.
 - house and G = house^deg: rigorous enclosing interval from the balls.
"""
import cypari2, flint
from fractions import Fraction
pari = cypari2.Pari()
pari.allocatemem(256 * 10**6, silent=True)

def on_circle_exact(co):
    """co: integer coefficients, leading first, irreducible, deg >= 1, not x+-1 . Returns # roots with |x| = 1 (exact)."""
    e = len(co) - 1
    if co != co[::-1] and co != [-c for c in co[::-1]]:
        return 0
    if e % 2 == 1:
        raise RuntimeError("irreducible reciprocal of odd degree > 1 cannot occur")
    if co != co[::-1]:
        raise RuntimeError("irreducible anti-reciprocal of even degree has root 1")
    n = e // 2
    # g with f = x^n g(x+1/x): peel off Chebyshev-like basis v_k = x^k + x^-k, v_k = y v_(k-1) - v_(k-2)
    y = pari("y")
    v = [pari(2), y]
    for k in range(2, n + 1): v.append(y * v[k - 1] - v[k - 2])
    g = pari(co[n])
    for k in range(1, n + 1): g = g + co[n - k] * v[k]
    assert pari.poldegree(g) == n
    # verify identity exactly
    x = pari("x")
    assert pari.subst(g, y, x + 1 / x) * x**n == pari.Pol(co)
    if pari.subst(g, y, 2) == 0 or pari.subst(g, y, -2) == 0:
        raise RuntimeError("root at +-1")
    return 2 * int(pari.polsturm(g, [-2, 2]))

def kin_exact(co):
    """# roots strictly inside the unit circle, exact, for f with NO root on the circle and f(1) != 0.
    x = (w+1)/(w-1) maps Re w < 0 onto |x| < 1.  F(w) = (w-1)^e f((w+1)/(w-1)) has degree e (as f(1) != 0).
    # roots of F with Re w < 0 by the argument principle on the imaginary axis: F(iy) = A(y) + i B(y);
    N_left - N_right = -(Cauchy index of B/A over R) when deg is handled by using the pair with deg A >= deg B, done via
    a signed Euclidean (Sturm-type) chain.  Implemented generally: N_left - N_right = e - 2*V... we use the textbook form:
    for real-coefficient-free complex F of degree e with no imaginary roots,
        N_right - N_left = I_{-inf}^{+inf} ( Im(F(iy)/i^e) / Re(F(iy)/i^e) )   [Cauchy index], up to the sign fixed by calibration.
    """
    e = len(co) - 1
    w = pari("w")
    F = sum(co[i] * (w + 1) ** (e - i) * (w - 1) ** i for i in range(e + 1))
    assert pari.poldegree(F) == e
    # G(y) = F(i y) / i^e  -> leading coefficient real
    Fc = [pari.polcoef(F, k) for k in range(e + 1)]          # coefficient of w^k
    A = 0; Bq = 0; y = pari("y")
    for k in range(e + 1):
        # (i y)^k / i^e = i^(k-e) y^k
        r = (k - e) % 4
        if r == 0: A = A + Fc[k] * y**k
        elif r == 2: A = A - Fc[k] * y**k
        elif r == 1: Bq = Bq + Fc[k] * y**k
        else: Bq = Bq - Fc[k] * y**k
    # Cauchy index of Bq/A on R via signed remainder sequence
    def cauchy_index(num, den):
        # I(num/den) = V(-inf) - V(+inf) of the Sturm chain den, num, -rem, ...
        chain = [den, num]
        while chain[-1] != 0:
            r = -pari.lift(pari.Mod(chain[-2], chain[-1]))
            chain.append(r)
        chain.pop()
        if pari.poldegree(chain[-1]) > 0:
            raise RuntimeError("common root on the axis (root on circle)")
        def V(sgn):
            s = []
            for p in chain:
                dg = int(pari.poldegree(p)); lc = pari.pollead(p)
                v = int(pari.sign(lc)) * (1 if (sgn > 0 or dg % 2 == 0) else -1)
                s.append(v)
            return sum(1 for a, b in zip(s, s[1:]) if a * b < 0)
        return V(-1) - V(+1)
    I = cauchy_index(Bq, A)
    # arg F(iy) = arctan(B/A) increases by pi (N_left - N_right); tan jumps +inf -> -inf when the argument
    # increases through pi/2, i.e. Cauchy index -1 per half turn: N_left - N_right = -I (verified in the selftest
    # against certified balls on several hundred random irreducible polynomials).
    nl = (e - I)
    assert nl % 2 == 0
    return nl // 2

def analyse(co, prec=256):
    """returns dict: deg, kin, kon, kout, G_lo, G_hi (strings), house interval; all certified."""
    e = len(co) - 1
    kon = on_circle_exact(co)
    while True:
        flint.ctx.prec = prec
        try:
            roots = flint.fmpz_poly(co[::-1]).complex_roots()
        except Exception:
            roots = None
        if roots is not None:
            ab = [abs(flint.acb(r)) for r, m in roots for _ in range(m)]
            one = flint.arb(1)
            kin = sum(1 for a in ab if a < one)
            kout = sum(1 for a in ab if a > one)
            und = e - kin - kout
            if und == kon:
                break
        prec *= 2
        if prec > 20000: raise RuntimeError("cannot separate roots from the circle")
    house = ab[0]
    for a in ab[1:]: house = house.max(a)
    G = house ** e
    recip = (co == co[::-1])
    # exact count: reciprocal -> roots pair up x <-> 1/x, so kin = (e - kon)/2; else Cauchy index
    k2 = (e - kon) // 2 if recip else kin_exact(co)
    if True:
        if k2 != kin: raise RuntimeError(f"inside count mismatch balls {kin} vs Cauchy index {k2}")
    Gmid = G.mid(); rad = G.rad()
    return dict(deg=e, kin=kin, kon=kon, kout=kout, G=G, Gs=G.str(30, radius=False), Grad=float(rad),
                M=None)

def mahler(co, prec=256):
    flint.ctx.prec = prec
    roots = flint.fmpz_poly(co[::-1]).complex_roots()
    M = flint.arb(1)
    for r, m in roots:
        a = abs(flint.acb(r))
        if a > 1: M *= a ** m
        elif not (a < 1):
            pass   # on the circle (certified separately) contributes 1
    return M

if __name__ == "__main__":
    import random
    # self test: random products of known root placements
    random.seed(1); ok = 0
    import numpy as np
    for t in range(400):
        e = random.randint(2, 12)
        co = [1] + [random.randint(-3, 3) for _ in range(e - 1)] + [random.choice([1, -1, 2, -2, 3])]
        f = pari.Pol(co)
        if not pari.polisirreducible(f): continue
        r = analyse(co)
        nr = np.abs(np.roots(co))
        assert r["kin"] == int((nr < 1 - 1e-9).sum()) or r["kon"], (co, r)
        assert r["kin"] + r["kon"] + r["kout"] == e
        ok += 1
    # reciprocal ones (Salem-like), with circle roots
    for co in ([1, 1, 0, -1, -1, -1, -1, -1, 0, 1, 1], [1, 0, -1, -1, -1, 0, 1], [1, -1, -1, -1, 1], [1, 1, 1, 3, 1, 1, 1][0:7]):
        f = pari.Pol(co)
        if pari.polisirreducible(f):
            r = analyse(co); print(co, r["kin"], r["kon"], r["kout"], r["Gs"]); ok += 1
    print("selftest ok", ok)
