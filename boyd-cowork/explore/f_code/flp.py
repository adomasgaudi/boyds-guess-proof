# Float LP design of certificates (Lemma 5 of BOYD-F.md), then rationalisation.  Rigorous checking is in fverify.py.
import numpy as np, json, sys
from math import gcd
from fractions import Fraction as Fr
from scipy.optimize import linprog
np.seterr(divide='ignore')
THETA=1.3247179572447460260
LB=1.5*np.log(THETA)
L0=Fr(4218070,10**7)            # rational, > LB = 0.42180696...  (checked in fverify.py)
_PA={}
def angles(n):
    if n not in _PA: _PA[n]=np.array([2*np.pi*a/n for a in range(1,n+1) if gcd(a,n)==1])
    return _PA[n]
def logPhi(n,r,th):
    out=np.zeros(th.shape)
    for a in angles(n): out+=0.5*np.log(r*r-2*r*np.cos(th-a)+1)
    return out
def up(x,den=10**6):
    """rational >= x with denominator den"""
    return Fr(int(np.floor(x*den))+1,den)
def radii(d0):
    """rational R1 >= exp(L0/d0), r2 <= exp(-L0), Lam >= log(1/r2), all exact rationals"""
    R1=up(np.exp(float(L0)/d0)+1e-9,10**8); r2=Fr(int(np.floor(np.exp(-float(L0))*10**6))-1,10**6)
    Lam=up(-np.log(float(r2))+1e-9,10**8)
    return R1,r2,Lam
def kappa(n,d0):
    t=n*float(L0)/d0; return up(np.sinh(t)/t+1e-9,10**8)
def design(n,sig,d0,k,sstar,x0,keys,nt=2400):
    """LP: minimise L0[(1-k s*) a + s*(k w0 + w1 x0)] + lam x0 subject to (C0),(C1),(C2) on a theta grid."""
    R1,r2,Lam=radii(d0); kap=float(kappa(n,d0)); L=float(L0)
    TH=(np.arange(nt)+0.5)*np.pi/nt
    F0=np.array([logPhi(q,1.0,TH) for q in keys]).T
    F1=np.array([logPhi(q,float(R1),TH) for q in keys]).T
    F2=np.array([logPhi(q,float(r2),TH) for q in keys]).T
    F0=np.maximum(F0,-60.0)
    c=sig*np.cos(n*TH); t1=2*n*(kap*np.maximum(c,0)+np.minimum(c,0))
    nN=len(keys); one=np.ones((nt,1)); zer=np.zeros((nt,1))
    A=np.vstack([np.hstack([F0,-one,zer,zer,zer]),np.hstack([F0,zer,zer,-one,zer]),
                 np.hstack([F1,-one,-one,zer,zer]),np.hstack([F2,zer,zer,-one,-float(Lam)*one])])
    b=np.r_[np.zeros(2*nt),-t1,np.zeros(nt)]
    obj=np.r_[np.zeros(nN),L*(1-k*sstar),x0,L*sstar*k,L*sstar*x0]
    bnds=[(0,None)]*nN+[(0,None),(None,None),(0,None),(None,0)]
    res=linprog(obj,A_ub=A,b_ub=b,bounds=bnds,method='highs')
    if res.status!=0: return None
    cc=res.x[:nN]; a,lam,w0,w1=res.x[nN:]
    den=10**5
    cq={int(q):Fr(int(round(v*den)),den) for q,v in zip(keys,cc) if round(v*den)>0}
    return dict(n=n,sig=sig,d0=d0,k=k,sstar=sstar,x0=x0,c=cq,lam=Fr(int(round(lam*den)),den),w1=min(Fr(0),Fr(int(round(w1*den)),den)),
                a_lp=a,w0_lp=w0,val=res.fun)
def sups(cert,ngrid=40000):
    """float estimates of the three suprema for the rationalised weights (for choosing a, w0)"""
    n,sig,d0=cert['n'],cert['sig'],cert['d0']; R1,r2,Lam=radii(d0); kap=float(kappa(n,d0))
    TH=np.linspace(0,np.pi,ngrid+1)
    def W(r):
        out=np.zeros(TH.shape)
        for q,cq in cert['c'].items(): out+=float(cq)*logPhi(q,r,TH)
        return out
    c=sig*np.cos(n*TH); t1=2*n*(kap*np.maximum(c,0)+np.minimum(c,0))
    return float(np.max(W(1.0))),float(np.max(W(float(R1))+t1)),float(np.max(W(float(r2))))
def finalize(cert,margin=3e-4):
    v0,v1,v2=sups(cert); R1,r2,Lam=radii(cert['d0'])
    a=max(v0,v1-float(cert['lam']))+margin; w0=max(v0,v2-float(cert['w1'])*float(Lam))+margin
    cert=dict(cert); cert['a']=up(a,10**5); cert['w0']=up(w0,10**5); return cert
def tojson(c):
    d=dict(c); d['c']={str(q):str(v) for q,v in c['c'].items()}
    for key in ('lam','w1','a','w0'): d[key]=str(c[key])
    return d
def fromjson(d):
    c=dict(d); c['c']={int(q):Fr(v) for q,v in d['c'].items()}
    for key in ('lam','w1','a','w0'): c[key]=Fr(d[key])
    return c
def keyset(n,N=80,mult=60):
    return sorted(set(range(1,N+1))|{n*j for j in range(1,mult+1)})
if __name__=="__main__":
    # flp.py k d0 out.json  n:sig:sstar:x0frac ...   (sstar given as 1/D with D number, 0 for infinity)
    k=int(sys.argv[1]); d0=int(sys.argv[2]); out=sys.argv[3]; res=[]
    for spec in sys.argv[4:]:
        n,sig,D,xf=spec.split(':'); n=int(n); sig=int(sig); sstar=0.0 if D=='inf' else 1/float(D)
        x0=float(xf)*LB*(1-k*sstar)
        c=design(n,sig,d0,k,sstar,x0,keyset(n))
        if c is None: print('LP failed',spec); continue
        c=finalize(c); res.append(tojson(c))
        L=float(L0); val=float(c['lam'])*x0+L*(float(c['a'])*(1-k*sstar)+sstar*(k*float(c['w0'])+float(c['w1'])*x0))
        print(spec,'LP %.5f final %.5f'%(c['val'],val),'a %.5f lam %.5f w0 %.4f w1 %.4f'%(float(c['a']),float(c['lam']),float(c['w0']),float(c['w1'])),'active q',sorted(c['c']),flush=True)
    import os
    old=json.load(open(out)) if os.path.exists(out) else []
    json.dump(old+res,open(out,'w'))
