"""Falsification test on real polynomials (AI-only, numerical): Theorem T in its Mahler form must hold for every
monic irreducible reciprocal non-cyclotomic P in Z[x] that is not a polynomial in x^2.
  outside roots a_j (m of them), l_j = log|a_j|, s = 2m/d, needle heights L in {2 l_j, 4 l_j},
  Gam = sum 2 log cosh(L/2), omb = sum (2/pi) gd(L/2), J = (2 - s) d.
  s < 1:  omb >= 1  or  cos(pi (1-omb)/4) >= exp(-J Gam/4);     s = 1:  omb >= 1  or  cos(pi (1-omb)/2) >= exp(-d Gam/2).
slack := log cos(...) + J Gam/4 (resp. d Gam/2) must be >= 0.  Enumerates palindromes of height <= H."""
import sys, itertools, numpy as np
from flint import fmpz_poly
gd = lambda t: 2*np.arctan(np.tanh(t/2))
def slack(roots, d):
    l = np.log(np.abs(roots)); l = l[l > 1e-9]; m = len(l); s = 2*m/d
    L = np.concatenate([2*l, 4*l]); Gam = np.sum(2*np.log(np.cosh(L/2))); omb = np.sum(2/np.pi*gd(L/2))
    c = d*l.max()
    if omb >= 1: return s, c, np.inf
    if s < 1 - 1e-9: return s, c, np.log(np.cos(np.pi*(1-omb)/4)) + (2-s)*d*Gam/4
    return s, c, np.log(np.cos(np.pi*(1-omb)/2)) + d*Gam/2
best = []
for d, H in ((4, 3), (6, 3), (8, 2), (10, 2), (12, 1), (14, 1), (16, 1), (18, 1)):
    cnt = 0; worst = (np.inf,)
    for half in itertools.product(range(-H, H+1), repeat=d//2):
        co = [1] + list(half) + list(half[-2::-1]) + [1]
        if all(co[i] == 0 for i in range(1, d, 2)): continue            # polynomial in x^2: reduce to alpha^2 instead
        r = np.roots(co); ab = np.abs(r)
        if ab.max() < 1 + 1e-7: continue                                 # cyclotomic product
        s, c, sl = slack(r, d)
        if sl < worst[0] or sl < 0.05:
            fac = fmpz_poly(co[::-1]).factor()[1]
            if len(fac) != 1 or fac[0][1] != 1: continue
            if sl < worst[0]: worst = (sl, s, c, co)
        cnt += 1
    print('d=%d height<=%d: %d candidates; smallest slack among irreducible ones: %.4f at s=%.3f c=%.4f  %s' % (d, H, cnt, worst[0], worst[1], worst[2], worst[3]), flush=True)
