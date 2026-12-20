import sys
from pathlib import Path
sys.path.insert(0,str(Path(__file__).resolve().parent.parent/'lean-cert'))
from optimize import *
from optimize import eligible, setup, gain, radial, choose_head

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
    pool = [p for p in pool if not isinstance(p,tuple) or (len(p)-1<=degree_limit and eligible(p,upper,row["open_upper"]))]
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
    logs = np.column_stack([np.log(np.maximum(1e-100,abs(np.polyval(p,points)))) if isinstance(p,tuple) else p.values(points) for p in pool])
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
    scale_penalty = np.ones(len(pool))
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
    row["weights"] = [[list(p) if isinstance(p,tuple) else p.name,float(w)] for p,w in zip(pool,x[:n]) if w>1e-9]
    return row,gap

