"""Certify a finite counterexample search and evaluate the frozen scalar rows."""

import argparse
from collections import Counter
import csv
from fractions import Fraction
import itertools
import json

from flint import arb, ctx, fmpz_poly
import numpy as np

from probe import C, HERE, energy_budget, gamma_bonus, green, logcosh, weight

ROOT = HERE.parents[4]
BOYD = (-1, 0, 1, 1)
QUINTIC = (1, -1, 1, 0, -1, 1)
EXACT_C = Fraction(421807, 1000000)
CSV_PATH = ROOT/"godel-monodromy/boyd-cowork/search/small_G.csv"


def mismatch(coeffs):
    return next((j for j in range(1,len(coeffs))
                 if coeffs[j] != coeffs[0]*coeffs[-1-j]), None)


def stretch(coeffs, n):
    result = [0]*((len(coeffs)-1)*n+1)
    result[::n] = coeffs
    return tuple(result)


def mutations():
    for seed, n_max in ((BOYD,48),(QUINTIC,24)):
        for n in range(1,n_max+1):
            p = stretch(seed,n)
            for j in range(1,len(p)-1):
                position_pairs = [(j,)]
                if n <= 24 and j+1 < len(p)-1:
                    position_pairs.append((j,j+1))
                if n <= 20 and j < len(p)-1-j:
                    position_pairs.append((j,len(p)-1-j))
                for positions in position_pairs:
                    for increments in itertools.product((-1,1),repeat=len(positions)):
                        q = list(p)
                        for k,change in zip(positions,increments):
                            q[k] += change
                        yield tuple(q)


def sparse():
    for max_degree, inner_terms in ((64,1),(18,2),(16,3)):
        for d in range(inner_terms+1,max_degree+1):
            for indices in itertools.combinations(range(1,d),inner_terms):
                for signs in itertools.product((-1,1),repeat=inner_terms+1):
                    p = [0]*(d+1)
                    p[0],p[-1] = signs[0],1
                    for j,sign in zip(indices,signs[1:]):
                        p[j] = sign
                    yield tuple(p)


