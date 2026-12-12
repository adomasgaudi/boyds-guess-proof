# E15: richer trace-cap LP with the inside/outside split.  [N]
# h(b)=Re b + sum c_q log|Q_q(b)|, c_q>=0.  lam1=max_{|b|=1} h, lamr=max_{|b|=rho} h (h subharmonic).
# Inside conjugates (|beta|<1): h<=lam1.  Outside (1<|beta|<=rho): h - c' log|beta| <= max(lam1, lamr - c' tau L) (harmonic term in the annulus).
# Sum over conjugates, sum_out log|beta| = j x:   s_j/d <= lam1 + (lamr-lam1) * x/L   (choose c' tau L = lamr-lam1),  x/L <= 1-k/d <= 1-tau.
from lib import *
from scipy.optimize import linprog
import sympy as sp, itertools, pickle, os, sys
L=LB
x=sp.symbols('x')
def cyc(n): return [int(t) for t in sp.Poly(sp.cyclotomic_poly(n,x),x).all_coeffs()]
def cands():
    if os.path.exists('e15_c.pkl'): return pickle.load(open('e15_c.pkl','rb'))
    Q={}
    for n in range(1,91): Q[tuple(cyc(n))]=1
    for c in pickle.load(open('e13_small.pkl','rb')): Q[tuple(c)]=1
    # general small polynomials (any leading coefficient, any constant), at least one root in |b|<=1.25
    for D,h in ((1,4),(2,3),(3,2),(4,2),(5,1),(6,1)):
        for co in itertools.product(range(-h,h+1),repeat=D+1):
            if co[0]<=0 or co[-1]==0: continue
            if math.gcd(*co)!=1: continue
            r=np.roots(co)
            if min(abs(r))<=1.25: Q[tuple(co)]=1
    # monic units of degree 9, 10 with roots in the disc 1.16, coefficients in [-1,1] (trace 1)
    for D in (9,10):
        for mid in itertools.product(range(-1,2),repeat=D-2):
            for c0 in (1,-1):
                c=[1,-1]+list(mid)+[c0]
                r=np.roots(c)
                if max(abs(r))<=1.16: Q[tuple(c)]=1
    Q=list(Q); pickle.dump(Q,open('e15_c.pkl','wb')); return Q
Q=cands()
def logs(b): return np.array([np.log(np.maximum(np.abs(np.polyval(q,b)),1e-30)) for q in Q]).T
def lp(tau,w,ng=1200):
    rho=math.exp(tau*L)
    ph=(np.arange(ng)+0.5)*math.pi/ng
    b1=np.exp(1j*ph); br=rho*np.exp(1j*ph)
    A1=logs(b1); Ar=logs(br); nq=len(Q)
    z=np.zeros((ng,1)); o=np.ones((ng,1))
    A=np.vstack([np.hstack([A1,-o,z]),np.hstack([Ar,z,-o])])
    bub=np.concatenate([-np.cos(ph),-rho*np.cos(ph)])
    r=linprog(c=[0]*nq+[1-w,w],A_ub=A,b_ub=bub,bounds=[(0,None)]*nq+[(None,None)]*2,method='highs')
    c=r.x[:nq]; act=[i for i in range(nq) if c[i]>1e-9]
    ph2=np.linspace(0,math.pi,60001)
    def mx(rad):
        b=rad*np.exp(1j*ph2)
        return float((rad*np.cos(ph2)+sum(c[i]*np.log(np.maximum(np.abs(np.polyval(Q[i],b)),1e-30)) for i in act)).max())
    l1,lr=mx(1.0),mx(rho)
    return l1,lr,(1-w)*l1+w*max(lr,l1),[(Q[i],float(c[i])) for i in act]
def T(tau): return tau*(math.exp(tau*L)-theta**-0.5)/(2*math.sinh(tau*L))
if __name__=="__main__":
    print("candidates",len(Q)); out={}
    for tau in (0.047,0.07,0.1,0.104,0.13,0.15,0.175,0.2,0.225,0.25,0.275,0.289,0.3,1/3):
        l1,lr,ob,act=lp(tau,1-tau); _,lr0,ob0,act0=lp(tau,1.0)
        out[tau]=(l1,lr,ob,act,lr0,act0)
        print("tau %.3f  disc-only lam %.4f | split: lam1 %.4f lamr %.4f  bound %.4f | T %.4f  2tau %.3f | active %d"%(tau,lr0,l1,lr,ob,T(tau),2*tau,len(act)),flush=True)
    pickle.dump(out,open('e15_out.pkl','wb'))
