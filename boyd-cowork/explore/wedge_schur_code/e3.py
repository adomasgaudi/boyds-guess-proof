# E3: verify (i) energy identity/inequality for the balayage measure, (ii) T_N <= tau * D Toe_N(sigma) D,
# (iii) final bound M_m <= L e^{4 m tau}(1+(m+1)sqrt(x/d)), (iv) J1+ conjecture |c_m| <= 2sinh x + 2sinh(log Lam - x).
from lib import *
def symtoe(diag,off,N):
    T=np.zeros((N+1,N+1))
    for i in range(N+1):
        for j in range(N+1):
            n=abs(i-j); T[i,j]= diag if n==0 else off[n]
    return T
rows=load(); seen=set()
w_id=0; w_en=1e9; w_mat=1e9; w_fin=1e9; j1p=[]; cnt=0
for r in rows:
    if r['rec'] or r['kon'] or abs(r['c'][-1])!=1: continue
    c=r['c']; d=r['d']
    if tuple(c) in seen: continue
    seen.add(tuple(c)); cnt+=1
    f=fseries(c,d); m=next(j for j in range(1,d+1) if f[j]!=0)
    NN=min(d,14)
    x,O,I,out,ins=data(c,NN); tau=math.log(max(abs(out))); L=d*tau
    b=np.concatenate([1/np.conj(out),ins])           # reflected points in the disc
    K=4000
    sig=[float(np.real(np.sum(b**n))) for n in range(K+1)]
    # tail of energy: geometric, add crude remainder using max|b|
    E=sum(sig[n]**2/n for n in range(1,K+1))
    # identity
    res=np.sum(np.log(np.abs(1-np.outer(np.concatenate([out,ins]),np.concatenate([out,ins])))))
    cross=sum(math.log(abs((a-bb)/(1-np.conj(bb)*a))) for a in out for bb in ins)
    rhs=2*d*x-res-2*cross
    if max(abs(b))**K<1e-12:
        w_id=max(w_id,abs(E-rhs)/max(1,abs(rhs)))
    w_en=min(w_en,2*d*x-E)
    for N in range(1,NN+1):
        T=symtoe(x,[0]+[O[n]/(2*n) for n in range(1,N+1)],N)
        D=np.diag([math.exp(2*j*tau) for j in range(N+1)])
        S=symtoe(d,sig[:N+1],N)
        w_mat=min(w_mat,np.linalg.eigvalsh(tau*D@S@D-T)[0])
    M=Mtoe(x,O,m)
    w_fin=min(w_fin,L*math.exp(4*m*tau)*(1+(m+1)*math.sqrt(x/d))-M)
    lam=Lam(x,O,m)
    j1p.append((2*math.sinh(x)+2*math.sinh(math.log(lam)-x))/abs(f[m]))
print("polys",cnt)
print("energy identity max rel err (where converged):",w_id)
print("min of 2dx - sum sigma_K^2/K :",w_en, "(must be >=0)")
print("min eig of tau*D*Toe(sigma)*D - T_N, N<=14:",w_mat,"(must be >=0)")
print("min of final bound - M_m:",w_fin,"(must be >=0)")
print("J1+ ratio min (must be >=1 if conjecture true):",min(j1p), " #<1:",sum(1 for t in j1p if t<1-1e-9))
