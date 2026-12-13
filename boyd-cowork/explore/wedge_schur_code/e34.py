# E34: what the head is made of.  l_m = kap_m s_m = (2/m) sum_i sinh(m lam_i) cos(m phi_i)  (m < j; lam_i = log(R/|a_i|) >= 0),
# split into inside and outside roots; lam^2 = sum_{m<2j, m != j} l_m^2 (only when f has no asymmetry strictly between j and 2j),
# compared with the threshold lam_0(tau) of section 15.  Data (non-reciprocal units of the search) and their position.  [N]
from lib import *
th=[(0.056,0.237),(0.07,0.231),(0.085,0.225),(0.1,0.219),(0.115,0.212),(0.13,0.2),(0.145,0.187),(0.16,0.181),(0.175,0.169),(0.19,0.156),(0.205,0.144),(0.22,0.131),(0.235,0.119),(0.25,0.106),(0.265,0.081),(0.28,0.056),(0.288,0.037),(0.3334,0.0)]
def lam0(tau):
    if tau<=th[0][0]: return th[0][1]
    for (a,la),(b,lb) in zip(th,th[1:]):
        if tau<=b: return la+(lb-la)*(tau-a)/(b-a)
    return 0.0
rows=load(); seen=set(); res=[]
for r in rows:
    if r['rec'] or r['kon'] or abs(r['c'][-1])!=1 or tuple(r['c']) in seen: continue
    seen.add(tuple(r['c'])); c=r['c']; d=r['d']
    f=fseries(c,d); j=next(i for i in range(1,d+1) if f[i]!=0)
    rts=np.roots(c); R=max(abs(rts)); G=R**d; k=int(np.sum(abs(rts)<1))
    if j<2 or not (j<=k<d/3) : continue
    lamd=np.log(R/np.abs(rts)); ph=np.angle(rts); ins=np.abs(rts)<1
    hin=hout=htot=0
    for m in range(1,j):
        li=(2/m)*np.sum(np.sinh(m*lamd[ins])*np.cos(m*ph[ins])); lo=(2/m)*np.sum(np.sinh(m*lamd[~ins])*np.cos(m*ph[~ins]))
        s=float(np.real(np.sum(rts**m))); l=(R**m-R**-m)/m*s
        assert abs(l-(li+lo))<1e-6*(1+abs(l)), (l,li,lo)
        hin+=li*li; hout+=lo*lo; htot+=l*l
    x=float(np.sum(np.log(np.abs(rts[~ins])))); flat=x/((1-k/d)*math.log(G))
    res.append((j/d,k/d,G,math.sqrt(htot),math.sqrt(hin),math.sqrt(hout),lam0(j/d),flat,d,j))
print("wedge polynomials with j >= 2:",len(res))
nz=[t for t in res if t[3]>1e-9]
print("with a non-empty head:",len(nz))
print(" tau    t     G     lam_head  inside   outside  lam_0(tau)  flatness  d  j")
for t in sorted(nz,key=lambda t:-t[3]/max(t[6],1e-9))[:14]: print(" %.3f %.3f %.3f  %.3f    %.3f   %.3f   %.3f      %.3f   %d %d"%t)
print("largest lam_head/lam_0:",max(t[3]/t[6] for t in nz if t[6]>0),"; share of inside roots in lam^2 (median): %.2f"%np.median([t[4]**2/(t[4]**2+t[5]**2) for t in nz]))
