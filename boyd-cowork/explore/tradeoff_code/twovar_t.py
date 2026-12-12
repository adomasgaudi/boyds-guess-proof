# Limit form of (T): for a non-reciprocal pair (U, V), M = exp(mean log max(|U|,|V|)), t = min(share{|U|>|V|}, share{|U|<|V|}).
# ratio = log M / ((1 - t) * 1.5 * log theta).  Enumerates height-1 pairs of degree <= D.
import numpy as np, itertools, sys, math
from flint import fmpz_poly
D = int(sys.argv[1]); n0 = 1 << 10; n1 = 1 << 15
theta = 1.3247179572447460; LB = 1.5*math.log(theta)
def grid(n): return np.exp(2j*np.pi*(np.arange(n)+0.5)/n)
z = grid(n0)
polys = [(1,)+t for t in itertools.product((-1, 0, 1), repeat=D)]
vals = np.array([np.abs(np.polyval(p[::-1], z)) for p in polys]); L = np.log(np.maximum(vals, 1e-300))
cand = set()
for i, p in enumerate(polys):
    mx = np.maximum(L[i][None, :], L).mean(axis=1)
    sh = (L[i][None, :] > L).mean(axis=1); t = np.minimum(sh, 1-sh)
    r = mx/((1-t)*LB)
    for k in np.nonzero((r < 1.25) & (mx > 1e-6))[0]:
        U = fmpz_poly(list(p)); V = fmpz_poly(list(polys[k])); g = U.gcd(V); U = U//g; V = V//g
        if U[0] < 0: U = -U
        if V[0] < 0: V = -V
        cand.add((tuple(int(c) for c in U.coeffs()), tuple(int(c) for c in V.coeffs())))
z = grid(n1); out = []
for U, V in cand:
    a = np.abs(np.polyval(U[::-1], z)); b = np.abs(np.polyval(V[::-1], z))
    if np.abs(a-b).max() < 1e-9: continue
    m = float(np.log(np.maximum(a, b)).mean()); sh = float((a > b).mean()); t = min(sh, 1-sh)
    out.append((m/((1-t)*LB), math.exp(m), t, U, V))
out.sort(); last = None; cnt = 0
print('D=%d  pairs with ratio < 1.25: %d' % (D, len(out)))
for r, m, t, U, V in out:
    if last and abs(r-last) < 1e-6: continue
    last = r; cnt += 1
    print('ratio %.5f  M=%.7f  t=%.5f  U=%s V=%s' % (r, m, t, U, V))
    if cnt >= 30: break
