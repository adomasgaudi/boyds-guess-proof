"""Reproduce the finite-root stress tests. Requires NumPy and mpmath."""

import itertools
import json
from fractions import Fraction
from pathlib import Path

import mpmath as mp
import numpy as np
from flint import fmpz_poly

C, L, H = 0.421807, 7, 0.57
HERE = Path(__file__).resolve().parent
RNG = np.random.default_rng(20261219)


def weight(t, width=L, tilt=H):
    return 1 - tilt * t * np.maximum(1 - t / width, 0)


def gamma_bonus(w, width=L, tilt=H):
    safe = np.maximum(w, np.nextafter(C, np.inf))
    x = safe + 3 * C
    log_ratio = np.log(safe + C) - np.log(safe - C)
    log_ratio = np.where(safe > 2 * C, np.log1p(2 * C / (safe - C)), log_ratio)
    bonus = (np.log1p(2 * C / (safe + C))
             + tilt * (1 - (1 + np.exp(-width * x)) / (width * x)) / x)
    return np.where(w > C, bonus / log_ratio, 0)


def logcosh(z):
    t = np.tanh(z)
    return np.where(np.abs(z) < 0.1,
                    -0.5 * np.log1p(-np.minimum(t*t, 0.999)), np.logaddexp(z, -z) - np.log(2))


def fejer(x, phi, d, width):
    zlog = -x / d + 1j * phi
    delta = np.expm1(zlog)
    p = -np.expm1(-2 * x / d) / abs(delta)**2
    return p - (2 / (width * d)) * (
        np.exp(zlog) * (-np.expm1(width * d * zlog)) / delta**2).real


def pair_scan():
    # Exact same-angle reciprocal pairs have infinite logarithms and are excluded.
    ws = np.unique(np.r_[np.geomspace(1e-14, 1e5, 58), C, C*(1+np.r_[
        -np.geomspace(1e-14, 0.99, 36), np.geomspace(1e-14, 0.99, 36)])])
    heights = C * np.unique(np.r_[np.geomspace(1e-14, 1, 45),
                                  1 - np.geomspace(1e-14, .9, 36)])
    base_angles = np.r_[0, np.geomspace(1e-15, .1, 49), np.linspace(.1, np.pi, 65)]
    worst = (np.inf, None)
    count = violations = 0
    switch_margins = np.full(3,np.inf)
    for d in (2, 3, 5, 17, 100, 1000, 100000):
        w, xi, phi = np.ix_(ws[ws / d < 300], heights, base_angles)
        den = np.sinh((w-xi)/(2*d))**2 + np.sin(phi/2)**2
        sin_small = np.sin(phi/2)**2
        x = w + 4*C - xi
        with np.errstate(divide="ignore", invalid="ignore"):
            g = .5 * np.log1p(np.sinh(w/d)*np.sinh(xi/d)/den)
            extra = .5 * np.log1p(
                np.sinh((w+2*C)/d)*np.sinh((2*C-xi)/d) /
                (np.sinh((w+xi)/(2*d))**2 + sin_small))
            spectral = H / (2*d) * fejer(x, phi, d, L)
            lhs, rhs = g+extra+spectral, (1+gamma_bonus(w))*g
            margin = (extra+spectral-gamma_bonus(w)*g)/lhs
        ok = np.isfinite(margin)
        count += np.count_nonzero(ok)
        violations += np.count_nonzero(ok & (margin < -1e-11))
        groups = (w<=C, (w<C) & (w>C*(1-1e-6)), (w>C) & (w<C*(1+1e-6)))
        for i,group in enumerate(groups):
            switch_margins[i] = min(switch_margins[i],np.min(np.where(ok & group,margin,np.inf)))
        idx = np.unravel_index(np.argmin(np.where(ok, margin, np.inf)), margin.shape)
        i, j, k = idx
        if margin[idx] < worst[0]:
            worst = (margin[idx], (d, w[i, 0, 0], xi[0, j, 0], phi[0, 0, k], lhs[idx], rhs[idx]))
    print("Pair samples, violations, smallest relative margin and (d,w,xi,phi,LHS,RHS):",
          count, violations, worst)
    print("Pair relative margins at w<=C, within one ppm below/above C:",switch_margins)
    d, w, xi, phi, *_ = worst[1]
    with mp.workdps(75):
        c, h, w, xi, phi = map(mp.mpf, ("0.421807", "0.57", repr(float(w)),
                                       repr(float(xi)), repr(float(phi))))
        x = w+4*c-xi
        f = lambda q: mp.cosh(q/d)-mp.cos(phi)
        g = mp.log(f(w+xi)/f(w-xi))/2
        direct = mp.log(f(x)/f(w-xi))/2
        z = mp.exp(-x/d+1j*phi)
        spectral = mp.sinh(x/d)/f(x)-2/(mp.mpf(L)*d)*mp.re(z*(1-z**(L*d))/(1-z)**2)
        x0 = w+3*c
        mult = 1 if w <= c else 1 + (
            mp.log1p(2*c/(w+c))+h*(1-(1+mp.exp(-L*x0))/(L*x0))/x0
        )/mp.log((w+c)/(w-c))
        print("75-digit pair rerun, LHS RHS gap:", *(mp.nstr(t, 22) for t in
              (direct+h*spectral/(2*d), mult*g, direct+h*spectral/(2*d)-mult*g)))


