"""Arb checks for the pointwise proximity and exact-head obstructions."""

import argparse
import json

from flint import acb, arb, ctx

from certify import BASE, HERE, C, Q, ball, gamma_at, j_value, require
from model import excluded, factor, isolate, read_pool
from verify import check_head

DEEP_MASS = Q(1,10**8)
BLEND = Q(1,100000)


def tail_cap(u,A):
    c, a = ball(C),ball(A)
    T = c*ball(1-u)
    limit = (a+c)/2*((a+c)/(a-c)).log()
    ratio = (a*ball(u)).cosh().log()/limit
    require(ratio > 1, "nontrivial tail-cap domain")
    return 12*T/arb(1).exp()/a*ratio/(ratio-1)**2


def old_witness():
    old = json.loads((BASE/"witness.json").read_text(encoding="utf-8"))
    u,alpha = Q(old["upper"]),Q(old["alpha"])
    shallow,outer,inside = map(Q,old["masses"])
    W = (C*outer - alpha*inside - Q(1,10**9)*(shallow-DEEP_MASS))/DEEP_MASS
    require(W>10**7, "deep ring lies in capped tail")
    cap = tail_cap(u,Q(10**7))
    require(cap < ball(DEEP_MASS), "tail cap rejects consolidated witness")
    print(f"Old witness cap at A=10^7: {cap}; mass {DEEP_MASS}")
    # The same projected M_alpha and x can occur at moderate depths for the cap alone.
    tiny = Q(1,10**9)
    x = C*outer
    M = tiny*(shallow-DEEP_MASS)+alpha*(inside+DEEP_MASS)
    m = (M-tiny*u)/(alpha-tiny)
    height = (x-tiny*(u-m))/m
    projected_cap = tail_cap(u,height)
    require(height>alpha and projected_cap > ball(m), "old radial corner survives the tail cap")
    print(f"Same old (x, M_alpha), moderate-depth mass {float(m):.9f} at {float(height):.9f}, cap {projected_cap}")


def equality_witness():
    poly = (1,1,0,-1)
    require(factor(poly)==(poly,),"Boyd equality polynomial irreducible")
    roots = isolate(poly)
    inside = [r for r,m in roots if abs(r)<1 and m==1]
    outside = [r for r,m in roots if abs(r)>1 and m==1]
    require(len(inside)==1 and len(outside)==2 and inside[0].real>0 and
            all(abs(r.imag)>0 for r in outside), "Boyd equality root configuration")
    theta = 1/inside[0].real
    radius_cubed = theta*theta.sqrt()
    require(ball(C).exp()>radius_cubed,"strict trial bound fails at slope 3")
    print(f"Exact slope-3 equality z^3+z^2-1: R^3 = theta^(3/2) in {radius_cubed}")


def freeze(probe, destination):
    u, size = Q(probe["upper"]),probe["grid_size"]
    grid = list(map(Q,probe["grid_depths"]))
    deep = Q(2000)
    points = [[-C if node//size == 0 else grid[node//size],node%size,
               Q(round(mass*10**14),10**14)] for node,mass in probe["support"]]
    outside = [a for a in points if a[0]<0]
    outside[-1][2] += 1-u-sum(m for _,_,m in outside)
    positive = [a for a in points if a[0]>0]
    low,high = min(positive),max(positive)
    total = u-DEEP_MASS-sum(m for _,_,m in positive)
    first = C*(1-u)-deep*DEEP_MASS-sum(w*m for w,_,m in positive)
    correction = (first-low[0]*total)/(high[0]-low[0])
    high[2] += correction
    low[2] += total-correction
    data = {key:probe[key] for key in ("upper","width","tilt","head","carlson")}
    data.update(grid_size=size,deep=str(deep),points=[[str(w),i,str(m)] for w,i,m in points])
    data["additions"] = probe.get("additions",[])
    destination.write_text(json.dumps(data,separators=(",",":"))+"\n",encoding="utf-8")


