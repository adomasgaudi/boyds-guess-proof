"""Produce exact finite factor and Schur witnesses for L4."""

from collections import Counter
from functools import cache
from fractions import Fraction as Q
from itertools import product
import json
from math import gcd
from pathlib import Path

from flint import fmpz_poly, nmod_poly

from generate import C, SCALE, exp_box, source_rows

HERE = Path(__file__).resolve().parent


def primes(limit):
    return [p for p in range(2, limit) if all(p % q for q in range(2, int(p**.5) + 1))]


PRIMES = primes(500)


def signed_divisors(n):
    n = abs(n)
    if n == 0:
        raise ValueError("evaluation at a root gives no divisor bound")
    return [sign*d for d in range(1,n+1) if n%d == 0 for sign in (-1,1)]


def linear_product(a, b):
    result = [Q(0)]*(len(a)+len(b)-1)
    for i,x in enumerate(a):
        for j,y in enumerate(b):
            result[i+j] += x*y
    return result


def kronecker(ascending, degree):
    # A monic degree-d factor is determined by d values after subtracting X^d.
    # These four inputs give 32 candidates for the sole modular exception.
    points = [-2,-1,0,1]
    if degree != len(points) or ascending[-1] != 1:
        raise ValueError(f"no Kronecker grid for {ascending} at {degree=}")
    poly = fmpz_poly(list(ascending))
    evaluations = [int(poly(x)) for x in points]
    basis = []
    for x in points:
        b = [Q(1)]
        for y in points:
            if x != y:
                b = linear_product(b,[Q(-y,x-y),Q(1,x-y)])
        basis.append(b)
    candidates = []
    for values in product(*map(signed_divisors,evaluations)):
        coeffs = [sum(b[i]*(v-x**degree) for b,v,x in zip(basis,values,points))
                  for i in range(degree)]
        if any(c.denominator != 1 for c in coeffs):
            candidates.append({"values":values,"nonintegral":next(i for i,c in enumerate(coeffs)
                                                                 if c.denominator != 1)})
        else:
            g = [int(c) for c in coeffs]+[1]
            _, remainder = divmod(poly,fmpz_poly(g))
            if remainder.is_zero():
                raise ArithmeticError(("unexpected integer factor",ascending,g))
            candidates.append({"values":values,"coeffs":g,"remainder":list(map(int,remainder))})
    return {"degree":degree,"points":points,"evaluations":evaluations,"candidates":candidates}


def coefficients(poly):
    return list(map(int,list(poly)))


def frobenius_witness(f, p):
    x = nmod_poly([0,1],p)
    r = x % f
    steps = []
    for i in range(1,f.degree()+1):
        next_r = r**p % f
        q, check = divmod(r**p-next_r,f)
        assert check.is_zero()
        item = {"remainder":coefficients(next_r),"quotient":coefficients(q)}
        if i < f.degree() and f.degree()%i == 0:
            g,s,t = f.xgcd(next_r-x)
            assert g == nmod_poly([1],p)
            item["bezout"] = [coefficients(s),coefficients(t)]
        steps.append(item)
        r = next_r
    assert (r-x) % f == nmod_poly([],p)
    return steps


@cache
def irreducibility(ascending):
    """Prohibit degrees of proper monic factors using modular factorizations."""
    n = len(ascending) - 1
    if n == 1:
        return [], []
    remaining = set(range(1, n//2 + 1))
    evidence = []
    for prime in PRIMES:
        f = nmod_poly(list(ascending), prime)
        if f.degree() != n:
            continue
        unit, factors = f.factor()
        available = {0}
        for g, m in factors:
            for _ in range(m):
                available |= {d + g.degree() for d in available}
        keep = remaining & available
        if keep != remaining:
            reconstructed = nmod_poly([int(unit)],prime)
            for g,m in factors:
                reconstructed *= g**m
            assert reconstructed == f
            evidence.append({"prime":prime,"unit":int(unit),
                             "factors":[{"coeffs":coefficients(g),"multiplicity":int(m),
                                         "frobenius":frobenius_witness(g,prime)}
                                        for g,m in factors]})
            remaining = keep
        if not remaining:
            break
    return evidence, sorted(remaining)


def schur_trace(ascending, radius):
    p, q = radius.numerator, radius.denominator
    degree = len(ascending) - 1
    a = [k * p**j * q**(degree - j) for j,k in enumerate(ascending)]
    trace = []
    while a and a[-1]:
        lead, const = a[-1], a[0]
        if abs(lead) < abs(const):
            return trace + [a]
        if abs(lead) <= abs(const) or len(a) < 2:
            break
        trace.append(a)
        raw = [lead*x-const*y for x,y in zip(a[1:],a[-2::-1])]
        content = gcd(*raw)
        a = [v//content for v in raw]
    raise ArithmeticError(("no strict Schur witness", ascending, str(radius)))


def exclusion(factor, upper, open_upper):
    degree = len(factor) - 1
    if degree*upper < 1:
        return {"kind":"degree"}
    if open_upper and degree*upper == 1:
        return {"kind":"open_degree"}
    if factor[-1] != 1:
        return {"kind":"nonmonic"}
    if abs(factor[0]) != 1:
        return {"kind":"nonunit"}
    if factor[-2]*factor[0] == factor[1]:
        return {"kind":"trace"}
    # A radius rounded upward to the next millionth gives small coefficient sizes.
    upper_exp = Q(exp_box(C*upper).hi, SCALE)
    radius = Q((10**6*upper_exp).__ceil__(),10**6)
    return {"kind":"house","radius":str(radius),"schur":schur_trace(factor,radius)}


def main():
    rows = source_rows()
    polys = sorted({tuple(p[::-1]) for r in rows for p,_ in r["weights"]})
    ids = {p:i for i,p in enumerate(polys)}
    evidence = []
    for p in polys:
        content, factors = fmpz_poly(list(p)).factor()
        parts = []
        product = fmpz_poly([int(content)])
        for f,m in factors:
            product *= f**m
            a = tuple(map(int,list(f)))
            mod, remaining = irreducibility(a)
            parts.append({"coeffs":a,"multiplicity":int(m),"modular":mod,
                          "kronecker":[kronecker(a,d) for d in remaining]})
        assert product == fmpz_poly(list(p))
        evidence.append({"coeffs":p,"content":int(content),"factors":parts})

    table = []
    counts = Counter()
    for r in rows:
        result = []
        for p,w in r["weights"]:
            idx = ids[tuple(p[::-1])]
            witnesses = [exclusion(f["coeffs"],Q(r["upper"]),r.get("open_upper",False))
                         for f in evidence[idx]["factors"]]
            result.append([idx,w,witnesses])
            counts.update(w["kind"] for w in witnesses)
        table.append(result)

    out = HERE / "generated"
    out.mkdir(exist_ok=True)
    (out/"factors.json").write_text(json.dumps({"polynomials":evidence,"rows":table},
                                               separators=(",",":"))+"\n",encoding="utf-8")
    print(f"{len(evidence)} polynomials, {sum(counts.values())} exclusions: {dict(counts)}")
    special = sorted((i,len(p["coeffs"])-1,len(f["kronecker"]))
                        for i,p in enumerate(evidence) for f in p["factors"] if f["kronecker"])
    print(f"{len(special)} polynomials use a Kronecker supplement: {special}")


if __name__ == "__main__":
    main()




