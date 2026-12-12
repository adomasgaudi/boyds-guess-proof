"""boyd-verify-certify.py — exact classification of the survivors written by boyd-verify-search.js.

For every surviving polynomial P (all roots in |z| <= R, by the search):
  * factor P over Z exactly (FLINT);
  * drop factors that are cyclotomic (fmpz_poly.is_cyclotomic, exact);
  * for each remaining irreducible factor f of degree d, isolate its roots with certified
    ball arithmetic (Arb via python-flint complex_roots) and enclose house(f) and house(f)^d.
Non-cyclotomic factors are de-duplicated up to x -> -x.  Prints a JSON summary.

Usage:  <math-venv python> -I explore/boyd-verify-certify.py <n> <leaves.jsonl> [summary.json]
(math-venv = %USERPROFILE%\\.claude\\math-venv, see tooling/INSTALLS.md)
"""
import sys, json, time
import flint

THETA0_POLY = flint.fmpz_poly([-1, -1, 0, 1])  # x^3 - x - 1


def boyd_value(prec=200):
    old = flint.ctx.prec
    flint.ctx.prec = prec
    th = max((r for r, _ in THETA0_POLY.complex_roots()), key=lambda z: z.real.mid()).real
    v = th ** flint.arb(1.5)
    flint.ctx.prec = old
    return v


def canon(f):
    """canonical representative of {f(x), (-1)^d f(-x)} as a tuple of coefficients (low->high)."""
    c = [int(x) for x in f.coeffs()]
    d = len(c) - 1
    g = [(-1) ** (d - i) * c[i] for i in range(d + 1)]  # (-1)^d f(-x), monic
    return min(tuple(c), tuple(g))


def is_boyd_family(c):
    """f = +-Q(eps*x^k), Q = x^3 + x^2 - 1, eps = +-1 (Boyd's conjectured extremals for 3 | d)."""
    d = len(c) - 1
    if d % 3:
        return False
    k = d // 3
    Q = flint.fmpz_poly([-1, 0, 1, 1])
    for eps in (1, -1):
        y = flint.fmpz_poly([0] * k + [eps])
        g = Q(y)
        if g.leading_coefficient() < 0:
            g = -g
        if canon(g) == tuple(c):
            return True
    return False


def house_ball(f, prec=120):
    old = flint.ctx.prec
    flint.ctx.prec = prec
    rts = f.complex_roots()
    hb = max((abs(z) for z, _ in rts), key=lambda a: a.mid())
    # the max of balls: every |root| ball; house lies in [max lower, max upper]
    lo = max(abs(z).lower() for z, _ in rts)
    hi = max(abs(z).upper() for z, _ in rts)
    d = f.degree()
    plo, phi = lo ** d, hi ** d          # arb arithmetic, rigorous enclosures
    flint.ctx.prec = old
    return lo, hi, plo, phi


def main():
    n = int(sys.argv[1]); path = sys.argv[2]
    outp = sys.argv[3] if len(sys.argv) > 3 else None
    t0 = time.time()
    B = boyd_value()
    Blo, Bhi = float(B.lower()), float(B.upper())
    seen = {}
    total = 0; cyclo_only = 0
    with open(path) as fh:
        for line in fh:
            line = line.strip()
            if not line:
                continue
            hi_first = json.loads(line)
            P = flint.fmpz_poly(list(reversed(hi_first)))
            total += 1
            _, facs = P.factor()
            nc = [f for f, e in facs if not f.is_cyclotomic()]
            if not nc:
                cyclo_only += 1
                continue
            for f in nc:
                if f.leading_coefficient() < 0:
                    f = -f
                key = canon(f)
                if key in seen:
                    continue
                d = f.degree()
                lo, hi, plo, phi = house_ball(f)
                seen[key] = dict(deg=d, coeffs_low_to_high=list(key), house=[float(lo.lower()), float(hi.upper())],
                                 house_pow_deg=[float(plo.lower()), float(phi.upper())],
                                 boyd_family=is_boyd_family(list(key)),
                                 below_boyd=bool(phi.upper() < B.lower()),
                                 certified_above_boyd=bool(plo.lower() > B.upper()),
                                 from_leaf=hi_first)
    facs = sorted(seen.values(), key=lambda r: (r['house_pow_deg'][0]))
    degn = [r for r in facs if r['deg'] == n]
    summary = dict(n=n, leaves=total, cyclotomic_only=cyclo_only, noncyclotomic_factors=len(facs),
                   boyd_value=[Blo, Bhi],
                   min_house_pow_deg_n=(degn[0]['house_pow_deg'] if degn else None),
                   min_house_deg_n=(degn[0]['house'] if degn else None),
                   argmin_deg_n=(degn[0]['coeffs_low_to_high'] if degn else None),
                   any_below_boyd=[r for r in facs if r['below_boyd']],
                   undecided=[r for r in facs if not r['boyd_family'] and not r['certified_above_boyd']
                              and not r['below_boyd']],
                   boyd_family_found=[r['coeffs_low_to_high'] for r in facs if r['boyd_family']],
                   factors=facs[:40], degn_factors=degn[:300], seconds=round(time.time() - t0, 2))
    s = json.dumps(summary, indent=1)
    if outp:
        open(outp, 'w').write(s)
    print(json.dumps({k: summary[k] for k in ('n', 'leaves', 'cyclotomic_only', 'noncyclotomic_factors',
                                               'min_house_pow_deg_n', 'min_house_deg_n', 'argmin_deg_n',
                                               'boyd_family_found', 'seconds')}))
    print('below_boyd:', len(summary['any_below_boyd']), ' undecided:', len(summary['undecided']))


if __name__ == '__main__':
    main()
