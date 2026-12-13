# defect-1 candidates: j=3, k=4: signed measure Unif(z^N1=c1)+Unif(z^N2=c2)-delta_{z0}, z0=+-1 common root
import numpy as np, itertools
from numpy.polynomial import polynomial as Pl
from cls import zN, zNp, stats
from chk import S, fser
def build3(j,lam,N1,c1,N2,c2,z0):
    zkL=np.zeros(2*j+1); l=list(lam)+[1]
    for i in range(1,j+1): zkL[j+i]+=2*l[i-1]; zkL[j-i]-=2*l[i-1]
    A=zN(N1,c1); Bq=zN(N2,c2); lin=np.array([-z0,1.0])
    T,rem=Pl.polydiv(Pl.polymul(A,Bq),lin)
    # T*H = -(z^N1+c1)*Bq/lin... do with common denominator A*Bq: H = -(z^N1+c1)/A -(z^N2+c2)/Bq + (z+z0)/(z-z0)
    num=Pl.polyadd(Pl.polyadd(-Pl.polymul(Pl.polymul(zNp(N1,c1),Bq),lin), -Pl.polymul(Pl.polymul(zNp(N2,c2),A),lin)), Pl.polymul(Pl.polymul(np.array([z0,1.0]),A),Bq))
    # H = num/(A*Bq*lin) ; T = A*Bq/lin  => T*H = num/lin^2
    TH,rem2=Pl.polydiv(num,Pl.polymul(lin,lin))
    assert np.max(np.abs(rem))<1e-8 and np.max(np.abs(rem2))<1e-6, (rem,rem2)
    zk=np.zeros(j+1); zk[j]=1
    P=Pl.polyadd(Pl.polymul(T,Pl.polyadd(zk,zkL)),Pl.polymul(zk,TH))/2
    return P
out=[]
for d in range(32,44):
    tot=d-5
    for N1 in range(1,tot):
        N2=tot-N1
        if N2<N1: continue
        for c1,c2,z0 in itertools.product((1,-1),(1,-1),(1,-1)):
            if z0**N1!=c1 or z0**N2!=c2: continue
            # squarefree T: common roots of z^N1=c1 and z^N2=c2 only z0
            r1=np.roots(zN(N1,c1)[::-1]); r2=np.roots(zN(N2,c2)[::-1])
            com=np.sum(np.abs(r1[:,None]-r2[None,:])<1e-7)
            if com!=1: continue
            try: P=build3(3,(0,0),N1,c1,N2,c2,z0)
            except AssertionError: continue
            P=P/P[-1]
            nin,M,G,dd=stats(P,4)
            out.append((G,M,d,N1,c1,N2,c2,z0,int(nin),bool(np.allclose(P,np.round(P),atol=1e-6))))
out.sort()
print(len(out))
for o in out[:12]: print(o)
print("min M:",min(o[1] for o in out), "nin set:",set(o[8] for o in out))
G,M,d,N1,c1,N2,c2,z0,nin,_=out[0]
P=build3(3,(0,0),N1,c1,N2,c2,z0); P=P/P[-1]
print("S:",S(P,9)); print("f3..9:",np.round(fser(P)[3:10],4))
v=[o for o in out if o[8]==4]
print("nin=4 count",len(v),"min M %.4f"%min(o[1] for o in v),"min G %.4f"%min(o[0] for o in v),"all integral",all(o[9] for o in v))
