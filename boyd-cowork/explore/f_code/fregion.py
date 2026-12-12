# Float-level (NOT rigorous) region check for general k: used to locate D(k).  Certificates from flp.design (valid for all d>=d0).
# usage: fregion.py k d0 Dhi|inf [mode]   mode: crude (Lemma 4 remainder m q_m^+) or schur (sampled exact Schur remainder, heuristic)
import sys, json, os, itertools, numpy as np
sys.path.insert(0,'/home/claude/boyd/w2')
from flp import *
from schur import Rm
def qplus(m,Bs):
    g=np.zeros(m+1)
    for n in range(1,m): g[n]=Bs[n-1]/n
    e=np.zeros(m+1); e[0]=1
    for n in range(1,m+1): e[n]=sum(j*g[j]*e[n-j] for j in range(1,n+1))/n
    return m*e[m]
def getcerts(k,d0,xfs=(1.0,0.93,0.85,0.7),Ds=None):
    fn='certs/float_k%d_d%d.json'%(k,d0)
    if os.path.exists(fn): return [fromjson(c) for c in json.load(open(fn))]
    out=[]
    for n in range(1,k+1):
        for sig in (1,-1):
            for sstar in ((1.0/d0,0.5/d0,0.0) if k<=3 else (1.0/d0,0.0)):
                for xf in xfs:
                    c=design(n,sig,d0,k,sstar,xf*LB*(1-k*sstar),keyset(n),nt=max(2399,601*n))
                    if c is not None: out.append(finalize(c))
    json.dump([tojson(c) for c in out],open(fn,'w')); return out
def region(certs,k,s_lo,s_hi,mode='crude',ns=12,nx=150):
    L=float(L0); worst=np.zeros(k+1); arg=[None]*(k+1)
    C=[(c['n'],c['sig'],float(c['a']),float(c['lam']),float(c['w0']),float(c['w1']),c['d0']) for c in certs]
    for i in range(ns):
        s1=s_lo+(s_hi-s_lo)*i/ns; s2=s_lo+(s_hi-s_lo)*(i+1)/ns; xtop=L*(1-k*s1)
        for j in range(nx):
            x1=xtop*j/nx; x2=xtop*(j+1)/nx; B={}
            for n in range(1,k+1):
                y=n*L*s2; triv=2*n*x2*(np.sinh(y)/y if y>0 else 1.0)
                for sig in (1,-1):
                    best=triv
                    for (cn,cs,a,lam,w0,w1,d0) in C:
                        if cn!=n or cs!=sig or s2*d0>1+1e-12: continue
                        v=max(lam*x+L*max(0.0,a*(1-k*s)+s*(k*w0+w1*x)) for s in (s1,s2) for x in (x1,x2))
                        best=min(best,v)
                    B[(n,sig)]=best
            Bm=[max(B[(n,1)],B[(n,-1)]) for n in range(1,k+1)]; sh=np.sinh(x2)
            for m in range(1,k+1):
                if m==1: g=2*sh+Bm[0]
                elif m==2: g=max(4*sh+B[(2,1)],4*sh+np.tanh(x2/2)*Bm[0]**2+B[(2,-1)])/2
                else:
                    rem=qplus(m,Bm[:m-1])
                    if mode=='schur':
                        best=0.0
                        for pt in itertools.product(*[(-b,0.0,b) for b in Bm[:m-1]]):
                            r=Rm(pt,x2)
                            if r is not None: best=max(best,r)
                        rem=min(rem,m*best)
                    g=(2*m*sh+rem+Bm[m-1])/m
                if g>worst[m]: worst[m]=g; arg[m]=(round(1/s2) if s2>0 else 'inf',round(x2,3))
    return worst[1:],arg[1:]
if __name__=="__main__":
    k=int(sys.argv[1]); d0=int(sys.argv[2]); s_lo=0.0 if sys.argv[3]=='inf' else 1/float(sys.argv[3]); mode=sys.argv[4] if len(sys.argv)>4 else 'crude'
    certs=getcerts(k,d0)
    w,a=region(certs,k,s_lo,1.0/d0,mode)
    print('k',k,'certs at d0',d0,'degrees',d0,'..',sys.argv[3],mode,'worst g_m/m:',' '.join('%.4f'%v for v in w),'at',a,'OK' if max(w)<1 else 'FAIL',flush=True)
