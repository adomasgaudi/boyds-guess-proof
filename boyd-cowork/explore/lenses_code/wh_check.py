# Theorem WH: for any q points Z in the closed disc (conj-closed), Theta = Psi * BB, |Theta| <= Gam = G R^q, and
#   | c_j R^j - kap_j s'_j | <= (Gam - 1/Gam) + sqrt(1 - Gam^-2) E',  E'^2 = sum_{m<j} (m/j)^2 kap_m^2 s'_m^2,  s'_m = s_m + sum_Z zeta^m
#   (general form sqrt((Gam^2-1)(1+E'^2)) when E'^2 > 1/(Gam^2-1)).
# (a) check the inequality at the true R; (b) count data polynomials for which it refutes G < B (all c in a grid), with Z = empty (H*) and Z = Witt B-head.
import csv, numpy as np
from sympy import divisors, mobius
from headtest import power_sums
B0=1.5247027
def witt(s,j):   # pi_delta, delta<=j
    return {dl:sum(int(mobius(dl//e))*s[e] for e in divisors(dl)) for dl in range(1,j+1)}
def rhs_lhs(c,d,j,cj,sp):
    R=np.exp(c/d); G=np.exp(c); kap=lambda m:(R**m-R**-m)/m
    X=cj*R**j-kap(j)*sp[j]
    E=np.sqrt(sum((m/j)**2*kap(m)**2*sp[m]**2 for m in range(1,j)))
    return X,E
def bound(Gam,E): return (Gam-1/Gam)+np.sqrt(1-Gam**-2)*E if E*E<=1/(Gam*Gam-1) else np.sqrt((Gam*Gam-1)*(1+E*E))
tot=0; viol=0; cH=0; cW=0; wed=0; wH=0; wW=0; worst=1e9
for r in csv.DictReader(open('../../search/small_G.csv')):
    if r['reciprocal']!='0' or r['k_on']!='0': continue
    co=[int(v) for v in r['coefficients_leading_first'].split()]
    if abs(co[-1])!=1: continue
    p=co[::-1]; d=len(p)-1; eps=p[0]
    j=next((n for n in range(1,d+1) if eps*p[n]!=p[d-n]),None)
    if j is None: continue
    cj=eps*p[j]-p[d-j]; s=power_sums(p,j); k=int(r['k_inside'])
    rts=np.roots(co); Rt=max(abs(rts)); G=Rt**d
    if abs(G-B0)<1e-6: continue
    pi=witt(s,j); q=sum(-v for dl,v in pi.items() if v<0 and dl<j)
    sB=[0]+[sum(-pi[dl] for dl in divisors(m) if dl<j and pi[dl]<0) for m in range(1,j+1)]
    sp=[s[m]+sB[m] for m in range(j+1)]
    # (a) at the true house
    X,E=rhs_lhs(np.log(G),d,j,cj,sp); sl=bound(G*Rt**q,E)-abs(X); worst=min(worst,sl); viol+=sl<-1e-9
    # (b) refutation of G < B
    cs=np.linspace(1e-3,np.log(B0),400)
    okH=all(abs(rhs_lhs(c,d,j,cj,s)[0])>bound(np.exp(c),rhs_lhs(c,d,j,cj,s)[1]) for c in cs)
    okW=all(abs(rhs_lhs(c,d,j,cj,sp)[0])>bound(np.exp(c*(1+q/d)),rhs_lhs(c,d,j,cj,sp)[1]) for c in cs)
    tot+=1; cH+=okH; cW+=(okH or okW)
    if 3<=k<d/3: wed+=1; wH+=okH; wW+=(okH or okW)
print("n=%d  WH at true R: min slack %.2e, violations %d | refutes G<B: H* %d, H* or WH(Witt B) %d | wedge %d: H* %d, with WH %d"%(tot,worst,viol,cH,cW,wed,wH,wW))
