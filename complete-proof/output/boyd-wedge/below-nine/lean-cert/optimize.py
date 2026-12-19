"""Fit Boyd certificates by constraint generation. Validate the output separately."""
import argparse
from functools import cache
import json
import os
from pathlib import Path
import sys

os.environ["OPENBLAS_NUM_THREADS"] = "1"
os.environ["OMP_NUM_THREADS"] = "1"

import numpy as np
from flint import ctx
from scipy.optimize import linprog, minimize_scalar

HERE = Path(__file__).resolve().parent
PROXIMITY = HERE.parent / "proximity"
sys.path.insert(0, str(HERE.parent / "consolidated"))
sys.path.append(str(PROXIMITY))
from fit import choose_head
from model import C, DEN, Q, excluded, factor, read_pool
from radial_fit import gain, radial

SOURCE = json.loads((PROXIMITY / "columns.json").read_text(encoding="utf-8"))
POOL = sorted({tuple(p) for row in SOURCE for p, _ in row["weights"]})
DEPTHS = "0,.12,.23,.34,.45,.60,.85,1.2,1.8,2.8"
DEFAULT_PADS = (.00015, .00006, .000045)


def template_for(upper):
    return min(SOURCE,key=lambda row: abs(Q(row["upper"])-upper))


@cache
def eligible(poly, upper, open_upper):
    return all(excluded(f, upper) or (open_upper and (len(f)-1)*upper == 1)
               for f in factor(poly))


def setup(row, u, ns):
    c, h, L = float(C), float(Q(row["tilt"])), row["width"]
    p = float(Q(row["head"])) * np.exp(c) / 2
    v = c*u
    k = 2*np.sinh(v)/u
    t = float(Q(row["anchor"]))
    ell = 1-2*p*k*t

    def weight(x):
        return 1-h*x*np.maximum(1-x/L,0)

    g = p*k/ell
    D = p*u*np.exp(4*v)*k*k/weight(u)
    scale = D/(k*ell)
    x = 2*L*c
    fo = h*L*(x-1+np.exp(-x))/x**2
    base = np.exp(v)-2*np.sinh(c)-D*(2*c+h/2)-k*ell*g*t*t
    cost = k*ell*ns*np.exp(4*(ns-1)*v)*weight(u)/(4*g*weight(ns*u))
    return c, h, L, scale, fo, k*ell, base, cost


def raise_caps(row, padding, size=8193):
    """Find missed sampled maxima after rational rounding; Arb decides validity."""
    angle = np.linspace(0,np.pi,size)
    omega = np.exp(1j*angle)
    gamma = np.array([0,1,*[g/DEN for g in row["gamma"]]])[::-1]
    weights = [(p,w/DEN) for p,w in row["weights"]]

    def value(z):
        return np.polyval(gamma,z).real+sum(
            w*np.log(np.maximum(1e-100,abs(np.polyval(p,z)))) for p,w in weights)

    for cell,pad in zip(row["caps"],padding):
        depth,cap = cell
        radius = np.exp(-float(Q(depth)))
        vals = value(radius*omega)
        top = max(vals)
        peaks = np.flatnonzero((vals[:-2]<=vals[1:-1]) & (vals[2:]<=vals[1:-1]))+1
        for j in peaks[np.argsort(vals[peaks])[-12:]]:
            if vals[j]<top-0.00005:
                continue
            peak = minimize_scalar(lambda x:-value(radius*np.exp(1j*x)),method="bounded",
                                   bounds=(angle[j-1],angle[j+1]),options={"xatol":1e-12})
            top = max(top,-peak.fun)
        cell[1] = f"{max(float(Q(cap)),top+pad):.12f}"
    return row


