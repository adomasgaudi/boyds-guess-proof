"""Find angular partitions using Taylor models in the cosine coordinate."""

import argparse
from fractions import Fraction as Q
import json
from math import factorial
import time

from generate import DEN, OUTPUT, source_rows


BITS = 112
SCALE = 1 << BITS
ORDER = 5
ZERO = (0,0)
ONE = (SCALE,SCALE)


def ceil_div(a, b):
    return -((-a)//b)


def box(a, b):
    a,b = a*SCALE,b*SCALE
    return a.numerator//a.denominator,ceil_div(b.numerator,b.denominator)


def add(a, b):
    return a[0]+b[0],a[1]+b[1]


def mag(a):
    return max(-a[0],a[1])


def scale(a, k):
    return (a[0]*k,a[1]*k) if k>=0 else (a[1]*k,a[0]*k)


def mul(a, b):
    if a==ZERO or b==ZERO:
        return ZERO
    p = a[0]*b[0],a[0]*b[1],a[1]*b[0],a[1]*b[1]
    return min(p)//SCALE,ceil_div(max(p),SCALE)


def divide(a, k):
    return a[0]//k,ceil_div(a[1],k)


def radius_interval(x):
    # A range reduction followed by the Taylor series with a geometric tail.
    n = 0
    while abs(x)>Q(1,2):
        x /= 2
        n += 1
    terms = 32
    total = sum((x**k/factorial(k) for k in range(terms+1)),Q(0))
    tail = abs(x)**(terms+1)/factorial(terms+1) / (1-abs(x)/(terms+2))
    out = box(total-tail,total+tail)
    for _ in range(n):
        out = mul(out,out)
    return out


def chebyshev(degree):
    polys = [[1],[0,1]]
    for _ in range(2,degree+1):
        poly = [0,*[2*k for k in polys[-1]]]
        for i,k in enumerate(polys[-2]):
            poly[i] -= k
        polys.append(poly)
    return polys


def cosine_polynomial(coeffs, polys):
    result = [ZERO]*len(coeffs)
    for coeff,p in zip(coeffs,polys):
        for j,k in enumerate(p):
            if k:
                result[j]=add(result[j],scale(coeff,k))
    return result


def data(row, cap):
    y,value = map(Q,row["caps"][cap])
    radius = radius_interval(-y)
    hs = [0,2*DEN,*(2*g for g in row["gamma"])]
    ws = [(p[::-1],w) for p,w in row["weights"]]
    degree = max(len(hs)-1,*(2*(len(p)-1) for p,_ in ws))
    basis = chebyshev(degree)
    r = [ONE]
    for _ in range(degree):
        r.append(mul(r[-1],radius))

    def norm_polynomial(p):
        coeffs = []
        for k in range(len(p)):
            acc = ZERO
            for j in range(len(p)-k):
                acc = add(acc,scale(r[2*j+k],p[j]*p[j+k]))
            coeffs.append(scale(acc,2 if k else 1))
        return cosine_polynomial(coeffs,basis)

    harmonic = cosine_polynomial([scale(r[k],v) for k,v in enumerate(hs)],basis)
    return harmonic,[(norm_polynomial(p),w) for p,w in ws],(2*DEN*value*SCALE).__floor__()


def taylor(poly, c, h):
    terms = [ZERO]*(ORDER+1)
    err = 0
    for a in reversed(poly):
        err = ceil_div((abs(c)+h)*err+h*mag(terms[-1]),SCALE)
        terms = [add(mul((c,c),terms[0]),a),
                 *[add(mul((c,c),terms[j]),mul((h,h),terms[j-1])) for j in range(1,ORDER+1)]]
    return terms,err


def model_mul(a, b):
    ap,ae = a
    bp,be = b
    product = [ZERO]*(ORDER+1)
    overspill = 0
    for i,x in enumerate(ap):
        for j,y in enumerate(bp):
            if i+j<=ORDER:
                product[i+j]=add(product[i+j],mul(x,y))
            else:
                overspill += mag(x)*mag(y)
    error = ceil_div(overspill + ae*sum(map(mag,bp)) + be*sum(map(mag,ap)) + ae*be,SCALE)
    return product,error


def log_upper(w):
    # As in generate.log_upper, with the larger fixed-point denominator.
    k = w.bit_length()-1
    p = 1<<k
    a,b = w-p,w+p
    aa,bb = a*a,b*b
    ap,bp = a,b**14
    numerator = 0
    for j in range(1,14,2):
        numerator += (45045//j)*ap*bp
        ap *= aa
        bp //= bb
    gap = bb-aa
    denominator = 45045*b**15*gap
    numerator = 2*(numerator*gap+45045*ap*bb)
    e = k-BITS
    numerator = 10**10*numerator+e*(6931471808 if e>=0 else 6931471803)*denominator
    return ceil_div(numerator*SCALE,10**10*denominator)


def log_model(q):
    terms,err = q
    d = sum(map(mag,terms[1:]))+err
    a = max(1,terms[0][1])
    eta = ([add(divide(scale(terms[0],SCALE),a),(-SCALE,-SCALE)),
            *[divide(scale(p,SCALE),a) for p in terms[1:]]],ceil_div(err*SCALE,a))
    rho = sum(map(mag,eta[0]))+eta[1]
    if rho*4>SCALE:
        return [(log_upper(max(1,terms[0][1]+d)),)*2,*([ZERO]*ORDER)],0
    acc = [(log_upper(a),)*2,*([ZERO]*ORDER)]
    omitted = ceil_div(rho**(ORDER+1), (ORDER+1)*(SCALE-rho)*SCALE**(ORDER-1))
    power = eta
    for k in range(1,ORDER+1):
        p,e = power
        sign = 1 if k%2 else -1
        acc = [add(q,divide(scale(x,sign),k)) for q,x in zip(acc,p,strict=True)]
        omitted += ceil_div(e,k)
        if k<ORDER:
            power = model_mul(power,eta)
    return acc,omitted


def upper(center, width, harmonic, weights):
    top,err = taylor(harmonic,center,width)
    for p,w in weights:
        log,e = log_model(taylor(p,center,width))
        top = [add(x,scale(y,w)) for x,y in zip(top,log,strict=True)]
        err += w*e
    # Even powers are nonnegative. Only their positive endpoints can increase the bound.
    return top[0][1]+err+sum(mag(x) if k%2 else max(0,x[1]) for k,x in enumerate(top[1:],1))


def partition(row, cap):
    harmonic,weights,target = data(row,cap)
    stack = [(-SCALE,SCALE,0)]
    cells = []
    while stack:
        l,u,depth = stack.pop()
        m = (l+u)//2
        bound = upper(m,u-m,harmonic,weights)
        if bound<=target:
            cells.append((l,u,bound))
        elif depth>=22:
            raise ArithmeticError(f"unresolved Taylor cell {cap=} {l=} {u=} {bound=} {target=}")
        else:
            stack.extend(((m,u,depth+1),(l,m,depth+1)))
    return cells


def point_data(row, cap):
    harmonic,weights,target = data(row,cap)

    def fixed(poly):
        return [((lo+hi)//2,ceil_div(hi-lo,2)) for lo,hi in reversed(poly)]

    return fixed(harmonic),[(fixed(p),w) for p,w in weights],target


def point_add(a, b):
    return [x+y for x,y in zip(a[0],b[0],strict=True)],a[1]+b[1]


def point_const(a, error=0):
    return [a,*([0]*ORDER)],error


def point_scale(a, k):
    return [k*x for x in a[0]],abs(k)*a[1]


def point_div(a, d):
    return [x//d for x in a[0]],ceil_div(a[1],d)+6


def point_mul(a, b):
    pa,ea = a
    pb,eb = b
    p = [0]*(2*ORDER+1)
    for i,x in enumerate(pa):
        for j,y in enumerate(pb):
            p[i+j] += x*y
    error = sum(map(abs,p[ORDER+1:]))+ea*sum(map(abs,pb))+eb*sum(map(abs,pa))+ea*eb
    return [x//SCALE for x in p[:ORDER+1]],ceil_div(error,SCALE)+6


def point_translate(p, c, h):
    v,e = point_const(0)
    for a,b in p:
        e = ceil_div(abs(h*v[-1])+e*(abs(c)+abs(h)),SCALE)+6+b
        v = [c*v[0]//SCALE+a,*[(c*v[i]+h*v[i-1])//SCALE for i in range(1,ORDER+1)]]
    return v,e


def point_upper(m):
    cs,e = m
    return cs[0]+e+sum(abs(x) if k%2 else max(0,x) for k,x in enumerate(cs[1:],1))


def point_log(m, tangent_factor=0):
    a = m[0][0]
    if a>0:
        eta = point_add(point_div(point_scale(m,SCALE),a),point_const(-SCALE))
        rho = sum(map(abs,eta[0]))+eta[1]
        if tangent_factor and rho*tangent_factor<=SCALE:
            return point_add(point_const(log_upper(a)),eta)
        if rho*4<=SCALE:
            p = point_add(point_const(log_upper(a)),eta)
            power = eta
            for k in range(2,ORDER+1):
                power = point_mul(power,eta)
                p = point_add(p,point_scale(point_div(power,k),1 if k%2 else -1))
            return p[0],p[1]+ceil_div(2*rho**6,SCALE**5)
    return point_const(log_upper(max(1,point_upper(m))))


def point_estimate(harmonic,weights,c,h,tangent_factor=0):
    result = point_translate(harmonic,c,h)
    for p,w in weights:
        result = point_add(result,point_scale(point_log(point_translate(p,c,h),tangent_factor),w))
    return point_upper(result)


def partition_fixed(harmonic, weights, target, cap, tangent_factor=0):
    stack = [(-SCALE,SCALE,0)]
    cells = []
    while stack:
        l,u,depth = stack.pop()
        c = (l+u)//2
        bound = point_estimate(harmonic,weights,c,u-c,tangent_factor)
        if bound<=target:
            cells.append((l,u,bound))
        elif depth>=22:
            raise ArithmeticError(f"unresolved fixed-point Taylor cell {cap=} {l=} {u=} {bound=} {target=}")
        else:
            stack.extend(((c,u,depth+1),(l,c,depth+1)))
    return cells


def point_partition(row,cap):
    return partition_fixed(*point_data(row,cap),cap)


def emit_compute(index,cap,row,cells):
    harmonic,weights,target = point_data(row,cap)
    tag = f"R{index:02}C{cap:02}"

    def polynomial(p):
        return "["+", ".join(f"({a}, {e})" for a,e in p)+"]"

    ws = ",\n  ".join(f"({polynomial(p)}, {w})" for p,w in weights)
    bounds = ",\n  ".join(f"({l}, {u})" for l,u,_ in cells)
    return "\n".join([
        "import BelowCertTaylorCompute", "", "namespace BoydClean.BelowCert.Taylor", "",
        "set_option maxHeartbeats 0", "set_option maxRecDepth 8192", "set_option Elab.async false", "",
        f"def harmonic{tag} : FixedPoly := {polynomial(harmonic)}",
        f"def weights{tag} : List (FixedPoly × Nat) := [\n  {ws}]",
        f"def cells{tag} : List (Int × Int) := [\n  {bounds}]",
        f"def target{tag} : Int := {target}", "",
        f"#time theorem arithmetic{tag} : cellsOK harmonic{tag} weights{tag} "
        f"target{tag} cells{tag} = true := by decide +kernel", "",
        f"#print axioms arithmetic{tag}", "", "end BoydClean.BelowCert.Taylor", "",
    ])


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--row",type=int,default=65)
    parser.add_argument("--caps",type=int,nargs="+",default=[0,1,12,27,42,63])
    parser.add_argument("--write-candidates",action="store_true")
    parser.add_argument("--emit-compute",action="store_true")
    args = parser.parse_args()
    row = source_rows()[args.row-1]
    for cap in args.caps:
        start = time.monotonic()
        cells = point_partition(row,cap) if args.emit_compute else partition(row,cap)
        print(f"row {args.row:02} cap {cap:02}: {len(cells)} Taylor cells in "
              f"{time.monotonic()-start:.2f} s (Python experiment)",flush=True)
        if args.write_candidates:
            target = OUTPUT/f"row{args.row:02}_taylor{cap:02}.json"
            target.write_text(json.dumps(cells,separators=(",",":"))+"\n",encoding="utf-8")
        if args.emit_compute:
            target = OUTPUT/f"BelowCertTaylorR{args.row:02}C{cap:02}Compute.lean"
            target.write_text(emit_compute(args.row,cap,row,cells),encoding="utf-8")


if __name__ == "__main__":
    main()
