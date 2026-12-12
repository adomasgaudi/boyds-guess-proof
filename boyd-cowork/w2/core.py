# Core numerics for Theorem F (auxiliary-function / LP route).  numpy + scipy only.
# See /home/claude/boyd/explore/BOYD-F.md for the mathematics (Lemma 5 = certificate lemma).
import numpy as np
from math import gcd
from scipy.optimize import linprog
np.seterr(divide='ignore')
THETA=1.3247179572447460260
LB=1.5*np.log(THETA)          # log theta^(3/2) = 0.421807...
_PA={}
def angles(n):
    """arguments in (0,2pi] of the primitive n-th roots of unity"""
    if n not in _PA: _PA[n]=np.array([2*np.pi*a/n for a in range(1,n+1) if gcd(a,n)==1])
    return _PA[n]
def logPhi(n,r,th):
    """log|Phi_n(r e^{i th})| for scalar r, array th"""
    out=np.zeros(th.shape)
    for a in angles(n): out+=0.5*np.log(r*r-2*r*np.cos(th-a)+1)
    return out
def cert(m,sig,d0,k,x0,keys,nt=3000,L=LB,relax=True,uniform=False):
    """LP certificate (Lemma 5).  Unknowns c_n>=0 (n in keys), a>=0, lam, w0>=0, w1<=0.
       rows (theta grid on [0,pi], all functions are even in theta):
        (C0) sum c log|Phi_n(e^{i th})|                                   <= a      and <= w0
        (C1) sig*2m*kap*cos(m th) [relaxed: 2m(kap c^+ - c^-)] + sum c log|Phi_n(e^{tau0} e^{i th})| <= a+lam
        (C2) sum c log|Phi_n(e^{-L} e^{i th})|                             <= w0 + w1*L
       objective  L(1-k/d0) a + x0 lam + tau0 (k w0 + x0 w1)."""
    tau0=L/d0; kap=np.sinh(m*tau0)/(m*tau0)
    TH=(np.arange(nt)+0.5)*np.pi/nt
    F0=np.array([logPhi(q,1.0,TH) for q in keys]).T
    F1=np.array([logPhi(q,np.exp(tau0),TH) for q in keys]).T
    F2=np.array([logPhi(q,np.exp(-L),TH) for q in keys]).T
    c=sig*np.cos(m*TH)
    t1=2*m*(kap*np.maximum(c,0)+np.minimum(c,0)) if relax else 2*m*kap*c
    nN=len(keys); one=np.ones((nt,1)); zer=np.zeros((nt,1))
    A=np.vstack([np.hstack([F0,-one,zer,zer,zer]),
                 np.hstack([F0,zer,zer,-one,zer]),
                 np.hstack([F1,-one,-one,zer,zer]),
                 np.hstack([F2,zer,zer,-one,-L*one])])
    b=np.r_[np.zeros(2*nt),-t1,np.zeros(nt)]
    fin=np.isfinite(A).all(axis=1); A=A[fin]; b=b[fin]
    obj=np.r_[np.zeros(nN), L*(1 if uniform else 1-k/d0), x0, tau0*k, tau0*x0]
    bnds=[(0,None)]*nN+[(0,None),(None,None),(0,None),(None,0)]
    res=linprog(obj,A_ub=A,b_ub=b,bounds=bnds,method='highs')
    if res.status!=0: return None
    cc=res.x[:nN]; a,lam,w0,w1=res.x[nN:]
    keep=cc>1e-9
    return dict(m=m,sig=sig,d0=d0,k=k,keys=[q for q,kp in zip(keys,keep) if kp],c=cc[keep],a=a,lam=lam,w0=w0,w1=w1,val=res.fun,x0=x0,L=L,relax=relax,verified=False)
def _cellmax_log(n,r,tha,thb):
    """rigorous upper bound of log|Phi_n(r e^{i th})| on each cell [tha,thb] (arrays)"""
    out=np.zeros(tha.shape)
    for a in angles(n):
        # largest angular distance from a to the cell
        da=np.abs((tha-a+np.pi)%(2*np.pi)-np.pi); db=np.abs((thb-a+np.pi)%(2*np.pi)-np.pi)
        dm=np.maximum(da,db)
        anti=((a+np.pi-tha)%(2*np.pi))<=(thb-tha)      # antipode of the root inside the cell
        cosm=np.where(anti,-1.0,np.cos(dm))
        out+=0.5*np.log(r*r-2*r*cosm+1)
    return out
def verify(r,ncell=20000):
    """Rigorous (up to float rounding) verification of (C0),(C1),(C2) on [0,pi] by cells; all functions are even in theta.
       Returns the certificate with a,w0 increased so that all three inequalities hold on every cell."""
    m,sig,L=r['m'],r['sig'],r['L']; tau0=L/r['d0']; kap=np.sinh(m*tau0)/(m*tau0)
    e=np.linspace(0,np.pi,ncell+1); tha,thb=e[:-1],e[1:]
    def pot(rad):
        out=np.zeros(ncell)
        for q,cq in zip(r['keys'],r['c']): out+=cq*_cellmax_log(q,rad,tha,thb)
        return out
    P0=pot(1.0); P1=pot(np.exp(tau0)); P2=pot(np.exp(-L))
    w=thb-tha
    cm=np.maximum(sig*np.cos(m*tha),sig*np.cos(m*thb))+(m*w)**2/8      # upper bound of sig*cos(m th) on the cell
    cm=np.minimum(cm,1.0)
    t1=2*m*(kap*np.maximum(cm,0)+np.minimum(cm,0)) if r['relax'] else 2*m*kap*cm
    v0=float(np.max(P0)); v1=float(np.max(P1+t1)); v2=float(np.max(P2))
    out=dict(r)
    a=max(r['a'],v0,v1-r['lam'])
    w0=max(r['w0'],v0,v2-r['w1']*L)
    out.update(a=a+1e-9,w0=w0+1e-9,verified=True,slack_a=a-r['a'],slack_w0=w0-r['w0'])
    return out
def bound_at(r,x,d,k,L=LB,uniform=False):
    """certified bound on sig*O_m at x=log M, degree d>=d0 (uniform=True: valid for every d>=d0)"""
    tau=L/d      # uniform=True: d is the START of the tail d>=D1>=d0, and the value bounds every degree >= D1
    return L*(1 if uniform else 1-k/d)*r['a']+r['lam']*x+tau*max(0.0,k*r['w0']+x*r['w1'])
