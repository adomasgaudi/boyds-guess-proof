# piecewise driver.  pc.py k N d0 n|u build m [m..]   |   pc.py k N d0 n|u check [dmax]
import sys,time,json,pickle,os
from pipeline import *
k=int(sys.argv[1]); N=int(sys.argv[2]); d0=int(sys.argv[3]); uni=sys.argv[4]=='u'; fn='certs/k%d_d%d_%s.pkl'%(k,d0,sys.argv[4])
certs=pickle.load(open(fn,'rb')) if os.path.exists(fn) else []
if sys.argv[5]=='tail':
    D1=int(sys.argv[6]); w=check(certs,D1,k,uniform=True,nx=200)
    rec=dict(k=k,tail_from=D1,cert_d0=d0,worst=float(w[0]),m=w[1][0],x=float(w[1][1]),ok=bool(w[0]<1))
    open('results.jsonl','a').write(json.dumps(rec)+'\n'); print(rec)
elif sys.argv[5]=='check':
    dmax=int(sys.argv[6]) if len(sys.argv)>6 else d0
    for d in range(d0,dmax+1):
        w=check(certs,d,k,uniform=uni,nx=120)
        rec=dict(k=k,d=d,cert_d0=d0,uniform=uni,N=N,worst=float(w[0]),m=w[1][0],x=float(w[1][1]),ok=bool(w[0]<1))
        open('results.jsonl','a').write(json.dumps(rec)+'\n'); print(d,'%.4f'%w[0],'m',w[1][0],'x %.3f'%w[1][1],'OK' if w[0]<1 else 'FAIL',flush=True)
        if w[0]>=1: break
else:
    xtop=LB if uni else LB*(1-k/d0)
    for m in [int(v) for v in sys.argv[6:]]:
        keys=sorted(set(list(range(1,N+1))+[q for q in range(1,80*m+1) if q%m==0]))
        certs=[c for c in certs if c['m']!=m]
        for sig in (1,-1):
            for x0 in [xtop*f for f in FR]:
                r=cert(m,sig,d0,k,x0,keys,uniform=uni,nt=2200)
                if r is not None: certs.append(verify(r,20000))
        pickle.dump(certs,open(fn,'wb')); print('built m',m,flush=True)
