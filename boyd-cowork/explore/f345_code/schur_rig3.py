# RIGOROUS Schur remainder, version 3 (Arb ball arithmetic): branch and bound in the Schur-parameter chart.
# AI-written, unrefereed.  This is the version used by pipe.py.
#
# c(z) = e^{-x} exp(sum I_n z^n/n) real Schur function, parameters gamma_0 = e^{-x}, gamma_1, gamma_2, ... in [-1,1]:
#   I_n = C_n(gamma_1..gamma_{n-1}; x) + Sl_n gamma_n,   Sl_n = 2 n sinh(x) prod_{j<n} (1 - gamma_j^2)   (schur_poly.py)
#   sig I_m <= F_sig := sig C_m(gamma_1..gamma_{m-1}) + Sl_m     (gamma_m ranges over [-1,1]).
# C_m has degree <= 2 in g = gamma_{m-1}:  F_sig = A + B g + D g^2 with A, B, D polynomials in v = (x, gamma_1..gamma_{m-2}).
# Constraints lo_n <= I_n <= hi_n (n < m):
#   n <= m-2: used to CONTRACT the box:  gamma_n in ([lo_n, hi_n] - C_n(box)) / Sl_n(box)   (a superset of the feasible set)
#   n = m-1 : g in J(v) = [ (lo - C_{m-1})/Sl_{m-1}, (hi - C_{m-1})/Sl_{m-1} ] cap [-1,1]; the maximum over g is taken in
#             closed form (end points of J(v); vertex if D < 0 and the vertex may lie in J(v)).
# All functions are polynomials in the gammas, so there is no singularity at the feasibility boundary |gamma_j| = 1.
# prove_box proves  sup < thresh  by branch and bound over v with mean value forms and a monotonicity test
# (on a box, a superset of the feasible set, the supremum of each piece is attained on a face if a partial derivative
# has a definite sign).
from flint import arb, fmpq
from fractions import Fraction as Fr
from schur_rig import Jet, Q, ipow
from schur_rig2 import poly_eval, _FULL, _SPLIT
PAD = Fr(1, 10**9)
def _up(t): return arb(t.upper())
def _lo(t): return arb(t.lower())
def fr_up(t):
    """Fraction >= every point of the ball t (checked in Arb)"""
    u = t.upper(); q = Fr(float(u.mid())) + PAD
    while not (arb(Q(q)) > u): q += max(PAD, abs(q) / 10**6)
    return q
def fr_lo(t):
    u = t.lower(); q = Fr(float(u.mid())) - PAD
    while not (arb(Q(q)) < u): q -= max(PAD, abs(q) / 10**6)
    return q
def setup(m, sig, x, gam, zero, one, sub):
    S = x.sinh(); K = x.cosh(); prod = one
    for g in gam: prod = prod * (1 - g * g)
    sp = _SPLIT[m]; top = 2 * m * S * prod
    A = poly_eval(sp.get(0, []), gam, S, K, zero) * sig + (top - 2 * m * S if sub else top)
    B = poly_eval(sp.get(1, []), gam, S, K, zero) * sig
    D = poly_eval(sp.get(2, []), gam, S, K, zero) * sig - top
    Cm1 = poly_eval(_FULL[m - 1], gam, S, K, zero) if m - 1 > 1 else zero
    Slm1 = 2 * (m - 1) * S * prod
    return A, B, D, Cm1, Slm1