def named_stretches(records):
    for p, limit in ((BOYD,96),(QUINTIC,64)):
        for n in range(1,limit+1):
            yield stretch(p,n)
    for meta,p in records:
        if float(meta["G"]) <= 1.8:
            for n in range(1,min(24,140//(len(p)-1))+1):
                yield stretch(p,n)


def factors(p):
    return tuple(tuple(map(int,q)) for q,_ in fmpz_poly(list(p)).factor()[1])


def isolated(p):
    return fmpz_poly(list(p)).complex_roots()


def house_power(roots, d):
    moduli = [abs(z) for z,_ in roots]
    return max(a.lower() for a in moduli).union(max(a.upper() for a in moduli))**d


def scalar(row,u,s):
    L,h,q,t0 = (float(Fraction(row[k])) for k in ("width","tilt","head","anchor"))
    U = float(Fraction(row["upper"]))
    F,B = (float(Fraction(row["caps"][i][1])) for i in (1,0))
    a = float(Fraction(row["a"]))+float(Fraction(row["aSlope"]))*(U-u)
    b = float(Fraction(row["b"]))
    v,c = C*u,np.exp(-C)
    p = q/(2*c)
    K = 2*np.sinh(v)/u
    ell = 1-2*p*K*t0
    g = p*K/ell
    D = p*u*np.exp(4*v)*K*K/weight(u,L,h)
    kappa = D/(K*ell)
    js = np.arange(2,2+len(row["gamma"]))
    weights = np.exp(-4*v*(js-1))*weight(js*u,L,h)/(js*weight(u,L,h))
    gammas = np.asarray(row["gamma"])/1e8
    cost = g*t0**2+sum(gammas**2/(4*g*weights))
    fC = h/2*j_value(C,L)
    rhs = 2*np.sinh(C)+D*(2*C+h/2)+K*ell*(
        s*a+(1-s)*(F+(B-F)*u/U-kappa*fC+b*C)+cost)
    return np.exp(v),rhs,(L,h,K,D,weights,kappa,a,b,F,B)


def j_value(x,L):
    y = 2*L*x
    return 2*L*(y+np.expm1(-y))/y**2


def head_errors(z,epsilon,m):
    d = len(z)
    c = np.exp(-C)
    scaled = z*np.exp(-C/d)
    coeff = np.array([complex(epsilon)])
    for v in scaled:
        terms = np.r_[-v,(1-abs(v)**2)*v.conjugate()**np.arange(m)]
        coeff = np.convolve(coeff,terms)[:m+1]
    indices = np.arange(1,m+1)
    positive = np.real((z[:,None]**indices).sum(axis=0))
    negative = np.real((z[:,None]**-indices).sum(axis=0))
    jet = positive*np.exp(-C/d*indices)-negative*np.exp(C/d*indices)
    b = np.r_[c,np.zeros(m-1)]
    for j in range(1,m):
        b[j] = jet[:j]@b[j-1::-1]/j
    h = 2*positive*np.sinh(C/d*indices)/m
    log_jet_gap = max(abs(coeff[:m]-b))
    coefficient_gap = abs(c*np.exp(C*m/d)*(positive[-1]-negative[-1])/m
                          -coeff[m]-c*h[-1]-h[:-1]@b[:0:-1])
    return log_jet_gap,coefficient_gap


def chain(p, roots, rows):
    m,d = mismatch(p),len(p)-1
    if m is None:
        return None
    u = Fraction(m,d)
    moduli = [abs(z) for z,_ in roots]
    if any(not (a<1 or a>1) for a in moduli):
        return None
    z = np.array([complex(float(t.real),float(t.imag)) for t,r in roots for _ in range(r)])
    logs,angles = np.log(abs(z)),np.angle(z)
    mask = logs<0
    w,xi = -d*logs[mask],d*logs[~mask]
    if not len(w) or not len(xi):
        return None
    power_diff = np.real(sum(z**m-z**-m))/m
    signed = 1 if power_diff>0 else -1
    beta = signed*z**m
    s = len(w)/d
    # Keep closed-radius failures explicit before interpreting any diagnostic.
    C_gap = C-max(xi)
    result = {"d":d,"m":m,"s":s,"C-max(xi)":C_gap,
              "Z":power_diff,"proximity_margin":min(green(logs,angles)-logcosh(float(u)*w))}
    result["(5) and coefficient identity errors"] = head_errors(z,p[0],m)
    if max(xi) >= 2*C:
        return result
    applicable = Fraction(1,9) <= u < Fraction(1,3)
    row = next((r for r in rows if u<=Fraction(r["upper"])),rows[-1]) if applicable else None
    L,h = (row["width"],float(Fraction(row["tilt"]))) if row else (7,.57)
    result.update(energy_budget(logs,angles,m,L,h))
    if row is None:
        return result
    lhs,rhs,(_,_,K,D,harmonic,kappa,a,b,F,B) = scalar(row,float(u),s)
    result["(7) LHS/RHS"] = (lhs,rhs)
    result["(7) endpoint gaps"] = tuple(
        l-r for l,r,_ in (scalar(row,float(u),f) for f in (float(u),1-float(u))))
    fi = np.log1p(2*C/w)+h/2*j_value(2*C+w,L)+2*(1+gamma_bonus(w,L,h))*logcosh(float(u)*w)
    fo = np.log((2*C-xi)/xi)+h/2*j_value(2*C-xi,L)
    T = np.array([(beta**j).real.mean() for j in range(1,len(harmonic)+2)])
    q = float(Fraction(row["head"]))
    pcoef = q*np.exp(C)/2
    rhs4 = 2*np.sinh(C)+D*(2*C+h/2-(sum(fi)+sum(fo))/d)+K*(
        T[0]-pcoef*K*sum(np.r_[1,harmonic]*T*T))
    result["(4) LHS/RHS"] = (lhs,rhs4)
    V = beta.real.copy()
    for j,g in enumerate(row["gamma"],2):
        V += (g/1e8)*(beta**j).real
    log_averages = []
    for coefficients,price in row["weights"]:
        with np.errstate(divide="ignore"):
            data = np.log(abs(np.polyval(coefficients,beta)))
        V += price/1e8*data
        log_averages.append(data.mean())
    result["(6) smallest inside cap gap"] = min(a+b*w-V[mask]+kappa*fi)
    result["minimum auxiliary log mean"] = min(log_averages)
    U = float(Fraction(row["upper"]))
    result["smallest outside cap gap"] = min(F+(B-F)*np.log(abs(beta[~mask]))/(C*U)-V[~mask])
    return result


def evaluate(candidates, process, label):
    count = Counter()
    for p in candidates:
        count["generated"] += 1
        process(p,count)
    print(label,dict(count),flush=True)


def scalar_scan(rows):
    minimum = (np.inf,())
    for row in rows:
        interval = np.linspace(float(Fraction(row["left"])),float(Fraction(row["upper"])),257)
        for u in interval:
            for s in (u,1-u):
                lhs,rhs,_ = scalar(row,u,s)
                minimum = min(minimum,(lhs-rhs,(row["left"],row["upper"],u,s,lhs,rhs)))
    print("Scalar dense grid count, smallest (gap,(left,upper,u,s,LHS,RHS)):",
          2*257*len(rows),minimum,flush=True)


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--skip-sparse",action="store_true")
    args = parser.parse_args()
    ctx.prec = 100
    cutoff = (arb(EXACT_C.numerator)/EXACT_C.denominator).exp()
    records = [(row,tuple(reversed(tuple(map(int,row["coefficients_leading_first"].split())))))
               for row in csv.DictReader(CSV_PATH.open(newline=""))]
    rows = json.loads((HERE.parent/"columns.json").read_text())
    closest = {}
    seen = set()
    all_window = set()
    symmetric_window = set()
    csv_mismatches = 0
    minimum_chain_margin = np.inf
    csv_closest = (np.inf,None)
    for meta,p in records:
        m,d = mismatch(p),len(p)-1
        roots = isolated(p)
        G = house_power(roots,d)
        csv_mismatches += (m or 0) != int(meta["j_first_asym"] or 0)
        dchain = chain(p,roots,rows)
        if dchain and "(7) LHS/RHS" in dchain:
            a,b = dchain["(7) LHS/RHS"]
            minimum_chain_margin = min(minimum_chain_margin,a-b)
        if m and d>3*m:
            assert G > cutoff, (meta,G)
            csv_closest = min(csv_closest,(float(G),p))
    print("e^C:",cutoff)
    print("CSV rows, mismatch discrepancies, closest strict case, min available (7) gap:",
          len(records),csv_mismatches,csv_closest,minimum_chain_margin)
    scalar_scan(rows)

    for label, generator in (("named and CSV-based stretches",named_stretches(records)),
                             ("perturbations",mutations()),("sparse",sparse())):
        if args.skip_sparse and label == "sparse":
            continue

        def process(p,count):
            irreducibles = factors(p)
            count["irreducible input"] += irreducibles == (p,)
            for q in irreducibles:
                d,m = len(q)-1,mismatch(q)
                if m is None or d < 3 or abs(q[0]) != 1:
                    continue
                if q in seen:
                    continue
                seen.add(q)
                count["new nonreciprocal unit factors"] += 1
                G = house_power(isolated(q),d)
                if not G > cutoff:
                    assert G<cutoff, (q,G)
                    all_window.add(q)
                    count["below trial"] += 1
                    symmetric_window.add((d,m))
                if d <= 3*m:
                    continue
                count["new strict-slope factors"] += 1
                if G < cutoff:
                    print("COUNTEREXAMPLE:",q,d,m,G,flush=True)
                if G <= arb("1.52475"):
                    count["strict-slope at most 1.52475"] += 1
                closest[label] = min(closest.get(label,(np.inf,())),(float(G),q))

        evaluate(generator,process,label)
    print("Closest new strict-slope factors by family:",closest)
    print("All trial-window cases by (d,m):",sorted(symmetric_window))
    print("Total distinct trial-window factors, strict-slope exceptions:",
          len(all_window),sum(len(p)-1>3*mismatch(p) for p in all_window))
    selected = {"Boyd": BOYD,"Boyd stretch x^4":stretch(BOYD,4),
                "quintic":QUINTIC,"quintic stretch x^4":stretch(QUINTIC,4),
                "closest CSV strict":csv_closest[1]}
    selected.update({label:p for label,(_,p) in closest.items()})
    for label,p in selected.items():
        if not p:
            continue
        rr = isolated(p)
        G = house_power(rr,len(p)-1)
        print(label,"ascending coefficients",p)
        print("  R^d:",G,"chain:",chain(p,rr,rows))


if __name__ == "__main__":
    main()
