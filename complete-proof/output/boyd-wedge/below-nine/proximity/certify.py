"""Freeze or verify closed-interval Boyd certificates with inward radial caps."""

import argparse
import json
from pathlib import Path
import sys

from flint import arb, ctx

HERE = Path(__file__).resolve().parent
BASE = HERE.parent / "consolidated"
sys.path.insert(0,str(BASE))
from model import C, DEN, Q, ball, excluded, factor, j_value
from verify import check_head, circle, positive_part, require

START = Q(1,9)


def tune_inward_line(row):
    """Numerically choose the affine inward bound. Every bound is rechecked in Arb."""
    import numpy as np
    from scipy.optimize import linprog
    from radial_fit import radial

    left,U = Q(row["left"]),Q(row["upper"])
    depths,caps = np.array([[float(Q(item)) for item in pair] for pair in row["caps"][1:]]).T
    y = np.linspace(.00001,depths[-1],30001)
    cap = np.interp(y,depths,caps)
    b = float(Q(row["b"]))
    F,B = Q(row["caps"][1][1]),Q(row["caps"][0][1])
    zero = row | {"a":"0","aSlope":"0"}
    matrix, rhs = [], []
    for j in range(17):
        probe = left+(U-left)*j/16
        u = float(probe)
        _,c,h,L,_,K,ell,_,_,_,_,D = params(probe,probe,row)
        scale = float(D/(K*ell))
        w = y/u
        floor = max(cap-b*w-scale*radial(w,u,float(c),L,float(h),"strong"))
        endpoints = scalar_endpoints(probe,probe,zero,F,B)
        require(endpoints is not None, ("outward slope",probe))
        ceiling = min(float(gap/(ball(s)*K*ell)) for gap,s in zip(endpoints,(probe,1-probe)))
        matrix.extend(([-1,-float(U-probe),1],[1,float(U-probe),1]))
        rhs.extend((-floor,ceiling))
    result = linprog([0,0,-1],A_ub=matrix,b_ub=rhs,bounds=[(None,None)]*3,method="highs")
    require(result.success and result.x[2]>0,("no inward line in floating-point fit",left,U,result.message))
    row["a"],row["aSlope"] = (f"{v:.12f}" for v in result.x[:2])
    return result.x[2]


def freeze(sources, start, end, output):
    import numpy as np
    from fit import choose_head

    rows = {Q(r["upper"]):r for file in sources for r in
            json.loads((HERE/file).read_text(encoding="utf-8")) if start < Q(r["upper"]) <= end}
    angle = np.exp(1j*np.linspace(0,np.pi,16385))
    left = start
    frozen = []
    for U,row in sorted(rows.items()):
        require(Q(row["alpha"]) == 0 and row["proximity"] == "strong", "certificate profile")
        row.setdefault("open_upper",False)
        L,h,sigma = row["width"],Q(row["tilt"]),Q(row["carlson"])
        q = choose_head(left,U,L,h,sigma)
        old_q = Q(row["head"])
        row["head"] = str(q)
        Ai,b,z = map(Q,row["scalars"][2:])
        require(z == 0, "unused inward multiplier")
        row["a"] = str(Ai + Q('.00023') + max(0, q-old_q)/5)
        row["aSlope"] = '3/2' if U <= Q(1,5) else '3/4'
        row["b"] = str(b)
        # Use the radii where the fit matters most. Other depths are covered by interpolation.
        grid = list(map(Q,row["grid_depths"]))[2:]
        chosen = [Q(0)] + [w for i,w in enumerate(grid) if i % 2 == 0 or Q(1) <= w <= Q(5)]
        if chosen[-1] != grid[-1]:
            chosen.append(grid[-1])
        for side in (-C,*chosen):
            z = angle*np.exp(-float(U*side))
            vals = z.real.copy()
            for j,g in enumerate(row["gamma"],2):
                vals += g/DEN*(z**j).real
            for poly,weight in row["weights"]:
                vals += weight/DEN*np.log(np.maximum(1e-100,abs(np.polyval(poly,z))))
            row.setdefault("caps",[]).append([str(U*side),f"{max(vals)+0.00006:.10f}"])
        row["left"] = str(left)
        slack = tune_inward_line(row)
        frozen.append({key:row[key] for key in ("left","upper","a","aSlope","b","width","tilt",
                                                "head","carlson","anchor","caps","gamma","weights",
                                                "open_upper")})
        left = U
        print(f"Froze {U} with {len(row['caps'])} caps, fitted line slack {slack:.6g}",flush=True)
    require(left == end, ("frontier missing",end,left))
    (HERE/output).write_text(json.dumps(frozen,separators=(",",":"))+"\n",encoding="utf-8")


