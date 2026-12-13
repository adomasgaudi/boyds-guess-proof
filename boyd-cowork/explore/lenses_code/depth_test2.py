# Is  min|a_i|^j * R^(d-j) >= 1  universal for units with first asymmetric index j ?  Search for violations.
import numpy as np
rng=np.random.default_rng(7); worst=[]; n=0
for trial in range(200000):
    d=int(rng.integers(5,19)); j=int(rng.integers(2,d//2+1)); H=int(rng.choice([1,1,2,3,5]))
    eps=int(rng.choice([1,-1])); p=np.zeros(d+1,dtype=int); p[d]=1; p[0]=eps
    for m in range(1,j):
        h=int(rng.integers(-H,H+1)); p[m]=h; p[d-m]=eps*h
    for m in range(j,d-j+1): p[m]=int(rng.integers(-H,H+1))
    if eps*p[j]==p[d-j]: continue
    rts=np.roots(p[::-1].astype(float)); mod=np.abs(rts)
    if np.min(np.abs(mod-1))<1e-6: continue
    R=mod.max(); b=mod.min(); n+=1
    val=j*np.log(b)+(d-j)*np.log(R)          # >= 0 claimed
    if val<1e-9: worst.append((val,d,j,p[::-1].tolist()))
print("tested %d units; violations: %d"%(n,len(worst)))
for w in sorted(worst)[:12]: print("  val=%.4f d=%d j=%d %s"%w)
