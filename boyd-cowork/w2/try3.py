import numpy as np, time, sys
from core import *
d0=41;k=2; xmax=LB*(1-k/d0)
for N in (40,60,90,130):
    keys=list(range(1,N+1))
    for m,sig in ((1,1),(2,1),(2,-1)):
        t=time.time(); r=cert(m,sig,d0,k,xmax,keys,nt=1500)
        print('N',N,'m',m,'sig',sig,'bound/m %.4f'%(r['val']/m),'a %.3f lam %.3f w0 %.3f w1 %.3f'%(r['a'],r['lam'],r['w0'],r['w1']),'nnz',int((r['c']>1e-7).sum()),'maxkey',max(q for q,v in zip(keys,r['c']) if v>1e-7),'t %.1f'%(time.time()-t),flush=True)
