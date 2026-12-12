"""(a) inf M and inf G as functions of t = k/d; (b) n <= 60 with |Res(P, Phi_n)| = 1, from small_G.csv (exact lists, G <= 2.1)."""
import csv, math, cypari2
pari = cypari2.Pari(); pari.set_real_precision(40)
rows = list(csv.DictReader(open('/home/claude/boyd/search/small_G.csv')))
LT = math.log(1.3247179572447460)
best = {}
for r in rows:
    co = [int(t) for t in r['coefficients_leading_first'].split()]
    d = int(r['d']); k = int(r['k_inside']); G = float(r['G'])
    M = float(pari.prod(1, 1, 1)) if False else 1.0
    ab = pari.abs(pari.polroots(pari.Pol(co)))
    M = float(pari.vecprod([x for x in ab if x > 1]))
    r['M'] = M; r['co'] = co
    from fractions import Fraction
    t = Fraction(k, d)
    b = best.setdefault(t, dict(G=(9, None), M=(9, None), n=0))
    b['n'] += 1
    if G < b['G'][0] - 1e-12: b['G'] = (G, d, M)
    if M < b['M'][0] - 1e-12: b['M'] = (M, d, G)
print("(a) t=k/d | #polys | inf G (d, its M) | inf M (d, its G) | bound theta^(1.5(1-t)) | inf M / bound | M>=G^(1-t) check")
for t in sorted(best):
    b = best[t]; bd = math.exp(1.5 * LT * (1 - t))
    print(f"{str(t):6s} {float(t):.4f} | {b['n']:3d} | {b['G'][0]:.6f} (d={b['G'][1]}, M={b['G'][2]:.5f}) | {b['M'][0]:.6f} (d={b['M'][1]}, G={b['M'][2]:.5f}) | {bd:.5f} | {b['M'][0]/bd:.4f}")
viol = [r for r in rows if r['M'] < math.exp(1.5 * LT * (1 - int(r['k_inside']) / int(r['d']))) - 1e-12]
print("rows violating log M >= (1-t) 1.5 log theta:", len(viol), "of", len(rows))
for r in sorted(viol, key=lambda r: r['M'])[:10]: print("  ", r['d'], r['k_inside'], r['G'][:10], f"M={r['M']:.6f}")
print("\n(b) near-extremal (G < 1.85) units: n <= 60 with |Res(P, Phi_n)| = 1")
for r in sorted(rows, key=lambda r: (float(r['G']), int(r['d']))):
    if float(r['G']) < 1.85:
        P = pari.Pol(r['co'])
        ns = [n for n in range(1, 61) if abs(int(pari.polresultant(P, pari.polcyclo(n)))) == 1]
        print(f"d={r['d']} k={r['k_inside']} G={r['G'][:9]} M={r['M']:.5f} P={' '.join(map(str, r['co']))} | n: {ns}")