def contract(m, lo, hi, Ilo, Ihi):
    """shrink the gamma-box using lo_n <= I_n <= hi_n, n = 1..m-2.  Returns (lo, hi) or None if empty."""
    lo = list(lo); hi = list(hi)
    xb = arb(Q((lo[0] + hi[0]) / 2), Q((hi[0] - lo[0]) / 2)); S = xb.sinh(); K = xb.cosh()
    gb = []; prod = arb(1)
    for n in range(1, m - 1):
        C = poly_eval(_FULL[n], gb, S, K, arb(0)) if n > 1 else arb(0)
        Sl = 2 * n * S * prod
        if Sl > 0:
            nh = fr_up((Q(Ihi[n - 1]) - C) / Sl); nl = fr_lo((Q(Ilo[n - 1]) - C) / Sl)
            if nh < hi[n]: hi[n] = nh
            if nl > lo[n]: lo[n] = nl
            if lo[n] > hi[n]: return None
        g = arb(Q((lo[n] + hi[n]) / 2), Q((hi[n] - lo[n]) / 2)); gb.append(g)
        sq = g * g
        if not (sq >= 0): sq = arb(0).union(arb(sq.upper()))
        om = 1 - sq
        if not (om >= 0): om = arb(0).union(arb(om.upper()))          # 1 - gamma^2 >= 0 on [-1,1]
        prod = prod * om
    return lo, hi
def capped(m, lo, hi):
    """True iff 4 sinh(x) prod_{j<=m-2} (1 - gamma_j^2) < 1 on the whole box (proved)"""
    v = 4 * arb(Q(hi[0])).sinh()
    for a, b in list(zip(lo, hi))[1:]:
        if a > 0: t = 1 - arb(Q(a)) * arb(Q(a))
        elif b < 0: t = 1 - arb(Q(b)) * arb(Q(b))
        else: continue
        v = v * t
    return bool(v < 1)
def enclose(m, sig, lo, hi, Ll, Lh, sub):
    """Box in v = (x, gamma_1..gamma_{m-2}) (Fractions).  Obj(v) := max_{g in J(v)} (A + B g + D g^2).
    Returns (up, exact, signs, smear):
      up    : arb upper bound of Obj on the box (None: J(v) is empty for every v in the box);
      exact : True iff it is PROVED that on the whole box J(v) is a nonempty interval with end points given by one
              fixed smooth formula each, and Obj equals the maximum of the listed smooth pieces
              (the vertex value if the vertex is inside J(v) on the whole box; the two end-point values if D >= 0 on
              the box or the vertex is outside J(v) on the whole box);
      signs : signs[i] = +1/-1 if every piece is increasing/decreasing in v_i on the box (used only when exact)."""
    n = m - 1
    mids = [(a + b) / 2 for a, b in zip(lo, hi)]; rads = [(b - a) / 2 for a, b in zip(lo, hi)]
    balls = [arb(Q(c), Q(r)) for c, r in zip(mids, rads)]
    jets = [Jet.var(balls[i], i, n) for i in range(n)]
    A, B, D, C, Sl = setup(m, sig, jets[0], jets[1:], Jet.const(0, n), Jet.const(1, n), sub)
    pm = [arb(Q(c)) for c in mids]
    A0, B0, D0, C0, Sl0 = setup(m, sig, pm[0], pm[1:], arb(0), arb(1), sub)
    P1 = Jet.const(1, n); M1 = Jet.const(-1, n)
    exact = False
    if Sl.v > 0 and Sl0 > 0:
        gH = (Lh - C) / Sl; gL = (Ll - C) / Sl
        if gH.v < -1 or gL.v > 1 or gH.v < gL.v: return None, False, None, None      # J(v) empty on the whole box
        gH0 = (Lh - C0) / Sl0; gL0 = (Ll - C0) / Sl0
        ups = [(gH, gH0)] if gH.v < 1 else ([(P1, arb(1))] if gH.v > 1 else [(gH, gH0), (P1, arb(1))])
        los = [(gL, gL0)] if gL.v > -1 else ([(M1, arb(-1))] if gL.v < -1 else [(gL, gL0), (M1, arb(-1))])
        exact = len(ups) == 1 and len(los) == 1 and bool(los[0][0].v < ups[0][0].v)
    else:
        ups = [(P1, arb(1))]; los = [(M1, arb(-1))]                    # relaxation g in [-1,1]
    ends = [(A + B * g + D * g * g, A0 + B0 * g0 + D0 * g0 * g0) for g, g0 in ups + los]
    extra = None
    if D.v < 0:
        gv = -B.v / (2 * D.v)                                          # vertex
        vert = (A - B * B / (4 * D), (A0 - B0 * B0 / (4 * D0)) if D0 < 0 else None)
        outside = all(gv > _up(g.v) for g, _ in ups) or all(gv < _lo(g.v) for g, _ in los)
        inside = exact and bool(gv > los[0][0].v) and bool(gv < ups[0][0].v)
        if outside: pieces = ends
        elif inside: pieces = [vert]
        else: pieces = ends + [vert]; exact = False                    # vert is the global maximum of the parabola: valid
    elif D.v >= 0: pieces = ends                                       # convex in g: maximum at an end point
    else:
        # sign of D unknown: for g in [-1,1],  A + B g + D g^2 <= A + |B| + max(D, 0)
        pieces = ends; exact = False
        dpos = _up(D.v); dpos = dpos if dpos > 0 else arb(0)
        extra = arb((_up(A.v) + _up(abs(B.v)) + dpos).upper())
    best = None; signs = [None] * n; smear = [0.0] * n
    for p, mv in pieces:
        u = _up(p.v)
        if mv is not None and mv.is_finite():
            for i in range(n):
                if rads[i] > 0: mv = mv + p.d[i] * arb(0, Q(rads[i]))
            if mv.is_finite():
                mv = _up(mv)
                if mv < u: u = mv
        if best is None or not (u <= best): best = u if best is None else arb(u.union(best).upper())
        for i in range(n):
            s = 1 if p.d[i] > 0 else (-1 if p.d[i] < 0 else 0)
            signs[i] = s if signs[i] is None else (s if s == signs[i] else 0)
            if rads[i] > 0:
                t = float(abs(p.d[i]).upper().mid()) * float(rads[i]) if p.d[i].is_finite() else 1e30
                if t > smear[i]: smear[i] = t
    if extra is not None: best = arb(extra.union(best).upper())
    return best, exact, signs, smear