def lift(logs, angles, order):
    return (np.repeat(np.asarray(logs)/order, order),
            ((np.repeat(angles, order)+2*np.pi*np.tile(np.arange(order), len(logs)))/order))


def green(logs, angles):
    inside = logs < 0
    w, xi = -logs[inside, None], logs[None, ~inside]
    phase = angles[inside, None] - angles[None, ~inside]
    den = np.sinh((w-xi)/2)**2 + np.sin(phase/2)**2
    with np.errstate(divide="ignore"):
        return (.5*np.log1p(np.sinh(w)*np.sinh(xi)/den)).sum(axis=1)


def schur_search():
    with mp.workdps(80):
        worst = mp.inf
        count = 0
        for m, r in itertools.product((1, 2, 7, 32, 127),
                                        ("1e-20", ".001", ".5", ".99", ".999999999999")):
            r = mp.mpf(r)
            c = r**m
            # A=(c+z^m)/(1+c*z^m), H=(c-z^m)/(1-c*z^m).
            b = r*mp.exp(1j*mp.pi/m)
            hb = abs((c-b**m)/(1-c*b**m))
            bound = 1/mp.cosh(m*mp.log(r))
            worst = min(worst, (bound-hb)/bound)
            count += m
        print("Exact sharp Schur family: inside-root count, worst relative error", count, mp.nstr(worst, 8))

    worst = {"all": (np.inf,), "m=k": (np.inf,), "m=d-k": (np.inf,)}
    for j in range(600):
        k = 1 if j % 3 == 0 else RNG.integers(2, 6)
        n = 1 if j % 3 == 1 else RNG.integers(2, 6)
        m = RNG.integers(1, 12)
        inward, outward = RNG.dirichlet(np.ones(k)), RNG.dirichlet(np.ones(n))
        scale = np.exp(RNG.uniform(-12, 4))
        logs, angles = lift(np.r_[-scale*inward, scale*outward],
                            np.r_[np.zeros(k), np.full(n, np.pi)], m)
        mask = logs < 0
        lhs, rhs = green(logs, angles), logcosh(-m*logs[mask])
        idx = np.argmin(lhs-rhs)
        for key in ["all"] + (["m=k"] if k == 1 else []) + (["m=d-k"] if n == 1 else []):
            entry = (lhs[idx]-rhs[idx], len(logs), m, k*m, logs[mask][idx], lhs[idx], rhs[idx])
            worst[key] = min(worst[key], entry)
    print("Random Schur lifts, worst gaps (gap,d,m,k,log|b|,LHS,RHS):", worst)


def schur_numerator(parameters, tail):
    p,q = (fmpz_poly([tail]),fmpz_poly([1]))
    z = fmpz_poly([0,1])
    for numerator,denominator in reversed(parameters):
        p,q = numerator*q+denominator*z*p,denominator*q+numerator*z*p
    return p


