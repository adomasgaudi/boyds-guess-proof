# REFEREE'S INDEPENDENT CHECK (does not import f_code).  Written from the statement of the certificate lemma only.
#   python indep_check.py verify NPROC certs.json      -> own Arb proof of (C0),(C1),(C2) for every certificate in the file
#   python indep_check.py region certs.json k Dlo Dhi|inf  -> own check of the final inequalities (uses results of 'verify')
# Differences from fverify.py (on purpose):
#   * own constants: R1, r2, Lam, kap are taken as TIGHT rational enclosures computed in Arb (not flp.radii / flp.kappa);
#   * sup of each term log|r e^{i th} - zeta| over a cell is taken at the point of the cell farthest (in angle) from zeta,
#     chosen in exact rational arithmetic (fverify uses a ball for theta and ball cosine);
#   * non-dyadic start grid (300 cells), 128-bit precision;
#   * region: sinh and tanh by Arb upper bounds (fverify: Taylor polynomial, tanh y <= y), different cell cover (64 x 400).
import sys, os, json, time
from math import gcd, floor, ceil
from fractions import Fraction as Fr
from flint import arb, fmpq, ctx
ctx.prec=128
HERE=os.path.dirname(os.path.abspath(__file__))
L0=Fr(4218070,10**7)
def q2a(x): x=Fr(x); return arb(fmpq(x.numerator,x.denominator))
def rat_up(a,den=10**12):
    """exact rational r > a (a an arb): r = (floor(den*upper(a))+2)/den; the inequality is then PROVED by an Arb comparison"""
    n=(a*den).upper().floor().unique_fmpz(); assert n is not None
    r=Fr(int(n)+2,den); assert bool(q2a(r)>a); return r
def rat_dn(a,den=10**12):
    n=(a*den).lower().floor().unique_fmpz(); assert n is not None
    r=Fr(int(n)-2,den); assert bool(q2a(r)<a); return r
def constants(n,d0):
    t=q2a(L0)/d0
    R1=rat_up(t.exp()); r2=rat_dn((-q2a(L0)).exp()); Lam=rat_up((1/q2a(r2)).log()); kap=rat_up((n*t).sinh()/(n*t))
    # re-assert the four facts the lemma needs
    assert bool(q2a(R1).log()>t) and bool((1/q2a(r2)).log()>q2a(L0)) and bool(q2a(Lam)>(1/q2a(r2)).log()) and bool(q2a(kap)>(n*t).sinh()/(n*t))
    return R1,r2,Lam,kap
def check_L0():
    # theta = real root of x^3=x+1 lies in (p1,p2) (sign change, exact; x^3-x-1 is increasing for x>=1); need L0 > (3/2) log theta
    p1=Fr(13247179,10**7); p2=Fr(13247180,10**7)
    assert p1**3-p1-1<0<p2**3-p2-1
    return bool(q2a(L0)>q2a(Fr(3,2))*q2a(p2).log())
def load(fn):
    out=[]
    for d in json.load(open(fn)):
        out.append(dict(n=int(d['n']),sig=int(d['sig']),d0=int(d['d0']),c={int(q):Fr(v) for q,v in d['c'].items()},
                        a=Fr(d['a']),lam=Fr(d['lam']),w0=Fr(d['w0']),w1=Fr(d['w1'])))
    return out
def dist(v):       # v rational; distance from v to the nearest EVEN integer, in [0,1]
    m=v-2*floor(v/2)           # in [0,2)
    return m if m<=1 else 2-m
def farthest(lo,hi,al):
    """sup over u in [lo,hi] of angular distance (in units of pi) between pi*u and pi*al"""
    # is there an odd integer in [lo-al, hi-al] ?
    k=ceil((lo-al-1)/2)        # smallest k with 2k+1 >= lo-al
    if 2*k+1<=hi-al: return Fr(1)
    return max(dist(lo-al),dist(hi-al))
def supcos(lo,hi,n,sig):
    """exact description of sup of sig*cos(n pi u) on [lo,hi]: returns rational v with sup = cos(pi v)*sig ... as arb"""
    # sig*cos(n pi u) = cos(pi (n u + (0 if sig==1 else 1))); sup is 1 if an even integer lies in the image interval
    a=n*lo+(0 if sig==1 else 1); b=n*hi+(0 if sig==1 else 1)
    k=ceil(a/2)
    if 2*k<=b: return arb(1)
    d=min(dist(a),dist(b))     # closest approach to an even integer gives the largest cosine
    return q2a(d).cos_pi()
