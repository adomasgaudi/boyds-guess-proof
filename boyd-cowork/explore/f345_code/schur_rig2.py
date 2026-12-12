from flint import arb, fmpq
from fractions import Fraction as Fr
from schur_rig import Jet, Q, ipow
from schur_poly import CENTRE
def _conv(ent): return [(mon, [(Q(Fr(c)), i, j) for c, i, j in co]) for mon, co in ent]
_FULL = {n: _conv(ent) for n, ent in CENTRE.items()}
_SPLIT = {}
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