def schur_nonzero_centers():
    rng = np.random.default_rng(20261219)
    worst = (np.inf,)
    worst_input = None
    count = 0
    for i in range(160):
        m = i%10+2
        top = ((1,10**7),(3,4),(10**7-1,10**7),(1,3))[i%4]
        parameters = [top] + [(int(rng.integers(-19,20)),20) for _ in range(m-1)]
        roots = []
        for tail in (1,-1):
            p = schur_numerator(parameters,tail)
            roots.append(np.array([complex(float(b.real),float(b.imag))
                                   for b,r in p.complex_roots() for _ in range(r)]))
        logs = np.log(abs(np.r_[roots[0],1/roots[1].conjugate()]))
        angles = np.angle(np.r_[roots[0],roots[1]])
        assert np.all(logs[:m]<0) and np.all(logs[m:]>0) and abs(logs.sum())<1e-12
        lhs,rhs = green(logs,angles),logcosh(-m*logs[:m])
        j = np.argmin(lhs-rhs)
        if lhs[j]-rhs[j] < worst[0]:
            worst = (lhs[j]-rhs[j],m,logs[j],lhs[j],rhs[j])
            worst_input = (parameters,roots[0][j])
        count += m
    print("Nonzero Schur parameters, inside-root count, worst (gap,m,log|b|,LHS,RHS):",count,worst)
    parameters,initial = worst_input
    with mp.workdps(85):
        def inner(z, tail):
            value = mp.mpf(tail)
            for n,d in reversed(parameters):
                value = (n+d*z*value)/(d+n*z*value)
            return value

        b = mp.findroot(lambda z: inner(z,1),mp.mpc(complex(initial)),solver="newton")
        lhs = -mp.log(abs(inner(b,-1)))
        rhs = mp.log(mp.cosh(len(parameters)*mp.log(abs(b))))
        print("85-digit Schur rerun (parameters,root,LHS,RHS,gap):",parameters,
              *(mp.nstr(value,27) for value in (b,lhs,rhs,lhs-rhs)))


def energy_budget(logs, angles, m, width=L, tilt=H):
    d = len(logs)
    u = m / d
    w, xi = -d*logs[logs < 0], d*logs[logs > 0]
    u_green = logcosh(u*w)
    J = lambda x: 2*width*(2*width*x + np.expm1(-2*width*x))/(2*width*x)**2
    fi = np.log1p(2*C/w) + tilt/2*J(2*C+w) + 2*(1+gamma_bonus(w,width,tilt))*u_green
    fo = np.log((2*C-xi)/xi) + tilt/2*J(2*C-xi)
    rhs3 = 2*C+tilt/2-(fi.sum()+fo.sum())/d
    res = ordinary = fejer_sum = 0.
    for start in range(0,d,64):
        sl = slice(start,start+64)
        q = logs[sl, None]+logs[None, :]
        phi = angles[sl, None]-angles[None, :]
        direct = np.log(abs(np.expm1(q+1j*phi)))
        damped = np.log(abs(np.expm1(q-4*C/d+1j*phi)))
        res += direct.sum()/d
        ordinary -= damped.sum()/d
        fejer_sum += fejer(4*C-d*q, phi, d, width).sum()/d**2
    lhs = ordinary - tilt/2*(fejer_sum-1)
    rhs2 = lhs+res
    proximity = green(logs,angles)-u_green
    conversion = 2*(1+gamma_bonus(w,width,tilt))/d
    deficit = np.sum(conversion*np.maximum(0,-proximity))
    # Reserve actual Green costs first, then audit the Schur replacement separately.
    return dict(energy=lhs, rhs2=rhs2, rhs3=rhs3, log_res_per_root=res,
                green_min_gap=min(proximity), green_deficit=deficit,
                kernel_slack=rhs3-rhs2-np.sum(conversion*proximity))


