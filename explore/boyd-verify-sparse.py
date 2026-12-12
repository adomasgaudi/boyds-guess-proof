"""boyd-verify-sparse.py — Boyd's bound on a subclass: every algebraic integer α whose minimal polynomial
divides a height-1 polynomial with at most K monomials (x^D + e1 x^i + e2 x^j + e3, e = +-1, here K = 3
or 4: trinomials and quadrinomials, constant term +-1) of degree D <= Dmax.

For each such polynomial: exact factorisation (FLINT), cyclotomic factors dropped (exact test), and for
every other irreducible factor f of degree d a certified enclosure of house(f)^d (Arb balls).  Records,
per degree d, the smallest house^d found (an upper bound for m(d), and a candidate for the minimum),
and flags any factor whose house^d is not certified >= theta0^{3/2} unless it is in Boyd's family
+-Q(+-x^k), Q = x^3 + x^2 - 1.
x -> -x and x -> 1/x (reversal, up to sign) preserve the class of polynomials; we use only x -> -x
symmetry implicitly by de-duplicating factors.  Resumable: per-D results are appended to a JSONL file.

Usage: <math-venv python> -I explore/boyd-verify-sparse.py <K: 3|4> <Dfrom> <Dto> <out.jsonl> [maxSeconds]
"""
import sys, json, time, itertools, os
import flint

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
from importlib import import_module
cert = import_module('boyd-verify-certify')   # reuse canon / is_boyd_family / house_ball / boyd_value


def polys(K, D):
    """all monic height-1 polys with exactly K monomials, degree D, constant term +-1 (low->high)."""
    for mids in itertools.combinations(range(1, D), K - 2):
        for signs in itertools.product((1, -1), repeat=K - 1):
            c = [0] * (D + 1)
            c[D] = 1
            c[0] = signs[0]
            for m, sg in zip(mids, signs[1:]):
                c[m] = sg
            yield c


def main():
    K = int(sys.argv[1]); D0 = int(sys.argv[2]); D1 = int(sys.argv[3]); outp = sys.argv[4]
    maxsec = float(sys.argv[5]) if len(sys.argv) > 5 else 560
    t0 = time.time()
    B = cert.boyd_value()
    done = set()
    if os.path.exists(outp):
        for line in open(outp):
            if line.strip():
                done.add(json.loads(line)['D'])
    for D in range(D0, D1 + 1):
        if D in done:
            continue
        if time.time() - t0 > maxsec:
            print('time budget used; next D =', D); return
        tD = time.time()
        seen = {}
        npoly = 0
        for c in polys(K, D):
            npoly += 1
            P = flint.fmpz_poly(c)
            _, facs = P.factor()
            for f, e in facs:
                if f.degree() < 1 or f.is_cyclotomic():
                    continue
                if f.leading_coefficient() < 0:
                    f = -f
                key = cert.canon(f)
                if key in seen:
                    continue
                lo, hi, plo, phi = cert.house_ball(f)
                seen[key] = dict(d=f.degree(), pow=[float(plo.lower()), float(phi.upper())],
                                 fam=cert.is_boyd_family(list(key)),
                                 above=bool(plo.lower() > B.upper()), below=bool(phi.upper() < B.lower()),
                                 src=c)
        bad = [dict(k=list(k), **v) for k, v in seen.items() if v['below'] or (not v['fam'] and not v['above'])]
        bestByDeg = {}
        for k, v in seen.items():
            d = v['d']
            if d not in bestByDeg or v['pow'][0] < bestByDeg[d]['pow'][0]:
                bestByDeg[d] = dict(pow=v['pow'], f=list(k), fam=v['fam'])
        rec = dict(D=D, K=K, polys=npoly, noncyc_factors=len(seen), bad=bad,
                   min_pow=min((v['pow'][0] for v in seen.values()), default=None),
                   min_pow_nonfam=min((v['pow'][0] for v in seen.values() if not v['fam']), default=None),
                   best_by_degree={str(d): bestByDeg[d] for d in sorted(bestByDeg)},
                   sec=round(time.time() - tD, 2))
        with open(outp, 'a') as fh:
            fh.write(json.dumps(rec) + '\n')
        print(D, npoly, len(seen), 'bad', len(bad), 'min', rec['min_pow'], 'min_nonfam', rec['min_pow_nonfam'], rec['sec'], flush=True)
    print('done')


if __name__ == '__main__':
    main()
