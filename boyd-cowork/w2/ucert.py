# usage: ucert.py k N d0 m [m..] : uniform certificates for frequency m, appended to certs/k{k}_d{d0}_u.pkl ; ucert.py k N d0 check
import sys,time,json,pickle,os
from pipeline import *
k=int(sys.argv[1]); N=int(sys.argv[2]); d0=int(sys.argv[3]); fn='certs/k%d_d%d_u.pkl'%(k,d0)
certs=pickle.load(open(fn,'rb')) if os.path.exists(fn) else []
if sys.argv[4]=='check':
    w=check(certs,d0,k,uniform=True,nx=200)
    rec=dict(k=k,d=d0,uniform=True,N=N,worst=float(w[0]),m=w[1][0],x=float(w[1][1]),B=w[1][2],ok=bool(w[0]<1),ncerts=len(certs))
    open('results.jsonl','a').write(json.dumps(rec)+'\n'); print(rec)
else:
    keys=list(range(1,N+1))
    for m in [int(v) for v in sys.argv[4:]]:
        certs=[c for c in certs if c['m']!=m]
        for sig in (1,-1):
            for x0 in [LB*f for f in FR]:
                t=time.time(); r=cert(m,sig,d0,k,x0,keys,uniform=True)
                if r is not None: certs.append(verify(r,20000))
                print(m,sig,'%.3f'%x0,'%.1fs'%(time.time()-t),flush=True)
        pickle.dump(certs,open(fn,'wb'))
