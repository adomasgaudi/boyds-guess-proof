import sys
from core import *
k=int(sys.argv[1]); m=int(sys.argv[2]); N=int(sys.argv[3]); N2=int(sys.argv[4])
keys=sorted(set(list(range(1,N+1))+[q for q in range(1,N2+1) if q%m==0]))
for d in [int(v) for v in sys.argv[5:]]:
    xm=LB*(1-k/d); out=[]
    for f in (1.0,0.9,0.8):
        rs=[cert(m,s,d,k,xm*f,keys,nt=2500) for s in (1,-1)]
        out.append((round(2*np.sinh(xm*f)+max(r['val'] for r in rs)/m,4),max(max(r['keys']) for r in rs)))
    print('k',k,'m',m,'d',d,out,flush=True)
