# K4R (FABLE-B 6.1(a)): float design of Lemma 5 certificates (flp.design, untilted, unconfined) at design degree d0,
# with fork 1's finalize (400000-point grid, small margin).  Float only; k4R_verify.py proves them or not.
# usage: python k4R_design.py d0 out.json margin n:sig:D:x0 ...     (D = sstar denominator, x0 absolute design point)
import os; os.environ['OMP_NUM_THREADS'] = '1'
import sys, json, time
sys.path.insert(0, os.path.join(os.path.dirname(os.path.abspath(__file__)), '..', 'f_code'))
from flp import design, tojson, keyset, sups, radii, up
d0, out, margin = int(sys.argv[1]), sys.argv[2], float(sys.argv[3])
have = json.load(open(out)) if os.path.exists(out) else []
done = {(c['n'], c['sig'], round(1 / c['sstar']), round(c['x0'], 6)) for c in have}
for spec in sys.argv[4:]:
    n, sig, D, x0 = spec.split(':'); n, sig, D, x0 = int(n), int(sig), int(D), float(x0)
    if (n, sig, D, round(x0, 6)) in done: continue
    t = time.time()
    c = design(n, sig, d0, 4, 1.0 / D, x0, keyset(n, mult=60 if n <= 4 else 40), nt=max(2399, 601 * n))
    if c is None: print('LP failed', spec, flush=True); continue
    v0, v1, v2 = sups(c, ngrid=400000); R1, r2, Lam = radii(d0)
    a = max(v0, v1 - float(c['lam'])) + margin; w0 = max(v0, v2 - float(c['w1']) * float(Lam)) + margin
    c = dict(c); c['a'] = up(a, 10**6); c['w0'] = up(w0, 10**6)
    have.append(tojson(c)); json.dump(have, open(out + '.tmp', 'w')); os.replace(out + '.tmp', out)
    print(spec, 'LP %.5f (per n %.4f)' % (c['val'], c['val'] / n), 'keys', len(c['c']), '%.0fs' % (time.time() - t), flush=True)
