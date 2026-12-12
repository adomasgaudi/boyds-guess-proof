# NOTE (12 Dec 2026): the prove_box of this file is SUPERSEDED and must NOT be used as a proof: its monotonicity step
# restricts a box to a face and then goes on pruning the face with the constraints, which is not valid.
# schur_rig3.prove_box is the corrected version.  The evaluation routines of this file (F_eval, F_eval_series,
# F_point, Jet, ipow, poly_eval) are still used.
# RIGOROUS Schur remainder, version 2 (Arb ball arithmetic).  AI-written, unrefereed.
#
# c(z) = e^{-x} exp(sum I_n z^n/n) real Schur function, parameters gamma_0 = e^{-x}, gamma_1, gamma_2, ...
#   I_n = C_n(gamma_1..gamma_{n-1}; x) + Sl_n gamma_n,   Sl_n = 2 n sinh(x) prod_{j<n} (1 - gamma_j^2)       (schur_poly.py)
# Since gamma_m ranges over [-1,1]:   sig I_m <= F_sig := sig C_m(gamma_1..gamma_{m-1}) + Sl_m.
# C_m has degree 2 in gamma_{m-1}, so with g = gamma_{m-1}:
#   F_sig = A + B g + D g^2,   A, B, D functions of v = (x, I_1..I_{m-2}),
# and the condition lo <= I_{m-1} <= hi reads  g in [ (lo - C_{m-1})/Sl_{m-1}, (hi - C_{m-1})/Sl_{m-1} ] cap [-1,1].
# So   sup { sig I_m } = sup_v  max_{g in J(v)} (A + B g + D g^2):  the last variable is eliminated in closed form
# (endpoints of J(v), or the vertex -B/(2D) when D < 0 and the vertex is in J(v)).
# prove_box proves  sup < thresh  by branch and bound over v with mean value forms and a monotonicity test.
from flint import arb, fmpq
from fractions import Fraction as Fr
from schur_rig import Jet, Q, ipow, Infeasible, Undecided, _val
from schur_poly import CENTRE
def _conv(ent): return [(mon, [(Q(Fr(c)), i, j) for c, i, j in co]) for mon, co in ent]
_FULL = {n: _conv(ent) for n, ent in CENTRE.items()}
_SPLIT = {}                       # n -> {power of gamma_{n-1}: entries in gamma_1..gamma_{n-2}}
for n, ent in CENTRE.items():
    d = {}
    for mon, co in ent: d.setdefault(mon[-1], []).append((mon[:-1], co))
    assert set(d) <= {0, 1, 2}
    _SPLIT[n] = {p: _conv(e) for p, e in d.items()}
def poly_eval(ent, gam, S, K, zero):
    Sp = [None, S]; Kp = [None, K]; tot = zero
    for mon, co in ent:
        cf = zero
        for c, i, j in co:
            t = None
            if i:
                while len(Sp) <= i: Sp.append(Sp[-1] * S)
                t = Sp[i]
            if j:
                while len(Kp) <= j: Kp.append(Kp[-1] * K)
                t = Kp[j] if t is None else t * Kp[j]
            cf = cf + (t * c if t is not None else c)
        mm = None
        for gi, ei in zip(gam, mon):
            if ei:
                p = gi ** ei if isinstance(gi, Jet) else ipow(gi, ei); mm = p if mm is None else mm * p
        tot = tot + (cf * mm if mm is not None else cf)
    return tot
def setup(m, sig, x, I, zero, one, sub):
    """returns A, B, D (F_sig = A + B g + D g^2, minus 2 m sinh x if sub), C_{m-1}, Sl_{m-1};  I = I_1..I_{m-2}"""
    S = x.sinh(); K = x.cosh(); gam = []; prod = one
    for n in range(1, m - 1):
        g = (I[n - 1] - poly_eval(_FULL[n], gam, S, K, zero) if n > 1 else I[n - 1]) / (2 * n * S * prod)
        gv = _val(g)
        if abs(gv) > 1: raise Infeasible()
        if not (1 - gv * gv > 0): raise Undecided()
        gam.append(g); prod = prod * (1 - g * g)
    sp = _SPLIT[m]; top = 2 * m * S * prod
    A = poly_eval(sp.get(0, []), gam, S, K, zero) * sig + (top - 2 * m * S if sub else top)
    B = poly_eval(sp.get(1, []), gam, S, K, zero) * sig
    D = poly_eval(sp.get(2, []), gam, S, K, zero) * sig - top
    Cm1 = poly_eval(_FULL[m - 1], gam, S, K, zero) if m - 1 > 1 else zero
    Slm1 = 2 * (m - 1) * S * prod
    return A, B, D, Cm1, Slm1
