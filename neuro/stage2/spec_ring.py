# Spec (AI-written, unrefereed): spectral gap of the bump in the threshold-linear ring attractor, J(phi) = J0 + J1 cos phi.
# Coordinates (a, w): a = bump half-width, w = -u = I0/A (uniform drive / bump amplitude) >= 0.  Box: a in [0.78, 2.36] (contains
# [pi/4, 3pi/4]), w in [0, 1].  With s, c = sin a, cos a, q = a - s c:  J1 = 2 pi/q,  J0 = -pi (w + c)/(s - a c),
#   T = tr(I - M_e) = 1 + a (w + c)/(s - a c) - 2 s c/q,   D = det(I - M_e) = 2 s w/q      (NOTE-STAGE2.md section 2).
# Gap >= K w  <=>  tr B > 0 and det B > 0 for B = (1 - K w) I - M_e  <=>  f1 < 0 and f2 < 0 below (f2 = det B / w, w > 0).
import sys, os; sys.path.insert(0, os.path.join(os.path.dirname(os.path.abspath(__file__)), '..', '..', 'boyd-cowork', 'explore', 'unified'))
from fractions import Fraction as Fr
from engine import arb, Q, Jet, prove, mean_value_up
def sin_(x): return Jet(x.v.sin(), [x.v.cos() * d for d in x.d]) if isinstance(x, Jet) else x.sin()
def cos_(x): return Jet(x.v.cos(), [-x.v.sin() * d for d in x.d]) if isinstance(x, Jet) else x.cos()
def T(a, w): s, c = sin_(a), cos_(a); return 1 + a * (w + c) / (s - a * c) - 2 * s * c / (a - s * c)
def theorem(K, lo=(Fr(78, 100), Fr(0)), hi=(Fr(236, 100), Fr(1)), stats=None):
    k = arb(Q(K))
    f1 = lambda v: 2 * k * v[1] - T(*v)                                               # -tr B
    f2 = lambda v: k * T(*v) - k * k * v[1] - 2 * sin_(v[0]) / (v[0] - sin_(v[0]) * cos_(v[0]))   # -det B / w
    return prove(lambda l, h: all(mean_value_up(f, l, h)[0] < 0 for f in (f1, f2)), lo, hi, stats=stats)
if __name__ == "__main__":
    K = Fr(sys.argv[1]) if len(sys.argv) > 1 else Fr(38, 100); st = {}
    print('Theorem: gap >= %s * I0/A on a in [0.78, 2.36], I0/A in [0, 1]:' % K, 'PROOF OK' if theorem(K, stats=st) else 'NOT proved', st)
