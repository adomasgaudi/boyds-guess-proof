# NOTE (12 Dec 2026): the prove_box of this file is SUPERSEDED and must NOT be used as a proof: its monotonicity step
# restricts a box to a face and then goes on pruning the face with the constraints, which is not valid.
# schur_rig3.prove_box is the corrected version.  The evaluation routines of this file (F_eval, F_eval_series,
# F_point, Jet, ipow, poly_eval) are still used.
# RIGOROUS Schur remainder (Arb ball arithmetic, python-flint).  AI-written, unrefereed.
#
# Setting (BOYD-F345.md section 2).  c(z) = g0 * exp(sum_{n>=1} I_n z^n / n), g0 = exp(-x), is a real Schur function
# (the inside Blaschke product, normalised to be positive at 0).  Given x and I_1..I_{m-1}, the Schur parameters
# gamma_1..gamma_{m-1} are determined and
#       I_m  in  [ C - Sl , C + Sl ],   Sl = 2 m sinh(x) prod_{j=1}^{m-1} (1 - gamma_j^2),
# so   sig * I_m <= F_sig(x, I_1..I_{m-1}) := sig * C + Sl.
# prove_box() proves  F_sig(x, I) < thresh  for ALL x in [x1,x2] and ALL I in a box, restricted to feasible points
# (|gamma_j| <= 1 for j < m), by branch and bound with the mean value form:
#       F(box) subset F(mid) + sum_i dF/dv_i(box) * (box_i - mid_i),
# gradients by forward-mode automatic differentiation over Arb balls.
from flint import arb, fmpq, ctx
from fractions import Fraction as Fr
ctx.prec = 64
def Q(v):
    v = Fr(v); return fmpq(v.numerator, v.denominator)
