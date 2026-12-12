# Insight fork B (float): which cyclotomic keys are active, and how far their primitive roots are from the peak
# angles of t1 (sig = -1: cos(n theta) = -1, i.e. theta/2pi = (2j+1)/(2n)).
import sys, numpy as np
from fractions import Fraction as Fr
from math import gcd
sys.path.insert(0, '../f_code')
from flp import design, keyset, LB
def dist(q, peaks):
    best = 9
    for a in range(q + 1):
        if gcd(a, q) != 1 and not (q == 1 and a in (0, 1)): continue
        for p in peaks: best = min(best, abs(Fr(a, q) - p))
    return best
for n, k, d, sig in ((1, 1, 12, -1), (1, 1, 12, 1), (2, 2, 41, -1), (2, 2, 41, 1), (4, 4, 41, -1), (2, 2, 400, -1)):
    s = 1.0 / d; x0 = LB * (1 - k * s)
    c = design(n, sig, d, k, s, x0, keyset(n, max(80, d), 60), nt=max(2399, 601 * n))
    if sig < 0: peaks = [Fr(2 * j + 1, 2 * n) for j in range(n)]
    else: peaks = [Fr(j, n) for j in range(n + 1)]
    act = sorted(c['c'].items())
    print('n %d k %d d %d sig %+d  LP %.5f  active q (weight, distance of nearest primitive a/q to a peak angle, q*distance):' % (n, k, d, sig, c['val']))
    print('   ', ', '.join('%d(%.3g; %s; %.2f)' % (q, float(w), dist(q, peaks), float(q * dist(q, peaks))) for q, w in act))
