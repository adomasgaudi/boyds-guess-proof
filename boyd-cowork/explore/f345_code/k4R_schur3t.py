# K4R: rigorous Schur remainder for the row m = k - 1 with confinement of the inside roots (FABLE-B 6.2, d = 33..36).
# Copy of unified/spec_schur.prove_remainder with two changes (AI-written, unrefereed):
#  (1) the free parameter t = gamma_m(c_in) is a box variable (it was maxed out at sig t = 1).  Since
#        I_m = C_m(gamma_<m) + 2 m sinh x prod_{j<m} (1 - gamma_j^2) t   and  prod >= 0,
#      sig I_m <= C_m sig + 2 m sinh x prod (1 - gamma_j^2) tau,  tau = max of sig t over the box's t-interval;
#      so 'top' of spec_schur is multiplied by tau (tau = 1 recovers spec_schur).
#  (2) the threshold depends on the box: T = Tstd (unconfined certificate bound of the cell), or the T_c of the first annulus
#      certificate c (sorted by T_c, best first) whose annulus [rho_in, rho_out) is PROVED by fc_core.annulus_ok (Lemma A,
#      fc_NOTE.md; Schur-Cohn in Arb, both values of gamma_k = +-1) for the parameter box
#      (x, gamma_1..gamma_{m-2}, hull of gamma_{m-1} over J(v), t-interval).  For k = 4, m = 3 the inside product c_in has
#      parameters (e^-x, gamma_1, gamma_2, t, +-1): the parameter box covers every point of the box.
#      Then every admissible P whose data lie in the box has all k inside roots in that annulus, so sig O_m <= B_c (Lemma B,
#      certificate proved by fc_core.verify_conf), and sig S_m = sig I_m + sig O_m < m follows from F < T_c.
# INVARIANT (engine.prove, unchanged): every feasible point of the start box lies in a box on the stack or in a closed box; a
# box is closed only if contraction proves it infeasible, or the cap rule (Lemma S0') holds on it, or F < T(box) is proved on
# it with a threshold T(box) that is valid at every feasible point of the box (Tstd always; T_c only when Lemma A is proved on
# a parameter box containing the box's feasible points).  F is the spec_schur parabola in gamma_{m-1} over J(v), which
# bounds sig I_m - 2 m sinh x for every feasible point (spec_schur's argument, with top scaled by tau >= -1).
import sys, os
HERE = os.path.dirname(os.path.abspath(__file__)); sys.path.insert(0, os.path.join(HERE, '..', 'unified'))
from fractions import Fraction as Fr
from engine import arb, Q, ball, up, ipow, Jet, prove, mean_value_up, jets
from spec_schur import poly, fr_out
from fc_core import annulus_ok
def ABD(m, sig, v, tau):
    x, gam = v[0], v[1:m - 1]; S, K = x.sinh(), x.cosh(); pr = 1
    for g in gam: pr = pr * (1 - g * g)
    top = 2 * m * S * pr * tau
    return (poly(m, gam, S, K, 0) * sig + top - 2 * m * S, poly(m, gam, S, K, 1) * sig, poly(m, gam, S, K, 2) * sig - top,
            poly(m - 1, gam, S, K) if m > 2 else 0 * S, 2 * (m - 1) * S * pr)
