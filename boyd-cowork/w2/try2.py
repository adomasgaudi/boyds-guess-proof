import numpy as np, time, sys
from core import *
d0=int(sys.argv[1]); k=int(sys.argv[2]); N=int(sys.argv[3]); extra=int(sys.argv[4]) if len(sys.argv)>4 else 0
keys=list(range(1,N+1))
if extra:
    keys+=[(1,-1,-1),(1,1,-1),(1,0,-1,-1),(1,0,-1,1),(1,1,0,-1),(1,-1,0,1),(1,-1,0,-1),(1,1,0,1),(1,0,1,-1),(1,0,1,1),
           (1,-1,-1,1)[:0] or (1,-1,1,-1,1)[:0] or (1,0,0,-1,-1),(1,0,0,-1,1),(1,-1,0,0,-1),(1,1,0,0,-1),(1,-2),(1,2),(1,0,-2),(1,0,2)]
xmax=LB*(1-k/d0)
for m in range(1,k+1):
  for sig in (1,-1):
    if m%2==1 and sig==-1: continue
    for x0 in (xmax,0.9*xmax,0.75*xmax):
        t=time.time(); r=cert(m,sig,d0,k,x0,keys)
        nz=[(q,round(v,3)) for q,v in zip(keys,r['c']) if v>1e-5 and not isinstance(q,int)]
        print('m',m,'sig',sig,'x0 %.4f'%x0,'bound/m %.4f'%(r['val']/m),'a %.3f lam %.3f w0 %.3f w1 %.3f'%(r['a'],r['lam'],r['w0'],r['w1']),'need < %.4f'%(1-2*np.sinh(x0)),'t %.1f'%(time.time()-t),nz,flush=True)
