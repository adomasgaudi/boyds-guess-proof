import numpy as np
from cls import build, stats
def S(P,nmax=12):
    r=np.roots(P[::-1]); return [round(float(np.sum(r**n-r**(-n)).real),6) for n in range(1,nmax+1)]
def fser(P,n=14):
    # f = eps P / P*, eps=P(0); series coefficients
    eps=P[0]; num=eps*P; den=P[::-1]   # low->high
    f=np.zeros(n)
    for i in range(n):
        s=num[i] if i<len(num) else 0.0
        for j in range(1,i+1):
            if j<len(den): s-=den[j]*f[i-j]
        f[i]=s/den[0]
    return f
for name,lam,cos in [("five-term N=24 c=-1",(0,0,0),[(24,-1)]),("five-term N=27 c=+1",(0,0,0),[(27,1)]),
                     ("m0=1 lam=(1,0,-1) N=25",(1,0,-1),[(25,1)]),
                     ("m0=3 cosets 4,8,16",(0,0,0),[(4,-1),(8,-1),(16,-1)]),("m0=3 cosets 5,9,13",(0,0,0),[(5,1),(9,-1),(13,-1)]),
                     ("m0=3 lam=(0,1,0) 5,9,13",(0,1,0),[(5,1),(9,-1),(13,-1)])]:
    P,C=build(4,lam,cos); P=P/P[-1]
    nin,M,G,d=stats(P,4)
    f=fser(P)
    a=f[4]; b=f[5:]/a
    # E = a z^4/(f-1) : e-series
    e=np.zeros(9); e[0]=1
    bb=np.concatenate(([1.0],f[5:13]/a))
    for i in range(1,9):
        e[i]=-sum(bb[j]*e[i-j] for j in range(1,i+1))
    print(name,"d",d,"int",bool(np.allclose(P,np.round(P))),"nin",nin,"M %.4f G %.3f"%(M,G))
    print("   S_1..12:",S(P))
    print("   f coeffs 4..12:",np.round(f[4:13],6),"  e_0..8:",np.round(e,6)," m0=1+2a e4 =",round(1+2*a*e[4],6)," lam(3,2,1)=e1,e2,e3:",np.round(e[1:4],6))