def prove_remainder_t(m, sig, x1, x2, Ilo, Ihi, Tstd, cands, maxboxes=200000, stats=None, tsplit=None):
    """v = (x, gamma_1..gamma_{m-2}, t).  cands = [(rho_out, rho_in, T_c)], T_c > Tstd, best first."""
    if any(a > b for a, b in zip(Ilo, Ihi)): return True
    Ll, Lh = arb(Q(Ilo[-1])), arb(Q(Ihi[-1])); st = stats if stats is not None else {}
    st.setdefault('ann', 0)
    def contract(lo, hi):                               # spec_schur.contract on gamma_1..gamma_{m-2}; t untouched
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
        for a, b in zip(lo[1:m - 1], hi[1:m - 1]):
            if a > 0 or b < 0: e = min(abs(a), abs(b)); v = v * (1 - arb(Q(e * e)))
        return bool(v < 1)
    def last_hull(lo, hi):                              # interval containing gamma_{m-1} over J(v) for all v in the box
        x = ball(lo[0], hi[0]); gb = [ball(a, b) for a, b in zip(lo[1:m - 1], hi[1:m - 1])]
        _, _, _, C, Sl = ABD(m, sig, [x] + gb + [None], arb(1))
        if not (Sl > 0): return (Fr(-1), Fr(1))
        h = ((Ll - C) / Sl).union((Lh - C) / Sl)
        if not h.is_finite(): return (Fr(-1), Fr(1))
        a = max(Fr(-1), fr_out(h, -1)); b = min(Fr(1), fr_out(h, 1))
        return (a, b) if a <= b else (Fr(-1), Fr(1))
    def F_up(lo, hi, tau):
        def piece(kind):
            def f(w):
                A, B, D, C, Sl = ABD(m, sig, w, tau)
                if kind == 'V': return A - B * B / (4 * D)
                g = {'P': 1, 'M': -1}.get(kind) or ((Lh if kind == 'H' else Ll) - C) / Sl
                return A + B * g + D * g * g
            return f
        lo_, hi_ = lo[:m - 1], hi[:m - 1]
        A, B, D, C, Sl = ABD(m, sig, jets(lo_, hi_), tau)
        ok = Sl.v > 0
        if ok:
            gH, gL = (Lh - C) / Sl, (Ll - C) / Sl
            if gH.v < -1 or gL.v > 1 or gH.v < gL.v: return None       # J(v) empty on the whole box
        upk = (['H'] if not (gH.v > 1) else []) + (['P'] if not (gH.v < 1) else []) if ok else ['P']
        lok = (['L'] if not (gL.v < -1) else []) + (['M'] if not (gL.v > -1) else []) if ok else ['M']
        kinds = upk + lok
        if D.v < 0:
            gv = -B.v / (2 * D.v)
            if gv > 1 or (ok and gv > gH.v): kinds = upk
            elif gv < -1 or (ok and gv < gL.v): kinds = lok
            else: kinds = ['V']
        elif not (D.v >= 0):
            return up(A.v) + up(abs(B.v)) + (up(D.v) if D.v.upper() > 0 else 0)
        vals = [mean_value_up(piece(kd), lo_, hi_)[0] for kd in kinds]
        r = vals[0]                                      # exact upper end points: max of upper bounds
        for v in vals[1:]:
            if v > r: r = v
        return r
    T0 = arb(Q(Tstd))
    def enc(lo, hi):
        if capped(lo, hi): return True
        t1, t2 = lo[m - 1], hi[m - 1]; tau = arb(Q(max(sig * t1, sig * t2)))
        u = F_up(lo, hi, tau)
        if u is None: return True
        if u < T0: return True
        gi = None
        for ro, ri, Tc in cands:
            if not (u < arb(Q(Tc))): break               # sorted best first: no later candidate can close the box
            if gi is None:
                xb = ball(lo[0], hi[0]); gi = list(zip(lo[1:m - 1], hi[1:m - 1])) + [last_hull(lo, hi), (t1, t2)]
            if annulus_ok(xb, gi, ro, ri, depth=3): st['ann'] += 1; return True
        return False
    weight = lambda lo, hi: [5 * (hi[0] - lo[0])] + [b - a for a, b in zip(lo[1:], hi[1:])]
    return prove(enc, [Fr(x1)] + [Fr(-1)] * (m - 2) + [Fr(-1)], [Fr(x2)] + [Fr(1)] * (m - 2) + [Fr(1)], contract=contract,
                 weight=weight, maxboxes=maxboxes, stats=st)
