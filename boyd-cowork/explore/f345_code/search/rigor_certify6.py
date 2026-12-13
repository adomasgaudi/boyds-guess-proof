"""rigor_certify.py -- AI-only work (one AI session, 12 Dec 2026; not checked by a human).
Exact classification of the survivors of rigor_search.js.

  python rigor_certify.py boyd <n>           (survivor file runs/boyd-<n>.jsonl, disc radius R_n = theta^(3/(2n)))
  python rigor_certify.py min  <n> <num/den> (survivor file runs/min-<n>.jsonl,  disc radius G^(1/n), G = num/den;
                                              lists the irreducible non-cyclotomic survivors with house^n enclosures)

boyd mode: every survivor P is factored over Z (FLINT, exact).  Each irreducible factor f is
  * cyclotomic (fmpz_poly.is_cyclotomic, exact), or
  * a member of Boyd's family of degree exactly n = 3k: f = x^(3k) + x^(2k) - 1 = Q(x^k) or
    x^(3k) - x^(2k) + 1 = -Q(-x^k), Q = x^3 + x^2 - 1 (exact comparison of coefficients; boyd mode only).
    Its roots have modulus theta^(-1/k) or theta^(1/(2k)) = R_n exactly, so it is in the closed disc, on its edge.
    (A family member of degree 3k < n has house theta^(1/(2k)) > R_n and is treated as "other".)  Or
  * "other": then its roots are isolated by Arb balls (fmpz_poly.complex_roots, certified), and the script
    demands a root ball with |z|^(2n) > theta + 1 = theta^3,
    certified by ball arithmetic.  Such an f, and every P it divides, is NOT in the disc.
boyd mode also checks, with no reference to the search, that the in-disc survivors are EXACTLY the products of
cyclotomic polynomials and family members of total degree n with a_1 >= 0 (generated independently here).
"""
import sys, json, gzip, os, itertools
import flint
from flint import fmpz_poly, arb, acb

flint.ctx.prec = 200
HERE = os.path.dirname(os.path.abspath(__file__))
THETA = max((r for r, _ in fmpz_poly([-1, -1, 0, 1]).complex_roots()), key=lambda z: z.real.mid()).real  # ball
assert THETA.rad() < 1e-40
THETA3 = THETA + 1            # theta^3 = theta + 1
BOYD = THETA3.sqrt()          # theta^(3/2)

def family(d):
    """monic members of Boyd's family of degree d (as coefficient tuples low->high)."""
    if d % 3: return []
    k = d // 3
    return [tuple([-1] + [0] * (2 * k - 1) + [1] + [0] * (k - 1) + [1]),
            tuple([1] + [0] * (2 * k - 1) + [-1] + [0] * (k - 1) + [1])]

def classify(f, n, G):
    """returns ('cyc'|'fam'|'out', info) ; raises if undecided"""
    if f.is_cyclotomic(): return 'cyc', None
    c = tuple(int(x) for x in f.coeffs()); d = f.degree()
    if G is None and d == n and c in family(d): return 'fam', None
    rts = [z for z, _ in f.complex_roots()]
    mods = [abs(z) for z in rts]
    lo = max(m.lower() for m in mods); hi = max(m.upper() for m in mods)
    lo, hi = arb(lo), arb(hi)
    if G is None: ok = bool(lo ** (2 * n) > THETA3)
    else: ok = bool(lo ** n > G)
    if not ok: raise RuntimeError('UNDECIDED factor %r' % (c,))
    nout = sum(1 for m in mods if (bool(m ** (2 * n) > THETA3) if G is None else bool(m ** n > G)))
    return 'out', dict(coeffs=list(c), deg=d, house_pow_deg=[float((lo ** d).lower()), float((hi ** d).upper())],
                       roots_certified_outside_disc=nout,
                       above_boyd_own_degree=bool(lo ** d > BOYD))

def cyclo_products(n):
    """all monic products of cyclotomic polynomials of degree n, and the family members of degree n (tuples high->low)."""
    blocks = []
    m = 1
    while m <= 6 * n * n + 10:        # phi(m) >= sqrt(m/2), so phi(m) <= n forces m <= 2 n^2
        f = fmpz_poly.cyclotomic(m)
        if f.degree() <= n: blocks.append(f)
        m += 1
    blocks.sort(key=lambda f: f.degree())
    res = set(tuple(reversed(c)) for c in family(n))
    def rec(i, rem, prod):
        if rem == 0: res.add(tuple(int(x) for x in reversed(prod.coeffs()))); return
        for j in range(i, len(blocks)):
            d = blocks[j].degree()
            if d > rem: break
            rec(j, rem - d, prod * blocks[j])
    rec(0, n, fmpz_poly([1]))
    return res

