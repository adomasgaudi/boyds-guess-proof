# E4: numerical test of conjecture J1+ (matrix form):
# V unipotent lower Toeplitz (m+1), ||V||<=e^x, ||V^{-1}+cE_{m0}||<=e^dl  ==>  |c| <= 2 sinh x + 2 sinh dl ?
import numpy as np, math
from scipy.optimize import minimize
rng=np.random.default_rng(1)
def toe(v):
    n=len(v); T=np.zeros((n,n))
    for i in range(n):
        for j in range(i+1): T[i,j]=v[i-j]
    return T
def norms(z,m):
    if not np.all(np.isfinite(z)) or np.max(np.abs(z))>50: return 99.0,99.0
    V=toe(np.concatenate([[1.0],z[:m]])); W=np.linalg.inv(V); W[m,0]+=z[m]
    return math.log(np.linalg.norm(V,2)), math.log(np.linalg.norm(W,2))
def best(m,x,dl,tries=30):
    bc=0
    for _ in range(tries):
        z0=np.concatenate([rng.normal(0,0.03,m),[0.0]])
        cons=[dict(type='ineq',fun=lambda z: x-norms(z,m)[0]),dict(type='ineq',fun=lambda z: dl-norms(z,m)[1])]
        try:
            r=minimize(lambda z:-z[m],z0,method='SLSQP',constraints=cons,options=dict(maxiter=500,ftol=1e-12))
        except Exception: continue
        a,b=norms(r.x,m)
        if a<=x+1e-7 and b<=dl+1e-7: bc=max(bc,r.x[m])
    return bc
for m in (3,4,6,9):
    for (x,dl) in ((0.3,0.2),(0.4,0.1),(0.28,0.21),(0.1,0.4)):
        b=best(m,x,dl); t=2*math.sinh(x)+2*math.sinh(dl)
        print(f"m={m} x={x} dl={dl}: max c found {b:.6f}  conj {t:.6f}  ratio {b/t:.5f}  (J1: {2*math.sinh(x+dl):.5f})")
