# Compression in the pattern rho -> 0 (second generator = z itself): valid for every j > 4P + 2 + 2r, converges to the
# lexicographic values of 12.4.  Classes f = 1 - z^j + z^(j+r) + ..: first node, zero continuation, next coefficient +-1.
import sys
from lat import *
rho = Fr(1, 100000); P = int(sys.argv[1])
for r in range(1, int(sys.argv[2])+1):
    base = {(0, 0): 1, (1, 0): -1, (1, r): 1}
    z = [bound_lat(base, [1, rho], [P], 1+(r+s)*rho)[0] for s in (0, 1, 2, 3)]
    ch = []
    for e in (1, -1):
        c = dict(base); c[(1, r+1)] = e
        ch.append(bound_lat(c, [1, rho], [P], 1+(r+1)*rho)[0])
    print('r=%d P=%d: node %.6f | +1 zero %.6f | +2 zeros %.6f | +3 zeros %.6f | next coefficient +1: %.6f, -1: %.6f' % (r, P, *z, *ch), flush=True)
