r"""BOYD-N2: sharper explicit N(j) for Theorem F (math venv python; run from explore/).

Improvements over boyd-f-eff-bound.py (BOYD-F-EFFECTIVE.md), each proved in BOYD-N2.md:
  (1) case split on how many inside roots have modulus >= t  (m = 0..j-1):
        - the j-m small roots have product <= 1/(theta0 t^m), so min|beta| <= rho_m = (theta0 t^m)^(-1/(j-m));
        - cross terms of the resultant identity: refined (self-improving) bound for every small root,
          crude log(1+R) only for the m big ones.
  (2) damped Poisson comparison (Step C'): sum_i delta_i P(z,phi_i) <= (c/n)(1+eps)^2 sum_i P(z/rho_i, phi_i),
      which uses the damped moments T_k directly; the old (Minkowski) bound is kept and the min is used.
  (3) finer r grid, per case.
Usage:  python boyd-n2-bound.py 2 [t1 t2 ...]     (j, then candidate thresholds t)
"""
import sys, math
from fractions import Fraction as Fr
import flint
import importlib.util

spec = importlib.util.spec_from_file_location("eff", "boyd-f-eff-bound.py")
eff = importlib.util.module_from_spec(spec); spec.loader.exec_module(eff)

flint.ctx.prec = 120
arb = flint.arb
TH0, B0 = eff.TH0, eff.B0


def A(f):
    return arb(f.numerator) / f.denominator


def rho_case(j, m, t):
    """rational upper bound for min(theta0^(-1/j), (theta0 t^m)^(-1/(j-m)))."""
    x = (1 / (TH0 * A(t) ** m)) ** (arb(1) / (j - m))
    y = (1 / TH0) ** (arb(1) / j)
    z = x if float(x.upper()) < float(y.upper()) else y
    f = Fr(float(z.upper())).limit_denominator(10 ** 12) + Fr(1, 10 ** 12)
    assert not (A(f) < z)
    return f


def ell(rho):
    return (-(1 - rho * rho).log()).sqrt()


def kap(N, c, rho):
    d = c / N
    return N * ((1 - rho * (-d).exp()) / (1 - rho * d.exp())).log()


def W_case(N, j, m, c, rho_m, t):
    """n W >= X = sum|T_k|^2/k in case m (m roots with |beta| >= t; the others < t, min <= rho_m)."""
    R = (c / N).exp()
    rm, tt = A(rho_m), A(t)
    assert rm * R < 1 and (j - m - 1 == 0 or tt * R < 1)
    L1 = ell(rm) + (j - m - 1) * (ell(tt) if j - m - 1 else 0)
    a = 2 * N * c + 2 * kap(N, c, rm) + (2 * (j - m - 1) * kap(N, c, tt) if j - m - 1 else 0) + 2 * N * m * (1 + R).log()
    sX = L1 + (L1 * L1 + a).sqrt()
    W = sX * sX / N
    if m >= 1:   # also valid: everything crude except nothing -> keep old vertex bound as alternative
        Wc = 2 * c + 2 * ((j - 1) * (1 + R).log() + (1 + R / TH0).log())
        if Wc < W:
            W = Wc
    return W


def logS_case(N, r, j, m, rho_m, t, c=None):
    c = B0 if c is None else c
    rr = A(r)
    R = (c / N).exp()
    if not (rr * R < 1):
        return None
    W = W_case(N, j, m, c, rho_m, t)
    d = c / N
    E1 = ((1 - rr * (-d).exp()) / (1 - rr * d.exp())).log() - 2 * d * rr / (1 - rr)
    x = rr * rr
    mu, _ = eff.mu(rr)
    s3 = x * (1 + 4 * x + x * x) / (1 - x) ** 4
    # (a) Minkowski version (BOYD-F-EFFECTIVE Step D)
    Da = (4 * c * c / (arb(N) ** 2)) * ((mu * N * W).sqrt() + c * s3.sqrt()) ** 2
    la = 2 * c + 2 * N * E1 + Da
    # (b) damped-Poisson version (BOYD-N2 Step C')
    eps = rr * (1 - (-d).exp()) / (1 - rr)
    q = (1 + eps) ** 2
    lb = 2 * c * q + 2 * N * E1 + 4 * c * c * q * q * mu * W / N
    return (la if la < lb else lb), W


def L_float(r, rho):
    return eff.L_float(r, rho)


def N_for(j, m, rho_m, t, r, Lv, lo=10):
    """smallest N (by doubling + bisection; logS is non-increasing in N) with exp(logS) < Lv."""
    def ok(N):
        R = (B0 / N).exp()
        if not (A(rho_m) * R < 1) or (j - m - 1 > 0 and not (A(t) * R < 1)):
            return False
        v = logS_case(N, r, j, m, rho_m, t)
        return v is not None and v[0].exp() < A(Lv)
    hi = lo
    while not ok(hi):
        hi *= 2
        if hi > 10 ** 9:
            return None
    lo = hi // 2
    while hi - lo > 1:
        mid = (lo + hi) // 2
        if ok(mid):
            hi = mid
        else:
            lo = mid
    return hi


def best_case(j, m, t, ngrid=160):
    rho_m = rho_case(j, m, t)
    rl = math.sqrt(float(rho_m)) + 5e-4
    best = None
    for i in range(ngrid + 1):
        r = Fr(round(10 ** 4 * (rl + (0.9995 - rl) * i / ngrid)), 10 ** 4)
        if r * r <= rho_m or r >= 1:
            continue
        Lf = L_float(float(r), float(rho_m))
        if Lf < 2.3248:
            continue
        N = N_for(j, m, rho_m, t, r, Fr(Lf * (1 - 1e-9)).limit_denominator(10 ** 9))
        if N is not None and (best is None or N < best[0]):
            best = (N, r)
    if best is None:
        return None
    N, r = best
    Lv, sol = eff.L_exact(r, rho_m)          # exact rational, certify
    N2 = N_for(j, m, rho_m, t, r, Lv, lo=max(10, N // 2))
    return N2, r, Lv, sol, rho_m


def main():
    j = int(sys.argv[1]) if len(sys.argv) > 1 else 2
    ts = [Fr(a) for a in sys.argv[2:]] or [Fr(95, 100)]
    print(f"j = {j}; B0 = {B0}")
    overall = None
    for t in ts:
        res = []
        for m in range(j):
            if m >= 1 and not (A(t) ** j * TH0 < 1) and False:
                pass
            b = best_case(j, m, t)
            res.append((m, b))
            if b is None:
                print(f"  t={t} case m={m}: no r works", flush=True)
            else:
                N2, r, Lv, sol, rho_m = b
                ls, W = logS_case(N2, r, j, m, rho_m, t)
                print(f"  t={float(t)} case m={m}: rho_m={float(rho_m):.6f} r={r}={float(r)} L={float(Lv):.6f} x={sol} "
                      f"N={N2}  exp(logS)={float(ls.exp().upper()):.7f}  W={float(W.mid()):.4f}", flush=True)
        # case m = j (all j roots >= t) is impossible iff t^j > 1/theta0
        assert A(t) ** j * TH0 > 1, "t too small: case m = j not excluded"
        if all(b is not None for _, b in res):
            Nt = max(b[0] for _, b in res)
            print(f"  ==> t = {t}: N({j}) <= {Nt}", flush=True)
            if overall is None or Nt < overall[0]:
                overall = (Nt, t)
    if overall:
        print(f"BEST: N({j}) <= {overall[0]} at t = {overall[1]}")


if __name__ == "__main__":
    main()
