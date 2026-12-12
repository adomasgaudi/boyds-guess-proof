# Sanity tests of every identity/inequality of the proof on explicit polynomials.
import numpy as np, sys
from core import *
from pipeline import qplus
def analyse(P,N=30,verbose=True):
    P=np.array(P,dtype=float); d=len(P)-1
    al=np.roots(P); r=np.abs(al)
    assert abs(abs(P[-1])-1)<1e-9
    ins=al[r<1]; out=al[r>1]; k=len(ins)
    L=d*np.log(r.max()); x=np.sum(np.log(np.abs(out)))
    S=[np.sum(al**n-al**(-n)).real for n in range(1,k+2)]
    I=[np.sum(ins**n-ins**(-n)).real for n in range(1,k+2)]
    O=[np.sum(out**n-out**(-n)).real for n in range(1,k+2)]
    m=next(n for n in range(1,k+2) if abs(S[n-1])>1e-6)
    ok_m = m<=k
    schur = abs(I[m-1]) <= 2*m*np.sinh(x)+qplus(m,[abs(v) for v in O[:m-1]])+1e-9
    res=dict(d=d,k=k,G=np.exp(L),M=np.exp(x),m=m,S_m=S[m-1],I_m=I[m-1],O_m=O[m-1],ok_m=ok_m,schur=schur)
    # LP bound for O_n, n<=m
    keys=list(range(1,N+1)); lp=[]
    for n in range(1,m+1):
        sig=1 if O[n-1]>=0 else -1
        c=verify(cert(n,sig,d,k,x,keys,L=L*(1+1e-9),relax=False))
        b=bound_at(c,x,d,k,L=L*(1+1e-9)); lp.append((n,abs(O[n-1]),b,abs(O[n-1])<=b+1e-7))
    res['lp']=lp
    if verbose: print(res)
    return res
if __name__=="__main__":
    def tri(d,a,sa,s0):
        P=[0]*(d+1); P[0]=1; P[d-a]=sa; P[d]=s0; return P
    print('Boyd x^6+x^4-1'); analyse(tri(6,4,1,-1))
    print('Boyd x^9+x^6-1'); analyse(tri(9,6,1,-1))
    print('x^3+x^2-1'); analyse([1,1,0,-1])
    print('x^5-x-1'); analyse(tri(5,1,-1,-1))
    print('x^7-x^3... random trinomials')
    rng=np.random.default_rng(1); bad=0; tot=0
    for it in range(60):
        d=int(rng.integers(5,30)); P=rng.integers(-1,2,size=d+1); P[0]=1; P[-1]=rng.choice([-1,1])
        al=np.roots(P); r=np.abs(al)
        if np.min(np.abs(r-1))<1e-3: continue
        if np.allclose(P[::-1]*P[-1],P): continue
        k=int((r<1).sum())
        if k==0 or k>4: continue
        try: res=analyse(P,verbose=False)
        except StopIteration: print('no m<=k+1 !!',P); bad+=1; continue
        tot+=1
        if not(res['ok_m'] and res['schur'] and all(t[3] for t in res['lp'])): bad+=1; print('FAIL',list(P),res)
    print('random tests',tot,'bad',bad)
