import sdp, tlib, warnings, sys
from tlib import *
from multiprocessing import Pool
warnings.filterwarnings('ignore')
def row(arg):
    s, N = arg
    return N, [sdp.bound(tuple(s[:N])+(s[N]+e,)) for e in (-1, 1)]
if __name__ == '__main__':
    q = [m for m in models(1) if m[0] == 'B' and series(m[2], 3)[1] == 1][0][2]
    s = tuple(series(q, 80))
    with Pool(3) as pool:
        for N, b in pool.imap(row, [(s, N) for N in (30, 31, 32, 36, 37, 38, 44, 45, 46, 52, 53, 54)]):
            print('N=%2d  e=-1: %.6f  e=+1: %.6f  min %.6f  mean %.6f   s_N=%d' % (N, *b, min(b), sum(b)/2, s[N]), flush=True)
    print('B = theta^1.5 =', theta**1.5)
