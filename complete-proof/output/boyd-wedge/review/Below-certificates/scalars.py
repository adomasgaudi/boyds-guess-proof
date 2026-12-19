"""Choose scalar, head, and radial interval witnesses with exact rational arithmetic."""

import argparse
from fractions import Fraction as Q
import json
from pathlib import Path
import time

from generate import Box, C, DEN, OUTPUT, SCALE, box, exp_box, inv, log_upper, source_rows

ZERO = Box.integer(0)
ONE = Box.integer(1)
TWO = Box.integer(2)
FOUR = Box.integer(4)


def q(x):
    return box(Q(x), Q(x))


def interval(a, b):
    return box(Q(a), Q(b))


def div(a, b):
    if b.hi < 0:
        return -(a * inv(-b))
    return a * inv(b)


def positive_part(a):
    return Box(max(0,a.lo),max(0,a.hi))


def power(a, n):
    if n == 0:
        return ONE
    if n % 2:
        return a * power(a,n-1)
    b = power(a,n//2)
    return Box(0 if b.lo <= 0 <= b.hi else min(b.lo*b.lo,b.hi*b.hi)//SCALE,
               -(-max(b.lo*b.lo,b.hi*b.hi)//SCALE))


def exp(a):
    return Box(exp_box(Q(a.lo,SCALE)).lo,exp_box(Q(a.hi,SCALE)).hi)


def log(a):
    if a.lo <= 0:
        raise ValueError(f"logarithm needs positive lower endpoint: {a}")
    return Box(-log_upper(inv(a).hi),log_upper(a.hi))


def sinh(a):
    return (exp(a)-exp(-a))*q(Q(1,2))


def cosh(a):
    return (exp(a)+exp(-a))*q(Q(1,2))


def J(L, x):
    t = q(2*L)*x
    return div(q(2*L)*(t-ONE+exp(-t)),power(t,2))


def fejer(L, x):
    t = q(L)*x
    return ONE-div(ONE+exp(-t),t)


def W(L, h, t):
    return ONE-h*t*positive_part(ONE-div(t,q(L)))


def gamma(L, h, w):
    c = q(C)
    if w.lo <= c.hi:
        return ONE.lo
    t = div(TWO*c,w+c)
    if t.hi >= SCALE:
        return ONE.lo
    x = w+q(3*C)
    return max(ONE.lo,(ONE+div(log(ONE+t)+div(h*fejer(L,x),x),-log(ONE-t))).lo)


def radial_floor(L,h,w,y):
    # For the strip adjacent to zero, use w <= w.hi and discard the nonnegative J term.
    if w.lo <= 0:
        diagonal = log(ONE+div(q(2*C),Box.at(w.hi))).lo
    else:
        diagonal = (log(ONE+div(q(2*C),w))+h*q(Q(1,2))*J(L,q(2*C)+w)).lo
    # cosh is monotone on the nonnegative half-line, so only use the lower y endpoint.
    cross_log = max(0,log(cosh(Box.at(max(0,y.lo)))).lo)
    return Box.at(diagonal)+(TWO*Box.at(gamma(L,h,w))*Box.at(cross_log))


def ratio_sinh_at(u):
    v = q(C*u)
    return div(sinh(v),v)


def parameters(row,a,b):
    U = Q(row["upper"])
    L, h = row["width"], q(row["tilt"])
    u = interval(a,b)
    v = q(C)*u
    # Monotonicity of sinhc on positive inputs is proved in NineEnergy.
    K = q(2*C)*Box(ratio_sinh_at(a).lo,ratio_sinh_at(b).hi)
    p = q(Q(row["head"])/2)*exp_box(C)
    t0 = q(row["anchor"])
    ell = ONE-TWO*p*K*t0
    g = div(p*K,ell)
    D = div(p*u*exp(FOUR*v)*power(K,2),W(L,h,u))
    k = div(D,K*ell)
    A = q(row["a"])+q(row["aSlope"])*(q(U)-u)
    return u,v,L,h,K,ell,g,D,k,A


def endpoint_bounds(row,a,b,P):
    u,v,L,h,K,ell,g,D,k,A = P
    U, slope = Q(row["upper"]), q(row["b"])
    t0 = q(row["anchor"])
    F,B = Q(row["caps"][1][1]),Q(row["caps"][0][1])
    c = q(C)
    derivative = q(-2/C+Q(row["tilt"])/(2*C*C))
    price = slope+q((B-F)/(C*U))*u-k*derivative
    outside = q(F)+q((B-F)/U)*u-k*h*q(Q(1,2))*J(L,c)+slope*c
    cost = g*power(t0,2)
    for j,n in enumerate(row["gamma"],2):
        if n:
            mode = div(exp(q(-4*(j-1))*v)*W(L,h,q(j)*u),q(j)*W(L,h,u))
            cost += div(q(Q(n,DEN)**2),FOUR*g*mode)
    base = exp(v)-TWO*sinh(c)-D*(TWO*c+h*q(Q(1,2)))
    return [ell.lo,price.lo,*[(base-K*ell*(s*A+(ONE-s)*outside+cost)).lo for s in (u,ONE-u)]]


def radial_tail(row,P):
    u,_,L,h,_,_,_,_,k,A = P
    last, cap = map(Q,row["caps"][-1])
    w = div(q(last),u)
    cross = TWO*Box.at(gamma(L,h,w))
    slope = q(row["b"])
    return [(A+slope*w+k*cross*(q(last)-log(TWO))-q(cap)).lo,
            (slope+k*cross*u).lo]


def strip_bounds(row,P,ll,rr,cap_l,cap_r,left_y,right_y):
    u,_,L,h,_,_,_,_,k,A = P
    y = interval(left_y,right_y)
    w = div(y,u)
    cap = q(cap_l)+q((cap_r-cap_l)/(rr-ll))*(y-q(ll))
    return (A+q(row["b"])*w+k*radial_floor(L,h,w,y)-cap).lo


def subdivide(left,right,check,max_depth):
    pending = [(left,right,0)]
    accepted = []
    min_gap = None
    while pending:
        a,b,depth = pending.pop()
        try:
            proof = check(a,b)
        except (ValueError,ZeroDivisionError):
            proof = None
        if proof is not None:
            accepted.append((str(a),str(b),proof))
        elif depth >= max_depth:
            raise ArithmeticError(("unresolved scalar interval", str(a),str(b),depth))
        else:
            m = (a+b)/2
            pending.extend(((m,b,depth+1),(a,m,depth+1)))
    return accepted


def head_witness(row):
    l,U,L,h = Q(row["left"]),Q(row["upper"]),row["width"],Q(row["tilt"])
    a = q(l*(4*C+h*(1-2*U/L)))+div(q((C*l)**2),q(3)*ratio_sinh_at(U))
    head,sigma = q(row["head"]),q(row["carlson"])

    def check(l,r):
        t = interval(l,r)
        raw = div(power(ONE-t,3)*exp(-a*t),head)-ONE-sigma
        gap = head*exp(a*(ONE-t))-div(power(t,3),ONE-sigma)-t*positive_part(raw)
        return gap.lo if gap.lo > 0 else None

    return [a.lo,a.hi],subdivide(Q(0),Q(1,2),check,22)


def row_witness(row):
    head = head_witness(row)
    u0,u1 = Q(row["left"]),Q(row["upper"])
    caps = [tuple(map(Q,p)) for p in row["caps"][1:]]

    def check(a,b):
        P = parameters(row,a,b)
        margins = endpoint_bounds(row,a,b,P)
        tail = radial_tail(row,P)
        if min(*margins,*tail) <= 0:
            return None
        strips = []
        for (y0,c0),(y1,c1) in zip(caps,caps[1:]):
            def validate(l,r):
                gap = strip_bounds(row,P,y0,y1,c0,c1,l,r)
                return gap if gap > 0 else None
            try:
                strips.append(subdivide(y0,y1,validate,12))
            except ArithmeticError:
                return None
        return {"endpoints":margins,"tail":tail,"strips":strips}

    return {"head":head,"u_cells":subdivide(u0,u1,check,16),
            "fixed_point_scale":SCALE}


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("rows",type=int,nargs="+")
    args = parser.parse_args()
    rows = source_rows()
    OUTPUT.mkdir(exist_ok=True)
    for i in args.rows:
        start = time.monotonic()
        result = row_witness(rows[i-1])
        (OUTPUT/f"row{i:02}_scalar.json").write_text(json.dumps(result,separators=(",",":"))+"\n",
                                                     encoding="utf-8")
        print(f"row {i}: {len(result['head'][1])} head cells, {len(result['u_cells'])} scalar cells, "
              f"{sum(len(s) for _,_,c in result['u_cells'] for s in c['strips'])} inward cells, "
              f"{time.monotonic()-start:.2f} s",flush=True)


if __name__ == "__main__":
    main()
