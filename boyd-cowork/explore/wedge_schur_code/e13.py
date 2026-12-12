# E13: (S1) LP with a richer auxiliary list (cyclotomic Phi_n, n<=60, plus all monic integer polys of degree<=8,
# coefficients in [-2,2], constant +-1, all roots in |b|<=1.16), then the joint border with Theorem H2.  [N]
from lib import *
from scipy.optimize import linprog
import sympy as sp, itertools, pickle, os
L=LB; G=theta**1.5; lt=math.log(theta)
x=sp.symbols('x')
def cyc(n): return [int(t) for t in sp.Poly(sp.cyclotomic_poly(n,x),x).all_coeffs()]
Qs=[('Phi%d'%n,cyc(n)) for n in range(1,61)]
if os.path.exists('e13_small.pkl'): small=pickle.load(open('e13_small.pkl','rb'))
else:
    small=[]
    for D in range(2,9):
        for mid in itertools.product(range(-2,3),repeat=D-1):
            for c0 in (1,-1):
                c=[1]+list(mid)+[c0]
                if -c[1]<=0: continue          # trace>0 only
                r=np.roots(c)
                if max(abs(r))<=1.16 and min(abs(abs(r)-1))>1e-6: small.append(c)
    pickle.dump(small,open('e13_small.pkl','wb'))
print("small non-cyclotomic candidates:",len(small))
Qs+= [(str(c),c) for c in small]
def lam(rho,ng=2500):
    ph=np.linspace(0,math.pi,ng); b=rho*np.exp(1j*ph)
    A=np.array([np.log(np.maximum(np.abs(np.polyval(q,b)),1e-30)) for _,q in Qs]).T
    nq=len(Qs)
    r=linprog(c=[0]*nq+[1],A_ub=np.hstack([A,-np.ones((ng,1))]),b_ub=-rho*np.cos(ph),bounds=[(0,None)]*nq+[(None,None)],method='highs')
    c=r.x[:nq]
    ph2=np.linspace(0,math.pi,40001); b2=rho*np.exp(1j*ph2)
    val=rho*np.cos(ph2)+sum(c[i]*np.log(np.maximum(np.abs(np.polyval(Qs[i][1],b2)),1e-30)) for i in range(nq) if c[i]>1e-12)
    return float(val.max()),[(Qs[i][0],round(float(c[i]),4)) for i in range(nq) if c[i]>1e-6]
def T(tau): return tau*(math.exp(tau*L)-theta**-0.5)/(2*math.sinh(tau*L))
taus=[0.02,0.047,0.06,0.07,0.08,0.09,0.1,0.11,0.12,0.13,0.15,0.2,0.25,0.3,1/3]
tab={}
for tau in taus:
    l,c=lam(math.exp(tau*L)); tab[tau]=l
    print("tau %.3f lam %.4f  T %.4f  margin*K %.4f"%(tau,l,T(tau),(T(tau)-l)*2*math.sinh(tau*L)/tau), [n for n,_ in c if not n.startswith('Phi')][:6])
pickle.dump(tab,open('e13_lam.pkl','wb'))