def main():
    mode, n = sys.argv[1], int(sys.argv[2])
    G = None
    if mode == 'min':
        a, b = sys.argv[3].split('/'); G = arb(int(a)) / int(b)
    path = os.path.join(HERE, 'runs', ('boyd-%d.jsonl' if mode == 'boyd' else 'min-%d.jsonl') % n)
    if os.path.exists(path + '.state.json'):
        parts = [path]
    else:   # W-worker split (W from env SPLITW, default 6): runs/boyd-<n>.W<W>.w<w>.jsonl
        WW = int(os.environ.get('SPLITW', '6')); parts = [path.replace('.jsonl', '.W%d.w%d.jsonl' % (WW, w)) for w in range(WW)]
    surv = []
    for w, pp in enumerate(parts):
        st = json.load(open(pp + '.state.json'))
        assert st['done'] and st['n'] == n and st['W'] == len(parts) and st['w'] == w
        part = [tuple(json.loads(l)) for l in open(pp) if l.strip()]
        assert len(part) == st['leafPass']
        surv += part
    assert len(surv) == len(set(surv))
    cache = {}; indisc = set(); others = {}; fam_seen = set()
    for hl in (surv if mode == 'boyd' else []):
        P = fmpz_poly(list(reversed(hl)))
        _, facs = P.factor()
        inside = True
        for f, e in facs:
            if f.leading_coefficient() < 0: f = -f
            key = tuple(int(x) for x in f.coeffs())
            if key not in cache: cache[key] = classify(f, n, G)
            kind, info = cache[key]
            if kind == 'out': inside = False; others[key] = info
            if kind == 'fam': fam_seen.add(key)
        if inside: indisc.add(hl)
    res = dict(mode=mode, n=n, G=sys.argv[3] if G is not None else None, survivors=len(surv))
    if mode == 'boyd':
        res.update(in_disc=len(indisc), family_factors=sorted(map(list, fam_seen)), other_factors=len(others),
                   other_factors_all_certified_outside=True)
    if mode == 'boyd':
        gen = set(h for h in cyclo_products(n) if (h[1] if n >= 1 else 0) >= 0)
        res['generated_cyclotomic_family_products_a1_ge_0'] = len(gen)
        res['in_disc_equals_generated'] = (gen == indisc)
        res['generated_all_found_by_search'] = gen <= set(surv)
        res['others'] = sorted(others.values(), key=lambda o: o['house_pow_deg'][0])[:20]
        old = os.path.join(HERE, '..', '..', '..', 'explore', 'boyd-verify-runs', 'v3', 'boyd-%d.jsonl.gz' % n)
        if os.path.exists(old):
            olds = set(tuple(json.loads(l)) for l in gzip.open(old, 'rt') if l.strip())
            res['float_search_survivors'] = len(olds)
            res['float_search_same_set'] = (olds == set(surv))
            res['in_disc_subset_of_float_search'] = indisc <= olds
    else:
        # min mode: every irreducible non-cyclotomic monic P of degree n with house^n <= G is itself a survivor.
        # So the minimum of house^n over such P is read off the irreducible non-cyclotomic survivors.
        inside_n = []
        for hl in surv:
            P = fmpz_poly(list(reversed(hl)))
            _, facs = P.factor()
            if len(facs) == 1 and facs[0][1] == 1 and not P.is_cyclotomic():
                rts = [abs(z) for z, _ in P.complex_roots()]
                lo = arb(max(m.lower() for m in rts)); hi = arb(max(m.upper() for m in rts))
                inside_n.append(dict(coeffs_high_to_low=list(hl), house=[float(lo.lower()), float(hi.upper())],
                                     house_pow_n=[float((lo ** n).lower()), float((hi ** n).upper())],
                                     certified_le_G=bool(hi ** n <= G), certified_gt_G=bool(lo ** n > G)))
        inside_n.sort(key=lambda r: r['house_pow_n'][0])
        res['irreducible_noncyclotomic_degree_n_survivors'] = inside_n[:12]
        res['num_certified_le_G'] = sum(r['certified_le_G'] for r in inside_n)
        res['num_undecided_vs_G'] = sum((not r['certified_le_G']) and (not r['certified_gt_G']) for r in inside_n)
    json.dump(res, open(path.replace('.jsonl', '.cert.json'), 'w'), indent=1)
    short = {k: v for k, v in res.items() if k not in ('others', 'irreducible_noncyclotomic_degree_n_survivors')}
    print(json.dumps(short))
    if mode == 'min':
        for r in res['irreducible_noncyclotomic_degree_n_survivors'][:4]: print('   ', json.dumps(r))

main()
