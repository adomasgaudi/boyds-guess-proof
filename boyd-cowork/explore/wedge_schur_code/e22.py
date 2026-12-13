# E22: sliver extents of the lattice heads left by the joint cap (finer grid), n given on the command line.  [N]
from lib import *
import e20, e21, itertools, sys
n=int(sys.argv[1]); step=float(sys.argv[2]); Ls=tuple(float(t) for t in sys.argv[3].split(','))
taus=[0.056+step*i for i in range(int((0.289-0.056)/step)+1)]
rng_a=range(-3,4) if n<=3 else range(-2,3); left=[]; tot=0
for mid in itertools.product(rng_a,repeat=n-1):
    if all(m==0 for m in mid): continue
    for an in range(-6,7):
        for c in (1,-1,2,-2):
            a=[1]+list(mid)+[an]; tt=e20.newton(a); alive=[]; pre=False
            for tau in taus:
                for f in Ls:
                    if not e20.survive(a,c,n,[tau],Ls=(f,))[1]: continue
                    pre=True
                    if e21.excl([tt[i]*tau/n for i in range(1,n+1)],n,tau,tau*LB*f)<=1e-6: alive.append((round(tau,3),f))
            tot+=pre
            if alive: left.append((mid,an,c,tt[1:],min(t for t,_ in alive),max(t for t,_ in alive),min(f for _,f in alive),len(alive))); print("   alive:",left[-1],flush=True)
print("n =",n,"pre-survivors",tot,"alive after joint cap",len(left))
