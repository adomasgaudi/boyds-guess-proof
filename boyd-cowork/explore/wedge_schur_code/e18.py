# E18: the Dold window.  xi := c_j s_j / j must lie in [xi_lo, xi_hi]:
#  xi_hi = lam_split(tau)/tau (trace cap, e15, t = tau);  xi_lo = (thr - budget_max)/(K tau), budget_max = G K^2 (sqrt(B)+tau om1)(sqrt(B)+tau om0)
#  (all the energy in the head, Lemma T, t = tau, worst x).  xi0 = T/tau is the lower end for an empty head.   [N]
import pickle, io, contextlib
with contextlib.redirect_stdout(io.StringIO()):
    import e11
from e11 import *
out=pickle.load(open('e15_out.pkl','rb'))
print("tau   xi0=T/tau  xi_lo(max head)  xi_hi(split)  xi_hi(disc)   integers in [xi_lo,xi_hi]")
for tau in sorted(out):
    l1,lr,ob,act,lr0,act0=out[tau]
    K=2*math.sinh(tau*L)/tau; thr=math.exp(tau*L)-theta**-0.5
    bud=0
    for i in range(21):
        x=lt+(L*(1-tau)-lt)*i/20
        w1,w0=omegas(tau,x); B=tau*Ahat(tau,tau,x,True)
        bud=max(bud,G*K*K*(math.sqrt(B)+tau*w1)*(math.sqrt(B)+tau*w0))
    lo=(thr-bud)/(K*tau); hi=ob/tau
    ints=[n for n in range(0,12) if lo<=n<=hi]
    print("%.3f  %.3f   %.3f   %.3f   %.3f   %s"%(tau,thr/(K*tau),lo,hi,lr0/tau,ints))
