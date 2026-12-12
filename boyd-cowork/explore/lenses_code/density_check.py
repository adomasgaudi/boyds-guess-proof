# Lemma D (bounded density of the outside height measure) and Theorem L (linear range).
#  z_i = reflected roots (inside the disc), sigma_m = sum_i z_i^m, lam_a = log|a| <= c/d for outside roots a,
#  G_r(m) = sum_out lam_a^r z_a^m,  O_m = sum_out (a^m - conj(a)^-m) = sum_{r>=1} (2m)^r/r! G_r(m).
#  K = a F_N (Fejer), Khat(m) = a (1-m/N)^+, a = N/(N-j).  Positivity of K*Poisson gives
#   (D)  Khat(0) G_r(0)^2 + 2 sum_{m>=1} Khat(m) G_r(m)^2 <= (c/d)^r [ Khat(0) G_r(0) d + 2 sum_{m>=1} Khat(m) G_r(m) sigma_m ].
#  Final: ||(m/j) O_m||_{l2(m<=j)} <= 2 j y1 + (d/c)(e^{2c tau}-1-2c tau) ystar.
import csv, sys, numpy as np
def ybounds(x,c,tau,L):
    a=L/(L-1); q=c*np.sqrt(a*L*tau*x/2)
    y1=q/2+np.sqrt(q*q/4+a*x*(c-x)/2); ys=q/2+np.sqrt(q*q/4+a*x*c/2)
    return y1,ys
def one(rts,j,L=4):
    d=len(rts); out=rts[abs(rts)>1]; ins=rts[abs(rts)<1]
    lam=np.log(abs(out)); c=d*lam.max(); x=lam.sum(); tau=j/d
    zo=1/out.conj(); z=np.concatenate([zo,ins])
    N=int(L*j); a=N/(N-j); M=np.arange(1,N)
    Kh=a*(1-M/N)
    sig=np.array([np.sum(z**m) for m in M])
    worstD=-1e9
    for r in (1,2,3):
        Gr=np.array([np.sum(lam**r*zo**m) for m in M]); G0=np.sum(lam**r)
        lhs=a*G0**2+2*np.sum(Kh*abs(Gr)**2); rhs=(c/d)**r*(a*G0*d+2*np.sum(Kh*np.real(Gr*sig.conj())))
        worstD=max(worstD,(lhs-rhs)/max(abs(rhs),1e-300))
    O=np.array([np.sum(out**m-out.conj()**(-m)) for m in range(1,j+1)])
    nO=np.sqrt(np.sum((np.arange(1,j+1)/j)**2*abs(O)**2))
    S=np.sum(Kh*abs(sig)**2)            # true S (no energy bound: valid for any point set)
    q=(c/d)*np.sqrt(S)
    y1=q/2+np.sqrt(q*q/4+a*x*(c-x)/2); ys=q/2+np.sqrt(q*q/4+a*x*c/2)
    bnd=2*j*y1+(d/c)*(np.exp(2*c*tau)-1-2*c*tau)*ys
    en=sum(abs(np.sum(z**K))**2/K for K in range(1,3000))
    return worstD,nO/bnd,nO/(2*j), nO/(2.0066*x*j**1.5/np.sqrt(5)) if j>1 else 0, (2*d*x-en)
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
    print("data n=%d: (D) max rel violation %.1e (<=0) | ||(m/j)O||/bound max %.3f (<=1) | ||(m/j)O||/(2j) max %.3f | new/trivial ratio col max %.3f | 2dx-energy min %.3f"%(len(A),A[:,0].max(),A[:,1].max(),A[:,2].max(),A[:,3].max(),A[:,4].min()))
    # random point sets (no arithmetic): pure positivity lemma, incl. clustered configurations
    rng=np.random.default_rng(5); B=[]
    for t in range(3000):
        d=int(rng.integers(6,60)); k=int(rng.integers(1,d//2+1)); j=int(rng.integers(1,k+1))
        mode=rng.integers(0,3)
        ang=rng.uniform(0,2*np.pi,d) if mode==0 else (rng.normal(0,0.05,d) if mode==1 else np.concatenate([rng.normal(1,0.02,k),rng.uniform(0,2*np.pi,d-k)]))
        rad=np.concatenate([np.exp(-rng.exponential(0.3/k,k)),np.exp(rng.uniform(0,0.42/d,d-k))])
        B.append(one(rad*np.exp(1j*ang),j,L=float(rng.choice([2,4,10])))[:2])
    B=np.array(B); print("random point sets n=%d: (D) max rel violation %.1e | ||(m/j)O||/bound max %.3f"%(len(B),B[:,0].max(),B[:,1].max()))
    # border for Theorem L
    c=0.421799
    def total(tau,L):
        xs=np.linspace(1e-4,c,4000); y1,ys=ybounds(xs,c,tau,L)
        return (0.8464*1.25293*(np.sqrt(2*xs*tau)+2*tau*y1+(np.exp(2*c*tau)-1-2*c*tau)/c*ys)).max()
    best=0
    for L in (2,3,4,6,10,20,50):
        lo,hi=1e-4,0.05
        for _ in range(50):
            mid=(lo+hi)/2
            if total(mid,L)<=0.13116: lo=mid
            else: hi=mid
        print("L=%g: tau border %.6f = 1/%.2f"%(L,lo,1/lo)); best=max(best,lo)
