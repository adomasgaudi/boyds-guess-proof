import time,sys
from core import *
d=41;k=3
for N in (60,90,150):
    keys=list(range(1,N+1))
    for m in (1,3):
      for x0 in (0.29,0.39):
        t=time.time(); r=cert(m,1,d,k,x0,keys); print('N',N,'m',m,'x0',x0,'bound/m %.4f'%(r['val']/m),'a %.2f lam %.2f w0 %.2f w1 %.2f'%(r['a'],r['lam'],r['w0'],r['w1']),'need<%.4f'%(1-2*np.sinh(x0)),'maxkey',max(r['keys']),'t %.1f'%(time.time()-t),flush=True)
keys=[q for q in range(1,400) if q%3==0 or q<40]
for x0 in (0.29,0.39):
    r=cert(3,1,d,k,x0,keys); print('mult3 keys','bound/m %.4f'%(r['val']/3),'maxkey',max(r['keys']))
