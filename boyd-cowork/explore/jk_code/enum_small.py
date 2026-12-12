# Exhaustive enumeration of the class within a box: free coefficients a_i (1<=i<d/2, and i=d/2 if eps=+1) in [-h,h].
# P_i - eps*P_{d-i} = U_i, U = sigma*z^k*C.  Keeps members with exactly k roots inside, none on the circle (tol), 
# records G=house^d.  Usage: enum_small(dmin,dmax,h,wedge_only)
import numpy as np, itertools, math, sys, json
sys.path.insert(0,'/home/claude/boyd/explore/jk_code')
from jklib import *

def members(d,k,h,Gmax=None,tol=1e-7):
    N=d-2*k; out=[]
    for eps in (1,-1):
        for ns in cyc_index_sets(N, need1=(eps==1)):
            C=cprod(ns)
            for sigma in (1,-1):
                U=[0]*(d+1)
                for i,c in enumerate(C): U[k+i]=sigma*c
                # antisymmetry check U* = -eps U
                assert all(U[d-i]==-eps*U[i] for i in range(d+1))
                if d%2==0 and eps==-1 and U[d//2]%2: continue
                free=list(range(1,(d+1)//2))
                if d%2==0 and eps==1: free.append(d//2)
                grid=np.array(list(itertools.product(range(-h,h+1),repeat=len(free))),dtype=float)
                B=len(grid); P=np.zeros((B,d+1)); P[:,0]=eps; P[:,d]=1
                for t,i in enumerate(free):
                    P[:,i]=grid[:,t]
                    if i!=d-i: P[:,d-i]=eps*(grid[:,t]-U[i])
                if d%2==0 and eps==-1: P[:,d//2]=U[d//2]/2
                for s in range(0,B,20000):
                    Pb=P[s:s+20000]; r=count_inside(Pb); a=np.abs(r)
                    kin=(a<1-tol).sum(1); onc=(np.abs(a-1)<=tol).sum(1)
                    ok=(kin==k)&(onc==0)
                    Hh=a.max(1)
                    for idx in np.nonzero(ok)[0]:
                        G=Hh[idx]**d
                        if Gmax is None or G<Gmax:
                            Mm=float(np.prod(np.maximum(1,a[idx])))
                            out.append((float(G),d,k,eps,sigma,ns,Mm,[int(x) for x in Pb[idx]]))
    return out
