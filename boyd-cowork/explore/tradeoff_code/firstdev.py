# First-deviation class bounds along Boyd's paths (j = 1): prefix = Boyd's series up to N-1, then s_N + e.
import sdp, tlib, warnings
from tlib import *
from multiprocessing import Pool
warnings.filterwarnings('ignore')
def row(arg):
    nm, s, N = arg
    return nm, N, [sdp.bound(tuple(s[:N])+(s[N]+e,)) for e in (-2, -1, 1, 2)]
if __name__ == '__main__':
    jobs = []
    for nm, sg, q in models(1):
        s = series(q, 60)
        if s[1] == 1: jobs += [(nm, tuple(s), N) for N in range(2, 27)]
    with Pool(3) as pool:
        for nm, N, b in pool.imap(row, jobs):
            print('%-4s N=%2d  e=-2: %.6f  e=-1: %.6f  e=+1: %.6f  e=+2: %.6f   min %.6f' % (nm, N, *b, min(b)), flush=True)
