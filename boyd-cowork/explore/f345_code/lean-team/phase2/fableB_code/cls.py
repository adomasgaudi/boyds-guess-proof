# class members from (lambda, measure = sum of coset-uniform measures); k=4
import numpy as np, itertools, math
from numpy.polynomial import polynomial as Pl
B=1.3247179572447460**1.5
def zN(N,c):  # z^N - c, low->high
    p=np.zeros(N+1); p[N]=1; p[0]=-c; return p
def zNp(N,c):
    p=np.zeros(N+1); p[N]=1; p[0]=c; return p
def build(k,lam,cos):  # lam = (lam_1..lam_{k-1}) ; cos = list of (N_i,c_i); sigma=+1
    # z^k L = 2*sum lam_i (z^{k+i}-z^{k-i}), lam_k=1
    zkL=np.zeros(2*k+1)
    l=list(lam)+[1]
    for i in range(1,k+1):
        zkL[k+i]+=2*l[i-1]; zkL[k-i]-=2*l[i-1]
    C=np.array([1.0])
    for (N,c) in cos: C=Pl.polymul(C,zN(N,c))
    CH=np.zeros(1)
    for i,(N,c) in enumerate(cos):
        t=-zNp(N,c)
        for j,(N2,c2) in enumerate(cos):
            if j!=i: t=Pl.polymul(t,zN(N2,c2))
        CH=Pl.polyadd(CH,t)
    zk=np.zeros(k+1); zk[k]=1
    # P ~ C*(z^k + z^kL) + z^k * CH   (times 1/2)
    P=Pl.polyadd(Pl.polymul(C,Pl.polyadd(zk,zkL)),Pl.polymul(zk,CH))/2
    return P,C
def stats(P,k):
    r=np.roots(P[::-1]); a=np.abs(r)
    nin=np.sum(a<1-1e-9); M=np.prod(np.maximum(a,1))*abs(P[-1]); H=a.max(); d=len(P)-1
    return nin,M,H**d,d
if __name__=="__main__":
    k=4
    # sanity: Boyd N=4,c=-1 -> x^12 + x^8 - 1 type
    P,C=build(4,(0,0,0),[(4,-1)]); print("boyd",np.round(P,3),stats(P,4))
    # m0=1, window
    best=[]
    for N in range(24,36):
        for c in (1,-1):
            for lam in itertools.product(range(-2,3),repeat=3):
                P,C=build(4,lam,[(N,c)])
                nin,M,G,d=stats(P,4)
                best.append((M,G,N,c,lam,nin,bool(np.allclose(P,np.round(P)))))
    best.sort(); print("m0=1: min M entries"); 
    for b in best[:6]: print(b)
    print("m0=1: min G", min(b[1] for b in best), "all nin==4:", all(b[5]==4 for b in best))
    # m0=3: three cosets, total N in 24..35 ; also 2 cosets with weight? (2*Unif + Unif)
    res=[]
    for N1 in range(1,34):
        for N2 in range(N1,34):
            for N3 in range(N2,36):
                N=N1+N2+N3
                if N<24 or N>35: continue
                for cs in itertools.product((1,-1),repeat=3):
                    cos=[(N1,cs[0]),(N2,cs[1]),(N3,cs[2])]
                    P,C=build(4,(0,0,0),cos)
                    rc=np.roots(C[::-1])
                    if np.min(np.abs(rc[:,None]-rc[None,:])+10*np.eye(len(rc)))<1e-6: continue
                    nin,M,G,d=stats(P,4)
                    res.append((M,G,cos,nin,bool(np.allclose(P,np.round(P)))))
    res.sort(key=lambda t:t[0]); print("m0=3 (3 cosets, lam=0): count",len(res))
    for b in res[:8]: print(b)
    print(" min G", min(b[1] for b in res))