def moment_energy(logs, angles, width=L, tilt=H):
    d = len(logs)
    n = np.arange(1, int(40*d)+1)
    t = n/d
    z = logs-2*C/d+1j*angles
    moments = np.concatenate([np.exp(block[:,None]*z).real.mean(axis=1)
                              for block in np.array_split(n, (len(n)+511)//512)])
    return sum(weight(t,width,tilt)*moments**2/t)


def energy_search():
    worst = (np.inf, np.inf)
    worst_admitted = np.inf
    accepted = near = 0
    closest = None
    worst_moment = 0.0
    general_admitted = 0
    for j in range(700):
        # Mix fully random real lifts with perturbations of Boyd's angular geometry.
        n = int(RNG.integers(2,15)) if j < 220 else 3
        d0 = n+1 if j < 220 else n
        order = int(RNG.integers(1,7))
        if j < 220:
            heights = C*RNG.uniform(0.001,1,n)
            phases = np.where(RNG.integers(0,2,n), np.pi, 0.)
        else:
            heights = np.repeat(C*(1 if j % 2 else RNG.uniform(.9,1)),2)
            angle = 2.437734932288317 + RNG.uniform(-.26,.26)
            phases = np.array([angle,-angle])
        logs, angles = lift(np.r_[-heights.sum(),heights]/d0, np.r_[0,phases], order)
        m = order
        if j >= 500:
            order = 2+j%2
            logs, angles = lift(np.r_[-heights.sum(),heights]/d0, np.r_[0,phases], order)
            # Move one conjugate pair in opposite directions and keep all radii.
            shift = RNG.uniform(-.022,.022)/order
            angles[order] += shift
            angles[2*order] -= shift
            m = 1
        out = energy_budget(logs,angles,m)
        if j < 24 or j >= 480:
            worst_moment = max(worst_moment,abs(out["energy"]-moment_energy(logs,angles)))
        gap = out["rhs3"]-out["energy"]
        worst = min(worst,(gap,out["log_res_per_root"]))
        if out["log_res_per_root"] >= 0:
            accepted += 1
            general_admitted += 1/9 <= m/len(logs) < 1/3
            if gap < worst_admitted:
                worst_admitted, closest = gap, (len(logs),m,out)
        near += out["kernel_slack"] < -1e-10
    print("Energy, trials/admitted/admitted in range, minimum (3) gap all/admitted, kernel failures:",
          700,accepted,general_admitted,worst,worst_admitted,near)
    print("Tightest admitted (d,m,values):",closest)
    print("Max independent moment vs pair energy discrepancy:",worst_moment)


def apportion(weights, total):
    quotas = np.asarray(weights)*total/sum(weights)
    counts = np.floor(quotas).astype(int)
    counts[np.argsort(-(quotas-counts))[:total-counts.sum()]] += 1
    return counts


def witness_lifts():
    for name,d in (("head",900),("consolidated",1000),("cross",2000)):
        data = json.loads((HERE.parents[1]/name/"witness.json").read_text())
        u = float(Fraction(data["upper"]))
        alpha = float(Fraction(data["alpha"]))
        m = round(u*d)
        if "masses" in data:
            masses = [float(Fraction(t)) for t in data["masses"]]
        else:
            mid = float(Fraction(data["inside_at_cutoff"]))
            masses = [u-mid,1-u,mid]
        counts = 2*apportion(masses,(d-2)//2)
        levels = np.repeat([-1e-9,C,-alpha],counts)
        phases = []
        width,tilt = data["width"],float(Fraction(data["tilt"]))
        for ring,count in enumerate(counts):
            support = data["support"][ring]
            angle_counts = apportion([t[1] for t in support], count//2)
            positive = np.repeat([np.pi*t[0]/(data["size"]-1) for t in support],angle_counts)
            branches = RNG.integers(0,m,len(positive))
            if name == "head" and ring == 1:
                branches = ((branches//2)*2+(RNG.random(len(positive)) >= .61)) % m
            angles = (positive+2*np.pi*branches)/m
            phases.extend(np.r_[angles,-angles])
        # A conjugate pair carries the unresolved deep mass, preserving the unit product.
        depth = levels.sum()/2
        logs = np.r_[levels,-depth,-depth]/d
        angles = np.r_[phases,.037,-.037]
        print(name, "d, trial m, deep w, s1-s(-1):",d,m,depth,
              np.sum(2*np.sinh(logs)*np.cos(angles)))
        # The maximum over all outside angles occurs when they coincide with b.
        upper = green(logs,np.zeros_like(angles))[-1]
        print("  deep Green upper bound over angles and trial requirement:",
              upper,logcosh(depth*m/d))
        print("  trial u:",energy_budget(logs,angles,m,width,tilt))
        print("  actual u:",energy_budget(logs,angles,1,width,tilt))


if __name__ == "__main__":
    pair_scan()
    schur_search()
    energy_search()
    witness_lifts()
    schur_nonzero_centers()
