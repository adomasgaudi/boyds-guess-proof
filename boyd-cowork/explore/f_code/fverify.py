# Rigorous part.  (1) verify_cert: ball arithmetic (python-flint / Arb) proof of (C0),(C1),(C2) for ALL theta in [0,pi]
# (all functions are even in theta).  (2) check_region: exact rational check of the final inequalities on (s,x) cells.
import json, sys, os
from math import gcd
from fractions import Fraction as Fr
from flint import arb, fmpq, ctx
ctx.prec=80
from flp import L0, radii, kappa, fromjson
def Q(x): x=Fr(x); return fmpq(x.numerator,x.denominator)
def A(x): return arb(Q(x))
def check_constants(cert):
    """R1 >= exp(L0/d0);  r2 <= exp(-L0);  Lam >= log(1/r2);  kap >= sinh(n L0/d0)/(n L0/d0);  exp(2 L0) > theta^3"""
    n,d0=cert['n'],cert['d0']; R1,r2,Lam=radii(d0); kap=kappa(n,d0)
    t=A(L0)/d0
    ok = (A(R1).log()>t) and ((1/A(r2)).log()>A(L0)) and (A(Lam)>(1/A(r2)).log()) and (A(kap)>(n*t).sinh()/(n*t))
    # theta in (p1,p2): x^3-x-1 changes sign, exact
    p1=Fr(13247179,10**7); p2=Fr(13247180,10**7)
    ok = ok and (p1**3-p1-1<0<p2**3-p2-1) and ((2*A(L0)).exp()>A(p2**3))
    return bool(ok)
def verify_cert(cert,minw=Fr(1,2**26),init=256,stats=None):
    """True iff the three inequalities are PROVED for every theta."""
    n,sig,d0=cert['n'],cert['sig'],cert['d0']; R1,r2,Lam=radii(d0); kap=A(kappa(n,d0))
    a,lam,w0,w1=cert['a'],cert['lam'],cert['w0'],cert['w1']
    if not check_constants(cert): return False
    if w1>0 or any(v<0 for v in cert['c'].values()): return False
    roots=[]   # (weight/2, 2j/q) for every primitive root exp(2 pi i j/q)
    for q,cq in cert['c'].items():
        for j in range(1,q+1):
            if gcd(j,q)==1: roots.append((A(cq)/2,Fr(2*j,q)))
    def Wup(r,u):                       # upper bound of W(r e^{i pi u}) over the ball u
        rr=A(r); base=rr*rr+1; out=arb(0)
        for wt,al in roots:
            v=base-2*rr*(u-Q(al)).cos_pi()
            vu=arb(v.upper())
            if not (vu>0): vu=arb(2)**(-200)
            out+=wt*vu.log()
        return arb(out.upper())
    T0=A(min(a,w0)); T1=A(a+lam); T2=A(w0+w1*Lam)
    def cell_ok(lo,hi):
        u=arb(Q((lo+hi)/2),Q((hi-lo)/2))
        if not (Wup(1,u)<T0): return False
        cu=arb(((n*u).cos_pi()*sig).upper())
        cpos=cu if cu>0 else arb(0)
        if cu>0: t1=2*n*kap*cu
        elif cu<0: t1=2*n*cu
        else: t1=2*n*kap*abs(cu)       # sign undetermined: tiny, bounded by kap*|cu|
        if not (Wup(R1,u)+t1<T1): return False
        if not (Wup(r2,u)<T2): return False
        return True
    stack=[(Fr(i,init),Fr(i+1,init)) for i in range(init)]; ncell=0
    while stack:
        lo,hi=stack.pop(); ncell+=1
        if cell_ok(lo,hi): continue
        if hi-lo<minw:
            if stats is not None: stats['fail']=(float(lo),float(hi))
            return False
        mid=(lo+hi)/2; stack.append((lo,mid)); stack.append((mid,hi))
    if stats is not None: stats['ncell']=ncell; stats['nroots']=len(roots)
    return True
