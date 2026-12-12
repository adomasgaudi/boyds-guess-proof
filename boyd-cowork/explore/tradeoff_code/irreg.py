# True first-node class bounds at irregular N = m j + r (0 < r < j) along Boyd's series in z^j, e = -1, +1.
# Compare with the j-free two-component relaxation of vec.py.
import sdp, sys, warnings
from tlib import *
from multiprocessing import Pool
warnings.filterwarnings('ignore')
J0, J1, M0, M1 = map(int, sys.argv[1:5])
def row(arg):
    j, m, r = arg
    s = series(subst(CUBIC, j), m*j+r+2); N = m*j+r
    return j, m, r, [sdp.bound(tuple(s[:N])+(s[N]+e,)) for e in (-1, 1)]
if __name__ == '__main__':
    jobs = [(j, m, r) for m in range(M0, M1+1) for j in range(J0, J1+1) for r in range(1, j)]
    with Pool(2) as pool:
        for j, m, r, b in pool.imap(row, jobs):
            print('m=%d j=%d r=%d  e=-1: %.6f  e=+1: %.6f' % (m, j, r, *b), flush=True)