def fit(left, upper, example, depths, pads=DEFAULT_PADS, degree=12, penalty=0.,
        size=513, degree_limit=63, reweight=False, pool=POOL, grid_scale=1,
        carlson=None, anchor=None, width=None, tilt=None, fixed_gamma=False,
        reserve=.00009, digits=8, iterations=70, cost_weighted=False, support=None):
    """Maximize a sampled lower bound on both scalar endpoint margins."""
    row = example.copy()
    row.update(left=str(left), upper=str(upper), open_upper=upper==Q(1,3))
    L = row["width"] if width is None else width
    h = Q(row["tilt"]) if tilt is None else tilt
    sigma = Q(row["carlson"]) if carlson is None else carlson
    row.update(width=L, tilt=str(h), carlson=str(sigma),
               head=str(choose_head(left, upper, L, h, sigma)))
    if anchor is not None:
        row["anchor"] = str(anchor)
    pool = [p for p in pool if len(p)-1<=degree_limit and eligible(p,upper,row["open_upper"])]
    n, m = len(pool), len(depths)+1
    ns = np.arange(2,degree+1)
    k = len(ns)
    # Variables are weights, harmonics, B, F, the remaining caps, A, aSlope, b,
    # and the minimum scalar gap. Harmonic cost is imposed by supporting planes.
    I = n+k
    J = I+m
    S = J+3
    # Each harmonic square has its own epigraph. Its price depends on u,
    # but a single family of tangent planes serves all scalar constraints.
    shape = S+1+(0 if fixed_gamma else k)
    qdepths = [-C*upper,*depths]
    y = np.array([float(d) for d in depths])
    points = np.exp(-np.array([float(d) for d in qdepths])[:,None]
                    +1j*np.linspace(0,np.pi,size)).ravel()
    harmonics = (points[:,None]**ns).real
    logs = np.column_stack([np.log(np.maximum(1e-100,abs(np.polyval(p,points)))) for p in pool])
    uv = float(upper)
    dv = uv-float(left)
    pad = np.r_[pads[0],pads[1],np.repeat(pads[2],m-2)]
    angular_rhs = -points.real-np.repeat(pad,size)
    # Every cap has its own angle constraints; reprice all polynomials at once.
    angular = np.zeros((len(points),shape))
    angular[:,:n] = logs
    angular[:,n:I] = harmonics
    angular[np.arange(len(points)),I+np.arange(len(points))//size] = -1
    nodes = set(range(0,len(points),max(1,(size-1)//24)))
    nodes.update(size*(j+1)-1 for j in range(m))

    fixed, rhs, scalars = [], [], []

    def constraint(entries, bound):
        coeff = np.zeros(shape)
        for index, value in entries:
            coeff[index] = value
        fixed.append(coeff)
        rhs.append(bound)

    constraint([(I,-1),(I+1,1)],-1e-8)
    for u in np.linspace(float(left),uv,5*grid_scale):
        c,h,L,scale,fo,ke,base,cost = setup(row,u,ns)
        ratios = np.linspace(0,1,17*grid_scale+1)
        yy = (y[:-1,None]+np.diff(y)[:,None]*ratios).ravel()
        yy = np.maximum(1e-12,yy)
        w = yy/u
        floor = scale*radial(w,u,c,L,h,"strong")
        for idx,(ww,ff) in enumerate(zip(w,floor)):
            j,t = divmod(idx,len(ratios))
            f = ratios[t]
            constraint([(I+1+j,1-f),(I+2+j,f),(J,-1),(J+1,-(uv-u)),(J+2,-ww)],
                       ff-reserve)
        wlast = y[-1]/u
        cross = gain(np.array([wlast]),u,c,L,h,"strong")[0]/np.log(np.cosh(y[-1]))
        constraint([(J+2,-1)],scale*cross*u-2e-7)
        constraint([(I+m-1,1),(J,-1),(J+1,-(uv-u)),(J+2,-wlast)],
                   scale*cross*(y[-1]-np.log(2))-reserve)
        constraint([(I,-u/(c*uv)),(I+1,u/(c*uv)),(J+2,-1)],
                   scale*(2/c-h/(2*c*c))-2e-7)
        for s in (u,1-u):
            coeff = np.zeros(shape)
            coeff[I:I+2] = ke*(1-s)*np.array([u/uv,1-u/uv])
            coeff[J:S] = ke*np.array([s,s*(uv-u),(1-s)*c])
            coeff[S] = 1
            scalars.append((coeff,base+ke*(1-s)*scale*fo,cost))

    initial = np.zeros(k)
    for j,g in enumerate(example["gamma"][:k]):
        initial[j] = g/DEN
    if fixed_gamma:
        for coeff,bound,cost in scalars:
            fixed.append(coeff)
            rhs.append(bound-np.dot(cost,initial**2))
    else:
        charge = np.sqrt(np.max([cost for _,_,cost in scalars],axis=0))
        for coeff,bound,cost in scalars:
            coeff[S+1:] = cost/charge**2
            fixed.append(coeff)
            rhs.append(bound)

        def square_plane(j,g):
            constraint([(n+j,2*g*charge[j]),(S+1+j,-1)],g*g)

        for j,g in enumerate(initial):
            for displacement in np.linspace(-.1,.1,11):
                square_plane(j,(g*charge[j]+displacement))
    objective = np.zeros(shape)
    objective[S] = -1
    scale_penalty = np.sqrt([len(p)-1 for p in pool])
    if cost_weighted:
        scale_penalty *= np.sqrt([sum(abs(a) for a in p) for p in pool])
    objective[:n] = penalty*scale_penalty
    gamma_bounds = [(g,g) for g in initial] if fixed_gamma else [(-.5,.5)]*k
    bounds = [(0,None)]*n + gamma_bounds + [(None,None)]*(m+4)
    if not fixed_gamma:
        bounds += [(0,None)]*k
    best = None
    for iteration in range(iterations):
        indices = sorted(nodes)
        sol = linprog(objective,A_ub=np.vstack((angular[indices],fixed)),
                      b_ub=np.r_[angular_rhs[indices],rhs],bounds=bounds,method="highs",
                      options={"dual_feasibility_tolerance":1e-8,"primal_feasibility_tolerance":1e-8})
        if not sol.success:
            raise ArithmeticError(sol.message)
        x = sol.x
        gamma = x[n:I]
        violation = (angular@x-angular_rhs).reshape(m,size)
        for j, v in enumerate(violation):
            nodes.update(j*size+i for i in np.argsort(v)[-12:] if v[i]>2e-8)
        if fixed_gamma:
            error = 0.
        else:
            scaled = gamma*charge
            errors = scaled**2-x[S+1:]
            error = max(0.,max(np.dot(cost/charge**2,errors) for _,_,cost in scalars))
            for j in np.flatnonzero(errors>1e-8):
                square_plane(j,scaled[j])
        if len(indices)==len(nodes):
            incumbent = sol.fun+max(0,error)
            if best is None or incumbent < best[0]:
                best = incumbent,x.copy(),x[S]-max(0,error)
                if support is not None:
                    dual = -sol.ineqlin.marginals[:len(indices)]
                    selected = dual>1e-10
                    support.update(points=points[np.array(indices)[selected]],mass=dual[selected])
        if len(indices)==len(nodes) and error <= 2e-7:
            if reweight and reweight is True and penalty:
                objective[:n] = penalty*scale_penalty/(1+100*x[:n])
                reweight = "done"
                best = None
                continue
            break
    if best is None:
        raise ArithmeticError(("LP constraints did not converge",error,len(nodes),len(indices)))
    _,x,gap = best
    gamma = x[n:I]

    row["caps"] = [[str(d),f"{v:.12f}"] for d,v in zip(qdepths,x[I:J])]
    row["a"],row["aSlope"],row["b"] = (f"{v:.12f}" for v in x[J:S])
    tick = 10**(8-digits)
    row["gamma"] = [round(g*DEN/tick)*tick for g in gamma]
    while row["gamma"] and row["gamma"][-1]==0:
        row["gamma"].pop()
    row["weights"] = [[list(p),round(w*DEN/tick)*tick] for p,w in zip(pool,x[:n])
                      if round(w*DEN/tick)>0]
    return row,gap


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--rows",nargs="+",type=int,default=[1])
    parser.add_argument("--interval",nargs=2,type=Q)
    parser.add_argument("--depths",default=DEPTHS)
    parser.add_argument("--pads",nargs=3,type=float,default=DEFAULT_PADS)
    parser.add_argument("--degree",type=int,default=12)
    parser.add_argument("--limit",type=int,default=63)
    parser.add_argument("--size",type=int,default=513)
    parser.add_argument("--grid-scale",type=int,default=1)
    parser.add_argument("--penalty",type=float,default=0.)
    parser.add_argument("--reweight",action="store_true")
    parser.add_argument("--more-polys",action="store_true")
    parser.add_argument("--fixed-gamma",action="store_true")
    parser.add_argument("--digits",type=int,default=8)
    parser.add_argument("--jobs",type=int,default=1)
    parser.add_argument("--save",type=Path,required=True)
    args = parser.parse_args()
    depths = list(map(Q,args.depths.split(",")))
    pool = POOL
    if args.more_polys:
        pool = sorted(set(pool).union(read_pool("short")))
    tasks = []
    for i in args.rows:
        template = SOURCE[i-1]
        l,r = args.interval or [Q(template["left"]),Q(template["upper"])]
        tasks.append((i,l,r,template,depths,args,pool))
    if args.jobs==1:
        out = list(map(command_fit,tasks))
    else:
        from concurrent.futures import ProcessPoolExecutor
        with ProcessPoolExecutor(max_workers=args.jobs) as executor:
            out = list(executor.map(command_fit,tasks))
    args.save.write_text(json.dumps(out,separators=(",",":"))+"\n",encoding="utf-8")


def command_fit(task):
    i,l,r,template,depths,args,pool = task
    ctx.prec = 100
    row,gap = fit(l,r,template,depths,args.pads,args.degree,args.penalty,args.size,
                  args.limit,args.reweight,pool,args.grid_scale,
                  fixed_gamma=args.fixed_gamma,digits=args.digits)
    print(f"{i:02} [{l}, {r}] {gap:+.9g}, {len(row['caps'])} caps, "
          f"{len(row['weights'])} active, sum degree {sum(len(p)-1 for p,_ in row['weights'])}",
          flush=True)
    return row


if __name__ == "__main__":
    ctx.prec = 100
    main()

