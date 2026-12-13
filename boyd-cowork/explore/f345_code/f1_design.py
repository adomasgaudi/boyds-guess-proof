# fork 1 helper: per-degree design with custom design fractions x0/top (float LP of f_code/flp.py, unchanged).
# usage: python f1_design.py k D tag xf1 xf2 ...   -> certs/k{k}_d{D}_{D}_{tag}.json
import sys, os, json
sys.path.insert(0, os.path.join(os.path.dirname(os.path.abspath(__file__)), '..', 'f_code'))
from flp import design, finalize, tojson, keyset, LB
k, D, tag = int(sys.argv[1]), int(sys.argv[2]), sys.argv[3]; xfs = [float(v) for v in sys.argv[4:]]
out = []
for n in range(1, k + 1):
    for sig in (1, -1):
        for xf in xfs:
            c = design(n, sig, D, k, 1.0 / D, xf * LB * (1 - k / D), keyset(n), nt=max(2399, 601 * n))
            if c is not None: out.append(tojson(finalize(c)))
fn = 'certs/k%d_d%d_%d_%s.json' % (k, D, D, tag); json.dump(out, open(fn, 'w')); print(fn, len(out))