def prove_box(m, sig, x1, x2, Ilo, Ihi, thresh, sub=False, maxboxes=100000, stats=None, cap=False):
    """True iff PROVED:  sig*I_m (minus 2 m sinh x if sub) < thresh for every real Schur function
    c = e^{-x} exp(sum I_n z^n/n) with x in [x1,x2] and I_n in [Ilo_n, Ihi_n], n = 1..m-1  (m >= 2, 0 < x1).
    False = not proved (not a claim of failure).  thresh: Fraction.
    cap=True proves the weaker statement:  at every such point,  sig*I_m (- 2 m sinh x) < thresh  OR
    4 sinh(x) prod_{j<=m-2} (1 - gamma_j^2) < 1   (the second alternative gives |S_m| < m directly, Lemma S0').

    Algorithm.  Stack of boxes R in v = (x, gamma_1..gamma_{m-2}).  For each R:
      1. contract R with the constraints n <= m-2 (R stays a superset of the feasible points it contained); empty -> done.
      2. cap: if 4 sinh(x) prod (1 - gamma_j^2) < 1 on R -> done.
      3. up = enclose(R); if up < thresh -> done.
      4. monotonicity (only if 'exact'): if Obj is monotone in some coordinates on R, then sup_R Obj = sup_F Obj for the
         face F of R; bound sup_F Obj by enclose(F) (NO contraction and NO discarding on F: F is only a majorising set);
         repeat on F.  If some enclosure is < thresh -> done.
      5. otherwise bisect R (not F) and push both halves."""
    if any(a > b for a, b in zip(Ilo, Ihi)) or x1 > x2: return True
    T = arb(Q(thresh)); n = m - 1
    Ll = Q(Fr(Ilo[m - 2])); Lh = Q(Fr(Ihi[m - 2]))
    Ilo = [Fr(v) for v in Ilo]; Ihi = [Fr(v) for v in Ihi]
    stack = [([Fr(x1)] + [Fr(-1)] * (m - 2), [Fr(x2)] + [Fr(1)] * (m - 2))]
    nb = 0
    while stack:
        lo, hi = stack.pop(); nb += 1
        if nb > maxboxes:
            if stats is not None: stats['boxes'] = nb
            return False
        r = contract(m, lo, hi, Ilo, Ihi)
        if r is None: continue
        lo, hi = r
        if cap and capped(m, lo, hi): continue
        up, exact, signs, smear = enclose(m, sig, lo, hi, Ll, Lh, sub)
        if up is None or up < T: continue
        flo = list(lo); fhi = list(hi); done = False; frozen = [False] * n
        while exact:
            ch = False
            for i in range(n):
                if flo[i] < fhi[i]:
                    if signs[i] == 1: flo[i] = fhi[i]; ch = True; frozen[i] = True
                    elif signs[i] == -1: fhi[i] = flo[i]; ch = True; frozen[i] = True
            if not ch: break
            nb += 1
            up2, exact, signs, smear2 = enclose(m, sig, flo, fhi, Ll, Lh, sub)
            if up2 is None: break                      # cannot happen when the first enclosure was exact; not used as a proof
            smear = smear2
            if up2 < T: done = True; break
        if done: continue
        w = [b - a for a, b in zip(lo, hi)]
        free = [t for t in range(n) if w[t] > 0 and not frozen[t]]
        if free: i = max(free, key=lambda t: smear[t])
        else: i = max(range(n), key=lambda t: w[t])
        if w[i] < Fr(1, 10**8):
            if stats is not None: stats['boxes'] = nb; stats['stuck'] = ([float(v) for v in lo], str(up))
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
    print('--- m = 2: closed forms  sup F_+ = 4 sinh x,  sup F_- = 4 sinh x + B1^2 tanh(x/2)')
    for x, b in ((0.39, 0.15), (0.3, 0.4)):
        for sig in (1, -1):
            ex = 4 * np.sinh(x) + (b * b * np.tanh(x / 2) if sig < 0 else 0.0)
            print('  x', x, 'B1', b, 'sig', sig, 'exact sup %.6f' % ex, 'proved < sup+1e-4:', prove_box(2, sig, Fr(x) - Fr(1, 10**4), Fr(x), [-Fr(b)], [Fr(b)], Fr(ex) + Fr(1, 10**4)),
                  ' proved < sup-1e-3:', prove_box(2, sig, Fr(x) - Fr(1, 10**4), Fr(x), [-Fr(b)], [Fr(b)], Fr(ex) - Fr(1, 10**3), maxboxes=2000))
    print('--- m = 3, 4, 5 against the float sup (schurf.box_sup, refined); thresholds sup + tol')
    tests = [(3, 0.39, [0.15, 0.35]), (4, 0.38, [0.17, 0.38, 0.62]), (5, 0.37, [0.19, 0.42, 0.68, 0.97]),
             (4, 0.292, [0.292, 0.606, 0.9]), (5, 0.30, [0.3, 0.6, 0.9, 1.2])]
    for m, x, B in tests:
        for sig in (1, -1):
            fs = box_sup(m, x, B, B, sig, ngrid=7 if m <= 4 else 5)[0]
            for tol in (0.002 * m, -0.002 * m):
                t = time.time(); st = {}
                ok = prove_box(m, sig, Fr(x) - Fr(1, 1000), Fr(x), [-Fr(b) for b in B], [Fr(b) for b in B], Fr(fs) + Fr(tol), stats=st, maxboxes=60000 if tol > 0 else 3000)
                print('  m', m, 'x', x, 'B', B, 'sig', sig, 'float sup %.5f' % fs, 'thresh sup%+.4f' % tol, 'proved:', ok, st.get('boxes'), 'boxes %.1fs' % (time.time() - t), flush=True)
