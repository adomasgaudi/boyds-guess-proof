# Depth-2 gap heads at the house radius.  Psi = (1 + a rho z + a2 rho^2 z^2 + ..)/(1 + b z/rho + b2 z^2/rho^2 + ..)  (z stands for z^j, rho = R^j),
#  Psi_1 = a rho - b/rho,  Psi_2 = a2 rho^2 - b2/rho^2 - (b/rho) Psi_1.
#  Schur:  (C1) |Psi_1| <= G - 1/G ;  (C3) |Psi_2 + Psi_1^2/(G^2-1)| <= (G - 1/G) - Psi_1^2/(G - 1/G).
#  Which integer (a,b,a2,b2), a != b, allow some rho in (1, B^(1/3)], G in [rho^3, B) ?   (G >= rho^3 is j <= d/3.)
import numpy as np, itertools
B=1.5247027; rmax=B**(1/3)
rho=np.linspace(1.0005,rmax,500)[:,None]; t=np.linspace(0,1,600)[None,:]
G=rho**3+(B-1e-7-rho**3)*t                      # G in [rho^3, B)
S=G-1/G
def feas(a,b,a2,b2):
    p1=a*rho-b/rho; p2=a2*rho**2-b2/rho**2-(b/rho)*p1
    ok=(abs(p1)<=S)&(abs(p2+p1**2/(G*G-1))<=S-p1**2/S)
    if not ok.any(): return None
    i=np.argwhere(ok); g=G[ok].min(); r=rho[i[:,0],0]
    return g, r.min(), r.max(), (np.log(r)/np.log(G[ok])).min(), (np.log(r)/np.log(G[ok])).max()
rows=[]
for a,b in itertools.product(range(-4,5),repeat=2):
    if a==b: continue
    f1=(abs(a*rho-b/rho)<=S).any()
    if not f1: continue
    for a2,b2 in itertools.product(range(-8,9),repeat=2):
        f=feas(a,b,a2,b2)
        if f: rows.append((a,b,a2,b2)+f)
print("pairs (a,b) surviving C1 somewhere:",sorted({(r[0],r[1]) for r in rows} | {(a,b) for a,b in itertools.product(range(-4,5),repeat=2) if a!=b and (abs(a*rho-b/rho)<=S).any()}))
print("quadruples surviving C1 and C3 with G < B: %d"%len(rows))
for r in sorted(rows,key=lambda r:r[4]): print("  (a,b,a2,b2)=%s  min G %.4f  rho in [%.4f, %.4f]  tau=j/d in [%.3f, %.3f]"%(r[:4],r[4],r[5],r[6],r[7],r[8]))
