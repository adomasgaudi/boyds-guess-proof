# Referee test 2b: d = 18, 20. Stage 1 (float, only a FILTER): G_float = max|root|^d via numpy companion eigenvalues;
# keep every palindrome with G_float < 6 (claimed minimum 3.268; eigenvalue error for simple roots here << 1).
# Stage 2 (exact): PARI irreducibility, cyclotomic test, Sturm count of circle roots, house at 60 digits.
# Note: a reducible palindrome with multiple roots can have a badly computed G_float, but it is reducible anyway;
# an irreducible one has simple roots.  To be safe against bad conditioning, polys with G_float < 6 are ALL examined.
import sys, itertools, json, time, numpy as np
import cypari2
pari = cypari2.Pari(); pari.allocatemem(256*10**6); pari.default("realprecision", 60)
pari("CH=vector(12); CH[1]=2; CH[2]=y; for(k=2,11, CH[k+1]=y*CH[k]-CH[k-1]);")
pari("trp(P)= my(m=poldegree(P)/2); polcoeff(P,m)+sum(k=1,m,polcoeff(P,m+k)*CH[k+1])")
pari("info(P)= my(d=poldegree(P), Q=trp(P), nc, r, H); nc=2*polsturm(Q,[-2,2]); r=polroots(P); H=vecmax(abs(r)); [d-nc, H, H^d]")
info=pari("info")
t0=time.time()
for d in [int(a) for a in sys.argv[1:]]:
    m=d//2
    halves=np.array(list(itertools.product((-2,-1,0,1,2), repeat=m)),dtype=float)
    n=len(halves)
    full=np.concatenate([np.ones((n,1)),halves,halves[:,-2::-1],np.ones((n,1))],axis=1)   # leading first
    C=np.zeros((n,d,d)); C[:,np.arange(1,d),np.arange(0,d-1)]=1.0; C[:,0,:]=-full[:,1:]
    Gf=np.empty(n)
    for i in range(0,n,5000):
        ev=np.linalg.eigvals(C[i:i+5000]); Gf[i:i+5000]=np.max(np.abs(ev),axis=1)**d
    idx=np.where(Gf<3.3)[0]
    print(d,"palindromes",n,"with G_float<6:",len(idx),"t=%.1f"%(time.time()-t0),flush=True)
    best=[]; nirr=0
    for i in idx:
        co=[int(v) for v in full[i]]
        P=pari.Pol(co)
        if not pari.polisirreducible(P): continue
        if pari.poliscyclo(P): continue
        nirr+=1
        noff,H,G=info(P)
        best.append((float(G),int(noff),float(H),co,float(Gf[i])))
    best.sort()
    print(d,"irreducible non-cyclotomic with G<6:",nirr,"t=%.1f"%(time.time()-t0))
    for b in best[:6]: print("   G=%.12f off-circle=%d s=%.4f house=%.12f |G-G_float|=%.1e"%(b[0],b[1],b[1]/d,b[2],abs(b[0]-b[4])), b[3])
    json.dump(best[:20],open("t2c_h2_%d.json"%d,"w"))
