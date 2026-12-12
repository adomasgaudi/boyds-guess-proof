r"""BOYD-F-EFFECTIVE: explicit N(j) for Theorem F (run with %USERPROFILE%\.claude\math-venv\Scripts\python.exe).

For a non-reciprocal unit alpha of degree n >= N with j conjugates inside the unit circle and
c = n log house(alpha) <= B0, BOYD-F-EFFECTIVE.md section 2 proves, for |z| = r,
    log |g(z)| <= U_N(r),   g = P/P* in Z[[z]],  g(0) = +-1,  g(beta) = 0, |beta| <= rho0 = theta0^(-1/j)
    U_N(r) = c + (2c/N) * ( sqrt(N W_N) r/(1-r^2) + c r/(1-r)^2 ) + N E1(c/N, r)
    W_N    = 2c + 2((j-1) log(1+e^{c/N}) + log(1+e^{c/N}/theta0))
    E1(d,r)= log((1-r e^{-d})/(1-r e^{d})) - 2 d r/(1-r)
and (Lemma E)  sum g_m^2 r^{2m} >= L(r, rho0) := 1 + min{ sum x_m^2 r^{2m} : x_m in Z>=0, sum x_m rho0^m >= 1 }.
Parseval gives sum g_m^2 r^{2m} <= exp(2 U_N(r)); so L(r, rho0) > exp(2 U_N(r)) is a contradiction.

Part 1: L(r, rho) exact (DFS, exact rationals; rho rounded UP, which only lowers L).
Part 2: U_N(r) in Arb ball arithmetic; smallest N (to 2 significant figures, then exact bisection)
        with L > exp(2U) for some r on a grid; certificate printed.
"""
import sys, math
from fractions import Fraction as Fr
import flint

flint.ctx.prec = 120
arb = flint.arb
TH0 = arb('1.3247179572447460259609088544780973407344')   # real root of x^3 - x - 1
B0 = arb(3) / 2 * TH0.log()


def th0_lo():
    return Fr(13247179572447, 10 ** 13)                     # < theta0


def rho_up(j):
    """rational upper bound for theta0^(-1/j)."""
    x = (arb(1) / TH0) ** (arb(1) / j)
    hi = float(x.upper()) + 1e-15
    f = Fr(hi).limit_denominator(10 ** 12)
    while f < Fr(float(x.upper())) or arb(f.numerator) / f.denominator < x:
        f += Fr(1, 10 ** 12)
    assert not (arb(f.numerator) / f.denominator < x)
    return f


