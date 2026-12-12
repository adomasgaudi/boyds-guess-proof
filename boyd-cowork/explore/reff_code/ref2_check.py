# SECOND REFEREE CHECK (session 2, AI-only).  Imports neither f_code nor indep_check.py, and does NOT use Arb.
#   python ref2_check.py float  file.json ...        -> double-precision check with explicit padding of ALL certificates
#   python ref2_check.py iv     file.json i          -> mpmath interval-arithmetic (mpmath.iv, 100 bits) proof of certificate i
#   python ref2_check.py region file.json k Dlo Dhi|inf  -> own exact-rational final check (flags from the 'float' run)
# Method for (C0),(C1),(C2), written from the statement of the certificate lemma:
#   theta = pi*u, u in [0,1] (evenness).  For a root of unity zeta = exp(i pi al) and a cell [lo,hi] of u let
#   delta = sup of the angular distance (units of pi, in [0,1]) between u and al over the cell.  Then
#   sup_cell |r e^{i pi u} - zeta|^2 = (r-1)^2 + 4 r sin^2(pi delta/2)     (stable form, increasing in delta).
#   'float' mode: delta, sin, log in IEEE doubles; every quantity is padded in the unsafe direction by PAD = 1e-12
#   (relative for the argument of log, absolute for delta, for each logarithm and for the cosine), far above the
#   accumulated rounding error (< 1e-14) and far below the certificate margins (>= 1e-5).  This is NOT a formal
#   interval proof (it trusts libm to 1e-12); it is an independent implementation in an independent arithmetic.
#   'iv' mode: the same formulas in mpmath.iv (rigorous outward-rounded intervals).
import sys, os, json, time
from math import gcd
from fractions import Fraction as Fr
import numpy as np
HERE=os.path.dirname(os.path.abspath(__file__))
L0=Fr(4218070,10**7); PAD=1e-12
def load(fn):
    return [dict(n=int(d['n']),sig=int(d['sig']),d0=int(d['d0']),c={int(q):Fr(v) for q,v in d['c'].items()},
                 a=Fr(d['a']),lam=Fr(d['lam']),w0=Fr(d['w0']),w1=Fr(d['w1'])) for d in json.load(open(fn))]
# ---- exact rational enclosures of exp/log by series (no library transcendental needed for the constants) ----
def exp_lo(x,N=30):      # 0<=x<1 rational: partial sum (all terms positive) is a lower bound
    s=Fr(0); t=Fr(1)
    for j in range(N): s+=t; t=t*x/(j+1)
    return s
def exp_up(x,N=30):      # partial sum + 2*next term   (tail <= t_N/(1-x/(N+1)) <= 2 t_N for x<1)
    s=Fr(0); t=Fr(1)
    for j in range(N): s+=t; t=t*x/(j+1)
    return s+2*t
def consts(n,d0):
    """rationals R1 >= exp(L0/d0), r2 <= exp(-L0), Lam >= log(1/r2), kap >= sinh(y)/y with y = n L0/d0; proved exactly."""
    t=L0/d0
    R1=Fr(int(exp_up(t)*10**10)+1,10**10)                 # > exp_up(t) >= e^t
    r2=Fr(int(10**10/exp_up(L0))-1,10**10)                # < 1/exp_up(L0) <= e^(-L0)
    Lam=L0+Fr(1,10**8)
    assert exp_lo(Lam)>1/r2                               # e^Lam >= exp_lo(Lam) > 1/r2  =>  Lam > log(1/r2)
    y=n*t; kap=1+(y*y/6)/(1-y*y/20)+Fr(1,10**12)          # sinh(y)/y = sum y^(2j)/(2j+1)! <= 1+(y^2/6)/(1-y^2/20)
    return R1,r2,Lam,kap
def check_L0():
    # theta in (p1,p2): exact sign change of x^3-x-1 (increasing for x>=1).  Need e^(2 L0) > theta^3 = theta+1.
    p2=Fr(13247180,10**7); assert p2**3-p2-1>0
    return exp_lo(2*L0)>p2+1
def rootlist(cert):
    al=[]; wt=[]
    for q,cq in cert['c'].items():
        for j in range(1,q+1):
            if gcd(j,q)==1: al.append(2*j/q); wt.append(float(cq)/2)
    return np.array(al),np.array(wt)
