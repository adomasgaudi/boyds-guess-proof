r"""BOYD-F-EFFECTIVE sanity checks [Computed] (math venv python).

1. Lebedev-Milin  sum|b_k|^2 <= exp(sum k|a_k|^2)  on random analytic f (truncated series).
2. For actual non-reciprocal units alpha with j = 2 (irreducible non-cyclotomic factors of z^n + Q(z)),
   compare each inequality of the chain with its true value, using c = n log house(alpha):
     X = sum_k |T_k|^2/k  vs  n W (crude and refined),
     sum_m g_m^2 r^{2m} (g = P/P*, exact integer series)  vs  exp(logS(n, r, j, c)).
3. L(r, rho) (Lemma E) against brute force over x_m in {0,1,2}, m <= 30.
"""
import math, cmath, random, itertools, sys
import flint
sys.path.insert(0, '.')
import importlib.util
spec = importlib.util.spec_from_file_location("eff", "boyd-f-eff-bound.py")
eff = importlib.util.module_from_spec(spec); spec.loader.exec_module(eff)
from fractions import Fraction as Fr

arb = flint.arb


def lebedev_milin():
    print("== 1. Lebedev-Milin on random f ==")
    random.seed(1)
    worst = 0
    for trial in range(300):
        K = random.randint(1, 30)
        scale = random.choice([0.1, 0.5, 1.0, 2.0])
        a = [0j] + [complex(random.gauss(0, 1), random.gauss(0, 1)) * scale / (k ** random.choice([0.5, 1, 1.5])) for k in range(1, K + 1)]
        # b = coefficients of exp(f), recursion k b_k = sum m a_m b_{k-m}
        T = 400
        b = [1 + 0j] + [0j] * T
        for k in range(1, T + 1):
            b[k] = sum(m * a[m] * b[k - m] for m in range(1, min(k, K) + 1)) / k
        lhs = sum(abs(x) ** 2 for x in b)
        rhs = math.exp(sum(k * abs(a[k]) ** 2 for k in range(1, K + 1)))
        if lhs > rhs * (1 + 1e-9):
            print("  VIOLATION?", lhs, rhs, "(may be truncation)")
        worst = max(worst, lhs / rhs)
    print(f"  300 random f: max lhs/rhs = {worst:.4f} (<= 1 expected)")


def nonrecip_factors(coeffs):
    p = flint.fmpz_poly(coeffs)
    _, fac = p.factor()
    out = []
    for f, e in fac:
        cs = [int(x) for x in f.coeffs()]
        if cs != cs[::-1] and cs != [-x for x in cs[::-1]] and f.degree() > 0:
            out.append(cs)
    return out


def series_ratio(P, Pstar, M):
    """g = P/P* as integer series (P*(0) = 1), first M coefficients."""
    g = [0] * M
    for m in range(M):
        s = P[m] if m < len(P) else 0
        for i in range(1, min(m, len(Pstar) - 1) + 1):
            s -= Pstar[i] * g[m - i]
        g[m] = s  # Pstar[0] == 1
    return g


