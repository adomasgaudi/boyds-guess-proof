# (1) side branches of the quintic x^5 - x^4 + x^2 - x + 1 (series in z, its j is 2): first-deviation bounds at N = 6..;
# (2) two-variable relaxation of the irregular nodes m = 2, 3 along Boyd's series, all rho patterns.
import sdp, warnings
from tlib import *
from strip2d import *
warnings.filterwarnings('ignore')
q = series([1, -1, 1, 0, -1, 1], 40)
print('quintic series', q[:20], flush=True)
lo = 9
for N in range(6, 27):
    b = [sdp.bound(tuple(q[:N])+(q[N]+e,)) for e in (-1, 1)]
    lo = min(lo, min(b)); print('quintic N=%2d  e=-1: %.6f  e=+1: %.6f' % (N, *b), flush=True)
print('min over N = 6..26: %.6f' % lo, flush=True)
for m in (2, 3):
    a = tuple(series(CUBIC, m+2)[:m+1]); F = farey(5+m); lo = 9
    for x, y in zip(F, F[1:]):
        b, n = bound2d(a, (x+y)/2, 2); lo = min(lo, b)
        print('m=%d rho in (%s, %s): %.6f (matrix %d)' % (m, x, y, b, n), flush=True)
    print('m=%d min over patterns: %.6f' % (m, lo), flush=True)