def prove_float(cert,init=300,maxdepth=40):
    n,sig,d0=cert['n'],cert['sig'],cert['d0']
    if cert['w1']>0 or any(v<0 for v in cert['c'].values()) or not check_L0(): return False,{}
    R1,r2,Lam,kap=consts(n,d0); R1f,r2f,kapf=float(R1)*(1+PAD),float(r2)*(1-PAD),float(kap)*(1+PAD)
    al,wt=rootlist(cert)
    T0=float(min(cert['a'],cert['w0'])); T1=float(cert['a']+cert['lam']); T2=float(cert['w0']+cert['w1']*Lam)
    marg=[np.inf,np.inf,np.inf]
    def W(r,s2):       # padded upper bound of sum wt*log((r-1)^2+4 r s2)
        v=((r-1)**2+4*r*s2)*(1+PAD)+1e-300
        return float(np.sum(wt*(np.log(v)+PAD)))+PAD
    def ok(lo,hi):
        a=lo-al; b=hi-al                                     # root-relative interval, floats
        da=np.abs(a-2*np.round(a/2)); db=np.abs(b-2*np.round(b/2))   # distance to nearest even integer
        k=np.ceil((a-1)/2); odd=(2*k+1<=b+PAD)                # an odd integer inside (padded): delta = 1
        delta=np.minimum(1.0,np.where(odd,1.0,np.maximum(da,db)+PAD))
        s2=np.sin(np.pi*delta/2)**2*(1+PAD)
        m0=T0-W(1.0,s2)
        if m0<=0: return False
        A=n*lo+(0 if sig==1 else 1); B=n*hi+(0 if sig==1 else 1)   # sig cos(n pi u) = cos(pi(n u + shift))
        if 2*np.ceil(A/2-PAD)<=B+PAD: c=1.0
        else:
            d=min(abs(A-2*round(A/2)),abs(B-2*round(B/2)))-PAD; c=np.cos(np.pi*max(d,0.0))+PAD
        t1=2*n*kapf*c if c>0 else 2*n*c
        m1=T1-W(R1f,s2)-t1-PAD
        if m1<=0: return False
        # inside circle: |r2 e^{i..}-zeta|^2 = (1-r2)^2+4 r2 s2 is INCREASING in r2 only if ... not monotone in r; use exact r2
        m2=T2-max(W(float(r2),s2),W(r2f,s2))-PAD
        if m2<=0: return False
        ok.m=(m0,m1,m2); return True
    stack=[(i/init,(i+1)/init,0) for i in range(init)]; nc=0
    while stack:
        lo,hi,dep=stack.pop(); nc+=1
        if ok(lo,hi):
            if dep>=4:
                for j in range(3): marg[j]=min(marg[j],ok.m[j])
            continue
        if dep>maxdepth: return False,dict(fail=(lo,hi))
        m=(lo+hi)/2; stack+=[(lo,m,dep+1),(m,hi,dep+1)]
    return True,dict(ncell=nc,nroots=len(al))
