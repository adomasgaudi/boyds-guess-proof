# E20: lattice heads.  j = n*delta, head of P* = H(w^delta) mod w^j, H = 1 + a_1 v + .. + a_{n-1} v^{n-1}, a_n = p_j.
# s_{i delta} = delta * tt_i (Newton sums of H).  Exact: Psi_j = X + [y^n] exp(-sum_{i<n} l_i y^i), l_i = 2 sinh(i u/n) tt_i / i, u = tau L,
# X = c e^u - 2 sinh(u) tt_n/n.  Survivor: exists (tau, L<=L_B) with |Psi_j| <= 2 sinh L, |Psi_{i delta}| <= 2 sinh L (i<n),
# and single-frequency caps |tt_i| tau/n <= lam(e^{i u/n}) (certified nodes of e17).   [N]
from lib import *
import json, itertools, sys
certs=json.load(open('e17_certs.json')); nodes=[(r,l) for t,r,l,ce in certs]
import os
if os.path.exists('e33_certs.json'): nodes+=[(r,l) for t,r,l,ce in json.load(open('e33_certs.json'))]
def lam(rho):
    for r,l in nodes:
        if rho<=r: return l
    return 9
def newton(a):   # a[1..n] -> power sums tt[1..n] of H(v)=1+a1 v+..  (roots' reciprocals convention: log H = -sum tt_i v^i/i)
    n=len(a)-1; tt=[0]*(n+1)
    for i in range(1,n+1):
        tt[i]=-i*a[i]-sum(a[k]*tt[i-k] for k in range(1,i))
    return tt
def psi(tt,c,u,n):
    l=[0]+[2*math.sinh(i*u/n)*tt[i]/i for i in range(1,n)]
    e=expser([0]+[-l[i] for i in range(1,n)]+[0],n)
    X=c*math.exp(u)-2*math.sinh(u)*tt[n]/n
    return e,X
def survive(a,c,n,taus,Ls=(1.0,0.97,0.94,0.9,0.86,0.82,0.78,0.74)):
    tt=newton(a); good=[]
    for tau in taus:
        for f in Ls:
            Lv=LB*f
            if Lv<math.log(1.349716)/(1-tau): continue
            u=tau*Lv; bnd=2*math.sinh(Lv)
            if any(abs(tt[i])*tau/n>lam(math.exp(i*u/n)) for i in range(1,n+1)): continue
            e,X=psi(tt,c,u,n)
            if abs(X+e[n])>bnd: continue
            if any(abs(e[i])>bnd for i in range(1,n)): continue
            good.append(tau); break
    return tt,good
if __name__=="__main__":
    taus=[0.056+0.002*i for i in range(117)]      # 0.056 .. 0.288
    for n in (1,2,3,4):
        res=[]
        rng_a=range(-3,4) if n<=3 else range(-2,3)
        for mid in itertools.product(rng_a,repeat=n-1):
            if n>1 and all(m==0 for m in mid): continue      # empty head = n=1
            for an in range(-6,7):
                for c in (1,-1,2,-2):
                    a=[1]+list(mid)+[an]
                    tt,good=survive(a,c,n,taus)
                    if good: res.append((mid,an,c,tt[1:],round(min(good),3),round(max(good),3)))
        print("n =",n,": survivors (head a_1..a_{n-1}, a_n=p_j, c_j, tt, tau range):",len(res))
        for r in res[:40]: print("   ",r)
