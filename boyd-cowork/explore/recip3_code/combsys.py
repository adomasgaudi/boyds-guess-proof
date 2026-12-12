"""Both cut systems through Cowork's comb solver (recip2_code/comb.py, read-only). AI-only, numerical.
gam(psis, phis, n, c) -> dict with gamma_short, gamma_long (gamma = log(2 cap J(E)) = (2/n) * n log t_w),
gamma_D, needle harmonic measure, gap measures.  psis: upper-half angles of off-circle pairs; phis: upper-half circle roots."""
import sys, os, numpy as np
sys.path.insert(0, os.path.join(os.path.dirname(__file__), '..', 'recip2_code'))
from comb import Comb, gamma_mixed
TP = 2*np.pi
def systems(phis):
    pts = sorted(float(np.mod(m*f, TP)) for f in list(phis) + [-x for x in phis] for m in (2, 4))
    m = len(pts); gaps = [(pts[(i+1) % m] - pts[i]) % TP for i in range(m)]
    sysA = [(pts[i], pts[i] + gaps[i]) for i in range(0, m, 2)]; sysB = [(pts[i], pts[i] + gaps[i]) for i in range(1, m, 2)]
    tA = sum(gaps[0::2])
    return (sysA, sysB) if tA <= TP - tA else (sysB, sysA)
def gam(psis, phis, n, c, m=16):
    ps = list(psis) + [-x for x in psis]
    xs = [np.mod(2*p, TP) for p in ps] + [np.mod(4*p, TP) for p in ps]
    Ls = [2*c/n]*len(ps) + [4*c/n]*len(ps)
    C = Comb(xs, Ls, m=m)
    short, long_ = systems(phis)
    g1, gD, gp1 = gamma_mixed(C, short); g2, _, gp2 = gamma_mixed(C, long_)
    return dict(short=g1, long=g2, gD=gD, omN=float(C.om.sum()), gaps_short=gp1, gaps_long=gp2)
