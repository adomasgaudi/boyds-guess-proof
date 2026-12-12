# E14: joint border: Theorem H2 (second order) + Lemma T/E + Lemma C + trace cap |s_j|<=lam(rho) d from e13.  [N]
import pickle, e11
from e11 import *
tab=pickle.load(open('e13_lam.pkl','rb')); ks=sorted(tab)
def lamf(tau):
    if tau<=ks[0]: return tab[ks[0]]
    for a,b in zip(ks,ks[1:]):
        if tau<=b: return tab[b]            # conservative: value at the upper node (lam increases with rho)
    return tab[ks[-1]]
def crit(tau,t,x,useT,cap):
    K=2*math.sinh(tau*L)/tau
    w1,w0=omegas(tau,x); B=tau*Ahat(tau,t,x,useT); lam=lamf(tau) if cap else 9
    m=0
    for i in range(101):
        al=B*i/100; rr=math.sqrt(max(B-al,0))
        sj=min(math.sqrt(al)+tau*w1,lam)
        m=max(m,K*sj+min(G*K*K*(rr+tau*w1)*(rr+tau*w0),0.75488*K*(rr+tau*w1)))
    return m
def ok(tau,useT,cap):
    thr=math.exp(tau*L)-theta**-0.5
    for t in [tau+(1/3-tau)*i/6 for i in range(7)]:
        xmax=L*(1-t)
        for i in range(21):
            x=lt+(xmax-lt)*i/20
            if crit(tau,t,x,useT,cap)>thr: return False
    return True
for useT in (False,True):
    for cap in (False,True):
        good=[tau for tau in [0.03+0.002*i for i in range(50)] if ok(tau,useT,cap)]
        print("Lemma T" if useT else "Lemma E","cap" if cap else "no cap","largest tau passing: %.3f = 1/%.1f"%(max(good),1/max(good)),"contiguous" if len(good)==round((max(good)-0.03)/0.002)+1 else "gaps")
