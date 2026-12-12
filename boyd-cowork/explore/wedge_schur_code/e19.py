# E19: the cap with energy and harmonics (convex programme over measures; PRIMAL discretisation, so values are
# lower estimates of the true relaxation value: exploration only).  [N]
# nu = distribution of the d conjugates of gamma = alpha^(j/n) in |g| <= rho^(1/n), rho = e^(tau L):
#   mass t inside the unit disc, 1-t in the annulus;  int_out log|g| = tau x/n = - int_in log|g|   (unit, log M = x)
#   int log|Q_q(g)| d nu >= 0                              (Res(P, Q_q(x^(j/n))) is a nonzero integer)
#   sum_{i<=I} (int Re g~^i d nu)^2 / i <= (tau/n) Ahat    (energy identity on the multiples of j/n; g~ = reflected point; Lemma T)
#   optional: int Re g^i d nu = v_i  (i < n) for a lattice head.      maximise  int Re g^n d nu  (= s_j/d).
from lib import *
import cvxpy as cp, pickle, sympy as sp, json
L=LB; lt=math.log(1.349716)       # M >= 1.349716 outside Boyd's family (WEDGE-TRADEOFF Theorem F, unrefereed)
core={}
for tau,v in pickle.load(open('e15_out.pkl','rb')).items():
    for q,c in v[5]+v[3]: core[tuple(q)]=1
xx=sp.symbols('x')
for n_ in range(1,31): core[tuple(int(t) for t in sp.Poly(sp.cyclotomic_poly(n_,xx),xx).all_coeffs())]=1
QL=list(core)
def I_(Lr,g): return 1/(2*g)-(1-math.exp(-2*g*Lr))/(4*g*g*Lr)
def Ahat(tau,t,x):
    best=2*x
    for Lr in (2.5,3,3.6,4,5,6,8):
        if tau<=Lr/2 and 1-4*tau/Lr>0:
            D=(2/Lr)*(2*((1-t)*I_(Lr,L)+t*I_(Lr,x/t))-1); best=min(best,(2*x-D)/(1-4*tau/Lr))
    return best
def solve(tau,t,x,n=1,fixed=None,energy=True,na=360,I=40,sense=1):
    rho=math.exp(tau*L/n)
    ph=(np.arange(na)+0.5)*math.pi/na
    rin=[0.3,0.6,0.8,0.9,0.95,0.98,0.995,0.9995]; rout=[1.0005,1+(rho-1)/3,1+2*(rho-1)/3,rho]
    pts=[];inside=[]
    for r in rin+rout:
        pts.append(r*np.exp(1j*ph)); inside+= [r<1]*na
    g=np.concatenate(pts); inside=np.array(inside); N=len(g)
    w=cp.Variable(N,nonneg=True)
    lg=np.log(np.abs(g))
    cons=[cp.sum(w[inside])==t, cp.sum(w[~inside])==1-t, lg[~inside]@w[~inside]==tau*x/n, lg[inside]@w[inside]==-tau*x/n]
    A=np.array([np.log(np.maximum(np.abs(np.polyval(q,g)),1e-12)) for q in QL])
    cons.append(A@w>=0)
    gr=np.where(inside,g,1/np.conj(g))
    if energy:
        # Lemma E: all harmonics, budget 2x.  Lemma T: partial sums up to harmonic i, budget Ahat at tau*i/n.
        Mm=np.array([np.real(gr**i)/math.sqrt(i) for i in range(1,I+1)])
        mv=Mm@w
        cons.append(cp.sum_squares(mv)<=(tau/n)*2*x)
        for i in (1,2,3,4,6,8,12):
            ti=tau*i/n
            if ti<=1.2: cons.append(cp.sum_squares(mv[:i])<=(tau/n)*Ahat(ti,t,x))
    if fixed:
        for i,v in fixed.items(): cons.append(np.real(g**i)@w==v)
    obj=np.real(g**n)@w
    pr=cp.Problem(cp.Maximize(sense*obj),cons)
    try: pr.solve(solver=cp.CLARABEL)
    except Exception as e: return None
    if pr.status not in ('optimal','optimal_inaccurate'): return None
    return sense*pr.value
def T(tau): return tau*(math.exp(tau*L)-theta**-0.5)/(2*math.sinh(tau*L))
if __name__=="__main__":
    print("tau   T(tau)  | max s_j/d: no energy / with energy, worst over (t,x) grid | (t,x) of worst")
    for tau in (0.07,0.1,0.13,0.15,0.175,0.2,0.225,0.25,0.275,0.289):
        b0=b1=-9; arg=None
        for t in sorted(set([tau,(tau+0.289)/2,0.289])):
            xs=[lt,(lt+L*(1-t))/2,L*(1-t)] if L*(1-t)>lt else []
            for x in xs:
                v0=solve(tau,t,x,energy=False); v1=solve(tau,t,x)
                if v0 is not None: b0=max(b0,v0)
                if v1 is not None and v1>b1: b1=v1; arg=(round(t,3),round(x,3))
        print("%.3f  %.4f  |  %.4f  /  %.4f  | %s"%(tau,T(tau),b0,b1,arg),flush=True)