# ---------- exact rational final check ----------
def sinh_up(x):   # 0<=x<1 : sinh x <= x + x^3/3! + x^5/5! + x^7/7! + 2 x^9/9!
    return x+x**3/6+x**5/120+x**7/5040+2*x**9/362880
def shc_up(y):    # sinh(y)/y <= 1 + y^2/6 + y^4/120 + 2 y^6/5040 for 0<=y<1
    return 1+y**2/6+y**4/120+2*y**6/5040
def bound(cert,s,x,k):
    """lam x + L0 max(0, a(1-ks) + s(k w0 + w1 x))  : upper bound of sig*O_n at degree 1/s, log M = x (see Lemma 5')"""
    return cert['lam']*x+L0*max(Fr(0),cert['a']*(1-k*s)+s*(k*cert['w0']+cert['w1']*x))
def check_region(certs,k,s_lo,s_hi,ns=40,nx=300,verbose=False,rnd=10**7):
    """max over cells of g_1, g_2/2 (k=2 version of Theorem F1).  Returns (worst g1, worst g2/2) as Fractions; proof iff both < 1."""
    worst1=Fr(0); worst2=Fr(0); where=None
    def R(v): return Fr(int(v*rnd)+1,rnd)          # round up
    for i in range(ns):
        s1=s_lo+(s_hi-s_lo)*i/ns; s2=s_lo+(s_hi-s_lo)*(i+1)/ns
        xtop=L0*(1-k*s1)
        use=[c for c in certs if s2*c['d0']<=1]
        for j in range(nx):
            x1=xtop*j/nx; x2=xtop*(j+1)/nx
            B={}
            for n in range(1,k+1):
                triv=2*n*shc_up(n*L0*s2)*x2
                for sig in (1,-1):
                    best=triv
                    for c in use:
                        if c['n']!=n or c['sig']!=sig: continue
                        v=max(bound(c,s,x,k) for s in (s1,s2) for x in (x1,x2))
                        if v<best: best=v
                    B[(n,sig)]=R(best)
            sh=R(sinh_up(x2)); B1=max(B[(1,1)],B[(1,-1)])
            g1=2*sh+B1
            g2=max(4*sh+B[(2,1)], 4*sh+x2/2*B1*B1+B[(2,-1)])/2
            if g1>worst1: worst1=g1
            if g2>worst2: worst2=g2; where=(float(s2),float(x2),float(B1),float(B[(2,1)]),float(B[(2,-1)]))
    return worst1,worst2,where
if __name__=="__main__":
    # fverify.py certs.json verify [i0 i1]   |   fverify.py certs.json region k Dlo Dhi(or inf)
    fn=sys.argv[1]; raw=json.load(open(fn)); certs=[fromjson(c) for c in raw]
    if sys.argv[2]=='verify':
        i0=int(sys.argv[3]) if len(sys.argv)>3 else 0; i1=int(sys.argv[4]) if len(sys.argv)>4 else len(certs)
        import time
        for i in range(i0,min(i1,len(certs))):
            if raw[i].get('proved'): continue
            st={}; t=time.time(); ok=verify_cert(certs[i],stats=st)
            raw[i]['proved']=bool(ok); json.dump(raw,open(fn+'.tmp','w')); os.replace(fn+'.tmp',fn)
            print(i,'n',certs[i]['n'],'sig',certs[i]['sig'],'PROVED' if ok else 'FAILED',st,'%.0fs'%(time.time()-t),flush=True)
    else:
        k=int(sys.argv[3]); Dlo=int(sys.argv[4]); s_hi=Fr(1,Dlo); s_lo=Fr(0) if sys.argv[5]=='inf' else Fr(1,int(sys.argv[5]))
        good=[c for c,r in zip(certs,raw) if r.get('proved') or 'all' in sys.argv]
        w1,w2,wh=check_region(good,k,s_lo,s_hi)
        print('certs proved',len(good),'of',len(certs),'| degrees',Dlo,'..',sys.argv[5],'| worst g1 %.5f  worst g2/2 %.5f'%(float(w1),float(w2)),'at',wh,'| PROOF OK' if (w1<1 and w2<1) else '| NOT proved')
