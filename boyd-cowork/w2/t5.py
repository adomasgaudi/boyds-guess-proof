import time,sys
from pipeline import *
d=int(sys.argv[1]); k=2; keys=list(range(1,61))
for m,sig in ((1,1),(2,1),(2,-1)):
    for f in (1.0,0.9,0.7):
        t=time.time(); r=cert(m,sig,d,k,LB*f,keys,uniform=True); print(m,sig,f,'%.4f'%(r['val']/m),'need<%.4f'%(1-2*np.sinh(LB*f)),'t %.1f'%(time.time()-t),flush=True)