def prove(cert,minw=Fr(1,10**9),init=300):
    n,sig,d0=cert['n'],cert['sig'],cert['d0']
    if cert['w1']>0 or any(v<0 for v in cert['c'].values()) or not check_L0(): return False,{}
    R1,r2,Lam,kap=constants(n,d0)
    roots=[(cq,Fr(2*j,q)) for q,cq in cert['c'].items() for j in range(1,q+1) if gcd(j,q)==1]
    def cosines(lo,hi):        # for every root: arb enclosure of cos(pi*delta), delta = farthest angular distance in the cell
        return [(cq,q2a(farthest(lo,hi,al)).cos_pi()) for cq,al in roots]
    aw=[q2a(cq)/2 for cq,al in roots]
    def Wsup(r,cs):            # upper enclosure of sup W(r e^{i pi u}) over the cell: sum c_q/2 * log(r^2+1-2 r cos(pi delta))
        rr=q2a(r); base=rr*rr+1; s=arb(0)
        for wt,(cq,co) in zip(aw,cs):
            v=base-2*rr*co
            if not bool(v>0):
                # can only happen for r = 1 with delta = 0 up to rounding (true value >= (r-1)^2 >= 0): the term is then
                # <= log of any positive upper bound of v
                vu=v.upper()
                if not bool(vu>0): vu=arb(2)**(-400)
                v=vu
            s+=wt*v.log()
        return s
    T0=q2a(min(cert['a'],cert['w0'])); T1=q2a(cert['a']+cert['lam']); T2=q2a(cert['w0']+cert['w1']*Lam)
    def ok(lo,hi):
        cs=cosines(lo,hi)
        if not bool(Wsup(Fr(1),cs)<T0): return False
        c=supcos(lo,hi,n,sig)
        if bool(c>0): t1=2*n*q2a(kap)*c
        elif bool(c<0): t1=2*n*c
        else: t1=2*n*q2a(kap)*abs(c)      # undetermined sign: |c| is tiny; kap*|c| dominates both branches
        if not bool(Wsup(R1,cs)+t1<T1): return False
        if not bool(Wsup(r2,cs)<T2): return False
        return True
    stack=[(Fr(i,init),Fr(i+1,init)) for i in range(init)]; nc=0
    while stack:
        lo,hi=stack.pop(); nc+=1
        if ok(lo,hi): continue
        if hi-lo<minw: return False,dict(fail=(float(lo),float(hi)))
        m=(lo+hi)/2; stack+=[(lo,m),(m,hi)]
    return True,dict(ncell=nc,nroots=len(roots))
def work(job):
    fn,i=job; out=os.path.join(HERE,'results','indep.%s.%02d.json'%(os.path.basename(fn),i))
    if os.path.exists(out): return json.load(open(out))
    c=load(fn)[i]; t=time.time(); ok,st=prove(c)
    res=dict(file=os.path.basename(fn),i=i,n=c['n'],sig=c['sig'],d0=c['d0'],proved=bool(ok),stats=st,sec=round(time.time()-t,1))
    json.dump(res,open(out+'.tmp','w')); os.replace(out+'.tmp',out); return res
def region(fn,k,Dlo,Dhi,ns=64,nx=400):
    certs=load(fn); good=[]
    for i,c in enumerate(certs):
        p=os.path.join(HERE,'results','indep.%s.%02d.json'%(os.path.basename(fn),i))
        if os.path.exists(p) and json.load(open(p))['proved']: good.append(c)
    s_hi=Fr(1,Dlo); s_lo=Fr(0) if Dhi=='inf' else Fr(1,int(Dhi))
    def bnd(c,s,x): return c['lam']*x+L0*max(Fr(0),c['a']*(1-k*s)+s*(k*c['w0']+c['w1']*x))
    def upq(a): return rat_up(a,10**9)
    worst={1:Fr(0),2:Fr(0)}; where={}
    for i in range(ns):
        s1=s_lo+(s_hi-s_lo)*i/ns; s2=s_lo+(s_hi-s_lo)*(i+1)/ns; xtop=L0*(1-k*s1)
        use=[c for c in good if c['d0']*s2<=1]          # certificate valid for every degree d = 1/s >= 1/s2 >= d0
        for j in range(nx):
            x1=xtop*j/nx; x2=xtop*(j+1)/nx; B={}
            for n in (1,2):
                y=q2a(n*L0*s2); triv=2*n*x2*(upq(y.sinh()/y) if s2>0 else 1)
                for sig in (1,-1):
                    best=triv
                    for c in use:
                        if c['n']==n and c['sig']==sig:
                            best=min(best,max(bnd(c,s,x) for s in (s1,s2) for x in (x1,x2)))
                    B[n,sig]=best
            sh=upq(q2a(x2).sinh()); th=upq((q2a(x2)/2).tanh()); B1=max(B[1,1],B[1,-1])
            if B1<0: continue                         # no polynomial can have (s,x) in this cell
            g1=2*sh+B1; g2=max(4*sh+B[2,1],4*sh+th*B1*B1+B[2,-1])/2
            if g1>worst[1]: worst[1]=g1; where[1]=(float(s2),float(x2))
            if g2>worst[2]: worst[2]=g2; where[2]=(float(s2),float(x2),float(B1),float(B[2,1]),float(B[2,-1]))
    print('INDEP region',os.path.basename(fn),'certs proved (independently)',len(good),'of',len(certs),'| degrees',Dlo,'..',Dhi,
          '| worst g1 %.6f worst g2/2 %.6f'%(float(worst[1]),float(worst[2])),'at',where,'|','PROOF OK' if worst[1]<1 and worst[2]<1 else 'NOT proved',flush=True)
if __name__=="__main__":
    if sys.argv[1]=='verify':
        from multiprocessing import Pool
        fn=os.path.abspath(sys.argv[3]); jobs=[(fn,i) for i in range(len(load(fn)))]
        with Pool(int(sys.argv[2])) as p:
            for r in p.imap_unordered(work,jobs):
                print('INDEP',r['file'],r['i'],'n',r['n'],'sig',r['sig'],'PROVED' if r['proved'] else 'FAILED',r['stats'],r['sec'],'s',flush=True)
    else:
        region(os.path.abspath(sys.argv[2]),int(sys.argv[3]),int(sys.argv[4]),sys.argv[5])
