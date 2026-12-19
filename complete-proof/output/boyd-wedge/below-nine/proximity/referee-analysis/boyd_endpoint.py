"""Finite-degree Boyd endpoint diagnostics and exact row parameter checks."""

from fractions import Fraction
import json
from pathlib import Path

from flint import fmpz_poly
import mpmath as mp


ROWS = json.loads((Path(__file__).resolve().parents[1] / "columns.json").read_text())
DEN = 10**8
TOL = mp.mpf("1e-35")


def number(value):
    q = Fraction(value)
    return mp.mpf(q.numerator) / q.denominator


def show(name, value):
    print(f"  {name} = {mp.nstr(value, 16)}")


def validate_rows():
    left = Fraction(1, 9)
    products = []
    for row in ROWS:
        lower, upper, h, q, sigma = (
            Fraction(row[key]) for key in ("left", "upper", "tilt", "head", "carlson")
        )
        L = row["width"]
        assert lower == left and lower < upper < Fraction(L, 2)
        assert 0 <= h < Fraction(4, L) and q > Fraction(1, 8) and 0 <= sigma < 1
        products.append(2*h*q)
        assert row.get("open_upper", False) == (upper == Fraction(1, 3))
        left = upper
    assert left == Fraction(1, 3) and max(products) < 1
    print(f"{len(ROWS)} exact adjacent rows, max 2hq = {max(products)}")


def trial_quantities(C, row):
    u = mp.mpf(1)/3
    v = C*u
    L, h, q = row["width"], number(row["tilt"]), number(row["head"])
    p = q*mp.exp(C)/2
    K = 2*mp.sinh(v)/u
    def weight(t):
        return 1-h*t*max(0, 1-t/L)
    def j_value(X):
        t = 2*L*X
        return 2*L*(t+mp.expm1(-t))/t**2
    def gamma(w):
        if w <= C:
            return mp.mpf(1)
        X = w+3*C
        t = 2*C/(w+C)
        return 1+(mp.log1p(t)+h*(1-(1+mp.exp(-L*X))/(L*X))/X)/(-mp.log1p(-t))
    D = p*u*mp.exp(4*v)*K**2/weight(u)
    return u, v, L, h, p, K, weight, j_value, gamma, D


def inspect_lift(m, C, row, theta, base):
    d = 3*m
    u, v, L, h, p, K, weight, j_value, gamma, D = trial_quantities(C, row)
    x = mp.log(theta)
    w, xi = 3*x, 3*x/2
    f_i = mp.log1p(2*C/w)+h*j_value(2*C+w)/2+2*gamma(w)*mp.log(mp.cosh(u*w))
    f_o = mp.log((2*C-xi)/xi)+h*j_value(2*C-xi)/2
    lift = [[mp.exp((mp.log(z)+2j*mp.pi*k)/m) for k in range(m)] for z in base]
    roots = sum(lift, [])
    lin = lift[0]
    lout = lift[1]+lift[2]
    rho = mp.exp(C/d)
    N = L*d

    def green(z):
        return 2*C/d+mp.log(abs(1-z/rho**4))-mp.log(abs(1-z))

    def fejer(z):
        z /= rho**4
        return 1+2*mp.re(sum((1-number(Fraction(n,N)))*z**n for n in range(1,N)))

    def cost(z):
        return green(z)+h*fejer(z)/(2*d)

    def disc_cost(b, a):
        return -mp.log(abs((b-1/a.conjugate())/(1-b/a)))

    pairs = [a*b.conjugate() for a in roots for b in roots]
    G = sum(map(green, pairs))/d
    F = sum(map(fejer, pairs))/d**2
    res_log = sum(mp.log(abs(1-z)) for z in pairs)
    full_unweighted = -sum(mp.log(abs(1-z/rho**4)) for z in pairs)/d
    assert abs(res_log) < TOL and abs(full_unweighted+G-2*C) < TOL
    exact_energy = full_unweighted-h*(F-1)/2
    # Only frequencies divisible by m survive in a lift.
    energy = lambda j: mp.exp(-4*v*j) * (mp.re(sum(z**j for z in base))/3)**2/(j*u)
    summed_energy = sum(weight(j*u)*energy(j) for j in range(1,301))
    assert abs(summed_energy-exact_energy) < TOL
    exact_di = sum(cost(abs(b)**2) for b in lin)/d
    exact_do = sum(cost(abs(a)**2) for a in lout)/d
    exact_cross = 2*sum(cost(b*a.conjugate()) for b in lin for a in lout)/d
    lower_di = (mp.log1p(2*C/w)+h*j_value(2*C+w)/2)/3
    lower_do = 2*f_o/3
    lower_cross = 2*gamma(w)*mp.log(mp.cosh(x))/3
    assert exact_di >= lower_di-TOL and exact_do >= lower_do-TOL
    assert exact_cross >= lower_cross-TOL
    assert G+h*F/2 >= exact_di+exact_do+exact_cross-TOL
    for b in lin:
        potentials = [disc_cost(b,a) for a in lout]
        assert min(cost(b*a.conjugate())-gamma(w)*g for a,g in zip(lout,potentials)) > -TOL
        assert abs(sum(potentials)+mp.log(abs(mp.fprod((b-1/a.conjugate())/(1-b/a)
                                                     for a in lout)))) < TOL
        assert sum(potentials) >= mp.log(mp.cosh(x))-TOL
    budget = 2*C+h/2-f_i/3-2*f_o/3
    assert exact_energy <= budget+TOL
    harmonics = [mp.re(sum((-z)**j for z in base))/3 for j in range(1,len(row["gamma"])+2)]
    a_coeff = [mp.exp(-4*v*(j-1))*weight(j*u)/(j*weight(u))
               for j in range(1,len(harmonics)+1)]
    reserved = sum(weight(j*u)*energy(j) for j in range(1,len(harmonics)+1))
    rhs = 2*mp.sinh(C)+D*budget+K*(harmonics[0]-p*K*sum(a*t*t for a,t in zip(a_coeff,harmonics)))
    assert abs(D*reserved-p*K*K*sum(a*t*t for a,t in zip(a_coeff,harmonics))) < TOL
    assert exact_energy >= reserved-TOL and rhs >= mp.exp(v)-TOL
    b_m = -mp.exp(-C-v)
    schur_slack = 1-mp.exp(-2*C)-abs(b_m)
    assert schur_slack >= -TOL and x <= 2*C/3+TOL
    print(f"m={m}, d={d}, C={mp.nstr(C,16)}")
    for name,val in (
        ("G ordered mean", G), ("Fejer ordered mean", F),
        ("inside diagonal actual / lower", [exact_di,lower_di]),
        ("outside diagonal actual / lower", [exact_do,lower_do]),
        ("both cross orientations actual / lower", [exact_cross,lower_cross]),
        ("same-side off-diagonal cost", G+h*F/2-exact_di-exact_do-exact_cross),
        ("weighted energy / budget / reserved modes", [exact_energy,budget,reserved]),
        ("Gamma / f_i / f_o", [gamma(w),f_i,f_o]), ("b_m / Schur slack", [b_m,schur_slack]),
        ("(4) LHS / RHS", [mp.exp(v),rhs]), ("unit moment x / cap", [x,2*C/3]),
    ):
        show(name, val)
    return harmonics, a_coeff