def _up(t): return arb(t.upper())
def _lo(t): return arb(t.lower())
def _fallback(m, sig, balls, Ilast_lo, Ilast_hi, sub):
    """Boxes that touch the feasibility boundary |gamma_j| = 1 for some j <= m-2: relaxation of schur_rig.sliver_bound
    (the Schur iterate f_j = gamma_j + E with |[z^n] E| <= n (1 - gamma_j^2)), on plain balls."""
    from schur_rig import sliver_bound, F_eval_series
    last = arb(Ilast_lo).union(arb(Ilast_hi))
    try: r = sliver_bound(m, sig, balls[0], list(balls[1:]) + [last])
    except ZeroDivisionError: r = None
    if isinstance(r, str): return 'infeasible', None, None
    if r is None:
        try: r = F_eval_series(m, sig, balls[0], list(balls[1:]) + [last], arb(0), arb(1))[0]
        except Infeasible: return 'infeasible', None, None
        except (Undecided, ZeroDivisionError): return 'undecided', None, None
        if not r.is_finite(): return 'undecided', None, None
    if sub: r = r - 2 * m * balls[0].sinh()
    return 'sliver', arb(r.upper()), None
def enclose(m, sig, lo, hi, Ilast_lo, Ilast_hi, sub):
    """Box in v = (x, I_1..I_{m-2}) given by Fraction lists lo, hi; I_{m-1} in [Ilast_lo, Ilast_hi].
    Returns (status, upper, signs): 'ok' -> upper (arb) bounds sup over the box of max_{g in J(v)} (A + B g + D g^2);
    signs[i] in {+1,-1,0}: every active piece is increasing / decreasing in v_i on the box (0 = unknown)."""
    n = m - 1
    mids = [(a + b) / 2 for a, b in zip(lo, hi)]; rads = [(b - a) / 2 for a, b in zip(lo, hi)]
    balls = [arb(Q(c), Q(r)) for c, r in zip(mids, rads)]
    jets = [Jet.var(balls[i], i, n) for i in range(n)]
    zero = Jet.const(0, n); one = Jet.const(1, n)
    try: A, B, D, C, Sl = setup(m, sig, jets[0], jets[1:], zero, one, sub)
    except Infeasible: return 'infeasible', None, None
    except (Undecided, ZeroDivisionError): return _fallback(m, sig, balls, Ilast_lo, Ilast_hi, sub)
    if not (Sl.v > 0): return _fallback(m, sig, balls, Ilast_lo, Ilast_hi, sub)
    gH = (Ilast_hi - C) / Sl; gL = (Ilast_lo - C) / Sl               # jets
    if gH.v < -1 or gL.v > 1 or gH.v < gL.v: return 'infeasible', None, None
    # candidate upper endpoints / lower endpoints of J(v)
    P1 = Jet.const(1, n); M1 = Jet.const(-1, n)
    ups = [gH] if gH.v < 1 else ([P1] if gH.v > 1 else [gH, P1])
    los = [gL] if gL.v > -1 else ([M1] if gL.v < -1 else [gL, M1])
    pieces = [A + B * g + D * g * g for g in ups + los]
    if D.v < 0:
        gv = -B.v / (2 * D.v)                                         # vertex enclosure
        ghi_up = max(float(_up(t.v).mid()) for t in ups); glo_lo = min(float(_lo(t.v).mid()) for t in los)
        outside = (gv > max((_up(t.v) for t in ups), key=lambda t: float(t.mid()))) or (gv < min((_lo(t.v) for t in los), key=lambda t: float(t.mid())))
        if not outside: pieces.append(A - B * B / (4 * D))
    elif not (D.v >= 0): return 'undecided', None, None
    # point evaluation at the midpoint for the mean value form
    try:
        pm = [arb(Q(c)) for c in mids]
        A0, B0, D0, C0, Sl0 = setup(m, sig, pm[0], pm[1:], arb(0), arb(1), sub)
        g0s = []
        for g in ups + los:
            if g is P1: g0s.append(arb(1))
            elif g is M1: g0s.append(arb(-1))
            elif g is gH: g0s.append((Ilast_hi - C0) / Sl0)
            else: g0s.append((Ilast_lo - C0) / Sl0)
        mvals = [A0 + B0 * g + D0 * g * g for g in g0s]
        if len(pieces) > len(g0s): mvals.append(A0 - B0 * B0 / (4 * D0))
    except (Infeasible, Undecided, ZeroDivisionError): mvals = None
    best = None; signs = [None] * n; smear = [0.0] * n
    for idx, p in enumerate(pieces):
        for i in range(n):
            if rads[i] > 0:
                t = float(abs(p.d[i]).upper().mid()) * float(rads[i]) if p.d[i].is_finite() else 1e30
                if t > smear[i]: smear[i] = t
        u = _up(p.v)
        if mvals is not None:
            mv = mvals[idx]
            for i in range(n):
                if rads[i] > 0: mv = mv + p.d[i] * arb(0, Q(rads[i]))
            if mv.is_finite():
                mv = _up(mv)
                if mv < u: u = mv
        if best is None or u > best: best = u
        for i in range(n):
            s = 1 if p.d[i] > 0 else (-1 if p.d[i] < 0 else 0)
            signs[i] = s if signs[i] is None else (s if s == signs[i] else 0)
    if not best.is_finite(): return 'undecided', None, None
    return 'ok', best, (signs, smear)
