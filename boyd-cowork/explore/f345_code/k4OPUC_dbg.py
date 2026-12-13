# k4OPUC debug: candidates for one (x-cell, g-box): Lemma A, threshold, inside sup bounds, float point value.
import sys, json; sys.path.insert(0, '.')
from fractions import Fraction as Fr
import numpy as np
from k4OPUC_reg import loadc, certfile, L0, contains, lemmaA, cert_line
from k4OPUC_rig import I_vals, A, Q, arb
from k4OPUC_lp import cin_data
d, sig, s = int(sys.argv[1]), int(sys.argv[2]), int(sys.argv[3]); x1, x2 = Fr(sys.argv[4]), Fr(sys.argv[5])
lo = [Fr(v) for v in sys.argv[6].split(',')]; hi = [Fr(v) for v in sys.argv[7].split(',')]
top = L0 * (1 - Fr(4, d)); certs = [dict(loadc(c), top=float(top)) for c in json.load(open(certfile(d, sig)))]
mid = [float((l + h) / 2) for l, h in zip(lo, hi)]
r, _ = cin_data(float(x2), mid, s, 4); print('float depths at mid, x2:', np.round(np.sort(-np.log(np.abs(r))), 4))
for i, c in enumerate(certs):
    if not (c.get('universal') or contains(c['box'][0], c['box'][1], mid, mid)): continue
    thr = 4 - cert_line(c, x1, x2); la = lemmaA(x1, x2, lo, hi, s, c['rho_out'], c['rho_in'])
    b = [float(v) for v in c['beta']]
    fv = max(s_ * 0 + sig * I[3] + np.dot(b, I[:3]) for s_ in (0,) for I in [cin_data(float(x), mid, s, 4)[1] for x in (x1, x2)])
    print(i, c['level'], 'box', c['box'], 'lp %.4f' % c['lp'], 'thr %.5f' % float(thr.mid()), 'lemmaA', la,
          'rho [%.5f, %.5f] -> u [%.4f, %.4f]' % (float(c['rho_in']), float(c['rho_out']), -np.log(float(c['rho_out'])), -np.log(float(c['rho_in']))),
          'float inside at mid %.5f' % fv)
