"""Root-level diagnostics, with exact integer traces and Arb comparisons."""

import argparse
from collections import Counter
from fractions import Fraction
import random

from flint import acb, arb, ctx, fmpz_poly

from intervals import C_EXACT, COEFF_DEN, J, Row, exact, fejer_ratio, gamma_at_lower_depth, load

STATS = Counter()
MINIMA = {}
TOL = Fraction(1, 10**32)


def nonnegative(label, value):
    """Keep strictly certified and equality-scale checks separately."""
    STATS[label] += 1
    lower = value.lower()
    if label not in MINIMA or lower < MINIMA[label]:
        MINIMA[label] = lower
    if not value >= 0:
        assert value.is_finite() and abs(value) < exact(TOL), (label, str(value))
        STATS[label + " (equality-scale)"] += 1


def strict(label, value):
    nonnegative(label, value)
    assert value > 0, (label, str(value))


def identity(label, a, b):
    diff = a - b
    assert diff.contains(0) and abs(diff) < exact(TOL), (label, str(diff))
    STATS[label] += 1


def sums(coeffs, length):
    d = len(coeffs) - 1
    traces = [d]
    for n in range(1, length + 1):
        coeff = sum(coeffs[d - j] * traces[n - j] for j in range(1, min(n - 1, d) + 1))
        if n <= d:
            coeff += n * coeffs[d - n]
        traces.append(-coeff)
    return traces


def lift(coeffs, n, sign=1):
    d = len(coeffs) - 1
    result = [0] * (n * d + 1)
    for j, c in enumerate(coeffs):
        result[j * n] = c * sign**(d + j)
    return tuple(result)


def random_units(count):
    rng = random.Random(20261219)
    seen = set()
    while len(seen) < count:
        m = rng.randint(2, 8)
        d = rng.randint(3 * m + 1, 6 * m - 1)
        eps = rng.choice((-1, 1))
        p = [eps] + [0] * (d - 1) + [1]
        for j in rng.sample(range(1, m), rng.randint(0, min(2, m - 1))):
            p[j] = rng.choice((-2, -1, 1, 2))
            p[d - j] = eps * p[j]
        p[m] = rng.choice((-2, -1, 0, 0, 1, 2))
        p[d - m] = eps * p[m] + rng.choice((-2, -1, 1, 2))
        for j in rng.sample(range(m + 1, d - m), rng.randint(0, min(4, d - 2 * m - 1))):
            p[j] = rng.choice((-2, -1, 1, 2))
        coeffs = tuple(p)
        if coeffs in seen:
            continue
        _, fs = fmpz_poly(p).factor()
        if len(fs) != 1 or fs[0][1] != 1:
            continue
        seen.add(coeffs)
        yield coeffs


def values(roots, C, d, L):
    normalized = [d * abs(z).log() for z in roots]
    pairs = []
    for i, a in enumerate(roots):
        for j, b in enumerate(roots):
            ab = a * b.conjugate()
            z = ab * (-4 * C / d).exp()
            term = abs(1 - z).log()
            G = 2 * C / d + term - abs(1 - ab).log()
            F = ((1 - abs(z)**2) / abs(1 - z)**2
                 - 2 * (z * (1 - z**(L * d)) / (1 - z)**2).real / (L * d))
            nonnegative("direct pair kernel", G)
            nonnegative("Fejer pair kernel", F)
            pairs.append((i, j, G, F, term))
    return normalized, pairs


def potential_upper(z, gamma, weights):
    value = sum(g*(z**j).real for j,g in enumerate([arb(1)]+gamma,1))
    for coeff, wt in weights:
        Q = acb(0)
        for a_j in coeff:
            Q = Q*z + a_j
        # A finite upper bound also covers a log singularity.
        upper = abs(Q).upper()
        assert upper > 0
        value += exact(Fraction(wt, COEFF_DEN))*upper.log()
    return value


