# Is |beta_j + L_j| <= C(G) * sum_{m<j} L_m^2 for beta = B/B(0) = exp(-L), B a finite Blaschke product, 1/B(0) = G ?
import numpy as np
from headtest import exp_series
rng=np.random.default_rng(11); best=[]
def trial(n,G,j,mode):
    # n zeros (conjugate-closed), product of moduli = 1/G
    if mode==0: w=rng.dirichlet(np.ones(n))            # depths shares
    elif mode==1: w=rng.dirichlet(np.ones(n)*0.2)      # uneven: some deep zeros
    else: w=np.zeros(n); w[0]=0.9; w[1:]=0.1/(n-1)     # one very deep zero
    dep=w*np.log(G); ang=rng.uniform(0,2*np.pi,n)
    if mode==2: ang[0]=0.0
    u=np.exp(-dep+1j*ang); u=np.concatenate([u,u.conj()]); # doubles: product = G^-2 -> use sqrt depths
    u=np.exp(-np.concatenate([dep,dep])/2)*np.exp(1j*np.angle(u))
    L=[0.0]+[float(np.real(np.sum(u.conj()**(-m)-u**m))/m) for m in range(1,j+1)]
    lam=[0.0]+[-L[m] for m in range(1,j)]+[0.0]
    N=exp_series(lam,j)[j]          # = beta_j + L_j
    l2=sum(x*x for x in L[1:j])
    return abs(N)/l2 if l2>1e-14 else 0.0, l2, max(dep)*j/2
for G in (1.3,1.5247,2.0,4.0):
    mx=0; arg=None
    for t in range(30000):
        n=int(rng.integers(2,25)); j=int(rng.integers(2,30)); mode=int(rng.integers(0,3))
        r,l2,A=trial(n,G,j,mode)
        if r>mx: mx=r; arg=(n,j,mode,l2,A)
    print("G=%.4f  max |N_j|/sum L_m^2 = %.4f  at (n,j,mode,l2,j*maxdepth)=%s"%(G,mx,str(arg)))
