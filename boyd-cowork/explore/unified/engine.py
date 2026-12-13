# Unified engine (AI-written, unrefereed).  Soundness argument: README.md section 1.
from fractions import Fraction as Fr
from flint import arb, fmpq, ctx
ctx.prec = 64
def Q(v): v = Fr(v); return fmpq(v.numerator, v.denominator)
def ball(a, b): return arb(Q((a + b) / 2), Q((b - a) / 2))          # contains [a, b]
def up(t): return arb(t.upper())
def ipow(v, n):                                                       # v^n; arb's ** gives nan on balls containing 0
    r = arb(1); sq = v * v
    if not (sq >= 0): sq = arb(0).union(arb(sq.upper()))
    for _ in range(n // 2): r = r * sq
    return r * v if n % 2 else r
class Jet:                                                            # value and gradient, forward-mode AD on balls
    __slots__ = ('v', 'd')
    def __init__(s, v, d): s.v, s.d = v, d
    def _c(s, o): return o if isinstance(o, Jet) else Jet(arb(o), [arb(0)] * len(s.d))
    def __add__(s, o): o = s._c(o); return Jet(s.v + o.v, [a + b for a, b in zip(s.d, o.d)])
    __radd__ = __add__
    def __neg__(s): return Jet(-s.v, [-a for a in s.d])
    def __sub__(s, o): return s + (-s._c(o))
    def __rsub__(s, o): return s._c(o) - s
    def __mul__(s, o): o = s._c(o); return Jet(s.v * o.v, [a * o.v + s.v * b for a, b in zip(s.d, o.d)])
    __rmul__ = __mul__
    def __truediv__(s, o): o = s._c(o); q = s.v / o.v; return Jet(q, [(a - q * b) / o.v for a, b in zip(s.d, o.d)])
    def __rtruediv__(s, o): return s._c(o) / s
    def pw(s, n): return s if n == 1 else Jet(ipow(s.v, n), [n * ipow(s.v, n - 1) * a for a in s.d])
    def sinh(s): c = s.v.cosh(); return Jet(s.v.sinh(), [c * a for a in s.d])
    def cosh(s): c = s.v.sinh(); return Jet(s.v.cosh(), [c * a for a in s.d])
def jets(lo, hi): n = len(lo); return [Jet(ball(a, b), [arb(int(i == j)) for j in range(n)]) for i, (a, b) in enumerate(zip(lo, hi))]
def mean_value_up(F, lo, hi):
    """upper bound of F over the box: min of the ball value and the mean-value form.  F maps a list of (Jet or arb) to Jet/arb."""
    J = F(jets(lo, hi)); u = up(J.v)
    try: m = F([arb(Q((a + b) / 2)) for a, b in zip(lo, hi)])
    except ZeroDivisionError: return u, J
    for g, a, b in zip(J.d, lo, hi):
        if b > a: m = m + g * arb(0, Q((b - a) / 2))
    m = up(m) if m.is_finite() else u
    return (m if m < u else u), J
def prove(enc, lo, hi, contract=None, weight=None, minw=Fr(1, 10**8), maxboxes=10**6, stats=None):
    """True iff proved (README.md section 1).  enc(lo, hi) -> True when the box is closed.  contract(lo, hi) -> sub-box
    containing every feasible point, or None if there is none.  weight(lo, hi) -> list of split priorities (default: width)."""
    stack = [(list(map(Fr, lo)), list(map(Fr, hi)))]; nb = 0
    while stack:
        lo, hi = stack.pop(); nb += 1
        if nb > maxboxes: break
        if contract is not None:
            r = contract(lo, hi)
            if r is None: continue
            lo, hi = r
        if enc(lo, hi): continue
        w = weight(lo, hi) if weight else [b - a for a, b in zip(lo, hi)]
        i = max((t for t in range(len(lo)) if hi[t] > lo[t]), key=lambda t: w[t], default=None)
        if i is None or hi[i] - lo[i] < minw: break
        mid = (lo[i] + hi[i]) / 2
        if mid.denominator > 10**12:
            m2 = mid.limit_denominator(10**12)
            if lo[i] < m2 < hi[i]: mid = m2
        h2 = list(hi); h2[i] = mid; l2 = list(lo); l2[i] = mid
        stack += [(lo, h2), (l2, hi)]
    else:
        if stats is not None: stats['boxes'] = stats.get('boxes', 0) + nb
        return True
    if stats is not None: stats['boxes'] = stats.get('boxes', 0) + nb; stats['stuck'] = ([float(v) for v in lo], [float(v) for v in hi])
    return False
