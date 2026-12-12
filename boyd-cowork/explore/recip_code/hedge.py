"""Exact hedgehog tools (W6). A capacity-1 hedgehog with n spikes <-> atoms t_k (angles on the unit circle,
increasing) with weights r_k>0, sum 1.  U(th) = sum r_k log|2 sin((th-t_k)/2)|.  Spike j <-> arc (t_j, t_{j+1}),
log-length  log L_j = 2 max_arc U;  harmonic measure of spike j = arc length / 2pi; sector angle at atom k = 2 pi r_k."""
import numpy as np
from scipy.optimize import brentq, minimize

def U(th, t, r):
    return float(np.sum(r*np.log(np.abs(2*np.sin((th-t)/2)))))
def dU(th, t, r):
    return float(0.5*np.sum(r/np.tan((th-t)/2)))

def loglens(t, r):
    """t sorted in [0,2pi), r weights. returns (logL_j, arc lengths, argmax)"""
    n=len(t); out=np.empty(n); arcs=np.empty(n); am=np.empty(n)
    for j in range(n):
        a=t[j]; b=t[(j+1)%n]+(2*np.pi if j==n-1 else 0.0)
        w=b-a; arcs[j]=w
        if w<1e-13: out[j]=-np.inf; am[j]=a; continue
        lo=a+w*1e-9; hi=b-w*1e-9
        flo=dU(lo,t,r); fhi=dU(hi,t,r)
        if flo<=0: x=lo
        elif fhi>=0: x=hi
        else: x=brentq(dU, lo, hi, args=(t,r), xtol=1e-14, rtol=1e-14)
        out[j]=2*U(x,t,r); am[j]=x
    return out, arcs, am

def unpack(x, p):
    g=np.exp(x[:p]-np.max(x[:p])); g=g/g.sum()*2*np.pi
    t=np.concatenate(([0.0],np.cumsum(g)[:-1]))
    w=np.exp(x[p:2*p]-np.max(x[p:2*p])); r=w/w.sum()
    return t, r

def best_c(e, nu, tries=20, seed=0, verbose=False):
    """pattern e (list of exponents, e.g. [4,2] or [4,2,0,0]); N/d = nu.  A degree-d family with N=nu*d spikes,
    periodic with period p=len(e): spike j allowed log-length e_j*c/d.  Returns the least c for which a
    capacity>=1 hedgehog of this pattern exists (over all angles), found numerically (upper bound for the inf)."""
    e=np.asarray(e,float); p=len(e); rng=np.random.default_rng(seed)
    def worst(x):
        t,r=unpack(x,p); ll,_,_=loglens(t,r)
        # need ll_j <= e_j*c*nu/p
        return ll
    def obj(x):
        ll=worst(x)
        pos=e>0
        c=np.max(ll[pos]*p/(nu*e[pos])) if pos.any() else 0.0
        pen=np.sum(np.maximum(ll[~pos],0.0)) if (~pos).any() else 0.0
        return max(c,0)+50*pen if pen>0 else c
    best=(np.inf,None)
    for k in range(tries):
        x0=rng.normal(0,0.7,2*p)
        if k==0: x0=np.zeros(2*p)
        res=minimize(obj,x0,method='Nelder-Mead',options=dict(xatol=1e-10,fatol=1e-12,maxiter=4000*p,maxfev=4000*p))
        res=minimize(obj,res.x,method='Nelder-Mead',options=dict(xatol=1e-11,fatol=1e-13,maxiter=4000*p,maxfev=4000*p))
        if res.fun<best[0]: best=(res.fun,res.x)
    t,r=unpack(best[1],p); ll,arcs,_=loglens(t,r)
    return best[0], t, r, ll, arcs

def best_c_slsqp(e, nu, tries=6, seed=0, x_init=None):
    """Same as best_c, SLSQP on (x, c): minimise c s.t. e_j*c*nu/p - logL_j >= 0."""
    e=np.asarray(e,float); p=len(e); rng=np.random.default_rng(seed)
    def cons(v):
        t,r=unpack(v[:-1],p); ll,_,_=loglens(t,r)
        ll=np.where(np.isfinite(ll),ll,-50.0)
        return e*v[-1]*nu/p-ll
    best=(np.inf,None)
    for k in range(tries):
        x0=np.zeros(2*p) if k==0 else rng.normal(0,0.5,2*p)
        if x_init is not None and k==0: x0=np.array(x_init,float)
        t,r=unpack(x0,p); ll,_,_=loglens(t,r)
        pos=e>0; c0=max(np.max(ll[pos]*p/(nu*e[pos])),0.1)+ (5.0 if (ll[~pos]>0).any() else 0)
        v0=np.concatenate((x0,[c0]))
        res=minimize(lambda v:v[-1], v0, jac=lambda v:np.concatenate((np.zeros(2*p),[1.0])), method='SLSQP',
                     constraints=[dict(type='ineq',fun=cons)], options=dict(maxiter=400,ftol=1e-12))
        v=res.x; viol=np.min(cons(v))
        if viol>-1e-7 and v[-1]<best[0]: best=(v[-1],v[:-1].copy())
    if best[1] is None: return np.inf,None,None,None,None
    t,r=unpack(best[1],p); ll,arcs,_=loglens(t,r)
    return best[0], t, r, ll, arcs
