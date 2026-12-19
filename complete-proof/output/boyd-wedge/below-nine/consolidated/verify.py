"""Verify the frozen combined certificate over closed intervals with Arb."""

import argparse
import json

from flint import acb, arb, ctx

from model import C, DEN, HERE, Q, START, ball, depth, excluded, exponent, factor, isolate, j_value

END = Q(1919,10000)


def require(condition, detail):
    if not condition:
        raise ArithmeticError(detail)


def delta(u):
    return u*((1+u)/(1-u)).log()


def delta_prime(u):
    return ((1+u)/(1-u)).log()+2*u/(1-u*u)


def check_budget(lower, width, tilt):
    c, h, start = ball(C), ball(tilt), ball(lower)
    split = ball(Q(1, 4))
    require(type(width) is int and width > 0 and 0 <= tilt < Q(4,width), "spectral weight")
    require(h < 4*c, "outward height derivative")
    require(delta_prime(start) > h/2*(j_value(c,width)-j_value(c*(1+1/start),width)),
            "inside-fraction derivative before split")
    require(delta_prime(split) > h*j_value(c,width)/2, "inside-fraction derivative after split")


def positive_part(x):
    return max(arb(0),x.lower()).union(max(arb(0),x.upper()))


def check_head(lower, upper, width, tilt, head, carlson):
    a = exponent(lower, upper, width, tilt)
    q = ball(head)
    require(q > ball(Q(1,8)) and upper < Q(width, 2) and 0 <= carlson < 1, "head parameters")
    boost = ball(carlson)
    min_gap = None
    stack = [(0,2)]
    while stack:
        i, n = stack.pop()
        x = ball(Q(i,n)).union(ball(Q(i+1,n)))
        raw = (1-x)**3*(-a*x).exp()/q-1-boost
        gap = q*(a*(1-x)).exp()-x**3/(1-boost)-x*positive_part(raw)
        if gap > 0:
            min_gap = gap.lower() if min_gap is None else min(min_gap, gap.lower())
        else:
            require(n < 2**22, ("head inequality", i, n, gap))
            stack.extend(((2*i,2*n),(2*i+1,2*n)))
    return min_gap


def circle(radius, cap, gamma, weights):
    roots = []
    constant = arb(0)
    for p,w in weights:
        constant += ball(w)*arb(abs(p[0])).log()
        rr = isolate(p)
        require(sum(m for _,m in rr) == len(p)-1, ("root count",p))
        roots += [(r, radius*abs(r), ball(m*w)) for r,m in rr]
    coeff = [arb(0), radius]+[ball(g)*radius**j for j,g in enumerate(gamma,2)]
    curvature = sum(j*j*abs(a) for j,a in enumerate(coeff))
    pi = arb.pi()
    stack = [(0,1)]
    cells = 0
    while stack:
        i,n = stack.pop()
        mid, half = pi*(2*i+1)/(2*n), pi/(2*n)
        sin,cos = mid.sin_cos()
        sines,cosines = [arb(0),sin],[arb(1),cos]
        for _ in range(2,len(coeff)):
            sines.append(sin*cosines[-1]+cos*sines[-1])
            cosines.append(cos*cosines[-1]-sin*sines[-2])
        value = constant+sum(a*b for a,b in zip(coeff,cosines))+curvature*half**2/2
        slope = -sum(j*a*b for j,(a,b) in enumerate(zip(coeff,sines)))
        z, step = radius*acb(cos,sin), radius*half
        for root,second,w in roots:
            separation = z-root
            distance = abs(separation)
            if distance > 2*step:
                value += w*(distance.log()+second*half**2/(2*(distance-step)**2))
                slope += w*(acb(0,1)*z/separation).real
            else:
                value += w*(distance+step).upper().log()
        if value+abs(slope)*half < cap:
            cells += 1
        else:
            require(n < 2**23, ("circle subdivision",i,n,cap,value))
            stack.extend(((2*i,2*n),(2*i+1,2*n)))
    return cells


