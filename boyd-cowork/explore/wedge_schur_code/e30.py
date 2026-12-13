# E30: check of the depth-2 perturbation lemma on polynomials with f = 1 + c1 z^j + c2 z^{2j} mod z^{2j+1}:
#  F1 := X1 - Psi_j, F2 := X2 + X1 Psi_j/2 - Psi_2j,  F1^2 + F2^2 <= G^2 lam^2 (lam^2 = sum over m<2j, m != j, of (kap_m s_m)^2),
#  and Schur parameters of (1, Psi_j, Psi_2j)/G in [-1,1] (rotation average).  Data + random integer polynomials.  [N]
from lib import *
import e23
rng=np.random.default_rng(5)
def test(c):
    d=len(c)-1; f=fseries(c,d); js=[i for i in range(1,d+1) if f[i]!=0]
    if not js: return None
    j=js[0]
    if 2*j>d or any(f[m]!=0 for m in range(j+1,2*j)): return None
    rts=np.roots(c); R=max(abs(rts)); G=R**d
    if G>30: return None
    N=2*j
    s=[0]+[float(np.real(np.sum(rts**m))) for m in range(1,N+1)]
    sm=[0]+[float(np.real(np.sum(rts**(-m)))) for m in range(1,N+1)]
    Psi=expser([0]+[(s[m]*R**-m-sm[m]*R**m)/m for m in range(1,N+1)],N)
    kap=[0]+[(R**m-R**-m)/m for m in range(1,N+1)]
    X1=f[j]*R**j-kap[j]*s[j]; X2=(f[2*j]-f[j]**2/2)*R**(2*j)-kap[2*j]*s[2*j]
    lam2=sum((kap[m]*s[m])**2 for m in range(1,N) if m!=j)
    F1=X1-Psi[j]; F2=X2+X1*Psi[j]/2-Psi[2*j]
    g=e23.schur([1/G,Psi[j]/G,Psi[2*j]/G])
    lamh=sum((kap[m]*s[m])**2 for m in range(1,j))
    r1=abs(F1)/(G*lamh) if lamh>1e-12 else 0; r2=abs(F2)/(G*(1+abs(X1))*lam2) if lam2>1e-12 else 0
    return (F1*F1+F2*F2-G*G*lam2, max(abs(x) for x in g), lam2, (F1*F1+F2*F2)/(G*G*lam2) if lam2>1e-12 else 0, r1, r2)
out=[]
rows=load(); seen=set()
for r in rows:
    if r['rec'] or r['kon'] or abs(r['c'][-1])!=1 or tuple(r['c']) in seen: continue
    seen.add(tuple(r['c'])); t=test(r['c'])
    if t: out.append(t)
nd=len(out)
for it in range(20000):
    d=int(rng.integers(8,41)); j=int(rng.integers(1,d//4+1)); eps=int(rng.choice([1,-1]))
    c=[0]*(d+1); c[0]=1; c[d]=eps
    for i in range(1,2*j):                      # symmetric part up to 2j, asymmetry only at j and from 2j on
        v=int(rng.integers(-1,2)) if rng.random()<0.35 else 0
        c[i]=v; c[d-i]=eps*v
    c[j]+=int(rng.choice([1,-1]))
    for i in range(2*j,d-2*j+1): c[i]=int(rng.integers(-1,2)) if rng.random()<0.5 else 0
    t=test(c)
    if t: out.append(t)
print("cases: data",nd,"random",len(out)-nd)
print("second-order box: max |F1|/(G lam_head^2) =",max(t[4] for t in out),"; max |F2|/(G(1+|X1|) lam^2) =",max(t[5] for t in out))
print("max(F1^2+F2^2 - G^2 lam^2) =",max(t[0] for t in out),"; max |Schur parameter| =",max(t[1] for t in out),"; largest ratio |F|^2/(G lam)^2 =",max(t[3] for t in out))
