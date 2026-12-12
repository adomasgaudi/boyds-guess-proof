import numpy as np, math, sympy as sp, random, itertools, collections, json
from fractions import Fraction as Fr
x=sp.symbols('x'); rng=random.Random(7)
# ---------- exact helpers (ascending integer lists)
def pmul(a,b):
    r=[0]*(len(a)+len(b)-1)
    for i,u in enumerate(a):
        for j,v in enumerate(b): r[i+j]+=u*v
    return r
def cyc(n): return [int(c) for c in sp.Poly(sp.cyclotomic_poly(n,x),x).all_coeffs()][::-1]
def kin_on(asc):
    r=np.roots(asc[::-1]); a=np.abs(r); return int((a<1-1e-7).sum()), int((np.abs(a-1)<=1e-7).sum()), a.max()
# ---------- TEST A: Theorem 1 with real (non-integer) data, arbitrary j, signed masses
fa=0; na=0
for trial in range(3000):
    j=rng.randint(1,4); npairs=rng.randint(0,3); has1=rng.random()<.5; hasm1=rng.random()<.5
    ang=[rng.uniform(0.15,2.9) for _ in range(npairs)]
    if npairs>=2 and min(abs(a-b) for a,b in itertools.combinations(ang,2))<0.1: continue
    zs=[];ms=[]
    for a in ang:
        m=rng.choice([-1,1])*rng.uniform(.2,2); zs+= [np.exp(1j*a),np.exp(-1j*a)]; ms+=[m,m]
    if has1: zs.append(1.0); ms.append(rng.choice([-1,1])*rng.uniform(.2,2))
    if hasm1: zs.append(-1.0); ms.append(rng.choice([-1,1])*rng.uniform(.2,2))
    if not zs: continue
    C=np.real(np.poly(zs)); N=len(zs); d=N+2*j; eps=-C[-1]  # C[-1]=C(0)
    sigma=rng.choice([-1,1]); c=rng.uniform(.3,3)
    l=[rng.uniform(-2,2) for _ in range(j)]; l[-1]=2*sigma/c
    # P = U(1+L+H)/2 evaluated at d+1 points -> interpolate
    pts=1.7*np.exp(2j*np.pi*(np.arange(d+1)+.37)/(d+1))
    def Pval(z):
        U=sigma*c*z**j*np.polyval(C,z); L=sum(l[i-1]*(z**i-z**-i) for i in range(1,j+1)); H=sum(m*(w+z)/(w-z) for m,w in zip(ms,zs))
        return U*(1+L+H)/2
    co=np.linalg.solve(np.vander(pts,d+1),Pval(pts))  # descending
    if np.abs(co.imag).max()>1e-8: fa+=1; continue
    co=co.real; z0=0.83*np.exp(0.7j)
    if abs(np.polyval(co,z0)-Pval(z0))>1e-7 or abs(co[0]-1)>1e-8 or abs(co[-1]-eps)>1e-8: fa+=1; continue
    # P - eps P* = U ?
    U=np.zeros(d+1); U[j:j+N+1]=sigma*c*C[::-1]  # ascending
    if np.abs((co[::-1]-eps*co)-U).max()>1e-7: fa+=1; continue
    r=np.abs(np.roots(co))
    if np.min(np.abs(r-1))<1e-5: continue
    na+=1
    if int((r<1).sum())!=j+sum(1 for m in ms if m<0): fa+=1
print('A: Theorem 1 random real signed data: tested',na,'failures',fa)
# ---------- masses/moments from an integer P (exact where possible)
def decomp(asc):
    d=len(asc)-1; eps=asc[0]; st=asc[::-1]
    U=[asc[i]-eps*st[i] for i in range(d+1)]; S=[asc[i]+eps*st[i] for i in range(d+1)]
    j=next(i for i,u in enumerate(U) if u!=0); top=max(i for i,u in enumerate(U) if u!=0)
    W=U[j:top+1]; return d,eps,U,S,j,W
