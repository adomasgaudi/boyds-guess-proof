import numpy as np, time, sys, pickle
from core import *
import itertools
from schur import Rm
EXACT=True
def remainder(m,B,x):
    if m==1: return 0.0
    if m==2: return B[0]**2*np.tanh(x/2)
    crude=qplus(m,B[:m-1])
    if not EXACT: return crude
    best=0.0
    for pt in itertools.product(*[(-b,0.0,b) for b in B[:m-1]]):
        r=Rm(pt,x)
        if r is None: continue          # this (I_1..I_{m-1}) cannot occur for a Schur function
        best=max(best,r)
    return min(crude,m*best)

def qplus(m,Bs):
    """m * [z^m] exp(sum_{n<m} B_n z^n/n)  (B_n>=0): the crude remainder m*q_m^+ of Lemma 4"""
    g=np.zeros(m+1)
    for n in range(1,m): g[n]=Bs[n-1]/n
    e=np.zeros(m+1); e[0]=1
    for n in range(1,m+1): e[n]=sum(j*g[j]*e[n-j] for j in range(1,n+1))/n
    return m*e[m]
FR=(1.0,0.95,0.87,0.77,0.62)
def make_certs(d0,k,keys,x0s=None,mmax=None,ncell=20000,L=LB,xtop=None,**kw):
    xtop=xtop if xtop is not None else L*(1-k/d0)
    x0s=x0s if x0s is not None else [xtop*f for f in FR]
    out=[]
    for m in range(1,(mmax or k)+1):
        for sig in (1,-1):
            for x0 in x0s:
                r=cert(m,sig,d0,k,x0,keys,L=L,**kw)
                if r is not None: out.append(verify(r,ncell))
    return out
def Bfun(certs,n,d,k,xa,xb,L=LB,uniform=False):
    """upper bound for |O_n|, valid for all x in [xa,xb], degree d (uniform: all d>=d0)"""
    tau=L/d; kap=np.sinh(n*tau)/(n*tau)
    triv=2*n*kap*xb
    best={}
    for r in certs:
        if r['m']!=n or r['d0']>d: continue
        v=max(bound_at(r,xa,d,k,L,uniform),bound_at(r,xb,d,k,L,uniform))
        best[r['sig']]=min(best.get(r['sig'],np.inf),v)
    lp=max(best.get(1,np.inf),best.get(-1,np.inf))
    return min(triv,lp)
def check(certs,d,k,nx=400,L=LB,uniform=False):
    """worst over x-intervals and m<=k of (2m sinh x + remainder + B_m)/m ; the proof works iff < 1"""
    xmax=L if uniform else L*(1-k/d); xs=np.linspace(0,xmax,nx+1); worst=(-1,None)
    for i in range(nx):
        xa,xb=xs[i],xs[i+1]
        B=[Bfun(certs,n,d,k,xa,xb,L,uniform) for n in range(1,k+1)]
        for m in range(1,k+1):
            rem=remainder(m,B,xb)
            g=(2*m*np.sinh(xb)+rem+B[m-1])/m
            if g>worst[0]: worst=(g,(m,xb,[float(b) for b in B[:m]]))
    return worst
if __name__=="__main__":
    k=int(sys.argv[1]); N=int(sys.argv[2]); uni=sys.argv[3]=='u'; ds=[int(v) for v in sys.argv[4:]]
    keys=list(range(1,N+1))
    for d in ds:
        t=time.time()
        certs=make_certs(d,k,keys,xtop=(LB if uni else None),uniform=uni)
        w=check(certs,d,k,uniform=uni)
        print('d',d,'k',k,'uniform' if uni else '','worst %.4f'%w[0],'at m=%d x=%.4f'%(w[1][0],w[1][1]),'B',[round(b,4) for b in w[1][2]],'t %.0fs'%(time.time()-t),flush=True)
