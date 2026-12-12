import numpy as np, time
from core import *
k=2
for d0 in (41,):
    xmax=LB*(1-k/d0)
    for N in (60,90):
        keys=list(range(1,N+1))
        for m,sig in ((1,1),(2,1),(2,-1)):
            t=time.time(); r=cert(m,sig,d0,k,xmax,keys); t1=time.time()-t
            for nc in (20000,80000):
                t=time.time(); v=verify(r,nc)
                print('d0',d0,'N',N,'m',m,'sig',sig,'LP %.4f'%(r['val']/m),'verified %.4f'%(bound_at(v,xmax,d0,k)/m),'slack a %.2e w0 %.2e'%(v['slack_a'],v['slack_w0']),'nnz',len(r['keys']),'t %.1f %.1f'%(t1,time.time()-t),flush=True)
