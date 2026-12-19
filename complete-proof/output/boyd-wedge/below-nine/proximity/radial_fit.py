"""Fit log columns with separate caps at inward depth levels."""

import argparse
import json

from search import HERE, BASE, C, DEN, Q, ball, depth, excluded, read_pool, ctx
from fit import choose_head
import numpy as np
from scipy.optimize import linprog, minimize


def gain(w, u, c, L, h, proximity):
    if proximity == "none":
        return np.zeros_like(w)
    out = np.ones_like(w)
    mask = w > c
    t = 2*c/(w[mask]+c)
    out[mask] += np.log1p(t)/-np.log1p(-t)
    if proximity == "old":
        return 2*out*np.maximum(0,u*w-np.log(2))
    X = w[mask]+3*c
    out[mask] += h*(1-(1+np.exp(-L*X))/(L*X))/(X*-np.log1p(-t))
    return 2*out*(np.logaddexp(u*w,-u*w)-np.log(2))


def radial(w, u, c, L, h, proximity):
    z = 2*L*(2*c+w)
    return np.log1p(2*c/w)+h*L*(z-1+np.exp(-z))/z**2+gain(w,u,c,L,h,proximity)


def solve(u, full, example, size, degree, steps, width, tilt, carlson, proximity, open_upper):
    ctx.prec = 100
    U, c, L, h = float(u), float(C), width, float(tilt)
    alpha, anchor = Q(example["alpha"]), Q(example["anchor"])
    head = choose_head(u-Q('.0003'),u,width,tilt,carlson)
    v, T = c*U, c*(1-U)
    K, p = 2*np.sinh(v)/U,float(head)*np.exp(c)/2
    ell = 1-2*p*K*float(anchor)
    ns = np.arange(2,degree+1)
    def weight(t): return 1-h*t*np.maximum(1-t/L,0)
    D = p*U*np.exp(4*v)*K*K/weight(U)
    scale = D/(K*ell)
    depth_floor = 0. if alpha == 0 else float(depth(ball(u),alpha)[0])
    a = 2*L*c
    outward = h*L*(a-1+np.exp(-a))/a**2
    cost = ns*np.exp(4*v*(ns-1))*weight(U)/(4*p*K/ell*weight(ns*U))
    depths = np.r_[0.,0.,np.linspace(.025,1.1,44),np.arange(1.2,3.81,.1),
                   4,4.25,4.5,4.75,5,5.5,6,7,8,10,12,16,24]
    radii = np.exp(-U*depths)
    radii[0] = np.exp(v)
    omega = np.exp(1j*np.linspace(0,np.pi,size))
    points = (radii[:,None]*omega).ravel()
    harmonic = (points[:,None]**ns).real
    row_penalty = np.zeros(len(radii))
    row_penalty[2:] = scale*radial(depths[2:],U,c,L,h,proximity)
    row_penalty = np.repeat(row_penalty,size)
    # Variables are weights, B, F, A_i, b, and z.
    caps = np.zeros((len(radii),5))
    caps[0,0], caps[1,1] = -1,-1
    caps[2:,2] = -1
    caps[2:,3] = -depths[2:]
    caps[2:,4] = np.minimum(depths[2:],float(alpha))
    caps = np.repeat(caps,size,axis=0)
    cap_cost = [1-U,0,U,T,-depth_floor]
    polys = [p for p in full if excluded(p,u) or (open_upper and (len(p)-1)*u == 1)]
    poly_array = np.array([np.pad(p,(max(map(len,polys))-len(p),0)) for p in polys]).T
    pool_at = {p:i for i,p in enumerate(polys)}
    active = {pool_at[tuple(p)] for p,_ in example["weights"] if tuple(p) in pool_at}
    active.update(i for i,p in enumerate(polys) if len(p)<=3)
    nodes = set(range(0,len(points),8)) | {i*size-1 for i in range(1,len(radii)+1)}
    log_tests = {}
    planes, offsets = [], []
    gamma = np.zeros(len(ns))
    for j,g in enumerate(example["gamma"][:len(ns)]):
        gamma[j] = g/DEN
    best = None
    for step in range(steps):
        signal = points.real+harmonic@gamma-row_penalty
        for iteration in range(120):
            i,j = sorted(nodes),sorted(active)
            for k in active-log_tests.keys():
                log_tests[k] = np.log(np.maximum(1e-100,abs(np.polyval(polys[k],points))))
            tests = np.column_stack([log_tests[k] for k in j])
            matrix = np.c_[tests[i],caps[i]]
            result = linprog([0]*len(j)+cap_cost, A_ub=matrix,b_ub=-signal[i],
                             bounds=[(0,None)]*len(j)+[(None,None)]*3+
                             [(None,(4+2*h)*U*scale-0.00003 if proximity=="strong" else
                               4*U*scale-0.00003 if proximity=="old" else 0),(0,None if alpha else 0)],
                             method="highs")
            if not result.success:
                raise ArithmeticError(result.message)
            dual = -result.ineqlin.marginals
            support = dual > 1e-10
            support_points = points[np.asarray(i)[support],None]
            values = np.zeros((len(support_points),len(polys)),dtype=np.complex128)
            for coef in poly_array:
                values = values*support_points+coef
            reduced = dual[support]@np.log(np.maximum(1e-100,abs(values)))
            new = [k for k in np.argsort(reduced) if k not in active and reduced[k]<-1e-8][:40]
            remaining = signal+tests@result.x[:-5]+caps@result.x[-5:]
            more = [k for k in np.argsort(-remaining) if k not in nodes and remaining[k]>1e-8][:80]
            if not new and not more:
                break
            active.update(new)
            nodes.update(more)
        total = result.fun+np.dot(cost,gamma**2)
        if best is None or total < best[0]:
            best = total,j,result.x.copy(),gamma.copy(),[(int(k),float(w)) for k,w in zip(i,dual) if w>0]
        planes.append(dual@harmonic[i])
        offsets.append(float(result.fun-dual@harmonic[i]@gamma))
        A,b = np.asarray(planes),np.asarray(offsets)
        bundle = minimize(lambda x:x[-1]+np.dot(cost,x[:-1]**2),np.r_[gamma,result.fun],
                          jac=lambda x:np.r_[2*cost*x[:-1],1.],
                          constraints=[{"type":"ineq","fun":lambda x:x[-1]-b-A@x[:-1],
                                        "jac":lambda x:np.c_[-A,np.ones(len(A))]}],
                          method="SLSQP",options={"ftol":1e-13})
        gamma = bundle.x[:-1]
        if best[0]-bundle.fun < 3e-7:
            break
    total,j,solution,gamma,support = best
    gap = np.exp(v)-2*np.sinh(c)-D*(2*c+h/2-(1-U)*outward)-K*ell*(total+p*K/ell*float(anchor)**2)
    print(f"u={u} L={L} h={tilt} q={head} alpha={alpha} margin={gap:+.9f}, iterations {step+1}",flush=True)
    return {"upper":str(u),"alpha":str(alpha),"width":L,"tilt":str(tilt),"anchor":str(anchor),
            "head":str(head),"carlson":str(carlson),"gamma":[round(x*DEN) for x in gamma],
            "weights":[[polys[k],round(w*DEN)] for k,w in zip(j,solution) if round(w*DEN)>0],
            "scalars":[f"{v:.12f}" for v in solution[-5:]],"grid_size":size,
            "grid_depths":[f"{w:.8f}" for w in depths],"radial_margin":float(gap),"support":support,
            "proximity":proximity,"open_upper":open_upper}


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("ends",nargs="+",type=Q)
    parser.add_argument("--alpha",type=Q,default=Q('3.65'))
    parser.add_argument("--width",type=int,default=7)
    parser.add_argument("--tilt",type=Q,default=Q('.57'))
    parser.add_argument("--carlson",type=Q,default=Q('.44'))
    parser.add_argument("--size",type=int,default=257)
    parser.add_argument("--degree",type=int,default=36)
    parser.add_argument("--steps",type=int,default=25)
    parser.add_argument("--proximity",choices=["strong","old","none"],default="strong")
    parser.add_argument("--add",action="append",default=[])
    parser.add_argument("--open-upper",type=Q)
    parser.add_argument("--save",default="radial-probes.json")
    args = parser.parse_args()
    full = set(read_pool("all"))
    for path in BASE.glob("extra*.json"):
        full.update(map(tuple,json.loads(path.read_text(encoding="utf-8"))))
    for file in args.add:
        full.update(map(tuple,json.loads((HERE/file).read_text(encoding="utf-8"))))
    full = sorted(full)
    examples = json.loads((HERE / "probes.json").read_text(encoding="utf-8"))
    rows = []
    for u in args.ends:
        example = min(examples,key=lambda r:abs(Q(r["upper"])-u)) | {"alpha":str(args.alpha)}
        row = solve(u,full,example,args.size,args.degree,args.steps,args.width,args.tilt,args.carlson,
                    args.proximity,u==args.open_upper)
        row["additions"] = args.add
        rows.append(row)
        (HERE / args.save).write_text(json.dumps(rows,separators=(",",":"))+"\n",encoding="utf-8")


if __name__ == "__main__":
    main()
