"""
boyd-conjh-arb.py -- rigorous (Arb ball arithmetic, python-flint) check of the certificates of
BOYD-CONJ-H.md section 3 (Corollary 3.1 conditions (i) and (ii)).

G(zeta) = sum_{m=1}^{D} a_m (zeta/xb)^m, a_m = the saved LP coefficients rounded to multiples of 2^-40
(exact dyadics), xb an exact rational.  g_s(t) = Im G(s e^{it})/s = sum_m [Re a_m sin(mt) + Im a_m cos(mt)] s^{m-1} xb^{-m}.
For each s-step [s_i, s_{i+1}] (exact rational endpoints) and a t-grid of T points (all values as Arb balls):
  max_t g_{s_i} <= max_j upper(g(t_j)) + K2 dt^2/8,  K2 = sum m^2 |a_m| s_i^{m-1} xb^{-m} >= sup |g''|
     (at the true maximum g' = 0 and the nearest grid point is within dt/2), same for the minimum;
  |g_s(t) - g_{s_i}(t)| <= V_i = sum |a_m| (s_{i+1}^{m-1} - s_i^{m-1}) xb^{-m}  for s in the step;
  int_step osc(g_s) ds <= (s_{i+1} - s_i) (osc_up(s_i) + 2 V_i);  lower bound with osc_low - 2 V_i.
Floats are used only to take maxima of upper endpoints, after rounding them outward (nextafter).
usage: KAPPA=.. XC=.. H2=.. GFILE=.. python boyd-conjh-arb.py S T
"""
import os, sys, math
import numpy as np
from fractions import Fraction as Fr
from flint import arb, arb_mat, ctx
ctx.prec = 96
D_ = os.path.dirname(os.path.abspath(__file__))
KAPPA = Fr(os.environ.get('KAPPA', '0.37'))
XC = Fr(os.environ.get('XC', '5.40432'))
H2 = Fr(os.environ.get('H2', '2.3248'))
GFILE = os.environ.get('GFILE', 'G-k037.npy')
S = int(sys.argv[1]) if len(sys.argv) > 1 else 6000
T = int(sys.argv[2]) if len(sys.argv) > 2 else 2048

def A(fr):
    fr = Fr(fr)
    return arb(fr.numerator) / arb(fr.denominator)

# exact facts
th_up = Fr(13247179573, 10 ** 10)
assert th_up ** 3 - th_up - 1 > 0
assert H2 * H2 >= XC
print('KAPPA=%s x_c=%s h2=%s  theta0^6 < x_c: %s   (1/4)log x_c = %s' % (KAPPA, XC, H2, th_up ** 6 < XC, (arb(XC.numerator) / XC.denominator).log() / 4))

arr = np.load(os.path.join(D_, 'boyd-recip-out', GFILE))
basis = eval(open(os.path.join(D_, 'boyd-recip-out', GFILE + '.basis.txt')).read())
assert all(b[0] == 'mono' for b in basis)
ms = [b[1] for b in basis]
xb = Fr(repr(basis[0][2]))                 # the basis scale as an exact rational (its decimal repr)
assert xb == XC, (xb, XC)
re = [Fr(int(round(v * 2 ** 40)), 2 ** 40) for v in arr[0]]
im = [Fr(int(round(v * 2 ** 40)), 2 ** 40) for v in arr[1]]
D = len(ms)
XB = A(xb)
absa = [arb(math.hypot(1, 1)) for _ in ms]  # placeholder, replaced below
absa = [(A(r) ** 2 + A(i) ** 2).sqrt() for r, i in zip(re, im)]
xpow = [XB ** (-m) for m in ms]

ReG1 = sum(A(r) * xp for r, xp in zip(re, xpow))
print('Re G(1) in', ReG1)

# trig table: rows: sin(m t_j) for each m, then cos(m t_j)
dt = 2 * arb.pi() / T
trig = []
for m in ms:
    trig.append([(m * j * dt).sin() for j in range(T)])
for m in ms:
    trig.append([(m * j * dt).cos() for j in range(T)])
TR = arb_mat(2 * D, T, [v for row in trig for v in row])
dt2_8 = dt * dt / 8

def up_float(x):
    return np.nextafter(float(x.upper()), np.inf)
def lo_float(x):
    return np.nextafter(float(x.lower()), -np.inf)

def piece(lo, hi):
    """returns (upper, lower) Arb bounds for int_lo^hi osc(g_s) ds"""
    up = arb(0); low = arb(0)
    edges = [Fr(lo) + (Fr(hi) - Fr(lo)) * i / S for i in range(S + 1)]
    for i in range(S):
        s0 = A(edges[i]); s1 = A(edges[i + 1]); ds = s1 - s0
        coef = [A(r) * s0 ** (m - 1) * xp for r, m, xp in zip(re, ms, xpow)] + \
               [A(c) * s0 ** (m - 1) * xp for c, m, xp in zip(im, ms, xpow)]
        g = arb_mat(1, 2 * D, coef) * TR
        ups = np.array([up_float(g[0, j]) for j in range(T)])
        los = np.array([lo_float(g[0, j]) for j in range(T)])
        K2 = sum(m * m * a * s0 ** (m - 1) * xp for m, a, xp in zip(ms, absa, xpow))
        V = sum(a * (s1 ** (m - 1) - s0 ** (m - 1)) * xp for m, a, xp in zip(ms, absa, xpow))
        osc_up = arb(float(ups.max())) - arb(float(los.min())) + 2 * K2 * dt2_8
        osc_lo = arb(float(los.max())) - arb(float(ups.min()))
        up += ds * (osc_up + 2 * V)
        l = osc_lo - 2 * V
        if l > 0:
            low += ds * l
    return up, low

if __name__ == '__main__':
    p0 = piece(0, 1); print('piece [0,1]   M in [%s, %s]' % (p0[1].lower(), p0[0].upper()), flush=True)
    p1 = piece(1, H2); print('piece [1,h2]  M in [%s, %s]' % (p1[1].lower(), p1[0].upper()), flush=True)
    p2 = piece(H2, XC); print('piece [h2,xc] M in [%s, %s]' % (p2[1].lower(), p2[0].upper()), flush=True)
    M1u, M1l = p0
    M2u, M2l = p0[0] + p1[0], p0[1] + p1[1]
    Mxu, Mxl = M2u + p2[0], M2l + p2[1]
    k = A(KAPPA)
    C = k * (Mxu + M2u) + 2 * (1 - 2 * k) * M1u
    rhs = -2 * arb.pi() * ReG1
    slack = rhs - C
    print('C_up(kappa) <= %s ;  -2 pi Re G(1) >= %s' % (C.upper(), rhs.lower()))
    print('slack (rigorous ball): %s  ->  %s' % (slack, 'CERTIFIED (i)' if slack > 0 else 'NOT CERTIFIED'))
    coef = Mxl + M2l - 4 * M1u
    print('kappa-coefficient >= %s  ->  %s' % (coef.lower(), 'CERTIFIED (ii)' if coef > 0 else 'NOT CERTIFIED'))
