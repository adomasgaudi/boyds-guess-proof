# Uncertified (by the depth-j head test) irreducible height-1 units, split by wedge / j<=d/3.
import itertools, numpy as np, sys, sympy as sp
from headtest import certify, head_data, LB, B
x=sp.symbols('x')
dmax=int(sys.argv[1]); dmin=int(sys.argv[2]) if len(sys.argv)>2 else 3
grid=np.linspace(0.2812,LB,15)
for d in range(dmin,dmax+1):
    tot=0; fail=[]
    for mid in itertools.product((-1,0,1),repeat=d-1):
        if mid[-1]<0: continue
        for eps in (1,-1):
            p=[eps]+list(mid)+[1]
            j=next((n for n in range(1,d+1) if eps*p[n]!=p[d-n]),None)
            if j is None or 3*j>d: continue
            tot+=1
            if certify(p,cgrid=grid)<=0:
                co=p[::-1]
                if not sp.Poly(co,x).is_irreducible: continue
                rts=np.roots(co); G=max(abs(rts))**d; k=int(sum(abs(rts)<1))
                dd,j,cj,s,sm=head_data(p)
                fail.append((G,k,j,cj,s[1:],co))
    fail.sort(key=lambda t:t[0])
    wed=[f for f in fail if 3*f[1]<d]
    print("d=%d tested(j<=d/3)=%d uncertified irreducible=%d, of which wedge(k<d/3)=%d"%(d,tot,len(fail),len(wed)))
    for f in wed[:8]: print("   WEDGE G=%.4f k=%d j=%d cj=%+d s=%s %s"%f)
    for f in [f for f in fail if 3*f[1]>=d][:4]: print("   other G=%.4f k=%d j=%d cj=%+d s=%s %s"%f)
