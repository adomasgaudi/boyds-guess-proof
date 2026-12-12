# W9: from a reciprocal integer polynomial to the comb of R4 and the two complementary cut systems.
import numpy as np
from comb import Comb, gamma_mixed
gd = lambda x: 2*np.arctan(np.tanh(x/2))
def config(coeffs, tol=1e-7):
    """coeffs high->low. returns needles (angles, heights), switch points (sorted angles in [0,2pi)), d, s, house."""
    r = np.roots(coeffs); d = len(r)
    out = r[np.abs(r) > 1 + tol]; on = r[np.abs(np.abs(r) - 1) <= tol]
    assert 2*len(out) + len(on) == d, "root classification failed"
    nd = {}
    for a in out:
        for p in (2, 4):
            ang = round(float(np.mod(p*np.angle(a), 2*np.pi)), 9) % round(2*np.pi, 9)
            nd[ang] = max(nd.get(ang, 0), p*np.log(abs(a)))
    sw = sorted(float(np.mod(p*np.angle(a), 2*np.pi)) for a in on for p in (2, 4))
    # remove coincident pairs (double roots of P_2 P_4: no branching)
    keep = []; i = 0
    while i < len(sw):
        if i+1 < len(sw) and sw[i+1] - sw[i] < 1e-7: i += 2
        else: keep.append(sw[i]); i += 1
    if len(keep) >= 2 and keep[0] + 2*np.pi - keep[-1] < 1e-7: keep = keep[1:-1]
    xs = np.array(sorted(nd)); Ls = np.array([nd[k] for k in sorted(nd)])
    return xs, Ls, keep, d, 2*len(out)/d, float(np.max(np.abs(r)))
def analyse(coeffs, m=20):
    xs, Ls, sw, d, s, H = config(coeffs)
    C = Comb(xs, Ls, m=m)
    n = len(sw); assert n % 2 == 0
    res = dict(d=d, s=s, c=d*np.log(H), gammaD=C.gammaD, omN=float(C.om.sum()), nneedles=len(xs), nswitch=n)
    if n == 0:
        g, gD, gaps = gamma_mixed(C, []); res.update(g1=g, g2=g, gaps1=gaps, gaps2=gaps); return res
    s1 = [(sw[i], sw[i+1]) for i in range(0, n, 2)]
    s2 = [(sw[i], sw[i+1]) for i in range(1, n-1, 2)] + [(sw[-1], sw[0] + 2*np.pi)]
    g1, gD, gaps1 = gamma_mixed(C, s1); g2, gD, gaps2 = gamma_mixed(C, s2)
    res.update(g1=g1, g2=g2, gaps1=gaps1, gaps2=gaps2)
    return res
def bounds(res, Ls=None):
    """the chain of upper bounds of BOYD-RECIP2 for one polynomial."""
    X = lambda om: -2*np.log(np.cos(np.pi*om/2))
    b1 = res['gammaD'] - sum(X(o) for o in res['gaps1']); b2 = res['gammaD'] - sum(X(o) for o in res['gaps2'])
    return b1, b2
if __name__ == "__main__":
    for name, co in {"Lehmer": [1,1,0,-1,-1,-1,-1,-1,0,1,1], "Salem d4": [1,-1,-1,-1,1], "Salem d6": [1,0,-1,-1,-1,0,1],
                     "Salem d8": [1,0,0,-1,-1,-1,0,0,1], "min-G d10": [1,0,1,-1,0,-1,0,-1,1,0,1]}.items():
        r = analyse(co); b1, b2 = bounds(r)
        print("%-10s d=%d s=%.2f c=%.4f  2capJ: %.6f %.6f  gamma1=%.6f<=%.6f gamma2=%.6f<=%.6f  gammaD=%.6f omN=%.4f needles=%d switch=%d" % (
            name, r['d'], r['s'], r['c'], np.exp(r['g1']), np.exp(r['g2']), r['g1'], b1, r['g2'], b2, r['gammaD'], r['omN'], r['nneedles'], r['nswitch']))
