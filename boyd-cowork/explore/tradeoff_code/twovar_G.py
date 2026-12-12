# Limit form of Boyd's bound: for a non-reciprocal pair (U, V) the polynomials whose series tend to U/V have
# house^d -> sup over the circle of |U/V| (one orientation) or |V/U| (the other). g = min of the two sup norms.
import numpy as np, itertools, sys, math
from flint import fmpz_poly
D = int(sys.argv[1]); n = 1 << 12
z = np.exp(2j*np.pi*(np.arange(n)+0.5)/n)
polys = [(1,)+t for t in itertools.product((-1, 0, 1), repeat=D)]
vals = np.array([np.abs(np.polyval(p[::-1], z)) for p in polys]); L = np.log(np.maximum(vals, 1e-300))
best = {}
for i, p in enumerate(polys):
    diff = L[i][None, :] - L                      # log|U/V|
    g = np.minimum(diff.max(axis=1), (-diff).max(axis=1))
    for k in np.argsort(g)[:400]:
        if g[k] < 1e-9 or g[k] > math.log(2.2): continue
        U = fmpz_poly(list(p)); V = fmpz_poly(list(polys[k])); gg = U.gcd(V); U = U//gg; V = V//gg
        if U[0] < 0: U = -U
        if V[0] < 0: V = -V
        key = (tuple(int(c) for c in U.coeffs()), tuple(int(c) for c in V.coeffs()))
        best[key] = 0
zz = np.exp(2j*np.pi*(np.arange(1 << 16)+0.5)/(1 << 16)); out = []
for U, V in best:
    a = np.abs(np.polyval(U[::-1], zz)); b = np.abs(np.polyval(V[::-1], zz))
    if np.abs(a-b).max() < 1e-9: continue
    r = np.log(np.maximum(a, 1e-300))-np.log(np.maximum(b, 1e-300))
    m = float(np.exp(np.maximum(r, 0).mean()))
    out.append((float(np.exp(min(r.max(), (-r).max()))), m, U, V))
out.sort(); last = None; cnt = 0
print('D=%d; smallest min(sup|U/V|, sup|V/U|) over reduced non-reciprocal pairs (B = 1.524703):' % D)
for g, m, U, V in out:
    if last and abs(g-last) < 1e-6: continue
    last = g; cnt += 1; print('  g = %.6f   M(U+yV) = %.6f   U=%s V=%s' % (g, m, U, V))
    if cnt >= 14: break
