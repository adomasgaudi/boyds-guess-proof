import sys, os; sys.path.insert(0, os.path.join(os.path.dirname(os.path.abspath(__file__)), '..', 'f345_code'))
from fractions import Fraction as Fr
from engine import arb, Q, ball, up, ipow, Jet, prove, mean_value_up, jets
from schur_poly import CENTRE
CEN = {n: [(mon, [(Q(Fr(c)), i, j) for c, i, j in co]) for mon, co in e] for n, e in CENTRE.items()}
def poly(n, gam, S, K, last=None):
    tot = 0
    for mon, co in CEN[n]:
        if last is not None:
            if mon[-1] != last: continue
            mon = mon[:-1]
        cf = sum(c * (S if i else 1) * (ipow(K, j) if isinstance(K, arb) else (K.pw(j) if j else 1)) for c, i, j in co)
        for g, e in zip(gam, mon):
            if e: cf = cf * (g.pw(e) if isinstance(g, Jet) else ipow(g, e))
        tot = tot + cf
    return tot
def ABD(m, sig, v):
    x, gam = v[0], v[1:]; S, K = x.sinh(), x.cosh(); pr = 1
    for g in gam: pr = pr * (1 - g * g)
    top = 2 * m * S * pr
    return (poly(m, gam, S, K, 0) * sig + top - 2 * m * S, poly(m, gam, S, K, 1) * sig, poly(m, gam, S, K, 2) * sig - top,
            poly(m - 1, gam, S, K) if m > 2 else 0 * S, 2 * (m - 1) * S * pr)
def fr_out(t, s):
    e = t.upper() if s > 0 else t.lower(); q = Fr(float(e.mid())) + s * Fr(1, 10**9)
    while not (s * (arb(Q(q)) - e) > 0): q += s * max(Fr(1, 10**9), abs(q) / 10**6)
    return q
def prove_remainder(m, sig, x1, x2, Ilo, Ihi, T, cap=True, maxboxes=60000, stats=None):
    if any(a > b for a, b in zip(Ilo, Ihi)): return True
    T = arb(Q(T)); Ll, Lh = arb(Q(Ilo[-1])), arb(Q(Ihi[-1]))
    def contract(lo, hi):
        lo, hi = list(lo), list(hi); x = ball(lo[0], hi[0]); S, K = x.sinh(), x.cosh(); gb = []; pr = arb(1)
        for n in range(1, m - 1):
            C = poly(n, gb, S, K) if n > 1 else arb(0); Sl = 2 * n * S * pr
            if Sl > 0:
                hi[n] = min(hi[n], fr_out((Q(Ihi[n - 1]) - C) / Sl, 1)); lo[n] = max(lo[n], fr_out((Q(Ilo[n - 1]) - C) / Sl, -1))
                if lo[n] > hi[n]: return None
            g = ball(lo[n], hi[n]); gb.append(g); om = 1 - ipow(g, 2)
            pr = pr * (om if om >= 0 else arb(0).union(arb(om.upper())))
        return lo, hi
    def capped(lo, hi):
        v = 4 * arb(Q(hi[0])).sinh()
        for a, b in zip(lo[1:], hi[1:]):
            if a > 0 or b < 0: e = min(abs(a), abs(b)); v = v * (1 - arb(Q(e * e)))
        return bool(v < 1)
    def piece(kind):
        def f(w):
            A, B, D, C, Sl = ABD(m, sig, w)
            if kind == 'V': return A - B * B / (4 * D)
            g = {'P': 1, 'M': -1}.get(kind) or ((Lh if kind == 'H' else Ll) - C) / Sl
            return A + B * g + D * g * g
        return f
    def enc(lo, hi):
        if cap and capped(lo, hi): return True
        A, B, D, C, Sl = ABD(m, sig, jets(lo, hi))
        ok = Sl.v > 0
        if ok:
            gH, gL = (Lh - C) / Sl, (Ll - C) / Sl
            if gH.v < -1 or gL.v > 1 or gH.v < gL.v: return True
        upk = (['H'] if not (gH.v > 1) else []) + (['P'] if not (gH.v < 1) else []) if ok else ['P']
        lok = (['L'] if not (gL.v < -1) else []) + (['M'] if not (gL.v > -1) else []) if ok else ['M']
        kinds = upk + lok
        if D.v < 0:
            gv = -B.v / (2 * D.v)
            if gv > 1 or (ok and gv > gH.v): kinds = upk
            elif gv < -1 or (ok and gv < gL.v): kinds = lok
            else: kinds = ['V']
        elif not (D.v >= 0):
            return bool(up(A.v) + up(abs(B.v)) + (up(D.v) if D.v.upper() > 0 else 0) < T)
        return all(mean_value_up(piece(kd), lo, hi)[0] < T for kd in kinds)
    return prove(enc, [Fr(x1)] + [Fr(-1)] * (m - 2), [Fr(x2)] + [Fr(1)] * (m - 2), contract=contract, maxboxes=maxboxes, stats=stats)
