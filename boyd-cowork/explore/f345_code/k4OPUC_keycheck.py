# k4OPUC: Res(P, F) != 0 for the integer keys F (exact factorisation, python-flint).  If no irreducible factor of F has
# degree d, then P (irreducible of degree d) does not divide F, so Res(P, F) != 0.  Also reports factors of degree d.
import sys, json
from flint import fmpz_poly
keys = []
for f in sys.argv[2:]: keys += json.load(open(f))['keys']
ds = [int(v) for v in sys.argv[1].split(',')]
bad = 0
for i, co in enumerate(keys):
    F = fmpz_poly([int(v) for v in co]); c, fac = F.factor()
    degs = sorted(f.degree() for f, e in fac)
    for f, e in fac:
        if f.degree() not in ds: continue
        # certified count of roots in |z| < 1 (Arb balls from flint); P has exactly 4, so a factor with a different
        # certified count is not +-P.
        ins = outs = 0
        for r, mlt in f.complex_roots():
            a = abs(r)
            if a < 1: ins += mlt
            elif a > 1: outs += mlt
        decided = ins + outs == f.degree()
        if not decided or ins == 4:
            bad += 1; print('key', i, 'factor of degree', f.degree(), 'inside', ins, 'outside', outs, 'NOT EXCLUDED')
        else: print('key', i, 'factor of degree', f.degree(), 'has', ins, 'roots inside (certified) != 4: cannot be P')
print('keys', len(keys), 'with a factor of degree in', ds, ':', bad)