def params(l,r,row):
    u = ball(l).union(ball(r))
    c, h, L = ball(C),ball(Q(row["tilt"])),row["width"]
    v = c*u
    K = (2*ball(C*l).sinh()/ball(l)).union(2*ball(C*r).sinh()/ball(r))
    p = ball(Q(row["head"])/2)*c.exp()
    t0 = Q(row["anchor"])
    ell = 1-2*p*K*ball(t0)
    require(ell > 0, "positive tangent slope")
    def weight(t): return 1-h*t*positive_part(1-t/L)
    W = weight(u)
    D = p*u*(4*v).exp()*K*K/W
    return u,c,h,L,v,K,ell,p,t0,weight,W,D


def gamma_at(w,c,h,L):
    if not w > c:
        return arb(1)
    X = w+3*c
    t = 2*c/(w+c)
    return (1 + ((1+t).log() + h*(1-(1+(-L*X).exp())/(L*X))/X)
            /(-(1-t).log()))


def radial_floor(w,y,c,h,L):
    lo,hi = w.lower(),w.upper()
    # Both diagonal terms decrease in w. The cross multiplier increases in w.
    yl = max(arb(0),y.lower())
    return (1+2*c/hi).log()+h/2*j_value(2*c+hi,L)+2*gamma_at(lo,c,h,L)*yl.cosh().log()


def inward_ok(l,r,row,caps):
    u,c,h,L,_,K,ell,_,_,_,_,D = params(l,r,row)
    scale = D/(K*ell)
    a = ball(Q(row["a"]))+ball(Q(row.get("aSlope",0)))*(ball(Q(row["upper"]))-u)
    b = ball(Q(row["b"]))
    last,cap = caps[-1]
    wlast = ball(last)/u
    cross = 2*gamma_at(wlast.lower(),c,h,L)
    if not (b+scale*cross*u > 0 and a+b*wlast+scale*cross*(ball(last)-arb(2).log()) > ball(cap)):
        return False
    # Bound the small-radius-height endpoint using the decreasing diagonal, then subdivide.
    stack = [(y0,y1,y0,y1,V0,V1,0) for (y0,V0),(y1,V1) in zip(caps,caps[1:])]
    while stack:
        l0,r0,yl,yr,Vl,Vr,level = stack.pop()
        y = ball(yl).union(ball(yr))
        cap = ball(Vl)+ball((Vr-Vl)/(r0-l0))*(y-ball(l0))
        w = y/u
        gap = a+b*w+scale*radial_floor(w,y,c,h,L)-cap
        if gap > 0:
            continue
        if level == 12:
            return False
        mid = (yl+yr)/2
        stack.extend(((l0,r0,yl,mid,Vl,Vr,level+1),(l0,r0,mid,yr,Vl,Vr,level+1)))
    return True


def scalar_endpoints(l,r,row,F,B):
    u,c,h,L,v,K,ell,p,t0,weight,W,D = params(l,r,row)
    g = p*K/ell
    k = D/(K*ell)
    U = Q(row["upper"])
    a = ball(Q(row["a"]))+ball(Q(row.get("aSlope",0)))*(ball(U)-u)
    b = ball(Q(row["b"]))
    # Outward f_o(C)=h J(C)/2 and f_o'(C) <= -2/C+h/(2 C^2)<0.
    outward = h/2*j_value(c,L)
    deriv_upper = -2/c+h/(2*c*c)
    log_price = ball((B-F)/(C*U))*u
    if not b+log_price-k*deriv_upper > 0:
        return None
    outside_cap = ball(F)+ball((B-F)/U)*u
    outside_value = outside_cap-k*outward+b*c
    cost = sum(ball(Q(j*n*n,DEN**2))*(4*(j-1)*v).exp()*W/(4*g*weight(j*u))
               for j,n in enumerate(row["gamma"],2) if n)
    base = v.exp()-2*c.sinh()-D*(2*c+h/2)-K*ell*(g*ball(t0*t0)+cost)
    return tuple(base-K*ell*(s*a+(1-s)*outside_value) for s in (u,1-u))


