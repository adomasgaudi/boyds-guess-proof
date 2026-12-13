# E27: threshold lam0(tau) of the perturbed empty-head tree at depth 2 (bisection), and what it means in power sums.  [N]
from lib import *
import e26, sys
fs=(1.0,0.985,0.97,0.94,0.9,0.85,0.8)
print("tau   lam0 (dead for lam <= lam0)   lam_max from energy (0.92 sqrt(tau))   sum s_m^2 allowed = lam0^2 d^2/K^2   survivors just above")
for tau in (0.056,0.07,0.085,0.1,0.115,0.13,0.145,0.16,0.175,0.19,0.205,0.22,0.235,0.25,0.265,0.28,0.288):
    Ks={f:e26.Kpoly(tau,tau*LB*f) for f in fs if LB*f>=math.log(1.349716)/(1-tau)}
    def any_alive(lam):
        got=set()
        for f,K in Ks.items():
            for h in e26.alive(tau,f,lam,K,ns=241,nf=15,second=True): got.add((h[0],h[1],f))
        return got
    if any_alive(0.0): print("%.3f  alive at lam = 0"%tau,sorted(any_alive(0.0))[:4],flush=True); continue
    lo,hi=0.0,0.8; g=None
    for _ in range(7):
        mid=(lo+hi)/2; a=any_alive(mid)
        if a: hi=mid; g=a
        else: lo=mid
    K2=(2*math.sinh(2*tau*LB)/(2*tau))**2
    print("%.3f  %.4f   %.3f   %.5f d^2   %s"%(tau,lo,0.92*math.sqrt(tau),lo*lo/K2,sorted(set((x,y) for x,y,_ in g))[:4] if g else None),flush=True)
