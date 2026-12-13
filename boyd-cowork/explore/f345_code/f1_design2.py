# fork 1 helper: per-degree design (float LP of f_code/flp.py) with a SMALLER safety margin in finalize
# (flp.finalize adds 3e-4 to a and w0 after a 40000-point grid; here: 2e-5 after a 400000-point grid).
# The margin only has to cover the gap between the grid maximum and the true supremum; fverify proves the result or not.
# usage: python f1_design2.py k D tag margin xf1 xf2 ...   -> certs/k{k}_d{D}_{D}_{tag}.json
import sys, os, json
sys.path.insert(0, os.path.join(os.path.dirname(os.path.abspath(__file__)), '..', 'f_code'))
from flp import design, tojson, keyset, LB, sups, radii, up
NT = int(os.environ.get("F1NT", "2399"))
k, D, tag, margin = int(sys.argv[1]), int(sys.argv[2]), sys.argv[3], float(sys.argv[4]); xfs = [float(v) for v in sys.argv[5:]]
out = []
for n in range(1, k + 1):
    for sig in (1, -1):
        for xf in xfs:
            c = design(n, sig, D, k, 1.0 / D, xf * LB * (1 - k / D), keyset(n), nt=NT)
            if c is None: continue
            v0, v1, v2 = sups(c, ngrid=400000); R1, r2, Lam = radii(D)
            a = max(v0, v1 - float(c['lam'])) + margin; w0 = max(v0, v2 - float(c['w1']) * float(Lam)) + margin
            c = dict(c); c['a'] = up(a, 10**6); c['w0'] = up(w0, 10**6); out.append(tojson(c))
fn = 'certs/k%d_d%d_%d_%s.json' % (k, D, D, tag); json.dump(out, open(fn, 'w')); print(fn, len(out))
