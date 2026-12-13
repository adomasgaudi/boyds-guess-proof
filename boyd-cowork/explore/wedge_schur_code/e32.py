# E32: check of the irregular-node lemma on polynomials with f = 1 + c1 z^j + e z^(j+r) mod z^(j+r+1), 0 < r < j.  [N]
from lib import *
rng=np.random.default_rng(9)
def test(c):
    d=len(c)-1; f=fseries(c,d); nz=[i for i in range(1,d+1) if f[i]!=0]
    if len(nz)<2: return None
    j,jr=nz[0],nz[1]; r=jr-j
    if not (0<r<j) or jr>d: return None
    rts=np.roots(c); R=max(abs(rts)); G=R**d
    if G>30: return None
    N=jr
    s=[0]+[float(np.real(np.sum(rts**m))) for m in range(1,N+1)]
    sm=[0]+[float(np.real(np.sum(rts**(-m)))) for m in range(1,N+1)]
    Psi=expser([0]+[(s[m]*R**-m-sm[m]*R**m)/m for m in range(1,N+1)],N)
    kap=[0]+[(R**m-R**-m)/m for m in range(1,N+1)]
    X1=f[j]*R**j-kap[j]*s[j]; Xr=f[jr]*R**jr-kap[jr]*s[jr]
    lam2=sum((kap[m]*s[m])**2 for m in range(1,N) if m!=j); lam=math.sqrt(lam2)
    lamh2=sum((kap[m]*s[m])**2 for m in range(1,j))
    y=kap[r]*s[r]
    g=1/G
    C=np.array([[g,0,0,0],[Psi[r]*g,g,0,0],[Psi[j]*g,Psi[j-r]*g,g,0],[Psi[jr]*g,Psi[j]*g,Psi[r]*g,g]])
    sm_=np.linalg.svd(C,compute_uv=False)[0]
    e1=abs(Psi[j]-X1)-G*lamh2; e2=abs(Psi[r]+y)-G*lamh2; e3=abs(Psi[jr]-(Xr-y*X1))-(G*(1+2*abs(X1))*lam2+G*lam**3)
    Cn=np.array([[g,0,0,0],[-y*g,g,0,0],[X1*g,-kap[j-r]*s[j-r]*g,g,0],[(Xr-y*X1)*g,X1*g,-y*g,g]])
    sn=np.linalg.svd(Cn,compute_uv=False)[0]
    return sm_,max(e1,e2,e3),sn-(1+3.54*lam2+lam**3)
out=[]
rows=load(); seen=set()
for r_ in rows:
    if r_['rec'] or r_['kon'] or abs(r_['c'][-1])!=1 or tuple(r_['c']) in seen: continue
    seen.add(tuple(r_['c'])); t=test(r_['c'])
    if t: out.append(t)
nd=len(out)
for it in range(40000):
    d=int(rng.integers(8,41)); eps=int(rng.choice([1,-1]))
    c=[0]*(d+1); c[0]=1; c[d]=eps
    for i in range(1,d//2+1):
        v=int(rng.integers(-1,2)) if rng.random()<0.3 else 0
        c[i]=v
        if rng.random()<0.8: c[d-i]=eps*v
        else: c[d-i]=int(rng.integers(-1,2))
    t=test(c)
    if t: out.append(t)
print("cases: data",nd,"random",len(out)-nd)
print("max sigma_max of the true 4x4 compression:",max(t[0] for t in out))
print("max (error - bound) for Psi_j, Psi_r, Psi_(j+r):",max(t[1] for t in out))
print("max (sigma_max nominal - (1 + 3.54 lam^2 + lam^3)):",max(t[2] for t in out))
