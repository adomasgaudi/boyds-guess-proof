"""Arb (python-flint) certificate of the final numerical step of Theorem T.
Claim: for all s in (0,1] and all 0 < c <= B0 = (3/2) log theta the necessary condition of Theorem T fails, because
  s < 1:  cos((pi - 3 s c)/4) <= cos((pi - 3 B0)/4) < exp(-(5/8) B0^2) <= exp(-(5/8) s (2-s) c^2)
  s = 1:  cos((pi - 3 c)/2)   <= cos((pi - 3 B0)/2) < exp(-(5/4) B0^2) <= exp(-(5/4) c^2)
(monotonicity by hand: 0 < (pi-3B0)/4 <= (pi-3sc)/4 <= pi/4, cos decreasing there; s(2-s) <= 1)."""
from flint import arb, ctx, fmpz_poly
ctx.prec = 200
th = [r for r, m in fmpz_poly([-1, -1, 0, 1]).complex_roots() if r.imag.contains(0) and r.real > 1][0].real
assert (th**3 - th - 1).contains(0)
B0 = arb(3)/2*th.log(); pi = arb.pi()
l1, r1 = ((pi - 3*B0)/4).cos(), (-arb(5)/8*B0*B0).exp()
l2, r2 = ((pi - 3*B0)/2).cos(), (-arb(5)/4*B0*B0).exp()
print('theta =', th.str(30)); print('B0 =', B0.str(30))
print('s<1: cos((pi-3B0)/4) =', l1.str(25), ' exp(-(5/8)B0^2) =', r1.str(25), ' certified <:', bool(l1 < r1), ' gap', (r1 - l1).str(10))
print('s=1: cos((pi-3B0)/2) =', l2.str(25), ' exp(-(5/4)B0^2) =', r2.str(25), ' certified <:', bool(l2 < r2))
print('0 < (pi-3B0)/4 :', bool((pi - 3*B0)/4 > 0), ' 3 B0 < pi:', bool(3*B0 < pi))
# tolerance of the proof to a miscount at s -> 1: factor K on the exponent, factor W on the needle measure 3sc/pi
K = -l1.log()/(arb(5)/8*B0*B0); W = (pi - 4*r1.acos())/(3*B0)
print('tolerances: exponent (gap count or sum of L^2) may be multiplied by K <', K.str(12), '; needle measure by W <', W.str(12))
