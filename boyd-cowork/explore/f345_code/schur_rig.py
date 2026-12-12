from flint import arb, fmpq, ctx
from fractions import Fraction as Fr
ctx.prec = 64
def Q(v):
    v = Fr(v); return fmpq(v.numerator, v.denominator)
def ipow(v, n):
    if n == 0: return arb(1)
    if n == 1: return v
    sq = v * v
    if not (sq >= 0): sq = arb(0).union(arb(sq.upper()))
    r = arb(1)
    for _ in range(n // 2): r = r * sq
    return r * v if n % 2 else r
class Jet:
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
