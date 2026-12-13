# pb_margin.py (FLOAT ONLY). Value of the pull-back inequality PB at test points.
# PB(m):  |S_m|/m <= 2 sinh x + B_1(D = d/m, k' = k/m; x, L)   (fp_pb.lp_bound, n = 1)
# LITE :  |S_m|/m <= 2 sinh x + B_m(d, k; x, L)/m               (frequency-m LP, zero remainder)
# Boyd needs value < 1 for all x in (0, x_top], x_top = L (1 - k/d), L = L_B = 1.5 log theta.
import sys, os, numpy as np
HERE = os.path.dirname(os.path.abspath(__file__))
sys.path.insert(0, os.path.join(HERE, '..', '..', 'f345_code'))
sys.path.insert(0, os.path.join(HERE, '..', '..', 'f_code'))
os.chdir(os.path.join(HERE, '..', '..', 'f345_code'))
from fp_pb import lp_bound
th = np.real(np.roots([1, 0, -1, -1])).max(); LB = 1.5 * np.log(th)
def val(n, D, kp, x, L=LB, nt=1201):
    return 2 * np.sinh(x) + max(lp_bound(n, s, D, kp, x, L, nt) for s in (1, -1)) / n
def scan(n, D, kp, L=LB, fr=(0.5, 0.7, 0.8, 0.9, 0.95, 1.0)):
    xt = L * (1 - kp / D); out = [(f, val(n, D, kp, f * xt, L)) for f in fr]
    return max(out, key=lambda t: t[1]), out
if __name__ == "__main__":
    for (k, d) in [(4, 41), (5, 60)]:
        for m in range(1, k + 1):
            (f, v), _ = scan(1, d / m, k / m)
            print('PB   k=%d d=%d m=%d D=%.2f: max_x value %.4f at x/x_top=%.2f' % (k, d, m, d / m, v, f), flush=True)
        (f, v), _ = scan(k, d, k)
        print('LITE k=%d d=%d m=k : value %.4f at x/x_top=%.2f' % (k, d, v, f), flush=True)
    for D in [3.46, 6, 9, 10, 12, 15, 20, 38, 100, 400]:
        (f, v), _ = scan(1, D, 1.0)
        print('PB m=k, D=d/k=%g: value %.4f at x/x_top=%.2f' % (D, v, f), flush=True)