def chain(Pc, label):
    n = len(Pc) - 1
    if abs(Pc[0]) != 1 or Pc[-1] != 1:
        if Pc[-1] == -1:
            Pc = [-x for x in Pc]
        else:
            return
    if abs(Pc[0]) != 1:
        return
    rts = [complex(float(z.real.mid()), float(z.imag.mid())) for z, m in flint.fmpz_poly(Pc).complex_roots() for _ in range(m)]
    out = [z for z in rts if abs(z) > 1]
    ins = [z for z in rts if abs(z) < 1]
    j = len(ins)
    house = max(abs(z) for z in rts)
    c = n * math.log(house)
    logM = sum(math.log(abs(z)) for z in out)
    # X = sum_k |T_k|^2 / k, T_k = sum_out alpha^{-k}
    X, k = 0.0, 1
    while True:
        Tk = sum(z ** (-k) for z in out)
        X += abs(Tk) ** 2 / k
        if house ** (-2 * k) * len(out) ** 2 / k < 1e-12 * max(X, 1) and k > 5 * n:
            break
        k += 1
    # resultant check: log|Res| = sum_{i,l} log|1 - a_i a_l| >= 0
    logres = sum(math.log(abs(1 - a * b)) for a in rts for b in rts)
    cA = arb(repr(c))
    R = math.exp(c / n)
    Wcrude = 2 * c + 2 * ((j - 1) * math.log(1 + R) + math.log(1 + R / 1.3247179572447))
    try:
        Wref = float(eff.W_refined(n, j, cA, eff.rho_up(j)).mid())
    except AssertionError:
        Wref = float('nan')
    print(f"  {label}: n={n} j={j} c={c:.4f} logM={logM:.4f} log|Res|={logres:.3f}  X/n={X / n:.4f}  W_crude={Wcrude:.4f}  W_ref={Wref:.4f}")
    Pstar = Pc[::-1]
    if Pstar[0] == -1:
        # P(0) = -1: P* = z^n P(1/z) has constant term 1 automatically (P monic); keep as is
        pass
    assert Pstar[0] == 1
    for r in (0.9, 0.95, 0.977):
        if r * R >= 1:
            continue
        Mterms = int(60 / -math.log(r * R)) + 10
        g = series_ratio(Pc, Pstar, Mterms)
        S = sum(float(x) ** 2 * r ** (2 * m) for m, x in enumerate(g))
        ls_true = math.log(S)
        try:
            lsb, _ = eff.logS(n, Fr(r).limit_denominator(1000), j, "lm", cA)
            lsb = float(lsb.mid())
        except AssertionError:
            lsb = float('nan')
        flag = "OK" if ls_true <= lsb + 1e-9 else ("n/a" if lsb != lsb else "FAIL")
        print(f"     r={r}: log sum g^2 r^2m = {ls_true:.4f}  <= bound {lsb:.4f}  {flag}")


def chains():
    print("== 2. inequality chain on actual j = 2 (and j = 1) units ==")
    fams = [("z^n + 1 - z^2 - z^4", [1, 0, -1, 0, -1]), ("z^n + 1 + z - z^2", [1, 1, -1]),
            ("z^n - z^2 - 1 (j=2?)", [-1, 0, -1]), ("z^n + 1 - z^6 - z^8", [1, 0, 0, 0, 0, 0, -1, 0, -1])]
    for name, Q in fams:
        for n in (30, 60, 120):
            coeffs = Q + [0] * (n + 1 - len(Q))
            coeffs[n] += 1
            for f in nonrecip_factors(coeffs):
                if len(f) - 1 >= 10:
                    chain(f, name)
    # the j = 2 extremal family x^{3m} + x^{2m} - 1 (j = m, c = B0): check j = 2 at m = 2
    chain([-1, 0, 0, 0, 1, 0, 1], "x^6 + x^4 - 1 (c = B0, j = 2)")


def lemma_E():
    print("== 3. Lemma E (L(r, rho)) vs brute force ==")
    for r, rho in [(Fr(95, 100), Fr(87, 100)), (Fr(977, 1000), Fr(868837, 10 ** 6)), (Fr(948, 1000), Fr(754878, 10 ** 6))]:
        L, sol = eff.L_exact(r, rho)
        best = None
        rf, pf = float(r), float(rho)
        idx = list(range(1, 31))
        for k in (1, 2, 3):
            for S in itertools.combinations(idx, k):
                for xs in itertools.product((1, 2), repeat=k):
                    if sum(x * pf ** m for x, m in zip(xs, S)) >= 1:
                        cst = 1 + sum(x * x * rf ** (2 * m) for x, m in zip(xs, S))
                        if best is None or cst < best[0]:
                            best = (cst, S, xs)
        print(f"  r={float(r)}, rho={float(rho)}: L_exact={float(L):.6f} {sol}; brute(<=3 terms, x<=2, m<=30) = {best[0]:.6f} {best[1:]}")


if __name__ == "__main__":
    lebedev_milin()
    lemma_E()
    chains()
