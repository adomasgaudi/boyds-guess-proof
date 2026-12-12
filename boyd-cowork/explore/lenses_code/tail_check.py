# Lemma T (tail of the energy).  N integer, L = N/d, W(L) = (1-t) I(L,c) + t I(L,x/t), I(L,g) = 1/(2g) - (1-e^{-2gL})/(4 g^2 L),
#   D = (2/L)(2 W - 1).   Claim:  A := sum_{K<=j} sigma_K^2/K  <=  d (2x - D)/(1 - 4 tau/L)   (tau = j/d <= L/2).
# Steps checked: (i) 2 sum_{1<=K<N} (1-K/N) sigma_K^2 >= sum_i phi(lam_i) - d^2 >= 2 d^2 W - d^2 ; (ii) the claim.
import csv, numpy as np
from density_check import ybounds
def I(L,g): return 1/(2*g)-(1-np.exp(-2*g*L))/(4*g*g*L)
def Dgain(L,c,t,x): return (2/L)*(2*((1-t)*I(L,c)+(t*I(L,x/t) if t>0 else 0))-1)
def one(rts,j,L0=3.5):
    d=len(rts); out=rts[abs(rts)>1]; ins=rts[abs(rts)<1]; k=len(ins); t=k/d
    lam=np.log(abs(out)); c=d*lam.max(); x=lam.sum(); tau=j/d
    z=np.concatenate([1/out.conj(),ins]); N=int(np.ceil(L0*d)); L=N/d; Ks=np.arange(1,N)
    sig2=np.array([abs(np.sum(z**K))**2 for K in Ks])
    lhs=2*np.sum((1-Ks/N)*sig2)
    diag=sum(1+2*np.sum((1-Ks/N)*abs(zi)**(2*Ks)) for zi in z)
    W=(1-t)*I(L,c)+t*I(L,x/t)
    A=np.sum(sig2[:j]/Ks[:j]); bound=d*(2*x-Dgain(L,c,t,x))/(1-4*tau/L)
    return (lhs-(diag-d*d))/d**2, (diag-2*d*d*W)/d**2, A/bound, A/(2*d*x)
if __name__=="__main__":
    res=[]
    for r in csv.DictReader(open('../../search/small_G.csv')):
        if r['reciprocal']!='0' or r['k_on']!='0': continue
        co=[int(v) for v in r['coefficients_leading_first'].split()]
        if abs(co[-1])!=1: continue
        p=co[::-1]; d=len(p)-1; eps=p[0]
        j=next((n for n in range(1,d+1) if eps*p[n]!=p[d-n]),None)
        if j is None: continue
        res.append(one(np.roots(co),j))
    A=np.array(res)
    print("data n=%d: (i) positivity slack min %.3e (>=0), Jensen/trapezoid slack min %.3e (>=0); (ii) A/bound max %.3f (<=1); A/(2dx) max %.3f"%(len(A),A[:,0].min(),A[:,1].min(),A[:,2].max(),A[:,3].max()))
    rng=np.random.default_rng(3); B=[]
    for _ in range(400):
        d=int(rng.integers(6,50)); k=int(rng.integers(1,d//2+1))
        ang=rng.uniform(0,2*np.pi,d) if rng.random()<0.5 else rng.normal(0,0.3,d)
        lo=rng.uniform(0,0.42/d,d-k); w=rng.exponential(1,k); w*=lo.sum()/w.sum()   # product of all roots = 1
        rad=np.concatenate([np.exp(-w),np.exp(lo)])
        B.append(one(rad*np.exp(1j*ang),1)[:2])
    B=np.array(B); print("random point sets n=%d: (i) slack min %.3e, %.3e"%(len(B),B[:,0].min(),B[:,1].min()))
    # borders for Theorem L2:  1.0605 [ sqrt(tau (2x-D)/(1-4tau/L)) + 2 tau y1 + (e^{2c tau}-1-2c tau) ystar/c ] <= 0.13116
    c=0.421799
    def total(tau,t,L,Lk=3):
        xs=np.linspace(1e-3,c,3000); y1,ys=ybounds(xs,c,tau,Lk)
        Dm=np.minimum(Dgain(L,c,t,xs),Dgain(L+tau,c,t,xs))   # N = ceil(L d): L' in [L, L+1/d], 1/d <= tau
        en=np.maximum(2*xs-Dm,0)/(1-4*tau/L)
        return (0.8464*1.25293*(np.sqrt(tau*en)+2*tau*y1+(np.exp(2*c*tau)-1-2*c*tau)/c*ys)).max()
    def border(tfun,L):
        lo,hi=1e-4,0.2
        for _ in range(50):
            mid=(lo+hi)/2
            if total(mid,tfun(mid),L)<=0.13116: lo=mid
            else: hi=mid
        return lo
    for L in (2.5,3,3.5,4,4.5,5):
        b1=border(lambda tau:1/3,L); b2=border(lambda tau:tau,L); b3=border(lambda tau:0.1,L)
        print("L=%.1f: border tau (any k<=d/3) = 1/%.2f | (k<=d/10) 1/%.2f | (t = tau, i.e. j = k) = 1/%.2f"%(L,1/b1,1/b3,1/b2))
