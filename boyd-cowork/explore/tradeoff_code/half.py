# Half-regular nodes = j = 2 nodes at odd N, the model with the other sign (B with s = -1); e = -1, +1.
import sdp, warnings, sys
from tlib import *
warnings.filterwarnings('ignore')
for nm, sg, q in models(2):
    s = series(q, 60)
    if s[2] != 1 or nm != sys.argv[1]: continue
    print(nm, sg, s[:12], flush=True)
    for N in range(3, int(sys.argv[2])+1, 2):
        b = [sdp.bound(tuple(s[:N])+(s[N]+e,)) for e in (-1, 1)]
        print('%s N=%2d (m=%d) e=-1: %.6f e=+1: %.6f' % (nm, N, N//2, *b), flush=True)
