# E2: test Theorem PS: T_N <= tau * S^w_N (matrix inequality) and consequences, on small_G.csv.
from lib import *
def powersums(c,N):
    # Newton: c leading first, monic. s_n = sum a_i^n
    d=len(c)-1; e=[0]*(N+1); s=[0]*(N+1)
    a=[c[j] if j<=d else 0 for j in range(N+1)]  # a_j coefficient of z^{d-j}
    for n in range(1,N+1):
        t=-n*a[n]
        for j in range(1,n): t-=a[j]*s[n-j]
        s[n]=t
    return s
def symtoe(diag,off,N):
    T=np.zeros((N+1,N+1))
    for i in range(N+1):
        for j in range(N+1):
            n=abs(i-j); T[i,j]= diag if n==0 else off[n]
    return T
rows=load(); seen=set(); worst=1e9; out=[]
for r in rows:
    if r['rec'] or r['kon'] or abs(r['c'][-1])!=1: continue
    c=r['c']; d=r['d']; k=r['k']
    if tuple(c) in seen: continue
    seen.add(tuple(c))
    f=fseries(c,d); m=next(j for j in range(1,d+1) if f[j]!=0)
    NN=min(d,14)
    x,O,I,outr,ins=data(c,NN); tau=math.log(max(abs(outr))); L=d*tau
    s=powersums(c,NN)
    # check s_n numerically
    rr=np.concatenate([outr,ins]); assert all(abs(np.real(np.sum(rr**n))-s[n])<1e-6 for n in range(1,NN+1))
    for N in range(1,NN+1):
        T=symtoe(x,[0]+[O[n]/(2*n) for n in range(1,N+1)],N)
        w=[0]+[(1-math.exp(-2*n*tau))/(2*n*tau) for n in range(1,N+1)]
        S=symtoe(d,[0]+[w[n]*s[n] for n in range(1,N+1)],N)
        gap=np.linalg.eigvalsh(tau*S-T)[0]
        worst=min(worst,gap)
    N=m
    w=[0]+[(1-math.exp(-2*n*tau))/(2*n*tau) for n in range(1,N+1)]
    S=symtoe(d,[0]+[w[n]*s[n] for n in range(1,N+1)],N)
    eta=np.linalg.eigvalsh(S)[-1]/d-1
    M=Mtoe(x,O,m)
    out.append((d,k,m,f[m],L,M,L*(1+eta),eta,r['G'],s[1:m+1],c))
print("polys",len(out),"min eigenvalue of tau*S^w_N - T_N over all N<=14:",worst)
print("check M_m <= L(1+eta):",all(t[5]<=t[6]+1e-9 for t in out))
print("bound logG >= log(phi)/(1+eta): violations:",sum(1 for t in out if t[4] < math.log(PHI)/(1+t[7])-1e-9))
import collections
print("\nwedge polys (3k<d): d k m c_m  L  M_m  L(1+eta) eta  bound=logphi/(1+eta)  s_1..s_m")
for t in sorted([t for t in out if 3*t[1]<t[0]],key=lambda t:t[8])[:30]:
    d,k,m,cm,L,M,U,eta,G,s,c=t
    print(f"{d:2d} {k:2d} {m:2d} {cm:2d} L={L:.4f} M={M:.4f} U={U:.4f} eta={eta:.4f} lb={math.log(PHI)/(1+eta):.4f} s={s}")
ws=[t for t in out if 3*t[1]<t[0]]
print("wedge count",len(ws)," with lb>=LB:",sum(1 for t in ws if math.log(PHI)/(1+t[7])>=LB), " eta distribution quantiles:",np.quantile([t[7] for t in ws],[0,.25,.5,.75,1]))
print("all polys: lb>=LB count",sum(1 for t in out if math.log(PHI)/(1+t[7])>=LB),"of",len(out))