def analyse(asc, nmom=40):
    d,eps,U,S,j,W=decomp(asc); lead=W[-1]
    fl=sp.factor_list(sp.Poly(W[::-1],x).as_expr())
    sqfree=all(m==1 for f,m in fl[1])
    Wn=np.array(W[::-1],float); zr=np.roots(Wn); oncirc=np.allclose(np.abs(zr),1,atol=1e-6)
    res=dict(j=j,cj=W[-1],sqfree=sqfree,oncirc=bool(oncirc),N=len(W)-1)
    if not(sqfree and oncirc): return res
    sigma=1 if lead>0 else -1; c=abs(lead); Cd=np.polyder(Wn/lead)
    m=np.array([-np.polyval(S[::-1],z)/(2*sigma*c*z**(j+1)*np.polyval(Cd,z)) for z in zr])
    res['mimag']=float(np.abs(m.imag).max()); m=m.real; res['m']=m; res['neg']=int((m<0).sum()); res['zr']=zr
    res['mu']=[complex((m*zr**-i).sum()) for i in range(nmom)]
    # exact series S/C for l_i and parity (needs |lead|=1, C(0)=+-1)
    if c==1 and abs(W[0])==1:
        Cc=[sigma*w for w in W]; inv=[0]*(j+nmom+1); ser=[0]*(j+nmom+1)
        # ser = S/C in Z[[z]]
        Sx=S+[0]*(j+nmom+2)
        for n in range(j+nmom+1):
            acc=Sx[n]-sum(Cc[t]*ser[n-t] for t in range(1,min(n,len(Cc)-1)+1))
            assert acc % Cc[0]==0; ser[n]=acc//Cc[0]
        res['l']=[-sigma*ser[j-i] for i in range(1,j+1)]; res['mu_exact']=[sigma*ser[j]]+[ (sigma*ser[j+i]-(-sigma*ser[j-i] if i<=j else 0))//2 for i in range(1,nmom)]
        res['par_ok']=all(ser[n]%2==(1 if n==j else 0) for n in range(j+nmom))
        res['mu_match']=max(abs(res['mu'][i]-res['mu_exact'][i]) for i in range(nmom))
        res['sigma']=sigma
    return res
# ---------- TEST B: Theorem 2' construction, all squarefree cyclotomic C, d<=13, plus Theorems 1,2 on the output; and m_0=1 classification
def cyc_products(N):
    cand=[n for n in range(1,200) if sp.totient(n)<=N]; out=[]
    def rec(i,rem,cur):
        if rem==0: out.append(tuple(cur)); return
        for t in range(i,len(cand)):
            ph=int(sp.totient(cand[t]))
            if ph<=rem: rec(t+1,rem-ph,cur+[cand[t]])
    rec(0,N,[]); return out
stat=collections.Counter(); m0hist=collections.Counter(); m0one_forms=0
for d in range(3,14):
    for k in range(1,(d-1)//2+1):
        N=d-2*k
        for ns in cyc_products(N):
            C=[1]
            for n in ns: C=pmul(C,cyc(n))
            for eps in (1,-1):
                for sigma in (1,-1):
                    condA=((1 in ns)==(eps==1)); condB=not(d%2==0 and eps==-1) or C[N//2]%2==0
                    U=[0]*(d+1)
                    for i,cc in enumerate(C): U[k+i]=sigma*cc
                    # brute necessary check: does ANY integer P exist with P-eps P* = U ?  (linear parity conditions)
                    anti=all(U[d-i]==-eps*U[i] for i in range(d+1)); par=all((U[i]%2==0) for i in range(d+1) if 2*i==d and eps==-1) and all(U[i]==0 for i in range(d+1) if 2*i==d and eps==1)
                    exists=anti and par
                    assert exists==(condA and condB),(d,k,ns,eps,sigma)
                    stat['data']+=1
                    if not exists: stat['excluded']+=1; continue
                    # build members
                    for rep in range(3):
                        S=[0]*(d+1); S[0]=2*eps; S[d]=2
                        for i in range(1,(d+1)//2):
                            S[i]=U[i]%2+2*rng.randint(-1,1); S[d-i]=eps*S[i]
                        if d%2==0: S[d//2]=0 if eps==-1 else 2*rng.randint(-1,1)
                        Dp=[2*i*C[i]-N*C[i] for i in range(N+1)]
                        found=False
                        for K in range(0,60):
                            S2=list(S)
                            for i,dc in enumerate(Dp): S2[k+i]+=2*(-sigma*K)*dc
                            P=[(S2[i]+U[i]) for i in range(d+1)]; assert all(p%2==0 for p in P); P=[p//2 for p in P]
                            assert P[d]==1 and P[0]==eps
                            a=analyse(P,nmom=30)
                            assert a['j']==k and a['sqfree'] and a['oncirc']
                            kin,on,H=kin_on(P)
                            if on: continue
                            stat['T1 tested']+=1
                            if kin!=a['j']+a['neg']: stat['T1 FAIL']+=1
                            if not a['par_ok'] or a['mu_match']>1e-6 or a['mimag']>1e-7 or a['mu_exact'][0]%2==0 or any(l%2 for l in a['l']) or a['l'][-1]!=2*sigma: stat['T2 FAIL']+=1
                            if a['neg']==0:
                                found=True; stat['class members built']+=1; m0=a['mu_exact'][0]; m0hist[m0]+=1
                                assert kin==k and m0>0
                                if m0==1:
                                    # classification: C must be z^N - eps, masses 1/N, P=(z^N-c)A - c' z^k
                                    c=eps; ok = C==[-c]+[0]*(N-1)+[1] and np.allclose(a['m'],1/N,atol=1e-7)
                                    lam=[sigma*l//2 for l in a['l']]; A=[0]*(2*k+1)
                                    for i,lm in enumerate(lam,1): A[k+i]+=lm; A[k-i]-=lm
                                    Q=pmul([-c]+[0]*(N-1)+[1],A); Q[k]-=sigma*c
                                    ok=ok and Q==P and lam[-1]==1
                                    m0one_forms+=1
                                    if not ok: stat['m0=1 FAIL']+=1
                                break
                        if not found: stat['no member found for datum (K<60)']+=1
print('B:',dict(stat)); print('   m_0 histogram of built class members:',sorted(m0hist.items())[:8],' m0=1 members checked against T2\'\' form:',m0one_forms)
# ---------- TEST C: converse of Theorem 2'': random lam
fc=0;nc=0
for t in range(4000):
    k=rng.randint(1,6); N=rng.randint(1,30); c=rng.choice([1,-1]); cp=rng.choice([1,-1])
    lam=[rng.randint(-3,3) for _ in range(k-1)]+[1]; A=[0]*(2*k+1)
    for i,lm in enumerate(lam,1): A[k+i]+=lm; A[k-i]-=lm
    P=pmul([-c]+[0]*(N-1)+[1],A); P[k]-=cp
    kin,on,H=kin_on(P); nc+=1
    if on or kin!=k: fc+=1; bad=(k,N,c,cp,lam,kin,on)
print('C: converse T2\'\' random members',nc,'failures',fc, bad if fc else '')
# ---------- TEST D: the 118 genuine + 38 artifact rows of W1 data
D=json.load(open('/home/claude/boyd/explore/jk_code/data/w1_wedge_d26.json')); st=collections.Counter(); dh=collections.Counter(); prim=collections.Counter()
for row in D:
    if row[0]>2.1+1e-9: continue
    asc=row[-1]; d=len(asc)-1
    fl=sp.factor_list(sp.Poly(asc[::-1],x).as_expr())[1]
    if len(fl)>1: st['reducible (cyclotomic factor)']+=1; continue
    a=analyse(asc); kin,on,H=kin_on(asc); st['irreducible']+=1
    g=0
    for i,cf in enumerate(asc):
        if cf: g=math.gcd(g,i)
    isprim=(g==1)
    if abs(a['cj'])!=1: st['|c_j|!=1']+=1
    if not(a['sqfree'] and a['oncirc']): st['W not sqfree-on-circle']+=1; continue
    df=kin-a['j']; dh[df]+=1; 
    if isprim: prim[df]+=1
    if df!=a['neg']: st['T1 FAIL']+=1
    if not a.get('par_ok') or a['mu_match']>1e-6 or a['mu_exact'][0]%2==0: st['T2 FAIL']+=1
    if df>=1: st['defect>=1']+=1; st['defect>=1 with m0==1']+= (a['mu_exact'][0]==1)
    if df==0: st['class m0=%d'%a['mu_exact'][0]]+=1
print('D:',dict(st)); print('   defect histogram (genuine):',sorted(dh.items()),' primitive:',sorted(prim.items()),'sum prim',sum(prim.values()))
