# Which height-1 unit polynomials are NOT certified (house^d >= B) by the depth-j head test?
import itertools, numpy as np, sys
from headtest import certify, head_data, LB, B
dmax=int(sys.argv[1]) if len(sys.argv)>1 else 10
grid=np.linspace(0.2812,LB,15)
for d in range(3,dmax+1):
    tot=0; fail=[]
    for mid in itertools.product((-1,0,1),repeat=d-1):
        for eps in (1,-1):
            p=[eps]+list(mid)+[1]
            if all(eps*p[n]==p[d-n] for n in range(d+1)): continue
            if p[d-1]<0 or (p[d-1]==0 and False): continue   # x -> -x symmetry partially
            tot+=1
            w=certify(p,cgrid=grid)
            if w<=0:
                co=p[::-1]; rts=np.roots(co); G=max(abs(rts))**d; k=int(sum(abs(rts)<1))
                dd,j,cj,s,sm=head_data(p)
                fail.append((G,k,j,cj,s[1:],co))
    fail.sort(key=lambda t:t[0])
    print("d=%d total=%d uncertified=%d (%.2f%%)"%(d,tot,len(fail),100*len(fail)/tot))
    for f in fail[:6]: print("   G=%.4f k=%d j=%d cj=%+d s=%s %s"%f)