def prove_box(m, sig, x1, x2, Ilo, Ihi, thresh, sub=False, maxboxes=100000, stats=None):
    """True iff PROVED:  sig*I_m (minus 2 m sinh x if sub) < thresh for every real Schur function
    c = e^{-x} exp(sum I_n z^n/n) with x in [x1,x2] and I_n in [Ilo_n, Ihi_n], n = 1..m-1  (m >= 2).
    False = not proved (not a claim of failure).  thresh: Fraction."""
    if any(a > b for a, b in zip(Ilo, Ihi)) or x1 > x2: return True
    T = arb(Q(thresh)); n = m - 1
    Ll = Q(Fr(Ilo[m - 2])); Lh = Q(Fr(Ihi[m - 2]))
    stack = [([Fr(x1)] + [Fr(v) for v in Ilo[:m - 2]], [Fr(x2)] + [Fr(v) for v in Ihi[:m - 2]])]
    scale = [Fr(4)] + [Fr(1, j) for j in range(1, m - 1)]
    nb = 0
    while stack:
        lo, hi = stack.pop(); nb += 1
        if nb > maxboxes:
            if stats is not None: stats['boxes'] = nb
            return False
        done = False
        while True:
            st, up, info = enclose(m, sig, lo, hi, Ll, Lh, sub)
            if st == 'infeasible' or (up is not None and up < T): done = True; break
            if st != 'ok': info = None; break
            signs, smear = info
            ch = False; lo = list(lo); hi = list(hi)
            for i in range(n):
                if lo[i] < hi[i]:
                    if signs[i] == 1: lo[i] = hi[i]; ch = True
                    elif signs[i] == -1: hi[i] = lo[i]; ch = True
            if not ch: break
            nb += 1
        if done: continue
        w = [(b - a) * s for a, b, s in zip(lo, hi, scale)]
        i = max(range(n), key=lambda t: w[t])
        if info is not None:
            i2 = max(range(n), key=lambda t: info[1][t] if hi[t] > lo[t] else -1.0)
            if hi[i2] > lo[i2] and w[i2] >= Fr(1, 10**8): i = i2
        if w[i] < Fr(1, 10**8):
            if stats is not None: stats['boxes'] = nb; stats['stuck'] = ([float(v) for v in lo], st, str(up))
            return False
        mid = (lo[i] + hi[i]) / 2
        if mid.denominator > 10**12:
            m2 = Fr(mid).limit_denominator(10**12)
            if lo[i] < m2 < hi[i]: mid = m2
        l2 = list(lo); h2 = list(hi); h2[i] = mid; l2[i] = mid
        stack.append((lo, h2)); stack.append((l2, hi))
    if stats is not None: stats['boxes'] = nb
    return True
if __name__ == "__main__":
    import numpy as np, time
    from schurf import box_sup
    print('--- m = 2: closed forms  F_+ = 4 sinh x - I1^2 coth(x/2),  F_- = 4 sinh x + I1^2 tanh(x/2)')
    for x, b in ((0.39, 0.15), (0.3, 0.4)):
        for sig in (1, -1):
            ex = 4 * np.sinh(x) + (b * b * np.tanh(x / 2) if sig < 0 else 0.0)
            print('  x', x, 'B1', b, 'sig', sig, 'exact sup %.6f' % ex, 'proved < sup+1e-4:', prove_box(2, sig, Fr(x) - Fr(1, 10**4), Fr(x), [-Fr(b)], [Fr(b)], Fr(ex) + Fr(1, 10**4)),
                  ' proved < sup-1e-3:', prove_box(2, sig, Fr(x) - Fr(1, 10**4), Fr(x), [-Fr(b)], [Fr(b)], Fr(ex) - Fr(1, 10**3), maxboxes=2000))
    print('--- m = 3, 4, 5 against the float sup (schurf.box_sup); tolerances in units of m')
    for m, x, B in ((3, 0.39, [0.15, 0.35]), (4, 0.38, [0.17, 0.38, 0.62]), (5, 0.37, [0.19, 0.42, 0.68, 0.97])):
        for sig in (1, -1):
            fs = box_sup(m, x, B, B, sig)[0]
            for tol in (0.002 * m, 0.0005 * m, -0.001 * m):
                t = time.time(); st = {}
                ok = prove_box(m, sig, Fr(x) - Fr(1, 1000), Fr(x), [-Fr(b) for b in B], [Fr(b) for b in B], Fr(fs) + Fr(tol), stats=st, maxboxes=20000 if tol > 0 else 3000)
                print('  m', m, 'sig', sig, 'float sup %.5f' % fs, 'thresh sup%+.4f' % tol, 'proved:', ok, st.get('boxes'), 'boxes %.1fs' % (time.time() - t), flush=True)