def L_exact(r, rho, verbose=False):
    """1 + min sum x_m^2 r^{2m} s.t. sum x_m rho^m >= 1, x_m >= 0 integers. r, rho Fractions, rho < r^2."""
    r2 = r * r
    q = r2 / rho
    assert q > 1
    # greedy incumbent
    best = [None, None]

    def dfs(m, v, cost, xs):
        # remaining value v > 0 to supply from indices >= m; lower bound cost + v*q^m (x^2 >= x, ratio grows)
        if v <= 0:
            if best[0] is None or cost < best[0]:
                best[0], best[1] = cost, list(xs)
            return
        rm = rho ** m
        r2m = r2 ** m
        if best[0] is not None and cost + v * (r2m / rm) >= best[0]:
            return
        xmax = -(-v // rm)  # ceil(v/rho^m)
        xmax = int(xmax)
        for x in range(xmax, -1, -1):
            c2 = cost + x * x * r2m
            if best[0] is not None and c2 >= best[0]:
                continue
            xs.append((m, x)) if x else None
            dfs(m + 1, v - x * rm, c2, xs)
            if x:
                xs.pop()

    sys.setrecursionlimit(100000)
    dfs(1, Fr(1), Fr(0), [])
    return 1 + best[0], best[1]


def L_float(r, rho):
    r2 = r * r; q = r2 / rho
    best = [float('inf')]

    def dfs(m, v, cost):
        if v <= 1e-15:
            best[0] = min(best[0], cost); return
        rm, r2m = rho ** m, r2 ** m
        if cost + v * (r2m / rm) >= best[0]:
            return
        for x in range(int(math.ceil(v / rm)), -1, -1):
            c2 = cost + x * x * r2m
            if c2 < best[0]:
                dfs(m + 1, v - x * rm, c2)
    sys.setrecursionlimit(100000)
    dfs(1, 1.0, 0.0)
    return 1 + best[0]


def U(N, r, j, c=None):
    """'sup' bound (section 2, Steps A-D with the pointwise estimate): log|g| <= U on |z| = r."""
    c = B0 if c is None else c
    r = arb(r.numerator) / r.denominator if isinstance(r, Fr) else arb(r)
    R = (c / N).exp()
    assert (r * R < 1)
    W = 2 * c + 2 * ((j - 1) * (1 + R).log() + (1 + R / TH0).log())
    d = c / N
    E1 = ((1 - r * (-d).exp()) / (1 - r * d.exp())).log() - 2 * d * r / (1 - r)
    return c + (2 * c / N) * ((N * W).sqrt() * r / (1 - r * r) + c * r / (1 - r) ** 2) + N * E1, W


def W_refined(N, j, c, rho):
    """Step A with the self-improving cross term for the smallest inside root (|beta| <= rho)."""
    R = (c / N).exp()
    rho = arb(rho.numerator) / rho.denominator
    assert rho * R < 1
    ell = (-(1 - rho * rho).log()).sqrt()
    d = c / N
    kap = N * ((1 - rho * (-d).exp()) / (1 - rho * d.exp())).log()     # >= 2 n sum_k rho^k sinh(k c/n)/k
    a = 2 * N * c + 2 * kap + 2 * N * (j - 1) * (1 + R).log()
    sX = ell + (ell * ell + a).sqrt()
    return sX * sX / N


def mu(r):
    """max_{k >= 1} k^2 r^{2k} (exact integer maximiser, Arb value)."""
    kstar = -1 / r.log()
    k0 = max(1, int(float(kstar.mid())) - 2)
    return max([arb(k) ** 2 * r ** (2 * k) for k in range(k0, k0 + 6)], key=lambda v: float(v.mid())), k0


def logS(N, r, j, mode="lm", c=None):
    """upper bound for log sum_m g_m^2 r^{2m}  (mode 'sup': 2U; mode 'lm': Lebedev-Milin, section 3)."""
    c = B0 if c is None else c
    if mode == "sup":
        u, W = U(N, r, j, c)
        return 2 * u, W
    rr = arb(r.numerator) / r.denominator
    R = (c / N).exp()
    assert rr * R < 1
    Wc = 2 * c + 2 * ((j - 1) * (1 + R).log() + (1 + R / TH0).log())
    W = Wc
    if mode == "lm":
        Wr = W_refined(N, j, c, rho_up(j))
        W = Wr if Wr < Wc else Wc          # both are valid upper bounds; arb '<' is certain-only
    d = c / N
    E1 = ((1 - rr * (-d).exp()) / (1 - rr * d.exp())).log() - 2 * d * rr / (1 - rr)
    x = rr * rr
    m, k0 = mu(rr)
    # check the maximiser is interior to the window (k^2 x^k unimodal in k)
    s3 = x * (1 + 4 * x + x * x) / (1 - x) ** 4                 # sum k^3 x^k
    D = (4 * c * c / (arb(N) ** 2)) * ((m * N * W).sqrt() + c * s3.sqrt()) ** 2
    return 2 * c + 2 * N * E1 + D, W


MODE = "lm"


def works(N, r, j, Lval):
    rr = arb(r.numerator) / r.denominator
    if not (rr * (B0 / N).exp() < 1):
        return False, None
    if MODE == "lm" and not (arb(rho_up(j).numerator) / rho_up(j).denominator * (B0 / N).exp() < 1):
        return False, None
    ls, _ = logS(N, r, j, MODE)
    e = ls.exp()
    return e < arb(Lval.numerator) / Lval.denominator, e


def main():
    print("B0 =", B0, " theta0 =", TH0)
    global MODE
    args = sys.argv[1:]
    if args and args[0] in ("sup", "lm", "lmcrude"):
        MODE = args.pop(0)
    print("mode:", MODE)
    js = [int(a) for a in args] or [1, 2, 3, 4]
    for j in js:
        rho = rho_up(j)
        print(f"\n== j = {j}: rho0 = theta0^(-1/{j}) <= {float(rho):.12f} ==")
        # scan r on a grid; for each r the smallest N with L > exp(2U) (U decreasing in N)
        best = None
        rlo = math.sqrt(float(rho)) + 1e-3
        grid = [Fr(round(1000 * (rlo + (0.9995 - rlo) * t / 60))) / 1000 for t in range(61)]
        grid = sorted(set(g for g in grid if g * g > rho and g < 1))
        for r in grid:
            Lf = L_float(float(r), float(rho))
            if Lf < 2.3247:
                continue
            Lv, sol = Fr(Lf * (1 - 1e-9)).limit_denominator(10 ** 9), None   # scan value; certified below
            # e^{2U} -> e^{2c} as N -> inf; need Lv > e^{2 B0}
            if not (arb(Lv.numerator) / Lv.denominator > (2 * B0).exp()):
                continue
            lo, hi = 10, 10
            while not works(hi, r, j, Lv)[0]:
                hi *= 2
                if hi > 10 ** 16:
                    break
            if hi > 10 ** 16:
                continue
            lo = hi // 2
            while hi - lo > 1:
                mid = (lo + hi) // 2
                if works(mid, r, j, Lv)[0]:
                    hi = mid
                else:
                    lo = mid
            if best is None or hi < best[0]:
                best = (hi, r, Lv, sol)
        if best is None:
            print("  no r on the grid works")
            continue
        N, r, Lv, sol = best
        Lv, sol = L_exact(r, rho)                       # exact rational L for the chosen r
        while not works(N, r, j, Lv)[0]:
            N += 1
        ok, e = works(N, r, j, Lv)
        okm, em = works(N - 1, r, j, Lv)
        _, W = logS(N, r, j, MODE)
        print(f"  best r = {r} = {float(r)}; L(r,rho0) = {float(Lv):.9f}, optimal x = {sol}")
        print(f"  N(j) = {N}: exp(2U_N) = {e}  < L : {ok};  W_N = {W}")
        print(f"  (at N-1: exp(2U) = {em}, works = {okm})")
        print(f"  ln N = {math.log(N):.3f}, N = {N:.4e}", flush=True)


if __name__ == "__main__":
    main()