def ipow(v, n):
    """v^n for an arb ball v and an integer n >= 0 (arb's own ** returns nan on balls containing 0)"""
    if n == 0: return arb(1)
    if n == 1: return v
    sq = v * v
    if not (sq >= 0): sq = arb(0).union(arb(sq.upper()))      # v^2 >= 0
    r = arb(1)
    for _ in range(n // 2): r = r * sq
    return r * v if n % 2 else r
class Jet:
    """value + gradient (list of arb), forward-mode AD"""
    __slots__ = ('v', 'd')
    def __init__(self, v, d): self.v = v; self.d = d
    @staticmethod
    def const(c, n): return Jet(arb(c), [arb(0)] * n)
    @staticmethod
    def var(v, i, n):
        d = [arb(0)] * n; d[i] = arb(1); return Jet(v, d)
    def _c(self, o): return o if isinstance(o, Jet) else Jet(arb(o), [arb(0)] * len(self.d))
    def __add__(self, o): o = self._c(o); return Jet(self.v + o.v, [a + b for a, b in zip(self.d, o.d)])
    __radd__ = __add__
    def __neg__(self): return Jet(-self.v, [-a for a in self.d])
    def __sub__(self, o): o = self._c(o); return Jet(self.v - o.v, [a - b for a, b in zip(self.d, o.d)])
    def __rsub__(self, o): return self._c(o) - self
    def __mul__(self, o):
        o = self._c(o); return Jet(self.v * o.v, [a * o.v + self.v * b for a, b in zip(self.d, o.d)])
    __rmul__ = __mul__
    def __truediv__(self, o):
        o = self._c(o); q = self.v / o.v
        return Jet(q, [(a - q * b) / o.v for a, b in zip(self.d, o.d)])
    def __rtruediv__(self, o): return self._c(o) / self
    def exp(self):
        e = self.v.exp(); return Jet(e, [e * a for a in self.d])
    def sinh(self):
        s_ = self.v.sinh(); c_ = self.v.cosh(); return Jet(s_, [c_ * a for a in self.d])
    def cosh(self):
        s_ = self.v.sinh(); c_ = self.v.cosh(); return Jet(c_, [s_ * a for a in self.d])
    def __pow__(self, n):
        if n == 0: return Jet(arb(1), [arb(0)] * len(self.d))
        if n == 1: return self
        p = ipow(self.v, n - 1); return Jet(ipow(self.v, n), [n * p * a for a in self.d])
class Infeasible(Exception): pass
class Undecided(Exception): pass
def _val(t): return t.v if isinstance(t, Jet) else t
def F_eval_series(m, sig, x, I, zero, one):
    """F_sig(x, I_1..I_{m-1}) and the parameters gamma_1..gamma_{m-1}.  Works for arb or Jet entries.
    Raises Infeasible if some |gamma_j| > 1 for sure, Undecided if 1 - gamma_j^2 > 0 cannot be decided."""
    g0 = (-x).exp()
    # e_0..e_m : coefficients of exp(sum_{n<m} I_n z^n/n)   (so e_m = q_m(I), the part of [z^m] not containing I_m)
    e = [one]
    for n in range(1, m + 1):
        acc = zero
        for j in range(1, min(n, m - 1) + 1): acc = acc + I[j - 1] * e[n - j]      # n e_n = sum_j I_j e_{n-j}
        e.append(acc / n)
    # forward Schur algorithm on h = c_0..c_{m-1}:  h_{j+1} = (h_j - g_j) / (z (1 - g_j h_j))
    h = [g0 * e[i] for i in range(m)]
    gam = []; prod = one
    for j in range(m):
        g = h[0]; gam.append(g)
        if j >= 1:
            gv = _val(g)
            if abs(gv) > 1: raise Infeasible()
            w = 1 - gv * gv
            if not (w > 0): raise Undecided()
            prod = prod * (1 - g * g)
        if j == m - 1: break
        L = len(h) - 1
        num = h[1:]                                    # (h - g)/z, coefficients 0..L-1
        den = [1 - g * h[0]] + [-(g * h[i]) for i in range(1, L)]
        out = []
        for i in range(L):
            acc = num[i]
            for l in range(1, i + 1): acc = acc - den[l] * out[i - l]
            out.append(acc / den[0])
        h = out
    # backward: coefficient m of the Schur function with parameters gam[0..m-1] and next parameter t = sig
    f = [one * sig]
    for j in range(m - 1, -1, -1):
        g = gam[j]
        zf = [zero] + f
        L = len(zf)
        num = [g + zf[0]] + zf[1:]
        den = [1 + g * zf[0]] + [g * v for v in zf[1:]]
        out = []
        for i in range(L):
            acc = num[i]
            for l in range(1, i + 1): acc = acc - den[l] * out[i - l]
            out.append(acc / den[0])
        f = out
    Fv = (f[m] / g0 - e[m]) * (sig * m)
    return Fv, gam
from schur_poly import CENTRE
_CEN = {n: [(mon, [(Q(Fr(c)), i, j) for c, i, j in co]) for mon, co in ent] for n, ent in CENTRE.items()}
def centre(n, gam, S, K, zero):
    """C_n(gamma_1..gamma_{n-1}; x): explicit polynomial (schur_poly.py, generated exactly by sym_gen.py)"""
    if n == 1: return zero
    Sp = [None, S]; Kp = [None, K]
    tot = zero
    for mon, co in _CEN[n]:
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
def F_eval(m, sig, x, I, zero, one):
    """F_sig(x, I_1..I_{m-1}) = sig * C_m(gamma) + Sl_m(gamma) and gamma_1..gamma_{m-1}, where
    gamma_n = (I_n - C_n(gamma_<n)) / Sl_n,  Sl_n = 2 n sinh(x) prod_{j<n} (1 - gamma_j^2).  arb or Jet entries.
    Raises Infeasible if some |gamma_j| > 1 for sure, Undecided if 1 - gamma_j^2 > 0 cannot be decided."""
    S = x.sinh(); K = x.cosh()
    gam = []; prod = one
    for n in range(1, m):
        g = (I[n - 1] - centre(n, gam, S, K, zero)) / (2 * n * S * prod)
        gv = _val(g)
        if abs(gv) > 1: raise Infeasible()
        if not (1 - gv * gv > 0): raise Undecided()
        gam.append(g); prod = prod * (1 - g * g)
    Fv = centre(m, gam, S, K, zero) * sig + 2 * m * S * prod
    return Fv, gam
def F_point(m, sig, x, I):
    """ball enclosure of F_sig at a point (x, I given as Fractions or arb)"""
    xa = x if isinstance(x, arb) else arb(Q(x))
    Ia = [v if isinstance(v, arb) else arb(Q(v)) for v in I]
    return F_eval(m, sig, xa, Ia, arb(0), arb(1))[0]
def _ser_div(num, den):
    out = []
    for i in range(len(num)):
        acc = num[i]
        for l in range(1, i + 1): acc = acc - den[l] * out[i - l]
        out.append(acc / den[0])
    return out
def sliver_bound(m, sig, xb, Ib):
    """Upper bound (arb) of sig*I_m over all feasible points of a ball box that touches the feasibility boundary,
    or None.  Let j be the first index whose parameter enclosure G_j is not inside (-1,1).  Relaxation: all real Schur
    functions with gamma_0 = e^{-x}, gamma_1..gamma_{j-1} in their enclosures, gamma_j in G_j cap [-1,1], the rest free.
    The j-th Schur iterate is f_j = gamma_j + E,  E = (1-gamma_j^2) g,  g = z phi/(1 + gamma_j z phi) with phi Schur,
    g = sum_{i>=1} (-gamma_j)^(i-1) (z phi)^i,  each (z phi)^i is Schur and starts at z^i, so |[z^n] g| <= n and
    |[z^n] E| <= n * eps,  eps = sup (1 - gamma_j^2)."""
    zero = arb(0); one = arb(1)
    g0 = (-xb).exp()
    e = [one]
    for n in range(1, m + 1):
        acc = zero
        for i in range(1, min(n, m - 1) + 1): acc = acc + Ib[i - 1] * e[n - i]
        e.append(acc / n)
    h = [g0 * e[i] for i in range(m)]
    gam = []
    jbad = None
    for j in range(m):
        g = h[0]
        if j >= 1:
            if abs(g) > 1: return 'infeasible'
            if not (1 - g * g > 0): jbad = j; break
        gam.append(g)
        if j == m - 1: break
        L = len(h) - 1
        h = _ser_div(h[1:], [1 - g * h[0]] + [-(g * h[i]) for i in range(1, L)])
    if jbad is None: return None
    G = h[0]
    # gamma_j in G cap [-1,1]; eps >= 1 - gamma_j^2 on that set
    lo = G.lower(); hi = G.upper()                      # arb numbers
    one_ = arb(1)
    if lo > 1 or hi < -1: return 'infeasible'
    glo = lo if lo > -1 else -one_; ghi = hi if hi < 1 else one_
    if not (glo <= ghi): return None
    gj = glo.union(ghi)
    if glo > 0: eps = 1 - glo * glo
    elif ghi < 0: eps = 1 - ghi * ghi
    else: eps = one_
    eps = arb(eps.upper())
    # f_j = gamma_j + E, coefficients 0..m-j
    f = [gj] + [arb(0, 1) * (n * eps) for n in range(1, m - jbad + 1)]
    for j in range(jbad - 1, -1, -1):
        g = gam[j]; zf = [zero] + f
        f = _ser_div([g + zf[0]] + zf[1:], [1 + g * zf[0]] + [g * v for v in zf[1:]])
    # I_m = m [z^m] log(c/c_0)
    c = f; ee = [v / c[0] for v in c]; lg = [zero] * (m + 1)
    for n in range(1, m + 1):
        acc = n * ee[n]
        for i in range(1, n): acc = acc - i * lg[i] * ee[n - i]
        lg[n] = acc / n
    val = lg[m] * (m * sig)
    if not val.is_finite(): return None
    return arb(val.upper())
def enclose(m, sig, lo, hi):
    """(status, upper, grad).  status 'ok': upper (arb) bounds F_sig on the whole box (variables x, I_1..I_{m-1}) and
    grad is the list of gradient enclosures; 'infeasible': no feasible point; 'sliver': upper bounds sig*I_m on the
    feasible part (relaxation, see sliver_bound); 'undecided'."""
    n = m
    mids = [(a + b) / 2 for a, b in zip(lo, hi)]; rads = [(b - a) / 2 for a, b in zip(lo, hi)]
    balls = [arb(Q(c), Q(r)) for c, r in zip(mids, rads)]
    try:
        jets = [Jet.var(balls[i], i, n) for i in range(n)]
        Fj, gam = F_eval(m, sig, jets[0], jets[1:], Jet.const(0, n), Jet.const(1, n))
    except Infeasible: return 'infeasible', None, None
    except (Undecided, ZeroDivisionError):
        try: r = sliver_bound(m, sig, balls[0], balls[1:])
        except ZeroDivisionError: r = None
        if isinstance(r, str): return 'infeasible', None, None
        if r is None: return 'undecided', None, None
        return 'sliver', r, None
    up = arb(Fj.v.upper())
    try:
        Fm = F_point(m, sig, mids[0], mids[1:])
        mv = Fm
        for i in range(n):
            if rads[i] > 0: mv = mv + Fj.d[i] * arb(0, Q(rads[i]))
        mv = arb(mv.upper())
        if mv < up: up = mv
    except (Infeasible, Undecided, ZeroDivisionError): pass
    return 'ok', up, Fj.d
def prove_box(m, sig, x1, x2, Ilo, Ihi, thresh, maxboxes=200000, stats=None):
    """True iff PROVED:  sig*I_m < thresh for every real Schur function c = e^{-x} exp(sum I_n z^n/n) with x in [x1,x2]
    and I_n in [Ilo_n, Ihi_n] for n = 1..m-1.  Empty boxes are trivially true.  thresh: Fraction.
    False means 'not proved' (it is not a claim of failure).
    Branch and bound over (x, I_1..I_{m-1}); mean value form; monotonicity: if a partial derivative has a definite sign
    on a box on which F is defined everywhere, the supremum over the box is attained on the corresponding face."""
    if any(a > b for a, b in zip(Ilo, Ihi)) or x1 > x2: return True
    T = arb(Q(thresh))
    stack = [([Fr(x1)] + [Fr(v) for v in Ilo], [Fr(x2)] + [Fr(v) for v in Ihi])]
    scale = [Fr(4)] + [Fr(1, n) for n in range(1, m)]
    nb = 0
    while stack:
        lo, hi = stack.pop(); nb += 1
        if nb > maxboxes:
            if stats is not None: stats['boxes'] = nb
            return False
        done = False
        while True:
            st, up, grad = enclose(m, sig, lo, hi)
            if st == 'infeasible' or (up is not None and up < T): done = True; break
            if st != 'ok': break
            ch = False; lo = list(lo); hi = list(hi)
            for i in range(m):
                if lo[i] < hi[i]:
                    if grad[i] > 0: lo[i] = hi[i]; ch = True
                    elif grad[i] < 0: hi[i] = lo[i]; ch = True
            if not ch: break
            nb += 1
        if done: continue
        w = [(b - a) * s for a, b, s in zip(lo, hi, scale)]
        i = max(range(m), key=lambda t: w[t])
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
    # tests: (1) Boyd's family, (2) closed formula for m = 2, (3) explicit polynomials, (4) agreement with the float sup
    import numpy as np, itertools, time
    from schurf import Im_range, box_sup
    th = 1.3247179572447460260
    print('--- tightness at Boyd family x^(3m)+x^(2m)-1: F_sig(x, 0) = 2 m sinh x, and S_m = -m exactly')
    for m in (2, 3, 4, 5):
        P = np.zeros(3 * m + 1); P[0] = 1; P[m] = 1; P[-1] = -1
        r = np.roots(P); ins = r[abs(r) < 1]; out = r[abs(r) > 1]; x = float(np.sum(np.log(abs(out))))
        I = [float(np.sum(ins ** n - ins ** (-n)).real) for n in range(1, m + 1)]
        O = [float(np.sum(out ** n - out ** (-n)).real) for n in range(1, m + 1)]
        xf = Fr(x).limit_denominator(10**12)
        Fm = F_point(m, -1, xf, [Fr(0)] * (m - 1))
        print(' m', m, 'F_-(x,0) =', float(Fm.mid()), ' -I_m =', -I[-1], ' 2m sinh x =', 2 * m * np.sinh(x), ' -S_m =', -(I[-1] + O[-1]))
    print('--- m = 2 against the closed formulas  F_+ = 4 sinh x - I1^2 (1 + 2/(e^x+1)),  F_- = 4 sinh x + I1^2 tanh(x/2)')
    for x, I1 in ((0.39, 0.15), (0.3, -0.4), (0.2, 0.05)):
        fp = float(F_point(2, 1, Fr(x), [Fr(I1)]).mid()); fm = float(F_point(2, -1, Fr(x), [Fr(I1)]).mid())
        print('  x', x, 'I1', I1, fp, 4 * np.sinh(x) - I1**2 * (1 + 2 / (np.exp(x) + 1)), '|', fm, 4 * np.sinh(x) + I1**2 * np.tanh(x / 2))
    print('--- explicit polynomials: I_m must lie in [-F_-, F_+] computed from x, I_1..I_{m-1}')
    rng = np.random.default_rng(1); cnt = 0; viol = 0; tight = 1e9
    while cnt < 400:
        d = int(rng.integers(4, 12)); co = rng.integers(-1, 2, d + 1); co[0] = 1; co[-1] = rng.choice([-1, 1])
        r = np.roots(co)
        if np.min(abs(abs(r) - 1)) < 1e-3: continue
        ins = r[abs(r) < 1]; k = len(ins)
        if k < 2 or k > 5: continue
        x = -float(np.sum(np.log(abs(ins)))); cnt += 1
        I = [float(np.sum(ins ** n - ins ** (-n)).real) for n in range(1, k + 1)]
        for m in range(2, k + 1):
            try:
                fp = float(F_point(m, 1, Fr(x), [Fr(v) for v in I[:m - 1]]).mid()); fm = float(F_point(m, -1, Fr(x), [Fr(v) for v in I[:m - 1]]).mid())
            except Exception as ex:
                print('   exception', type(ex).__name__, co, m); viol += 1; continue
            if I[m - 1] > fp + 1e-7 or -I[m - 1] > fm + 1e-7: viol += 1; print('   VIOLATION', co, m, I[m - 1], -fm, fp)
            if m == k: tight = min(tight, min(abs(fp - I[m - 1]), abs(fm + I[m - 1])))
    print('  polynomials', cnt, 'violations', viol, '| for m = k the value I_k is an endpoint (Blaschke product of degree k): max distance to endpoint', tight)
    print('--- prove_box against the float sup (schurf.box_sup)')
    for m, x, B in ((3, 0.39, [0.15, 0.35]), (4, 0.38, [0.17, 0.38, 0.62]), (5, 0.37, [0.19, 0.42, 0.68, 0.97])):
        for sig in (1, -1):
            fs = box_sup(m, x, B, B, sig)[0]; t = time.time(); st = {}
            okhi = prove_box(m, sig, Fr(x) - Fr(1, 1000), Fr(x), [-Fr(b) for b in B], [Fr(b) for b in B], Fr(fs) + Fr(3, 1000), stats=st)
            if not okhi: print('   ', st)
            t1 = time.time() - t; st2 = {}
            oklo = prove_box(m, sig, Fr(x) - Fr(1, 1000), Fr(x), [-Fr(b) for b in B], [Fr(b) for b in B], Fr(fs) - Fr(3, 1000), stats=st2, maxboxes=3000)
            print('  m', m, 'sig', sig, 'float sup %.5f (2m sinh x = %.5f)' % (fs, 2 * m * np.sinh(x)), '| proved < sup+0.003:', okhi, st.get('boxes'), 'boxes %.1fs' % t1, '| proved < sup-0.003:', oklo)