def verify(data):
    u = Q(data["upper"])
    L,h,q = data["width"],Q(data["tilt"]),Q(data["head"])
    require(0<=h<Q(4,L), "positive spectral weight")
    check_head(u,u,L,h,q,Q(data["carlson"]))
    Wstar,size = Q(data["deep"]),data["grid_size"]
    depths = [(Q(w),i,Q(mass)) for w,i,mass in data["points"]]
    require(all(m>0 and w>=-C and w!=0 and 0<=i<size for w,i,m in depths), "radial support")
    require(sum(m for w,_,m in depths if w<0)==1-u and sum(m for w,_,m in depths if w>0)==u-DEEP_MASS,
            "inside and outside masses")
    require(sum(w*m for w,_,m in depths)+Wstar*DEEP_MASS==0,"exact unit mean")
    u0,c,tilt = ball(u),ball(C),ball(h)
    v,R = c*u0,(c*u0).exp()
    tiny = (-u0*ball(Wstar)).exp()
    positive = [w for w,_,_ in depths if w>0]
    furthest = max(positive)
    ratio = tiny/ball(-u*furthest).exp()
    require(2*ball(u+2)*ratio/((1-tiny*tiny)*(1-ratio)) < ball(DEEP_MASS), "positive deep Fourier density")
    # The inside mass cap is vacuous up through the deepest base ring, and decreases thereafter.
    a = ball(furthest)
    limit = (a+c)/2*((a+c)/(a-c)).log()
    require((a*u0).cosh().log() < limit, "tail cap vacuous on base rings")
    require(tail_cap(u,Wstar)>ball(DEEP_MASS), "tail cap holds up to the extra ring")
    points = []
    for w,i,m in depths:
        sn,cs = (arb.pi()*i/(size-1)).sin_cos()
        points.append((ball(-u*w).exp()*acb(cs,sn),ball(m*(1-BLEND))))
    polys = set(read_pool("all"))
    for name in BASE.glob("extra*.json"):
        polys.update(map(tuple,json.loads(name.read_text(encoding="utf-8"))))
    for name in data.get("additions",[]):
        polys.update(map(tuple,json.loads((HERE/name).read_text(encoding="utf-8"))))
    log_floor,count = None,0
    for poly in sorted(polys):
        if not excluded(poly,u):
            continue
        count += 1
        if poly == (1,0):
            continue
        require(poly[-1]!=0, ("irreducible nonmonomial",poly))
        logs = ball(BLEND*(1-u)*(len(poly)-1))*v
        logs += ball(DEEP_MASS)*(1-tiny*sum(map(abs,poly))).log()
        for z,m in points:
            value = acb(poly[0])
            for k in poly[1:]:
                value = z*value+k
            logs += m*abs(value).log()
        require(logs>0,("auxiliary log",poly,logs))
        log_floor = logs.lower() if log_floor is None else min(log_floor,logs.lower())
    radial = ball(1-u)*tilt/2*j_value(c,L)
    for w,m in [(w,m) for w,_,m in depths if w>0]+[(Wstar,DEEP_MASS)]:
        a = ball(w)
        radial += ball(m)*((1+2*c/a).log()+tilt/2*j_value(2*c+a,L)
                           +2*gamma_at(a,c,tilt,L)*(u0*a).cosh().log())
    budget = 2*c+tilt/2-radial
    K,p = 2*v.sinh()/u0,ball(q/2)*c.exp()
    D = p*u0*(4*v).exp()*K*K/(1-ball(h*u*(1-u/L)))
    energy,powers = arb(0),[acb(1) for _ in points]
    cutoff = 240
    for j in range(1,cutoff+1):
        moment = arb(0)
        for i,(z,m) in enumerate(points):
            powers[i] *= z
            moment += m*powers[i].real
        err = ball(DEEP_MASS)*tiny**j
        moment = (moment-err).union(moment+err)
        if j==1:
            T1 = moment
        t = u*j
        W = 1-ball(h*t*max(0,1-t/L))
        energy += W*(-4*v*j).exp()*moment**2/ball(t)
    r = (-2*v).exp()
    energy += r**(cutoff+1)/(ball(u*(cutoff+1))*(1-r))
    require(T1 > u0 and budget > energy,"signed branch and energy reserve")
    headless = 2*c.sinh()+K*T1-R
    surplus = headless+D*(budget-energy)
    require(surplus>0 and headless<0,("projected surplus and exact-head rejection",surplus,headless))

    bare = arb(0)
    for z,m in points:
        for zz,mm in points:
            bare += m*mm*((abs(1-z*zz).log()+abs(1-z*zz.conjugate()).log())/2)
    for w,_,m in depths:
        for ww,_,mm in depths:
            bare += ball(u*m*mm*(2*BLEND-BLEND**2)*max(0,-w-ww))
    bare += (1-R*tiny).log().union((1+R*tiny).log())
    require(bare>0,"bare resultant kernel")
    log_h_lower = ball((1-u)/u)*((1/R-tiny)/(1+tiny/R)).log()
    violation = log_h_lower+(u0*ball(Wstar)).cosh().log()
    require(violation>0,"pointwise proximity failure")
    print(f"Slope {1/u}: {count} logs, strict floor {log_floor}")
    print(f"Weighted reserve {budget-energy}; projected surplus {surplus}; actual-head surplus {headless}")
    print(f"Bare resultant kernel {bare}; tail cap at deep ring {tail_cap(u,Wstar)}")
    print(f"Deep pointwise violation {violation} log units")


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--freeze")
    parser.add_argument("--slope",type=Q,default=Q(4))
    parser.add_argument("--file",default="witness.json")
    args = parser.parse_args()
    ctx.prec = 160
    target = HERE/args.file
    if args.freeze:
        row = next(r for r in json.loads((HERE/args.freeze).read_text(encoding="utf-8")) if Q(r["upper"])==1/args.slope)
        freeze(row,target)
    old_witness()
    verify(json.loads(target.read_text(encoding="utf-8")))
    equality_witness()
