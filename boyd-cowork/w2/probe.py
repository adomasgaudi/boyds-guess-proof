import sys
from core import *
k=int(sys.argv[1]); m=int(sys.argv[2]); N=int(sys.argv[3]); keys=list(range(1,N+1))
for d in [int(v) for v in sys.argv[4:]]:
    xm=LB*(1-k/d); out=[]
    for f in (1.0,0.9,0.8):
        v=max(cert(m,s,d,k,xm*f,keys,nt=2000)['val'] for s in (1,-1))
        out.append(round(2*np.sinh(xm*f)+v/m,4))
    print('k',k,'m',m,'d',d,out,flush=True)
