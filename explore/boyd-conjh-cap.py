"""
boyd-conjh-cap.py -- computer-assisted check of the certificate in BOYD-CONJ-H.md section 3.
G(zeta) = sum_{m=1}^{24} a_m (zeta/x)^m with the coefficients saved by boyd-conjh-lp.py (kappa = 0.37),
rounded to exact dyadic rationals (multiples of 2^-40). With x_c = 5.40432 > theta0^6:
  upper and lower bounds for M_G(h) = int_0^h osc_t g_s dt ds,  g_s(t) = Im G(s e^{it}) / s
                                   = sum_m Im(a_m e^{imt}) s^{m-1} x^{-m},
at h = 1, h2 = 2.3248 (>= sqrt x_c), x_c. Rigour (floating point with explicit margins, not interval
arithmetic):
  * t-grid of T points: true max <= grid max + (dt/2) sup|d/dt g_s|, true min >= grid min - same;
    sup|d/dt g_s| <= sum m |a_m| s^{m-1} x^{-m}.
  * s in [s_i, s_{i+1}]: |g_s(t) - g_{s_i}(t)| <= sum |a_m| (s_{i+1}^{m-1} - s_i^{m-1}) x^{-m}  for all t.
  * every float evaluation gets an extra absolute margin 1e-11 (true rounding error is ~1e-13).
Then checks C_up(0.37) = 0.37 [M(x)+M(h2)] + 2(1 - 0.74) M(1) < -2 pi Re G(1), and that the
kappa-coefficient M(x) + M(h2) - 4 M(1) is >= 0 (so the certificate covers every kappa <= 0.37).
"""
import os; os.environ.setdefault("OPENBLAS_NUM_THREADS", "1")
import numpy as np, sys
from fractions import Fraction as Fr

D = os.path.dirname(os.path.abspath(__file__))
KAPPA = float(os.environ.get('KAPPA', '0.37'))
XC = Fr(os.environ.get('XC', '5.40432'))
H2 = Fr(os.environ.get('H2', '2.3248'))
GFILE = os.environ.get('GFILE', 'G-k037.npy')

# --- exact facts about theta0 and the constants
th_up = Fr(13247179573, 10**10)
assert th_up ** 3 - th_up - 1 > 0                      # theta0 < th_up (f increasing for x > 0.58)
BOYD = th_up ** 6 < XC                                 # x_c > theta0^6 (Boyd) or not
print('x_c > theta0^6 (so the certificate gives Boyd):', BOYD)
assert H2 * H2 >= XC                                   # h2 >= sqrt(x_c)
print('exact: theta0 < %s, x_c = %s, (1/4) log x_c = %.6f, h2^2 = %s >= x_c' % (float(th_up), float(XC), np.log(float(XC)) / 4, float(H2 * H2)))

arr = np.load(os.path.join(D, 'boyd-recip-out', GFILE))
basis = eval(open(os.path.join(D, 'boyd-recip-out', GFILE + '.basis.txt')).read())
assert all(b[0] == 'mono' for b in basis)
xb = basis[0][2]                                       # the scale x used in the basis (zeta/xb)^m
m = np.array([b[1] for b in basis], dtype=float)
a = np.round((arr[0] + 1j * arr[1]) * 2.0 ** 40) / 2.0 ** 40   # dyadic rationals, exact in float
absa = np.abs(a)
EPS = 1e-11

ReG1 = float(np.sum((a * xb ** (-m)).real))
print('basis scale xb = %.6f; Re G(1) = %.12f (margin 1e-11)' % (xb, ReG1))

def M_bounds(h, S, T):
    s = np.linspace(0.0, h, S + 1)
    t = np.linspace(0.0, 2 * np.pi, T, endpoint=False)
    dt = 2 * np.pi / T
    E = np.exp(1j * np.outer(m, t))                     # (D, T)
    up = lo = 0.0
    for i in range(S):
        s0, s1 = s[i], s[i + 1]
        b = a * s0 ** (m - 1) * xb ** (-m)
        g = (b @ E).imag
        osc = g.max() - g.min()
        lip = np.sum(m * absa * s0 ** (m - 1) * xb ** (-m))
        es = np.sum(absa * (s1 ** (m - 1) - s0 ** (m - 1)) * xb ** (-m))
        up += (s1 - s0) * (osc + dt * lip + 2 * es + 2 * EPS)
        lo += (s1 - s0) * max(0.0, osc - 2 * es - 2 * EPS)
    return up, lo

if __name__ == '__main__':
    S = int(sys.argv[1]) if len(sys.argv) > 1 else 4000
    T = int(sys.argv[2]) if len(sys.argv) > 2 else 16384
    res = {}
    # M(h) is additive over [0,1], [1,h2], [h2,xc]: compute pieces
    for name, (lo_h, hi_h) in (('0-1', (0.0, 1.0)), ('1-h2', (1.0, float(H2))), ('h2-xc', (float(H2), float(XC)))):
        # piecewise: shift grid start
        s = None
        sgrid = np.linspace(lo_h, hi_h, S + 1)
        t = np.linspace(0.0, 2 * np.pi, T, endpoint=False); dt = 2 * np.pi / T
        Em = np.exp(1j * np.outer(m, t))
        up = lo = 0.0
        for i in range(S):
            s0, s1 = sgrid[i], sgrid[i + 1]
            b = a * s0 ** (m - 1) * xb ** (-m)
            g = (b @ Em).imag
            osc = g.max() - g.min()
            lip = np.sum(m * absa * s0 ** (m - 1) * xb ** (-m))
            es = np.sum(absa * (s1 ** (m - 1) - s0 ** (m - 1)) * xb ** (-m))
            up += (s1 - s0) * (osc + dt * lip + 2 * es + 2 * EPS)
            lo += (s1 - s0) * max(0.0, osc - 2 * es - 2 * EPS)
        res[name] = (up * (1 + 1e-12), lo * (1 - 1e-12))
        print('piece %-6s  M in [%.6f, %.6f]' % (name, lo, up), flush=True)
    M1u, M1l = res['0-1']
    M2u = M1u + res['1-h2'][0]; M2l = M1l + res['1-h2'][1]
    Mxu = M2u + res['h2-xc'][0]; Mxl = M2l + res['h2-xc'][1]
    C_up = KAPPA * (Mxu + M2u) + 2 * (1 - 2 * KAPPA) * M1u
    rhs = -2 * np.pi * (ReG1 + EPS)
    print('M(1) <= %.6f, M(h2) <= %.6f, M(x_c) <= %.6f' % (M1u, M2u, Mxu))
    print('C_up = %.6f   vs  -2 pi Re G(1) >= %.6f   ->  %s (slack %.6f)' % (C_up, rhs, 'CERTIFIED' if C_up < rhs else 'FAILS', rhs - C_up))
    coef_lo = Mxl + M2l - 4 * M1u
    print('kappa-coefficient M(x)+M(h2)-4M(1) >= %.6f  -> %s' % (coef_lo, 'monotone OK' if coef_lo >= 0 else 'NOT shown'))
