# E9: second-order statement (S2) on data: |Psi_j - X| <= C2 * sum_{m<j} l_m^2 ?  and H* first-order check. [N]
from lib import *
rows=load(); seen=set(); rat=[]; viol=0; n=0
for r in rows:
    if r['rec'] or r['kon'] or abs(r['c'][-1])!=1: continue
    c=r['c']; d=r['d']
    if tuple(c) in seen: continue
    seen.add(tuple(c)); n+=1
    f=fseries(c,d); j=next(i for i in range(1,d+1) if f[i]!=0)
    rts=np.roots(c); R=max(abs(rts)); G=R**d
    s=[0]+[float(np.real(np.sum(rts**m))) for m in range(1,j+1)]
    sm=[0]+[float(np.real(np.sum(rts**(-m)))) for m in range(1,j+1)]
    D=[0]+[(s[m]*R**-m-sm[m]*R**m)/m for m in range(1,j+1)]
    Psi=expser(D,j)
    kap=[0]+[(R**m-R**-m)/m for m in range(1,j+1)]
    X=f[j]*R**j-kap[j]*s[j]
    l2=sum((kap[m]*s[m])**2 for m in range(1,j))
    E=math.sqrt(sum((m/j)**2*(kap[m]*s[m])**2 for m in range(1,j)))
    if abs(X)>(G-1/G)+math.sqrt(1-G**-2)*E+1e-9 and E*E<=1/(G*G-1): viol+=1
    if l2>1e-12: rat.append((abs(Psi[j]-X)/l2,d,j,round(G,3)))
rat.sort(reverse=True)
print(n,"polys; H* violations",viol,"; nonzero heads",len(rat)); print("largest |Psi_j-X|/sum l^2:",rat[:6])
