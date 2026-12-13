# Fork 3: resumable per-degree precision design (as f1_design2.py: float LP of f_code/flp.py, margin added after a
# 400000-point grid; fverify proves the result or not).  Appends one certificate at a time.
# usage: python f3_design.py k D tag margin tmax xf1 xf2 ...   -> certs/k{k}_d{D}_{D}_{tag}.json
import sys, os, json, time
sys.path.insert(0, os.path.join(os.path.dirname(os.path.abspath(__file__)), '..', 'f_code'))
from flp import design, tojson, keyset, LB, sups, radii, up
NT = int(os.environ.get("F1NT", "2399"))
k, D, tag, margin, tmax = int(sys.argv[1]), int(sys.argv[2]), sys.argv[3], float(sys.argv[4]), float(sys.argv[5]); xfs = [float(v) for v in sys.argv[6:]]
fn = 'certs/k%d_d%d_%d_%s.json' % (k, D, D, tag)
out = json.load(open(fn)) if os.path.exists(fn) else []
have = {(c['n'], c['sig'], round(c['x0'], 9)) for c in out}; t0 = time.time()
for n in range(k, 0, -1):
    for sig in (1, -1):
        for xf in xfs:
            x0 = xf * LB * (1 - k / D)
            if (n, sig, round(x0, 9)) in have: continue
            if time.time() - t0 > tmax: print('time limit; rerun to resume', len(out)); sys.exit()
            c = design(n, sig, D, k, 1.0 / D, x0, keyset(n), nt=NT)
            if c is None: continue
            v0, v1, v2 = sups(c, ngrid=400000); R1, r2, Lam = radii(D)
            a = max(v0, v1 - float(c['lam'])) + margin; w0 = max(v0, v2 - float(c['w1']) * float(Lam)) + margin
            c = dict(c); c['a'] = up(a, 10**6); c['w0'] = up(w0, 10**6); out.append(tojson(c))
            json.dump(out, open(fn + '.tmp', 'w')); os.replace(fn + '.tmp', fn)
print(fn, len(out), 'DONE')