def prove_iv(cert,init=300,minw=Fr(1,10**9),part=None):
    # part=(j,m): only the start cells i with j*init/m <= i < (j+1)*init/m (to split a proof into resumable pieces)
    from mpmath import iv, mpf
    iv.prec=100
    def q2i(x): x=Fr(x); return iv.mpf(x.numerator)/iv.mpf(x.denominator)
    n,sig,d0=cert['n'],cert['sig'],cert['d0']
    if cert['w1']>0 or any(v<0 for v in cert['c'].values()) or not check_L0(): return False,{}
    R1,r2,Lam,kap=consts(n,d0)
    roots=[(Fr(2*j,q),q2i(cq)/2) for q,cq in cert['c'].items() for j in range(1,q+1) if gcd(j,q)==1]
    T0=q2i(min(cert['a'],cert['w0'])); T1=q2i(cert['a']+cert['lam']); T2=q2i(cert['w0']+cert['w1']*Lam)
    rs=[(q2i(r),(q2i(r)-1)**2) for r in (Fr(1),R1,r2)]; kapi=q2i(kap)
    def dist(v):                       # exact: distance of rational v to the nearest even integer
        m=v-2*(v//2); return m if m<=1 else 2-m
    def ok(lo,hi):
        W=[iv.mpf(0)]*3
        for al,wt in roots:
            a=lo-al; b=hi-al; k=-((-(a-1))//2)             # ceil((a-1)/2)
            dl=Fr(1) if 2*k+1<=b else max(dist(a),dist(b))
            s2=iv.sin(iv.pi*q2i(dl)/2)**2
            for j,(r,r1) in enumerate(rs):
                v=r1+4*r*s2; vb=iv.mpf(v.b)                 # upper end point
                W[j]=W[j]+wt*iv.log(vb)
        if not (W[0].b<T0.a): return False
        A=n*lo+(0 if sig==1 else 1); B=n*hi+(0 if sig==1 else 1)
        if 2*(-((-A)//2))<=B: c=iv.mpf(1)
        else: c=iv.cos(iv.pi*q2i(min(dist(A),dist(B))))
        cu=c.b
        t1=(2*n*kapi*cu) if cu>0 else (2*n*iv.mpf(cu))
        if not ((W[1]+t1).b<T1.a): return False
        if not (W[2].b<T2.a): return False
        return True
    rng=range(init) if part is None else range(part[0]*init//part[1],(part[0]+1)*init//part[1])
    stack=[(Fr(i,init),Fr(i+1,init)) for i in rng]; nc=0
    while stack:
        lo,hi=stack.pop(); nc+=1
        if ok(lo,hi): continue
        if hi-lo<minw: return False,dict(fail=(float(lo),float(hi)))
        m=(lo+hi)/2; stack+=[(lo,m),(m,hi)]
    return True,dict(ncell=nc,nroots=len(roots))
def flagfile(fn): return os.path.join(HERE,'results','ref2float.%s.json'%os.path.basename(fn))
def region(fn,k,Dlo,Dhi,ns=50,nx=500):
    certs=load(fn); flags=json.load(open(flagfile(fn))); good=[c for c,f in zip(certs,flags) if f]
    s_hi=Fr(1,Dlo); s_lo=Fr(0) if Dhi=='inf' else Fr(1,int(Dhi))
    def shc(y): return 1+(y*y/6)/(1-y*y/20)                 # >= sinh(y)/y for 0<=y<4
    def bnd(c,s,x): return c['lam']*x+L0*max(Fr(0),c['a']*(1-k*s)+s*(k*c['w0']+c['w1']*x))
    worst=[Fr(0),Fr(0)]; where=[None,None]
    for i in range(ns):
        s1=s_lo+(s_hi-s_lo)*i/ns; s2=s_lo+(s_hi-s_lo)*(i+1)/ns; xtop=L0*(1-k*s1)
        use=[c for c in good if c['d0']*s2<=1]
        for j in range(nx):
            x1=xtop*j/nx; x2=xtop*(j+1)/nx; B={}
            for n in (1,2):
                for sig in (1,-1):
                    best=2*n*x2*shc(n*L0*s2)
                    for c in use:
                        if c['n']==n and c['sig']==sig: best=min(best,max(bnd(c,s,x) for s in (s1,s2) for x in (x1,x2)))
                    B[n,sig]=best
            sh=x2*shc(x2); B1=max(B[1,1],B[1,-1],Fr(0))
            g=(2*sh+B1,max(4*sh+B[2,1],4*sh+x2/2*B1*B1+B[2,-1])/2)
            for m in (0,1):
                if g[m]>worst[m]: worst[m]=g[m]; where[m]=(float(s2),float(x2))
    print('REF2 region',os.path.basename(fn),'certs',len(good),'of',len(certs),'| degrees',Dlo,'..',Dhi,'| cells',ns,'x',nx,
          '| worst g1 %.6f worst g2/2 %.6f'%(float(worst[0]),float(worst[1])),'at',where,'|','PROOF OK' if max(worst)<1 else 'NOT proved',flush=True)
if __name__=="__main__":
    mode=sys.argv[1]
    if mode=='float':
        for fn in sys.argv[2:]:
            flags=[]; mm=[np.inf]*3
            for i,c in enumerate(load(fn)):
                t=time.time(); ok,st=prove_float(c); flags.append(bool(ok))
                print('REF2float',os.path.basename(fn),i,'n',c['n'],'sig',c['sig'],'OK' if ok else 'FAILED',st,'%.1fs'%(time.time()-t),flush=True)
            json.dump(flags,open(flagfile(fn),'w'))
    elif mode=='iv':
        fn=sys.argv[2]; i=int(sys.argv[3]); c=load(fn)[i]; t=time.time(); ok,st=prove_iv(c)
        print('REF2iv',os.path.basename(fn),i,'n',c['n'],'sig',c['sig'],'PROVED' if ok else 'FAILED',st,'%.0fs'%(time.time()-t),flush=True)
    else:
        region(sys.argv[2],int(sys.argv[3]),int(sys.argv[4]),sys.argv[5])
