# E1: check J1/J2 on all non-reciprocal units of small_G.csv; list wedge cases.
from lib import *
rows=load(); seen=set(); res=[]
for r in rows:
    if r['rec'] or r['kon'] or abs(r['c'][-1])!=1: continue
    c=r['c']; d=r['d']; k=r['k']
    if k>d-k:  # use reversed polynomial so k<=d/2 inside
        continue
    key=tuple(c)
    if key in seen: continue
    seen.add(key)
    f=fseries(c,d)
    m=next(j for j in range(1,d+1) if f[j]!=0)
    x,O,I,out,ins=data(c,max(m,1))
    L=d*math.log(max(abs(out)))
    lam=Lam(x,O,m); M=Mtoe(x,O,m)
    b1=lam-1/lam; b2=2*math.sinh(M)
    res.append((d,k,m,f[m],x,L,lam,M,b1,b2,r['G'],c))
viol=[t for t in res if abs(t[3])>t[8]+1e-9 or t[8]>t[9]+1e-9]
print("cases",len(res),"violations of |c_m|<=Lam-1/Lam<=2sinh(M):",len(viol))
print("min slack (Lam-1/Lam)/|c_m|:",min(t[8]/abs(t[3]) for t in res), " min 2sinhM/|c|:",min(t[9]/abs(t[3]) for t in res))
print(" d  k  m c_m   x      L=logG  Lam_m   M_m   Lam-1/Lam 2sinhM  wedge?")
for t in sorted(res,key=lambda t:t[8]/abs(t[3]))[:25]:
    d,k,m,cm,x,L,lam,M,b1,b2,G,c=t
    print(f"{d:2d} {k:2d} {m:2d} {cm:3d} {x:.4f} {L:.4f} {lam:.4f} {M:.4f} {b1:.4f} {b2:.4f} {'W' if 3*k<d else ''} {' '.join(map(str,c))}")
print("wedge (k<d/3), sorted by G:")
for t in sorted([t for t in res if 3*t[1]<t[0]],key=lambda t:t[10])[:15]:
    d,k,m,cm,x,L,lam,M,b1,b2,G,c=t
    print(f"{d:2d} {k:2d} {m:2d} {cm:3d} x={x:.4f} L={L:.4f} Lam={lam:.4f} (phi={PHI:.4f}) M={M:.4f} G={G:.4f}")
