# E17: certificates for the gap heads (a, a+1), all a >= 1.   [N+: float, but with Lipschitz cell bounds, not grid sampling]
# Node tau_i: explicit c_q (rounded to 1e-5), certified lam_i >= max_{|b|=rho_i} [Re b + sum c_q log|Q_q(b)|], rho_i = e^{tau_i L_B}.
# Valid for every rho <= rho_i (subharmonic).  Gap head (eps p_{d-j}, p_j) = +-(a, a+1): s_j = -(a+1) j, needs (a+1) tau <= lam(rho), tau >= tau_a.
from lib import *
from scipy.optimize import linprog
import pickle, json
L=LB
out=pickle.load(open('e15_out.pkl','rb'))
core={}
for tau,v in out.items():
    for q,c in v[5]: core[tuple(q)]=1
import sympy as sp
x=sp.symbols('x')
for n in range(1,31): core[tuple(int(t) for t in sp.Poly(sp.cyclotomic_poly(n,x),x).all_coeffs())]=1
Q=list(core); print("core auxiliary polynomials:",len(Q))
def lp(rho,ng=4000):
    ph=(np.arange(ng)+0.5)*math.pi/ng; b=rho*np.exp(1j*ph)
    A=np.array([np.log(np.maximum(np.abs(np.polyval(q,b)),1e-30)) for q in Q]).T
    nq=len(Q)
    r=linprog(c=[0]*nq+[1],A_ub=np.hstack([A,-np.ones((ng,1))]),b_ub=-rho*np.cos(ph),bounds=[(0,None)]*nq+[(None,None)],method='highs')
    return [(Q[i],round(float(r.x[i]),5)) for i in range(nq) if r.x[i]>5e-6]
def certify(rho,cert,tol=2e-4):
    Dq=[sum(k*abs(q[len(q)-1-k])*rho**(k-1) for k in range(1,len(q))) for q,_ in cert]
    a=np.linspace(0,math.pi,4001)[:-1]; w=np.full(a.shape,math.pi/4000)
    best=-9; done=-9
    for it in range(60):
        mid=a+w/2; bm=rho*np.exp(1j*mid)
        val=rho*np.cos(mid); ub=rho*np.cos(a)
        for (q,c),D in zip(cert,Dq):
            m=np.abs(np.polyval(q,bm))
            val=val+c*np.log(np.maximum(m,1e-300)); ub=ub+c*np.log(m+D*rho*w/2)
        best=max(best,float(val.max()))
        keep=ub>best+tol
        done=max(done,float(ub[~keep].max()) if (~keep).any() else -9)
        if not keep.any(): return max(done,best)+1e-9
        a=np.concatenate([a[keep],a[keep]+w[keep]/2]); w=np.concatenate([w[keep]/2,w[keep]/2])
    return None
nodes=[0.047,0.06,0.075,0.09,0.113,0.128,0.155,0.19,0.23,0.28,1/3]
certs=[]
for tau in nodes:
    rho=math.exp(tau*L)+1e-9; cert=lp(rho); lam=certify(rho,cert)
    certs.append((tau,rho,lam,cert)); print("node tau %.4f rho %.6f certified lam %.5f  (%d polynomials, sum c = %.3f)"%(tau,rho,lam,len(cert),sum(c for _,c in cert)),flush=True)
json.dump([(t,r,l,[(list(q),c) for q,c in ce]) for t,r,l,ce in certs],open('e17_certs.json','w'))
# coverage: for each a, every tau in [tau_a, 1/3] needs a node tau_i >= tau with lam_i < (a+1) tau
thm=theta**-0.5; allok=True
for a in range(1,400):
    y=(-thm+math.sqrt(thm*thm+4*a*(a+1)))/(2*a); tau=math.log(y)/L; t0=tau; chain=[]
    while tau<1/3:
        nxt=[ti for (ti,r,l,_) in certs if ti>tau and l<(a+1)*tau]
        if not nxt: allok=False; chain.append('FAIL at %.4f'%tau); break
        tau=max(nxt); chain.append(round(tau,3))
    if a<=5: print("a =",a,"tau_a = %.5f"%t0,"(a+1) tau_a = %.4f"%((a+1)*t0),"chain",chain)
print("all a in 1..399 covered:",allok,"; for a >= 400: (a+1) tau_a >= 0.1555 > lam(first node) and then (a+1)*0.047 > 18")
