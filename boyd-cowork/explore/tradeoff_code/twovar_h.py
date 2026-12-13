# Class bound of a rational limit series U/V = M(U(x) + y V(x)) = exp(mean log max(|U|,|V|)).
# Enumerate U, V of height 1, U(0)=V(0)=1, degree <= D; reduce to lowest terms; drop the reciprocal case |U| = |V|.
import numpy as np, itertools, sys
from flint import fmpz_poly
D = int(sys.argv[1]); THR = float(sys.argv[2]); H = int(sys.argv[3]) if len(sys.argv) > 3 else 1; HSET = tuple(range(-H, H+1)); n0 = 1 << 8; n1 = 1 << 16
def grid(n): return np.exp(2j*np.pi*(np.arange(n)+0.5)/n)
z = grid(n0)
polys = [(1,)+t for t in itertools.product(HSET, repeat=D)]
vals = np.array([np.abs(np.polyval(p[::-1], z)) for p in polys])
L = np.log(np.maximum(vals, 1e-300))
cand = set()
for i, p in enumerate(polys):
    m = np.exp(np.maximum(L[i][None, :], L).mean(axis=1))
    for k in np.nonzero(m < THR+0.01)[0]:
        U = fmpz_poly(list(p)); V = fmpz_poly(list(polys[k])); g = U.gcd(V)
        U = U//g; V = V//g
        if U[0] < 0: U = -U
        if V[0] < 0: V = -V
        cand.add((tuple(int(c) for c in U.coeffs()), tuple(int(c) for c in V.coeffs())))
z = grid(n1); out = []
for U, V in cand:
    a = np.abs(np.polyval(U[::-1], z)); b = np.abs(np.polyval(V[::-1], z))
    if np.abs(a-b).max() < 1e-9: continue
    out.append((float(np.exp(np.log(np.maximum(a, b)).mean())), U, V))
out.sort(); groups = []
for m, U, V in out:
    if m >= THR: break
    if groups and abs(m-groups[-1][0]) < 1e-7: groups[-1][1].append((U, V))
    else: groups.append((m, [(U, V)]))
print('D=%d: reduced non-reciprocal pairs below %.3f: %d, distinct values: %d' % (D, THR, sum(len(g[1]) for g in groups), len(groups)))
for m, lst in groups[:45]:
    lst.sort(key=lambda t: len(t[0])+len(t[1]))
    print('%.7f  x%-4d U=%s V=%s' % (m, len(lst), lst[0][0], lst[0][1]))
