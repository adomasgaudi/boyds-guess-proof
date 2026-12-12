# Checks on the frontier dataset (nonreciprocal irreducible unit polys):
#  (1) j <= min(k,d-k);  (2) j==k  =>  P is a polynomial in x^k with exactly one root inside after substitution
#  (3) P - eps P* = z^j W, with  d-2k <= N_W(#roots of W on |z|=1) <= d-2j   (k<=d/2 side)
#  (4) trace asymmetry: D_m = s_m - s_{-m} = 0 for m<j, |D_j| = j|c_j| >= j, and |D_j| <= sum_i 2 sinh(j|log|a_i||)
#  (5) Jensen identity: mean_T log|f-eps| = log M(W) - log M(P)
import json, numpy as np, math
rows=json.load(open('/home/claude/boyd/explore/wedge_code/frontier.json'))
bad=dict(j=0,rig=0,NW=0,D=0,sinh=0,jen=0); njk=0; tested=0; maxjen=0
import random; random.seed(1)
for G,d,k,M,j,c in rows:
    if d>40: continue
    tested+=1
    c=np.array(c,dtype=float); eps=c[0]
    if j>min(k,d-k): bad['j']+=1
    r=np.roots(c[::-1]); lam=np.log(np.abs(r))
    # (4)
    for m in range(1,j+1):
        Dm=(np.sum(r**m)-np.sum(r**(-m))).real
        if m<j and abs(Dm)>1e-6: bad['D']+=1
        if m==j:
            cj=c[j]-eps*c[d-j]
            if abs(abs(Dm)-j*abs(cj))>1e-5*max(1,abs(Dm)): bad['D']+=1
            if abs(Dm)>np.sum(2*np.sinh(j*np.abs(lam)))+1e-7: bad['sinh']+=1
    # (3)
    w=(c-eps*c[::-1])[j:d-j+1]   # coefficients of W ascending, degree d-2j
    if abs(w[0])<0.5 or abs(w[-1])<0.5: bad['NW']+=1; continue
    rw=np.roots(w[::-1]) if len(w)>1 else np.array([])
    NW=int(np.sum(np.abs(np.abs(rw)-1)<1e-6))
    kk=min(k,d-k)
    if not (d-2*kk<=NW<=d-2*j): bad['NW']+=1
    # (2)
    if j==k:
        njk+=1
        if any(abs(c[i])>0 and i%k for i in range(d+1)): bad['rig']+=1
        else:
            q=c[::k]; rq=np.roots(q[::-1])
            if int(np.sum(np.abs(rq)<1))!=1: bad['rig']+=1
    # (5) on a subsample
    if random.random()<0.02:
        N=1<<15; z=np.exp(2j*np.pi*(np.arange(N)+0.5)/N)
        Pz=np.polyval(c[::-1],z); Ps=np.polyval(c,z)
        lhs=np.mean(np.log(np.abs(Pz/Ps-eps)))
        MW=abs(w[-1])*np.prod(np.maximum(1,np.abs(rw))) if len(rw) else abs(w[-1])
        err=abs(lhs-(math.log(MW)-math.log(M))); maxjen=max(maxjen,err)
        if err>2e-3: bad['jen']+=1
print('tested',tested,'j==k cases',njk,'failures',bad,'max Jensen err',maxjen)