def margin(lower, upper, U, alpha, width, tilt, head, anchor, caps, gamma, cross):
    u = ball(lower).union(ball(upper))
    c, h = ball(C), ball(tilt)
    v = c*u
    K = (2*ball(C*lower).sinh()/ball(lower)).union(2*ball(C*upper).sinh()/ball(upper))
    p = ball(head/2)*c.exp()
    ell = 1-2*p*K*ball(anchor)
    if not ell > 0:
        return None
    g = p*K/ell
    def weight(t):
        return 1-h*t*positive_part(1-t/width)
    W = weight(u)
    prefactor = p*u*(4*v).exp()*K*K/W
    budget = 2*c-delta(u)-h/2*((1-u)*j_value(c,width)+u*j_value(c*(1+1/u),width)-1)
    F,B,*innermost = caps
    cap = ball(F)+ball((B-F)/U)*(1-u)*u
    correction = arb(0)
    if innermost:
        inward, gradient = depth(u, alpha)
        span = F-innermost[0]
        outward_price = K*ell*u*ball((B-F)/(C*U))
        inward_price = K*ell*u*ball(span/(alpha*U))
        if cross:
            cross_gain = ball(2*alpha/(alpha+C))
            cross_price = 2*prefactor*u*cross_gain
            if not (outward_price > inward_price and
                    outward_price-inward_price*gradient > cross_price*(1-gradient)):
                return None
            # Maximize the affine objective over the two endpoints of M's interval.
            correction = positive_part((cross_price-inward_price)*(c*(1-u)-inward))
            budget -= 2*cross_gain*u*(c*(1-u)-inward)
        elif not outward_price > inward_price*gradient:
            return None
        cap -= ball(span/(alpha*U))*u*inward
    cost = arb(0)
    for j,w in enumerate(gamma,2):
        Wj = weight(j*u)
        if not Wj > 0:
            return None
        cost += ball(j*w*w)*(4*(j-1)*v).exp()*W/(4*g*Wj)
    return v.exp()-2*c.sinh()-prefactor*budget-K*ell*(cap+g*ball(anchor**2)+cost)-correction


def verify(row, left):
    lower, upper = Q(row["left"]), Q(row["upper"])
    require(lower == left and lower < upper, ("interval join",left,lower,upper))
    alpha,width = Q(row["alpha"]),row["width"]
    tilt,head,anchor = (Q(row[key]) for key in ("tilt","head","anchor"))
    caps = list(map(Q,row["caps"]))
    F,B,*inner = caps
    require(F < B and ((alpha > C and len(inner)==1 and inner[0]<F) or (alpha==0 and not inner)),
            "circle caps")
    cross = row.get("cross",False)
    require(not cross or (inner and ball(alpha*lower) > arb(2).log()), "cross-term depth")
    check_budget(lower,width,tilt)
    head_gap = check_head(lower,upper,width,tilt,head,Q(row.get("carlson","0")))
    gamma = [Q(n,DEN) for n in row["gamma"]]
    weights = [(tuple(p),Q(w,DEN)) for p,w in row["weights"]]
    for poly,w in weights:
        require(w > 0 and all(excluded(f,upper) for f in factor(poly)),
                ("resultant exclusion",poly,upper))
    radii = [arb(1),ball(C*upper).exp()] + ([ball(-alpha*upper).exp()] if inner else [])
    counts = [circle(radius,ball(cap),gamma,weights) for radius,cap in zip(radii,caps)]
    pending = [(lower,upper,0)]
    floors = []
    while pending:
        l,r,level = pending.pop()
        gap = margin(l,r,upper,alpha,width,tilt,head,anchor,caps,gamma,cross)
        if gap is not None and gap > 0:
            floors.append(gap.lower())
        else:
            require(level < 19, ("scalar subdivision",l,r,gap))
            mid = (l+r)/2
            pending.extend(((l,mid,level+1),(mid,r,level+1)))
    print(f"[{lower}, {upper}] circles={counts}, scalar cells={len(floors)}, "
          f"margin={min(floors)}, head gap={head_gap}",flush=True)
    return upper


def verify_signed_branches():
    c, u = ball(C), ball(Q(1,5))
    v = c*u
    p = ball(Q(3,25))*c.exp()
    K = 2*v.sinh()/u
    raw = 2*v*(4*v).exp()*K*K
    require(2*c.sinh()+raw.sqrt()+p*raw < 2, "multiple mismatch branch")
    require((-v).exp() > 2*c.sinh()+p*raw, "nonpositive inverse-trace branch")


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("file", nargs="?", default="columns.json")
    args = parser.parse_args()
    ctx.prec = 160
    c = ball(C)
    require((2*c).exp()-(2*c/3).exp()-1 > 0, "plastic constant comparison")
    verify_signed_branches()
    left = START
    for row in json.loads((HERE / args.file).read_text(encoding="utf-8")):
        left = verify(row,left)
    if args.file == "columns.json":
        require(left == END, ("certificate endpoint",left,END))
    print(f"Verified continuous extension to {left}; uniform slope {1/left}.")