def verify(row,left,scalar_only=False):
    l,U = Q(row["left"]),Q(row["upper"])
    require(l == left and l<U, ("interval join",left,l,U))
    width,tilt = row["width"],Q(row["tilt"])
    require(type(width) is int and width>0 and 0<=tilt<Q(4,width), "positive spectral weight")
    require(ball(width*3*C)>1+(-ball(width*3*C)).exp(), "positive Fejer comparison")
    require(ball(tilt)<4*ball(C), "outward derivative")
    head = check_head(l,U,width,tilt,Q(row["head"]),Q(row["carlson"]))
    caps = [(Q(y),Q(cap)) for y,cap in row["caps"]]
    outer,inward = caps[0],caps[1:]
    B,F = outer[1],inward[0][1]
    require(outer[0]==-C*U and inward[0][0]==0 and F<B and
            all(y0<y1 for (y0,_),(y1,_) in zip(inward,inward[1:])), "radial caps")
    weights = [(tuple(p),Q(w,DEN)) for p,w in row["weights"]]
    gamma = [Q(w,DEN) for w in row["gamma"]]
    for p,w in weights:
        require(w>0 and all(excluded(f,U) or (row.get("open_upper",False) and (len(f)-1)*U==1)
                            for f in factor(p)), ("auxiliary exception",p,U))
    pending = [(l,U,0)]
    floors = []
    while pending:
        lo,hi,level = pending.pop()
        gaps = scalar_endpoints(lo,hi,row,F,B)
        if gaps is not None and all(gap>0 for gap in gaps) and inward_ok(lo,hi,row,inward):
            floors.append(min(gap.lower() for gap in gaps))
        else:
            require(level<16,("scalar subdivision",lo,hi,str(gaps)))
            mid = (lo+hi)/2
            pending.extend(((lo,mid,level+1),(mid,hi,level+1)))
    print(f"[{l}, {U}] scalar cells {len(floors)}, margin {min(floors)}, head floor {head}",flush=True)
    if not scalar_only:
        counts = [circle((-ball(y)).exp(),ball(cap),gamma,weights) for y,cap in caps]
        print(f"[{l}, {U}] {len(counts)} circles, {sum(counts)} arcs",flush=True)
    return U


def verify_independent(args):
    row, left, scalar_only = args
    ctx.prec = 160
    return verify(row,left,scalar_only)


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--freeze",nargs="+")
    parser.add_argument("--scalar-only",action="store_true",help="Development check with unverified circle caps")
    parser.add_argument("--end",type=Q,required=True)
    parser.add_argument("--start",type=Q,default=START)
    parser.add_argument("--file",default="columns.json")
    parser.add_argument("--jobs",type=int,default=1)
    args = parser.parse_args()
    ctx.prec = 160
    if args.freeze:
        freeze(args.freeze,args.start,args.end,args.file)
        return
    c = ball(C)
    require((2*c).exp()-(2*c/3).exp()-1>0, "plastic constant comparison")
    left = args.start
    jobs = []
    rows = json.loads((HERE/args.file).read_text(encoding="utf-8"))
    require(not any(row.get("open_upper",False) for row in rows[:-1]), "open endpoint only on final row")
    for row in rows:
        require(left==Q(row["left"]), ("interval join",left,row["left"]))
        jobs.append((row,left,args.scalar_only))
        left = Q(row["upper"])
    require(left==args.end,("endpoint",left,args.end))
    if args.jobs == 1:
        for job in jobs:
            verify_independent(job)
    else:
        from concurrent.futures import ProcessPoolExecutor
        with ProcessPoolExecutor(max_workers=args.jobs) as pool:
            list(pool.map(verify_independent,jobs))
    if args.scalar_only:
        print(f"Checked scalar inequalities through {left}, assuming the listed circle caps.")
    elif rows[-1].get("open_upper",False):
        print(f"Verified scalar and circle bounds through {left}, and all exclusions on [{args.start}, {left}).")
    elif args.start != START:
        print(f"Verified closed interval [{args.start}, {left}].")
    else:
        print(f"Verified uniform slope {1/left}.")


if __name__ == "__main__":
    main()
