import numpy as np, math, sympy as sp, collections, time
x=sp.symbols('x')
theta=1.3247179572447460; B=theta**1.5; b=math.log(B); lp=math.log((1+5**.5)/2)
def fam(N,k,c,cp):
    d=N+2*k; co=[0]*(d+1); co[N+2*k]+=1; co[N]-=1; co[2*k]-=c; co[k]-=cp; co[0]+=c; return co  # ascending
# (b) all N,k, all signs, d<=64
bad=[];eq=[];small=[];n=0
for d in range(3,65):
    for k in range(1,(d-1)//2+1):
        N=d-2*k
        for c in (1,-1):
            for cp in (1,-1):
                co=fam(N,k,c,cp); r=np.roots(co[::-1]); a=np.abs(r); n+=1
                kin=int((a<1).sum()); G=a.max()**d
                if kin!=k or np.min(np.abs(a-1))<1e-7: bad.append(('count',N,k,c,cp,kin,np.min(np.abs(a-1))))
                if G<B-1e-9: bad.append(('G',N,k,c,cp,G))
                if G<B+1e-7: eq.append((N,k,c,cp))
                if math.gcd(N,k)==1: small.append((round(G,5),N,k,c,cp))
print('members',n,'bad',bad[:5],len(bad))
print('equality cases all have N==k,c\'=-1:',all(N==k and cp==-1 for N,k,c,cp in eq),len(eq), 'and every N==k,cp=-1 is equality:',len([1 for d in range(3,65) if d%3==0])*2==len(eq))
print(sorted(set(s[:3] for s in small))[:8])
# (a) Cauchy estimate and Mahler series for case (ii)
def laurent_coeffs(m,M=4096):
    t=2*np.pi*np.arange(M)/M; v=np.exp(1j*t); q=(v*v-1)/(v*v-v-1)
    return np.fft.fft(q**m)/M   # coeff i at index i mod M
MU={1.0:0.8944272,0.9:0.8996422,0.85:0.9079447,0.8:0.9265213}
worst=0; mdiff=0
for k in (1,3,5,7,9):
    for N in (1,3,5,7,9,11,15,21,27):
        if math.gcd(N,k)!=1: continue
        d=N+2*k
        ser=0.0
        for mp_ in range(1,400//k+1):
            cf=laurent_coeffs(k*mp_)[(-N*mp_)%4096]
            for rho,mu in MU.items():
                worst=max(worst,abs(cf)/((rho**N*mu**k)**mp_))
            ser-= (cf.real)/(k*mp_)
        co=fam(N,k,1,-1); r=np.abs(np.roots(co[::-1])); logM=np.log(r[r>1]).sum()
        mdiff=max(mdiff,abs(logM-(lp+ser)))
print('max |coef|/Cauchy bound (must be <=1):',worst,' max |logM - (log phi + series)|:',mdiff)
# (c) irreducibility of family members (coprime N,k), d<=40
t0=time.time(); red=[]; tot=0
for d in range(3,41):
    for k in range(1,(d-1)//2+1):
        N=d-2*k
        if math.gcd(N,k)!=1: continue
        for c in (1,-1):
            for cp in (1,-1):
                co=fam(N,k,c,cp); fl=sp.factor_list(sp.Poly(co[::-1],x).as_expr())[1]; tot+=1
                if len(fl)>1 or fl[0][1]>1:
                    r=np.abs(np.roots(co[::-1])); G=r.max()**d
                    facs=[]
                    for f,m in fl:
                        cf=[int(u) for u in sp.Poly(f,x).all_coeffs()]; rr=np.abs(np.roots(cf)); dd=len(cf)-1
                        facs.append((dd,int((rr<1).sum()),round(rr.max()**dd,5)))
                    red.append((N,k,c,cp,round(G,5),facs))
    if time.time()-t0>70: print('stopped at d',d); break
print('family members tested',tot,'reducible',len(red))
for r in red[:40]: print(r)
print('min over reducible of min-factor G:',min(min(f[2] for f in r[5] if f[2]>1.0001) for r in red) if red else None)
