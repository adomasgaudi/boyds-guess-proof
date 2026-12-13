# E28: as E27 but excluding the Boyd-series branch (c1, c2) = (+-1, 0): threshold for all other branches.  [N]
from lib import *
import e26
fs=(1.0,0.97,0.94,0.9,0.85,0.8)
print("tau   lam1 (all branches except (+-1,0) dead for lam <= lam1)   first survivors")
for tau in (0.056,0.085,0.115,0.145,0.175,0.205,0.235,0.265,0.288):
    Ks={f:e26.Kpoly(tau,tau*LB*f) for f in fs if LB*f>=math.log(1.349716)/(1-tau)}
    def any_alive(lam):
        got=set()
        for f,K in Ks.items():
            for h in e26.alive(tau,f,lam,K,ns=161,nf=11,second=True):
                if (abs(h[0]),h[1])!=(1,0): got.add((h[0],h[1]))
        return got
    lo,hi=0.0,1.2; g=None
    for _ in range(6):
        mid=(lo+hi)/2; a=any_alive(mid)
        if a: hi=mid; g=a
        else: lo=mid
    print("%.3f  %.3f   %s"%(tau,lo,sorted(g)[:5] if g else None),flush=True)
