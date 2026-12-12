r"""BOYD-S-J2 checks (run with the math venv: %USERPROFILE%\.claude\math-venv\Scripts\python.exe).

Part A: Garth 2003 Table 2 (the 10 smallest known complex Pisot numbers): for w with minimal
        polynomial P, alpha = 1/w has minimal polynomial P* (reversal), j = 2 conjugates inside.
        Check Conjecture S at j = 2 (M >= theta0^{3(n-2)/(2n)}) and Boyd (n log house >= B0).
Part B: families z^n + Q(z): j stays fixed, n log house(alpha) -> log max_{|z|=1} |Q|
        (sanity check of Theorem F, the limit theorem in BOYD-S-J2.md section 3).
Part C: small search for the asymptotic constant kappa_2 = min log||Q||_inf over Q in Z[z],
        Q(0) = +-1, |Q| >= 1 on |z| = 1, 1 or 2 zeros in |z| < 1.
All root data from FLINT/Arb ball arithmetic (certified enclosures); sup norms on a grid with a
Lipschitz correction (printed as an interval).
"""
import math, itertools, sys
import flint

flint.ctx.prec = 200
TH0 = 1.324717957244746025960908854
B0 = 1.5 * math.log(TH0)


def roots(coeffs_low_high):
    p = flint.fmpz_poly(coeffs_low_high)
    out = []
    for r, m in p.complex_roots():
        out += [r] * m
    return out


def absf(r):
    a = abs(r)
    return float(a.mid()), float(a.rad())


def irreducible(coeffs):
    p = flint.fmpz_poly(coeffs)
    c, fac = p.factor()
    return len(fac) == 1 and fac[0][1] == 1


def supnorm(coeffs, N=1 << 14):
    """max_{|z|=1}|Q| on N grid points, plus Lipschitz bound -> [lo, hi]."""
    L = sum(k * abs(a) for k, a in enumerate(coeffs))
    best, worst = 0.0, 1e9
    for t in range(N):
        z = complex(math.cos(2 * math.pi * t / N), math.sin(2 * math.pi * t / N))
        v = abs(sum(a * z ** k for k, a in enumerate(coeffs)))
        best = max(best, v)
        worst = min(worst, v)
    h = math.pi / N  # half grid step in angle
    return best, best + L * h, worst, worst - L * h


def partA():
    print("== Part A: Garth 2003 Table 2, alpha = 1/w, j = 2 ==")
    table = [  # |theta| as printed, P(z) low -> high
        (1.1509, [1, 0, -1, 1]),
        (1.1509, [1, 0, -1, 0, 0, 0, 1]),
        (1.1617, [1, -1, 0, 1, -1, 1]),
        (1.1661, [1, 1, 0, -1, -1, 0, 1]),
        (1.1679, [1, 0, -1, 0, 0, -1]),
        (1.1744, [1, 0, 0, 0, 0, 0, -1, 1]),
        (1.1748, [1, 0, 0, 0, 0, 0, -1, 0, -1]),
        (1.1822, [1, 0, 0, 0, 0, -1, 1]),
        (1.1837, [1, 0, 0, -1, 1]),
        (1.1837, [1, 1, 0, 0, 1]),
    ]
    print(" |w|(Garth)  n  irr  #out  |w|(ball)      M=|w|^2   S-threshold  S-margin   n*log house(1/w)  Boyd-margin")
    for mod, P in table:
        n = len(P) - 1
        rs = roots(P)
        mods = [absf(r) for r in rs]
        out = [m for m in mods if m[0] - m[1] > 1]
        ins = [m for m in mods if m[0] + m[1] < 1]
        assert len(out) + len(ins) == n, "root too close to circle"
        w = max(m[0] for m in out)
        M = 1.0
        for m in out:
            M *= m[0]
        thr = TH0 ** (3 * (n - 2) / (2 * n))
        house_alpha = 1 / min(m[0] for m in ins)  # alpha = 1/w: outside roots of alpha = 1/(inside roots of P)
        c = n * math.log(house_alpha)
        print(f" {mod:.4f}  {n:3d}  {str(irreducible(P)):5s} {len(out):3d}  {w:.10f}  {M:.8f}  {thr:.8f}  {math.log(M)-math.log(thr):+.6f}  {c:.6f}  {c-B0:+.6f}")


def j_and_c(coeffs):
    n = len(coeffs) - 1
    rs = roots(coeffs)
    mods = [absf(r) for r in rs]
    ins = sum(1 for m in mods if m[0] + m[1] < 1)
    on = sum(1 for m in mods if m[0] - m[1] <= 1 <= m[0] + m[1])
    house = max(m[0] for m in mods)
    return ins, on, n * math.log(house)


def partB():
    print("\n== Part B: families alpha = root of z^n + Q(z) ==")
    fams = {
        "Q=1+z-z^3 (zeros: theta0 out, pair 0.869 in)": [1, 1, 0, -1],
        "Q=1+z-z^2 (zero -0.618 in)": [1, 1, -1],
        "Q=1-z^2-z^4 (zeros +-0.786 in)": [1, 0, -1, 0, -1],
    }
    for name, Q in fams.items():
        lo, hi, mn, mnlo = supnorm(Q)
        print(f" {name}: log||Q||_inf in [{math.log(lo):.6f}, {math.log(hi):.6f}], min|Q| on circle ~ {mn:.4f}")
        for n in (12, 24, 48, 96, 160):
            P = Q + [0] * (n - len(Q)) + [1]
            j, on, c = j_and_c(P)
            print(f"   n={n:4d} irreducible={irreducible(P)!s:5s} inside={j} on-circle-undecided={on} n*log house={c:.6f}")


def partC(maxdeg=9):
    print(f"\n== Part C: min ||Q||_inf, Q in Z[z], coeffs in {{-1,0,1}}, deg <= {maxdeg}, Q(0)=1, |Q|>=1 on circle, 1..2 zeros inside ==")
    best = []
    for d in range(1, maxdeg + 1):
        for tail in itertools.product((-1, 0, 1), repeat=d - 1):
            for lead in (-1, 1):
                Q = [1] + list(tail) + [lead]
                # cheap filter on a coarse grid
                N = 256
                vals = []
                for t in range(N):
                    z = complex(math.cos(2 * math.pi * t / N), math.sin(2 * math.pi * t / N))
                    vals.append(abs(sum(a * z ** k for k, a in enumerate(Q))))
                if min(vals) < 0.95 or max(vals) > 2.6:
                    continue
                rs = roots(Q)
                mods = [absf(r) for r in rs]
                ins = sum(1 for m in mods if m[0] + m[1] < 1)
                if not (1 <= ins <= 2):
                    continue
                lo, hi, mn, mnlo = supnorm(Q, 1 << 12)
                if mnlo < 1 - 1e-9 and mn < 1:
                    continue
                best.append((lo, hi, mn, ins, Q))
    best.sort()
    seen = 0
    for lo, hi, mn, ins, Q in best[:12]:
        print(f"  log||Q|| in [{math.log(lo):.5f},{math.log(hi):.5f}]  min|Q|={mn:.4f}  zeros inside={ins}  Q={Q}")
    print(f"  floor (1/2)log 3 = {0.5*math.log(3):.6f};  B0 = {B0:.6f}")


if __name__ == "__main__":
    which = sys.argv[1:] or ["A", "B", "C"]
    if "A" in which:
        partA()
    if "B" in which:
        partB()
    if "C" in which:
        partC()
