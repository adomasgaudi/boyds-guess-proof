# Confinement fork: precision per-degree design of the ANNULUS certificates (Lemma B), following fork 1's trick:
# LP on more angles, finalize margin after a 400000-point grid (default 5e-6 instead of 3e-4), design points near the top.
# Float only; fc_core.verify_conf proves the result or not.
# usage: python fc_design2.py k D tag margin nt xf1 xf2 ...   -> certs/fc_k{k}_d{D}_{tag}.json
import sys, os, json
import numpy as np
from fractions import Fraction as Fr
import fc_core
from fc_core import design_conf, tojson_c, keyset, LB, radii, kappa, logPhi, up
from fc_region import ANN
k, D, tag, margin, nt = int(sys.argv[1]), int(sys.argv[2]), sys.argv[3], float(sys.argv[4]), int(sys.argv[5]); xfs = [float(v) for v in sys.argv[6:]]
fn = os.path.join(fc_core.HERE, 'certs', 'fc_k%d_d%d_%s.json' % (k, D, tag))
out = json.load(open(fn)) if os.path.exists(fn) else []
have = {(c['sig'], c['ann'][0], round(c['x0'], 6)) for c in out}
s = 1.0 / D; top = LB * (1 - k * s); R1, r2, Lam = radii(D); kap = float(kappa(k, D))
TH = np.linspace(0, np.pi, 400001)
for u1, u2 in ANN:
    ro = Fr(1) if u1 == 0 else Fr(float(np.exp(-u1))).limit_denominator(10**6); ri = Fr(float(np.exp(-u2))).limit_denominator(10**6)
    for xf in xfs:
        for sig in (1, -1):
            if (sig, str(ro), round(xf * top, 6)) in have: continue
            c = design_conf(k, sig, D, k, s, xf * top, ro, ri, keyset(k), nt=nt)
            if c is None: continue
            def W(r):
                o = np.zeros(TH.shape)
                for q, v in c['c'].items(): o += float(v) * np.maximum(logPhi(q, r, TH), -60.0)
                return o
            cc = sig * np.cos(k * TH); t2 = 2 * k * (kap * np.maximum(cc, 0) + np.minimum(cc, 0))
            lo_, li_ = -np.log(float(ro)), -np.log(float(ri)); w1 = float(c['w1'])
            c['a'] = up(max(np.max(W(1.0)), np.max(W(float(R1)) + t2) - float(c['lam'])) + margin, 10**6)
            c['w0'] = up(max(np.max(W(float(ro))) - w1 * lo_, np.max(W(float(ri))) - w1 * li_) + margin, 10**6)
            out.append(tojson_c(c)); json.dump(out, open(fn, 'w'))
            print('ann [%.3f,%.3f] xf %.3f sig %+d LP %.5f' % (u1, u2, xf, sig, c['val']), flush=True)
print(fn, len(out))
