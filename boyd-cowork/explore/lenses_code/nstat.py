# How big is |N_j| / sum l_m^2 really?  (Lemma N: <= e^{rho_max}/2 ; Lemma Z: <= C2 r0^-j with r-weights)
import numpy as np
from headtest import power_sums, exp_series
rng=np.random.default_rng(5); rows=[]
for trial in range(60000):
    d=int(rng.integers(6,22)); H=int(rng.integers(1,4)); mid=rng.integers(-H,H+1,d-1)
    for eps in (1,-1):
        co=[1]+[int(x) for x in mid]+[eps]; p=co[::-1]
        j=next((n for n in range(1,d+1) if eps*p[n]!=p[d-n]),None)
        if j is None or j<3: continue
        rts=np.roots(co); R=max(abs(rts)); G=R**d
        if G>40: continue
        s=power_sums(p,j); kap=[0]+[(R**m-R**-m)/m for m in range(1,j+1)]
        l=[0.0]+[-kap[m]*s[m] for m in range(1,j)]+[0.0]
        N=exp_series(l,j)[j]; l2=sum(x*x for x in l)
        if l2<1e-12: continue
        ph=np.linspace(0,2*np.pi,512,endpoint=False)
        rho=sum(l[m]*np.cos(m*ph) for m in range(1,j)).max()
        r0=min(abs(rts))/R
        rows.append((abs(N)/l2,rho,r0**-j,l2,j,d,G))
rows.sort(reverse=True)
print(len(rows),"cases. top |N|/l2:")
for t in rows[:8]: print("ratio=%.3f rho_max=%.2f r0^-j=%.1f l2=%.3f j=%d d=%d G=%.2f"%t)
a=np.array([t[0] for t in rows]); print("quantiles 50/90/99/max:",np.quantile(a,[.5,.9,.99,1]))
sm=[t for t in rows if t[6]<3]; a=np.array([t[0] for t in sm]); print("G<3:",len(sm),"quantiles:",np.quantile(a,[.5,.9,.99,1]))
