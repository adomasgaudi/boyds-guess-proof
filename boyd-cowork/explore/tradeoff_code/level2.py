# Second level of the classes f = 1 - w + e w xi + ..: next nonzero coefficient at a lattice point with small p,
# at a half-lattice point, at 2j, or at a generic third generator.  One ratio rho per run.
import sys, time
from lat import *
rho = Fr(sys.argv[1]); T = float(sys.argv[2]); lo, hi = 1+rho, Fr(2)
half = [1, rho]            # coordinates in (1/2) Z^2: value = (q + p rho)/2
H = [Fr(1, 2), rho/2]
base = {(0, 0): 1, (2, 0): -1, (2, 2): 1}
def node(X, e):
    c = dict(base); c[X] = e
    par = (X[0] % 2, X[1] % 2)
    keep = lambda x: (x[0] % 2, x[1] % 2) in ((0, 0), par)
    return bound_lat(c, H, [4], Fr(X[0])/2+Fr(X[1])*rho/2, keep)
out = []
for p in range(-8, 9):
    for q in range(-8, 12):
        v = (Fr(q)+p*rho)/2
        if not (lo < v < hi): continue
        if q % 2 == 0 and p % 2 == 0:
            if abs(p)//2 > 4: continue
            kind = 'lattice (%d, %d)' % (q//2, p//2)
        else:
            if abs(p) > 4: continue
            kind = 'half (%d/2, %d/2)' % (q, p)
        for e in (1, -1):
            b, n = node((q, p), e); out.append((float(v), kind, e, b))
            print('value %.4f  %-18s e\'=%+d: %.6f %s' % (float(v), kind, e, b, '' if b >= T else '  ALIVE'), flush=True)
for v0 in (0, 1, -1, 2):
    c = dict(base); c[(4, 0)] = v0
    b, n = bound_lat(c, H, [4], 2, lambda x: x[0] % 2 == 0 and x[1] % 2 == 0)
    print('value 2.0000  coefficient at 2j = %+d: %.6f %s' % (v0, b, '' if b >= T else '  ALIVE'), flush=True)
