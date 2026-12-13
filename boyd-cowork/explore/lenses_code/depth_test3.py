import numpy as np
rng=np.random.default_rng(8); rows=[]; n=0
for trial in range(400000):
    d=int(rng.integers(6,22)); j=int(rng.integers(1,d//2+1)); H=int(rng.choice([1,1,1,2,3]))
    eps=int(rng.choice([1,-1])); p=np.zeros(d+1,dtype=int); p[d]=1; p[0]=eps
    for m in range(1,j):
        h=int(rng.integers(-H,H+1)); p[m]=h; p[d-m]=eps*h
    for m in range(j,d-j+1): p[m]=int(rng.integers(-H,H+1))
    if eps*p[j]==p[d-j]: continue
    rts=np.roots(p[::-1].astype(float)); mod=np.abs(rts)
    if np.min(np.abs(mod-1))<1e-6: continue
    R=mod.max(); b=mod.min(); n+=1; G=R**d; c=np.log(G); k=int((mod<1).sum())
    lam=np.log(R/mod); Exc=(2/j)*np.sum(np.sinh(j*lam)-np.sinh(c)/c*j*lam)
    rows.append((j/d,G,j*np.log(R/b)/c,Exc,k/d,d,j))
A=np.array(rows); print("n=%d"%len(A))
for lo,hi in ((0,0.1),(0.1,0.2),(0.2,0.3),(0.3,1/3+1e-9),(1/3+1e-9,0.42),(0.42,0.51)):
    m=(A[:,0]>lo)&(A[:,0]<=hi); f=m&(A[:,2]>1+1e-9); e=m&(A[:,3]>1e-9)
    print("tau in (%.2f,%.2f]: n=%d | depth fails %d (min G among them %.3f) | Exc>0: %d (min G %.3f) | min G overall %.3f"%(lo,hi,m.sum(),f.sum(),A[f,1].min() if f.any() else 0,e.sum(),A[e,1].min() if e.any() else 0,A[m,1].min()))
f=(A[:,0]<=1/3+1e-9)&(A[:,2]>1+1e-9)
for r in sorted(A[f].tolist(),key=lambda r:r[1])[:6]: print("  tau=%.3f G=%.3f ratio=%.3f Exc=%.4f t=%.3f d=%d j=%d"%tuple(r))