def inspect_final_dual(C, row, harmonics, a_coeff):
    u, v, L, h, p, K, weight, j_value, gamma, D = trial_quantities(C, row)
    t0 = number(row["anchor"])
    ell = 1-2*p*K*t0
    g0, kappa = p*K/ell, D/(K*ell)
    F, B = number(row["caps"][1][1]), number(row["caps"][0][1])
    A, b = number(row["a"]), number(row["b"])
    gammas = [number(Fraction(n,DEN)) for n in row["gamma"]]
    cost = g0*t0**2+sum(g*g/(4*g0*a) for g,a in zip(gammas,a_coeff[1:]))
    f_at_C = h*j_value(C)/2
    derivative = mp.diff(lambda xi: mp.log((2*C-xi)/xi)+h*j_value(2*C-xi)/2, C)
    slope = b+(B-F)/C-kappa*derivative
    assert ell > 0 and slope > 0
    for name,val in (
        ("W(u) / K / p / D", [weight(u),K,p,D]),
        ("ell / g0 / kappa", [ell,g0,kappa]), ("F / B / A / b", [F,B,A,b]),
        ("f_o(C) / f_o'(C) / x-slope", [f_at_C,derivative,slope]),
        ("T_j", harmonics), ("a_j", a_coeff), ("tangent and squares cost", cost),
    ):
        show(name, val)
    for s in (u,1-u):
        margin = mp.exp(v)-2*mp.sinh(C)-D*(2*C+h/2)
        margin -= K*ell*(s*A+(1-s)*(B-kappa*f_at_C+b*C)+cost)
        show(f"formal (7) margin at s={mp.nstr(s,8)}", margin)
        assert margin > 0
    cubic = fmpz_poly([1,0,-1,1])
    singular = [(poly,n) for poly,n in row["weights"]
                if fmpz_poly(list(reversed(poly))) % cubic == fmpz_poly([])]
    assert singular and all(n > 0 for _,n in singular)
    print(f"  {len(singular)} positive-weight auxiliary polynomial(s) divisible by z^3-z^2+1.")
    print("  The average of V is -infinity on this family. The step to (7) cannot use it.")


def main():
    mp.mp.dps = 65
    validate_rows()
    theta = mp.findroot(lambda x: x**3-x-1, (1, 2))
    t = 1/theta
    alpha = (-(1+t)+1j*mp.sqrt(4*theta-(1+t)**2))/2
    base = [t, alpha, alpha.conjugate()]
    C_sharp, C_trial = 3*mp.log(theta)/2, number("421807/1000000")
    show("theta / Boyd R^d / trial R^d", [theta,mp.exp(C_sharp),mp.exp(C_trial)])
    H_value = (t*t+(1+t)*t*t+t)/(1+(1+t)*t*t+t**3)
    show("H(b) / -log|H(b)| / log cosh(log theta)",
         [H_value,-mp.log(H_value),mp.log(mp.cosh(mp.log(theta)))])
    for C in (C_sharp,C_trial):
        for m in (1,2,3,8):
            harmonics, coeff = inspect_lift(m, C, ROWS[-1], theta, base)
    inspect_final_dual(C_trial, ROWS[-1], harmonics, coeff)


if __name__ == "__main__":
    main()
