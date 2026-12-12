# Irregular nodes with m = 1 (prefix 1 + c z^j + e z^(j+r)), all sign models, j = 3..J; then one more index for nodes below THR.
import sdp, sys, warnings, math
from tlib import *
warnings.filterwarnings('ignore')
J = int(sys.argv[1]); THR = 1.349716
low = []
for j in range(3, J+1):
    vals = []
    for c in ((1, -1) if j % 2 == 0 else (1,)):
        for r in range(1, j):
            if j//math.gcd(j, r) < 3: continue
            for e in (-1, 1):
                pre = (1,)+(0,)*(j-1)+(c,)+(0,)*(r-1)+(e,)
                b = sdp.bound(pre); vals.append(b)
                if b < THR: low.append((j, c, r, e, b, pre))
    print('j=%2d: min %.6f max %.6f over %d nodes' % (j, min(vals), max(vals), len(vals)), flush=True)
print('nodes below %.6f:' % THR)
for j, c, r, e, b, pre in low:
    ch = [(v, sdp.bound(pre+(v,))) for v in (-2, -1, 0, 1, 2)]
    print('  j=%d c=%+d r=%d e=%+d bound %.6f; next index: %s' % (j, c, r, e, b, ', '.join('%+d: %.6f' % t for t in ch)), flush=True)
