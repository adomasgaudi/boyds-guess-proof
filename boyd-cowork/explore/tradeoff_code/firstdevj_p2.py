# first-deviation class bounds for Boyd's model in z^J, all N (regular and irregular), e = -1, +1
import sdp, tlib, warnings, sys
from tlib import *
from multiprocessing import Pool
warnings.filterwarnings('ignore')
J = int(sys.argv[1]); N0 = int(sys.argv[2]); N1 = int(sys.argv[3])
def row(arg):
    nm, s, N = arg
    return nm, N, [sdp.bound(tuple(s[:N])+(s[N]+e,)) for e in (-1, 1)]
if __name__ == '__main__':
    jobs = []
    for nm, sg, q in models(J):
        s = series(q, N1+2)
        if s[J] == 1: jobs += [(nm, tuple(s), N) for N in range(N0, N1+1)]
    low = []
    with Pool(2) as pool:
        for nm, N, b in pool.imap(row, jobs):
            print('%-4s J=%d N=%2d (N/J=%.2f) e=-1: %.6f e=+1: %.6f' % (nm, J, N, N/J, *b), flush=True)
            if min(b) < 1.475: low.append((nm, N, min(b)))
    print('below 1.475:', low)
