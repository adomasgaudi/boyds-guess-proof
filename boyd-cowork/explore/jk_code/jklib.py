# Library for the class  P = eps*P^* + sigma*z^k*C(z),  C squarefree product of cyclotomic polynomials, deg C = d-2k.
import numpy as np, itertools, math
from functools import lru_cache

def totient(n):
    r=n; p=2; m=n
    while p*p<=m:
        if m%p==0:
            while m%p==0: m//=p
            r-=r//p
        p+=1
    if m>1: r-=r//m
    return r

@lru_cache(None)
def cyclo(n):
    """coefficients (ascending, python ints) of Phi_n"""
    # x^n - 1 = prod_{e|n} Phi_e
    num=[-1]+[0]*(n-1)+[1]
    for e in range(1,n):
        if n%e==0:
            den=cyclo(e)
            # exact division
            q=[0]*(len(num)-len(den)+1); r=list(num)
            for i in range(len(q)-1,-1,-1):
                q[i]=r[i+len(den)-1]//den[-1]
                for t,dc in enumerate(den): r[i+t]-=q[i]*dc
            num=q
    return tuple(num)

def polymul(a,b):
    r=[0]*(len(a)+len(b)-1)
    for i,x in enumerate(a):
        if x:
            for j,y in enumerate(b): r[i+j]+=x*y
    return r

def cyc_index_sets(N, need1, maxn=None):
    """all sets of distinct n with sum phi(n) = N; 1 in set iff need1"""
    cand=[n for n in range(2, 6*N+10) if totient(n)<=N] if N>0 else []
    cand.sort(key=lambda n:(totient(n),n))
    ph=[totient(n) for n in cand]
    res=[]
    target=N-(1 if need1 else 0)
    def rec(i,rem,cur):
        if rem==0: res.append(tuple(([1] if need1 else [])+cur)); return
        for t in range(i,len(cand)):
            if ph[t]>rem: break
            rec(t+1,rem-ph[t],cur+[cand[t]])
    if target>=0: rec(0,target,[])
    return res

def cprod(ns):
    c=[1]
    for n in ns: c=polymul(c,cyclo(n))
    return c

def count_inside(P_asc_batch):
    """P_asc_batch: (B,d+1) float array, monic (last col 1). returns roots (B,d) complex"""
    B,D=P_asc_batch.shape; d=D-1
    comp=np.zeros((B,d,d)); 
    comp[:,np.arange(1,d),np.arange(0,d-1)]=1.0
    comp[:,:,d-1]=-P_asc_batch[:,:d]
    return np.linalg.eigvals(comp)
