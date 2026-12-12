# usage: run.py k N mode d...   mode n = this degree only ; u = uniform for all degrees >= d
import sys,time,json,pickle,os
from pipeline import *
k=int(sys.argv[1]); N=int(sys.argv[2]); uni=sys.argv[3]=='u'; ds=[int(v) for v in sys.argv[4:]]
keys=list(range(1,N+1)); os.makedirs('certs',exist_ok=True)
for d in ds:
    t=time.time()
    certs=make_certs(d,k,keys,xtop=(LB if uni else None),uniform=uni,ncell=20000)
    w=check(certs,d,k,uniform=uni)
    rec=dict(k=k,d=d,uniform=uni,N=N,worst=float(w[0]),m=w[1][0],x=float(w[1][1]),B=w[1][2],ok=bool(w[0]<1))
    pickle.dump(certs,open('certs/k%d_d%d_%s.pkl'%(k,d,'u' if uni else 'n'),'wb'))
    open('results.jsonl','a').write(json.dumps(rec)+'\n')
    print(rec,'t %.0fs'%(time.time()-t),flush=True)