def verify(coeffs, rows, boyd=False):
    poly = fmpz_poly(list(coeffs))
    d = poly.degree()
    eps = coeffs[0]
    inverse = tuple(eps * x for x in coeffs[::-1])
    m = next(j for j in range(1, d) if coeffs[j] != inverse[j])
    u = Fraction(m, d)
    assert eps in (-1, 1) and coeffs[-1] == 1
    roots_ball = poly.complex_roots()
    assert len(roots_ball) == d and all(mult == 1 for _, mult in roots_ball)
    roots = [z for z, _ in roots_ball]
    assert all(abs(z) > 1 or abs(z) < 1 for z in roots)
    C_house = d * max(abs(z).lower() for z in roots).union(
        max(abs(z).upper() for z in roots)).log()
    assert C_house.is_finite()
    theta, = [z.real for z, _ in fmpz_poly([-1, -1, 0, 1]).complex_roots() if z.real > 1]
    CB = 3 * theta.log() / 2
    if boyd:
        identity("Boyd house equality", C_house, CB)
        C = CB
    else:
        C = C_house.upper() + exact(Fraction(1, 10**37))
    if d > 3 * m:
        strict("actual log house above fixed trial bound", C_house - exact(C_EXACT))
    elif boyd:
        strict("Boyd equality below strict trial bound", exact(C_EXACT) - C_house)

    datum = next((r for r in rows if Fraction(r["left"]) <= u <= Fraction(r["upper"])), None)
    row = Row(datum or rows[-1])
    h, L, sig, q = row.h, row.L, row.sigma, row.q
    c, v = (-C).exp(), C * exact(u)
    kappa_u = exact(u)
    gamma = row.harmonics
    normalized, pairs = values(roots, C, d, L)
    inward = [i for i, a in enumerate(roots) if abs(a) < 1]
    outward = [i for i, a in enumerate(roots) if abs(a) > 1]
    s = exact(Fraction(len(inward), d))
    assert m <= min(len(inward), len(outward))
    x = sum(normalized[i] for i in outward) / d
    identity("unit product", x, -sum(normalized[i] for i in inward) / d)
    nonnegative("house cap on Mahler measure", C * (1 - s) - x)
    nonnegative("Smyth lower bound on examples", x - theta.log())

    S = sums(coeffs, max(L * d, (len(gamma) + 1) * m))
    Sinv = sums(inverse, m)
    assert S[1:m] == Sinv[1:m]
    assert (S[m] - Sinv[m]) % m == 0
    Z = (S[m] - Sinv[m]) // m
    assert Z
    eta = 1 if Z > 0 else -1
    STATS[f"Z sign {eta:+}"] += 1
    STATS[f"m parity {m % 2}"] += 1

    res = abs(int(poly.resultant(fmpz_poly(list(inverse)))))
    assert res >= 1
    Gsum = sum(pair[2] for pair in pairs) / d
    Fsum = sum(pair[3] for pair in pairs) / d**2
    energy = -sum(pair[4] for pair in pairs) / d
    identity("exact resultant identity", 2 * C - energy - Gsum, arb(res).log() / d)
    espectral = lambda n: (-4 * C * n / d).exp() * exact(Fraction(S[n]**2, d * n))
    fejer = sum((1 - exact(Fraction(n, L*d))) * (-4*C*n/d).exp()
                * exact(Fraction(S[n]**2, d**2)) for n in range(1, L * d))
    identity("Fejer spectral identity", Fsum, 1 + 2 * fejer)
    weighted = energy - h * fejer
    nonnegative("equation 2", 2 * C + h / 2 - Gsum - h * Fsum / 2 - weighted)

    proximity = {i: arb(0) for i in inward}
    for i, j, G, F, _ in pairs:
        if i == j:
            lam = normalized[i]
            depth = abs(lam)
            nonnegative("direct diagonal bound", G - ((2 * C - lam) / depth).log())
            nonnegative("Fejer diagonal bound", F / d - J(2 * C - lam, L))
        if i in proximity and j in outward:
            b, a = roots[i], roots[j]
            log_g = abs((1 - b / a) / (b - 1 / a.conjugate())).log()
            w, xi = -normalized[i], normalized[j]
            proximity[i] += log_g
            nonnegative("Green potential summand", log_g)
            nonnegative("direct cross kernel", G - log_g)
            X = w + 4 * C - xi
            arg_cos = (b * a.conjugate()).real / (abs(b) * abs(a))
            poisson = (X/d).sinh() / ((X/d).cosh() - arg_cos)
            nonnegative("Fejer cross kernel", F - fejer_ratio(X, L) * poisson)
            Gamm = gamma_at_lower_depth(w, C, h, L)
            nonnegative("weighted cross comparison", G + h * F / (2*d) - Gamm * log_g)

    def fi(w):
        Gamm = gamma_at_lower_depth(w, C, h, L)
        return (2 * C / w).log1p() + h * J(2*C + w, L) / 2 + 2 * Gamm * (kappa_u*w).cosh().log()

    def fo(xi):
        return ((2*C - xi) / xi).log() + h * J(2*C - xi, L) / 2

    for i, g in proximity.items():
        y = -kappa_u * normalized[i]
        nonnegative("equation 1", g - y.cosh().log())
    for i in outward:
        xi = normalized[i]
        slope_upper = -2/C + h/(2*C**2)
        nonnegative("outside convex tangent", fo(xi) - fo(C) - slope_upper*(xi-C))
    radial = (sum(fi(-normalized[i]) for i in inward)
              + sum(fo(normalized[i]) for i in outward)) / d
    budget = 2*C + h/2 - radial
    nonnegative("equation 3", budget - weighted)

    depth = max(-normalized[i].lower() for i in inward)
    for cut in (2*C, 4*C, 8*C, depth * 3 / 4):
        if not cut > C:
            continue
        Lambda = (cut + C) / 2 * ((cut + C) / (cut - C)).log()
        r0 = (kappa_u * cut).cosh().log() / Lambda
        if r0 > 1:
            rhs = 12*C*(1-kappa_u)*r0 / (arb(1).exp()*cut*(r0-1)**2)
            mass = exact(Fraction(sum(not (-normalized[i] < cut) for i in inward), d))
            nonnegative("equation 8", rhs - mass)

    b = [c]
    hg = [arb(0)] + [2*S[i]*(C*i/d).sinh()/m for i in range(1, m + 1)]
    psi = [arb(0)] + [S[i]*(-C*i/d).exp() - Sinv[i]*(C*i/d).exp()
                      for i in range(1, m + 1)]
    for j in range(1, m + 1):
        b.append(sum(psi[i] * b[j-i] for i in range(1, j + 1)) / j)
        product = sum(b[j-i] * coeffs[d-i] * (-C*i/d).exp() for i in range(j+1))
        identity("equation 5 checked against quotient",
                 product, c*eps*coeffs[j]*(C*j/d).exp())
    identity("coefficient m identity", c * v.exp() * Z,
             b[m] + c * hg[m] + sum(hg[i] * b[m-i] for i in range(1, m)))
    if any(abs(z) > 0 for z in b[1:m]):
        STATS["examples with nonzero head"] += 1

    def penalty(t):
        if t < Fraction(1, 2):
            return 1 + sig
        if t > Fraction(1, 2):
            return 1 - sig
        return 1 + sig * (2 / (1+c) - 1)

    log_budget = 1 - c**2 - abs(b[m])
    nonnegative("symmetric coefficient penalty", log_budget - sum(z**2 for z in b[1:m])/2)
    carlson = sum(b[j]**2 for j in range(1, (m+1)//2))
    if m % 2 == 0:
        carlson += b[m//2]**2 / (1+c)
    nonnegative("Carlson coefficient penalty", log_budget - carlson)
    weighted_pen = sum(penalty(Fraction(i, m))*b[i]**2 for i in range(1, m))/2
    nonnegative("weighted coefficient penalty", log_budget - weighted_pen)
    for n in range(1, m):
        pre = sum(hg[i]**2 for i in range(1, n+1))
        nonnegative("prefix contraction", pre - sum((exact(Fraction(j, m))*b[j])**2
                                                     for j in range(1, n+1)))
        for shift in (-exact(Fraction(3, 5)), exact(Fraction(1, 10))):
            rhs = pre + (1-c**2)*shift**2
            nonnegative("shifted prefix contraction",
                        rhs - sum(((shift-exact(Fraction(j, m)))*b[j])**2
                                  for j in range(1, n+1)))

    K = 2 * v.sinh() / kappa_u
    p = q / (2*c)
    WU = row.W(kappa_u)
    D = p*kappa_u*(4*v).exp()*K**2/WU
    a = kappa_u * (4*C+h*(1-2*kappa_u/L)) + v**3 / (3*v.sinh())
    def tilt(t):
        if t >= Fraction(1, 2):
            return arb(0)
        xj = exact(t)
        return xj * (((1-xj)**3*(-a*xj).exp()/q - 1-sig).max(0))

    for j in range(1, m):
        t = Fraction(j, m)
        rj = exact(t)
        Y = tilt(t) + rj**3/(penalty(1-t) + tilt(1-t)/(1-rj))
        nonnegative("weighted head pointwise multiplier", q*(a*(1-rj)).exp() - Y)
        Wj = row.W(exact(Fraction(j, d)))
        tj = C*j/d
        ratio = (4*C*C*kappa_u*(4*tj).exp()*(tj.sinh()/tj)**2/Wj
                 / (kappa_u*(4*v).exp()*K**2/WU))
        nonnegative("head energy conversion", (-a*(1-rj)).exp() - ratio)
    Ehead = sum(row.W(exact(Fraction(j, d)))*espectral(j) for j in range(1, m))
    hdot = sum(abs(hg[i]*b[m-i]) for i in range(1, m))
    nonnegative("charged coefficient head", c*D*Ehead + weighted_pen - hdot)
    T = [arb(1)] + [exact(Fraction(eta**j * S[j*m], d)) for j in range(1, len(gamma)+2)]
    aj = [None] + [(-4*v*(j-1)).exp()*row.W(j*kappa_u)/(j*WU)
                   for j in range(1, len(T))]
    selected = sum(row.W(exact(Fraction(j*m,d)))*espectral(j*m) for j in range(1,len(T)))
    nonnegative("energy mode reservation", weighted-Ehead-selected)
    nonnegative("equation 4", 2*C.sinh()+D*budget+K*(T[1]-p*K*sum(
        aj[j]*T[j]**2 for j in range(1,len(T)))) - v.exp()*abs(Z))
    if boyd:
        # Q(eta * z^m) is identically zero modulo the equality polynomial.
        composition = fmpz_poly([1] + [0]*(2*m-1) + [-1] + [0]*(m-1) + [eta])
        assert composition % poly == 0
        STATS["Boyd final-row auxiliary vanishes exactly"] += 1
    if boyd:
        identity("Boyd exact coefficient equality", v.exp(), 2*C.sinh()+K*T[1])
        assert S[m] == eta*m and Sinv[m] == 0
        assert res == 1

    if datum is not None:
        c0 = exact(C_EXACT)
        v0, K0, _, ell0, radial_scale, pK0 = row.parameters(kappa_u)
        g0 = pK0/ell0
        W0 = row.W(kappa_u)
        ratios = [None] + [(-4*v0*(j-1)).exp()*row.W(j*kappa_u)/(j*W0)
                           for j in range(1, len(T))]
        relaxed = T[1] + g0*row.anchor**2 + sum(
            g*T[j]+g**2/(4*g0*ratios[j]) for j,g in enumerate(gamma,2))
        original = (T[1]-pK0*sum(ratios[j]*T[j]**2 for j in range(1,len(T))))/ell0
        nonnegative("fixed-C tangent and squares", relaxed-original)
        for i in inward:
            y = -kappa_u*normalized[i]
            z = eta * roots[i]**m
            V = potential_upper(z, gamma, datum["weights"])
            w = -normalized[i]
            floor = (2*c0/w).log1p() + h*J(2*c0+w,L)/2
            floor += 2*gamma_at_lower_depth(w,c0,h,L)*y.cosh().log()
            nonnegative("fixed-C equation 6 on actual inside roots",
                        row.A(kappa_u)+row.b*w+radial_scale*floor-V)
        for i in outward:
            powered_height = kappa_u*normalized[i]
            cap_height = c0*exact(row.right)
            if powered_height < cap_height:
                V = potential_upper(eta*roots[i]**m, gamma, datum["weights"])
                chord = row.F + (row.B-row.F)*powered_height/cap_height
                nonnegative("fixed-C outer cap interpolation on actual roots", chord-V)
    return d, m, C_house, x, Z


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--count", type=int, default=600)
    args = parser.parse_args()
    ctx.prec = 200
    rows = load()
    interesting = [
        ("Boyd", (-1, 0, 1, 1), True),
        ("reciprocal orientation", (-1, -1, 0, 1), False),
        ("quintic", (1, -1, 1, 0, -1, 1), False),
    ]
    for label, base, is_boyd in interesting:
        for n in range(1, 9):
            for sign in (-1, 1):
                coeff = lift(base, n, sign)
                _, factors = fmpz_poly(list(coeff)).factor()
                assert len(factors) == 1 and factors[0][1] == 1, (label,n,sign)
                d, m, H, x, Z = verify(coeff, rows, is_boyd)
                print(f"{label} stretch={n:2} sign={sign:+} d/m={d}/{m} "
                      f"R^d={H.exp().str(22)} M={x.exp().str(22)} Z={Z:+}", flush=True)

    lowest = highest = None
    slopes = []
    for j, coeff in enumerate(random_units(args.count), 1):
        try:
            d, m, H, x, Z = verify(coeff, rows)
        except AssertionError as exc:
            raise AssertionError(f"specimen {j} {coeff}: {exc}") from exc
        assert 3*m < d < 6*m
        slopes.append(Fraction(d,m))
        if lowest is None or H.lower() < lowest[0].lower():
            lowest = H, coeff
        if highest is None or H.upper() > highest[0].upper():
            highest = H, coeff
        print(f"sparse {j:03} d={d} m={m} Z={Z:+} R={((H/d).exp()).str(21)} "
              f"R^d={H.exp().str(21)} coeffs={coeff}", flush=True)
    print(f"Sparse irreducible units={args.count}, slope range {min(slopes)}..{max(slopes)}",
          flush=True)
    print(f"Smallest R^d {lowest[0].exp()} at {lowest[1]}")
    print(f"Largest R^d {highest[0].exp()} at {highest[1]}")
    for label, count in sorted(STATS.items()):
        print(f"{label}: {count}, floor={MINIMA.get(label, '-')}")


if __name__ == "__main__":
    main()
