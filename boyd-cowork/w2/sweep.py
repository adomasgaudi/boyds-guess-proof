# usage: sweep.py k N d0 dmax : certificates built at d0 (valid for all d>=d0), check every d in [d0,dmax]
import sys,time,json,pickle,os
from pipeline import *
k=int(sys.argv[1]); N=int(sys.argv[2]); d0=int(sys.argv[3]); dmax=int(sys.argv[4])
keys=list(range(1,N+1)); t=time.time()
certs=make_certs(d0,k,keys,ncell=20000)
pickle.dump(certs,open('certs/k%d_d%d_n.pkl'%(k,d0),'wb'))
for d in range(d0,dmax+1):
    w=check(certs,d,k,nx=200)
    rec=dict(k=k,d=d,cert_d0=d0,N=N,worst=float(w[0]),m=w[1][0],x=float(w[1][1]),ok=bool(w[0]<1))
    open('results.jsonl','a').write(json.dumps(rec)+'\n')
    print(d,'%.4f'%w[0],w[1][0],'%.3f'%w[1][1],'OK' if w[0]<1 else 'FAIL',flush=True)
    if w[0]>=1: break
print('t %.0f'%(time.time()-t))
