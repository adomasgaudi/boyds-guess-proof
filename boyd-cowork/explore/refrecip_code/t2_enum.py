# Referee test 2: all height-1 palindromic polynomials of even degree d<=20: exact irreducibility (PARI),
# exact count of roots on the unit circle (Sturm on the trace polynomial Q, P = x^m Q(x+1/x)), house at 60 digits.
import sys, itertools, json, time
import cypari2
pari = cypari2.Pari(); pari.allocatemem(512*10**6)
pari.default("realprecision", 60)
pari("CH=vector(12); CH[1]=2; CH[2]=y; for(k=2,11, CH[k+1]=y*CH[k]-CH[k-1]);")
pari("trp(P)= my(m=poldegree(P)/2); polcoeff(P,m)+sum(k=1,m,polcoeff(P,m+k)*CH[k+1])")
pari("info(P)= my(d=poldegree(P), Q=trp(P), nc, r, H); nc=2*polsturm(Q,[-2,2]); r=polroots(P); H=vecmax(abs(r)); [d-nc, H, H^d]")
# self-test: Lehmer: 2 roots off, x^4+x^3+3x^2+x+1? ; check trace: Q(x+1/x)*x^m == P
assert pari("my(P=x^10+x^9-x^7-x^6-x^5-x^4-x^3+x+1); subst(trp(P),y,x+1/x)*x^5==P")
assert int(pari("info(x^10+x^9-x^7-x^6-x^5-x^4-x^3+x+1)[1]"))==2
t0=time.time(); out={}
tot=0; nirr=0
dmax=int(sys.argv[1]) if len(sys.argv)>1 else 20
dmin=int(sys.argv[2]) if len(sys.argv)>2 else 2
first=int(sys.argv[3]) if len(sys.argv)>3 else None
for d in range(dmin, dmax+1, 2):
    m=d//2; best=[]
    for half in itertools.product((-1,0,1), repeat=m):
        if first is not None and half[0]!=first: continue
        co=[1]+list(half)             # leading .. middle
        full=co+co[-2::-1]
        tot+=1
        P=pari.Pol(full)
        if not pari.polisirreducible(P): continue
        if pari.poliscyclo(P): continue
        nirr+=1
        noff,H,G=pari("info")(P)
        best.append((float(G),int(noff),float(H),full))
    best.sort()
    out[d]=best[:6]
    print(d, "irreducible non-cyclotomic:", len(best), "min:", [(round(b[0],10),b[1],b[3]) for b in best[:4]], "t=%.1f"%(time.time()-t0), flush=True)
    json.dump(out, open("t2_enum_%d_%d_%s.json"%(dmin,dmax,first),"w"))
print("total palindromes", tot, "irreducible noncyclotomic", nirr)
