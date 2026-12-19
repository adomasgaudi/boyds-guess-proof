"""Measure wider angular cells using second derivatives of the circle potential."""

import argparse
import json
import time

from generate import Box, DEN, OUTPUT, Q, SCALE, exp_box, log_upper, reciprocal, source_rows


ZERO = Box.at(0)
ONE = Box.integer(1)


def scaled_ratio(n, d):
    n *= SCALE
    return Box(n // d, -((-n) // d))


def chart_box(sign, radius, lo, hi):
    scale_sq = SCALE**2

    def real(t):
        return scaled_ratio(scale_sq - t*t, scale_sq + t*t)

    def imag(t):
        return scaled_ratio(2*SCALE*t, scale_sq + t*t)

    x = Box(real(hi).lo, real(lo).hi)*radius
    y = Box(imag(lo).lo, imag(hi).hi)*radius
    return (x if sign > 0 else -x), y


def mul(z, w):
    a,b = z
    c,d = w
    return a*c-b*d, a*d+b*c


def power_table(z, k):
    table = [(ONE,ZERO),z]
    for j in range(2,k+1):
        p = table[j//2]
        p = mul(p,p)
        table.append(mul(p,z) if j%2 else p)
    return table


def square(b):
    a,c = b.lo,b.hi
    lo = min(a*a,c*c) if a*c>0 else 0
    hi = max(a*a,c*c)
    return Box(lo//SCALE,-((-hi)//SCALE))


def norm_square(z):
    return square(z[0])+square(z[1])


def divided(z, w, norm):
    inv = Box(reciprocal(norm.hi).lo,reciprocal(norm.lo).hi)
    a,b = mul(z,(w[0],-w[1]))
    return a*inv,b*inv


def evaluate(powers, terms):
    a,b = ZERO,ZERO
    for j,k in terms:
        x,y = powers[j]
        a += x*Box.integer(k)
        b += y*Box.integer(k)
    return a,b


def derivative_terms(poly):
    return tuple([(j,k*j**d) for j,k in enumerate(poly) if k*j**d] for d in range(3))


def limit(radius, lo, hi, sign, harmonics, polys, degree):
    mid = (lo+hi)//2
    delta = Q(2*SCALE*max(mid-lo,hi-mid), SCALE*SCALE+lo*lo)
    center = power_table(chart_box(sign,radius,mid,mid),degree)
    full = power_table(chart_box(sign,radius,lo,hi),degree)
    top = evaluate(center,harmonics[0])[0].hi
    derivative = -evaluate(center,harmonics[1])[1]
    curvature = -evaluate(full,harmonics[2])[0]
    for (p,dp,ddp),weight in polys:
        exterior = evaluate(full,p)
        n_ext = norm_square(exterior)
        if n_ext.lo <= 0:
            top += weight*log_upper(max(1,n_ext.hi))
            continue
        interior = evaluate(center,p)
        n_mid = norm_square(interior)
        if n_mid.lo <= 0:
            top += weight*log_upper(max(1,n_ext.hi))
            continue
        v = divided(evaluate(full,dp),exterior,n_ext)
        w = divided(evaluate(full,ddp),exterior,n_ext)
        d = divided(evaluate(center,dp),interior,n_mid)[1]
        dd = square(v[0])-square(v[1])-w[0]
        top += weight*log_upper(n_mid.hi)
        derivative -= d*Box.integer(2*weight)
        curvature += dd*Box.integer(2*weight)
    slope = max(-derivative.lo,derivative.hi)
    bend = curvature.hi
    if bend < 0 and slope < -bend*delta:
        increase = Q(slope*slope,-2*bend)
    else:
        increase = slope*delta + bend*delta**2/2
    return top - ((-increase.numerator)//increase.denominator)


def experiment(row, index, cap):
    leaves = json.loads((OUTPUT/f"row{index:02}_circle{cap:02}.json").read_text(encoding="utf-8"))
    y,b = map(Q,row["caps"][cap])
    radius = exp_box(-y)
    target = (2*DEN*b*SCALE).__floor__()
    hs = derivative_terms([0,2*DEN,*(2*gamma for gamma in row["gamma"])])
    ps = [(derivative_terms(p[::-1]),w) for p,w in row["weights"]]
    degree = max(len(row["gamma"])+1,*(len(p)-1 for p,_ in row["weights"]))
    joined = 0
    for sign,original in zip((-1,1),leaves,strict=True):
        ends = {l:u for l,u,_ in original}
        stack = [(0,SCALE)]
        while stack:
            l,u = stack.pop()
            if ends[l]==u or limit(radius,l,u,sign,hs,ps,degree)<=target:
                joined += 1
            else:
                m = (l+u)//2
                stack.extend(((m,u),(l,m)))
    return sum(map(len,leaves)),joined


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--rows",nargs="+",type=int,default=[1,65])
    parser.add_argument("--caps",nargs="+",type=int,default=[0,1])
    args = parser.parse_args()
    source = source_rows()
    for index in args.rows:
        for cap in args.caps:
            start = time.monotonic()
            before,after = experiment(source[index-1],index,cap)
            print(f"row {index:02} cap {cap:02}: {before} to {after} cells "
                  f"({time.monotonic()-start:.2f} s, Python experiment)",flush=True)


if __name__ == "__main__":
    main()
