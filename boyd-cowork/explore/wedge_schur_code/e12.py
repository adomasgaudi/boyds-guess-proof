# E12: (S1) by auxiliary functions.  beta=alpha^j has all d conjugates in |beta|<=rho=e^{tau L_B}.
# If Re b + sum c_q log|Q_q(b)| <= lam on |b|=rho (c_q>=0, Q_q integer polys, P not dividing Q_q(x^j)),
# then (subharmonic) it holds on the disc and s_j = sum Re beta_i <= lam*d.   LP over c_q.  [N]
from lib import *
from scipy.optimize import linprog
import sympy as sp, sys
L=LB; G=theta**1.5
x=sp.symbols('x')
def cyc(n): return [int(t) for t in sp.Poly(sp.cyclotomic_poly(n,x),x).all_coeffs()]
QMAX=int(sys.argv[1]) if len(sys.argv)>1 else 40
Qs=[('Phi%d'%n,cyc(n)) for n in range(1,QMAX+1)]
extra=[('x3-x2+1',[1,-1,0,1]),('x3+x2-1',[1,1,0,-1]),('x3-x-1',[1,0,-1,-1]),('x3-x+1',[1,0,-1,1]),('x2-x-1',[1,-1,-1]),('x2+x-1',[1,1,-1]),
       ('x4-x3+1',[1,-1,0,0,1]),('x4-x+1',[1,0,0,-1,1]),('x5-x4+x2-x+1'.replace('x4+x2','x4+x2'),[1,-1,0,1,-1,1]),('x5-x3+x2... x5+x4-x2-x+1'[:0]+'x5-x4+x3-x+1',[1,-1,1,0,-1,1])]
def lam(rho,Qs,ng=3000):
    ph=np.linspace(0,math.pi,ng); b=rho*np.exp(1j*ph)
    A=np.array([np.log(np.maximum(np.abs(np.polyval(q,b)),1e-30)) for _,q in Qs]).T
    nq=len(Qs)
    r=linprog(c=[0]*nq+[1],A_ub=np.hstack([A,-np.ones((ng,1))]),b_ub=-rho*np.cos(ph),bounds=[(0,None)]*nq+[(None,None)],method='highs')
    c=r.x[:nq]
    ph2=np.linspace(0,math.pi,40001); b2=rho*np.exp(1j*ph2)
    val=rho*np.cos(ph2)+sum(c[i]*np.log(np.abs(np.polyval(Qs[i][1],b2))) for i in range(nq) if c[i]>1e-12)
    return float(val.max()),[(Qs[i][0],round(float(c[i]),4)) for i in range(nq) if c[i]>1e-6]
def T(tau): return tau*(math.exp(tau*L)-theta**-0.5)/(2*math.sinh(tau*L))
print("tau  rho   lam(cyclotomic only)  lam(+small units)  needed T(tau) [first order, no second-order term]")
for tau in (0.005,0.02,0.047,0.07,0.1,0.15,0.2,0.25,0.3,1/3):
    rho=math.exp(tau*L)
    l1,c1=lam(rho,Qs); l2,c2=lam(rho,Qs+extra)
    print("%.3f %.4f  %.4f  %.4f   %.4f"%(tau,rho,l1,l2,T(tau) if tau>0 else 0.1555), " active:",len(c2), c2[:8] if tau in (0.1,1/3) else "")
