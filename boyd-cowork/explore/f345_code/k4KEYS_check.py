# K4 KEYS (float, NOT rigorous): re-solve the LP with the saved keys on a finer grid, then evaluate the honest value of the
# resulting certificate on a much finer grid and more radii (a, w0 raised by the measured violation, as in flp.finalize).
# usage: python k4KEYS_check.py keys.json [nt_lp] [nt_check] [nrad_check]
import sys, json, numpy as np
from k4KEYS_lp import LP
from flp import logPhi

def W_on(lp, w, r, th):
    out = np.zeros(th.shape); nc = len(lp.cyc)
    for i, q in enumerate(lp.cyc):
        if w[i] > 1e-12: out += w[i] * logPhi(q, r, th)
    for i, key in enumerate(lp.keys):
        if w[nc + i] > 1e-12:
            out += w[nc + i] * np.log(np.maximum(np.abs(np.polynomial.polynomial.polyval(r * np.exp(1j * th), np.array(key, float))), 1e-300))
    return out

def honest(lp, ntc=200000, nradc=12):
    th = np.linspace(0, np.pi, ntc + 1); n, k, d = lp.n, lp.k, lp.d
    c = lp.sig * np.cos(n * th); t1 = 2 * n * (lp.kap * np.maximum(c, 0) + np.minimum(c, 0))
    v0 = np.max(W_on(lp, lp.w, 1.0, th))
    v1 = max(np.max(W_on(lp, lp.w, r, th) + t1) for r in np.linspace(1.0, lp.R1, nradc + 1)[1:])
    v2 = np.max(W_on(lp, lp.w, lp.r2, th))
    a, lam, w0, w1 = lp.aux
    a2 = max(v0, v1 - lam); w02 = max(v0, v2 - w1 * lp.Lam)
    L, s, x0 = lp.L, lp.s, lp.x0
    return L * (1 - k * s) * a2 + lam * x0 + L * s * (k * w02 + w1 * x0), (a, a2, w0, w02)

if __name__ == "__main__":
    D = json.load(open(sys.argv[1])); ntl = int(sys.argv[2]) if len(sys.argv) > 2 else 3001
    ntc = int(sys.argv[3]) if len(sys.argv) > 3 else 200000; nradc = int(sys.argv[4]) if len(sys.argv) > 4 else 12
    which = sys.argv[5] if len(sys.argv) > 5 else 'active'
    xf = float(sys.argv[6]) if len(sys.argv) > 6 else 1.0
    lp = LP(4, 4, D['d'], D['sig'], nt=ntl, nrad=4, xf=xf)
    lp.keys = [tuple(k) for k in D[which]]
    for key in lp.keys: lp.addc('Q', key)
    v = lp.solve()
    # aux from the solve
    print('d %d sig %+d keys %d  LP(nt=%d) %.5f' % (D['d'], D['sig'], len(lp.keys), ntl, v), flush=True)
    hv, aux = honest(lp, ntc, nradc)
    x = lp.x0
    print('honest value (nt=%d, %d radii) %.5f   g_4(rem=0) %.5f   a %.4f->%.4f  w0 %.4f->%.4f' % (ntc, nradc, hv, 2 * np.sinh(x) + hv / 4, *aux), flush=True)
