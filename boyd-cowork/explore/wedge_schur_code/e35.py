# E35: head-energy bound with the forced lattice term.   [N; uses Lemma T (WEDGE-LENSES), Lemma C, Lemma P2; d -> infinity form, L = L_B]
# lam^2 = sum_{m<2j, m != j} (kap_m s_m)^2,  s = sigma + O.
#   sum_{K<=2j} sigma_K^2/K <= d Ahat(2 tau)                      (Lemma T on the window 2j)
#   sigma_j^2/j is part of it and is FORCED: |sigma_j| >= |s_j| - |O_j|,  c_j s_j >= d (T(tau) - G lam^2/K1)  (Lemma P2 + Schur),  |O_j| <= j om1 (Lemma C)
#   so  sum_{m<2j, m != j} sigma_m^2 <= 2j d (Ahat - fl),  fl = max(0, T - G lam^2/K1 - tau om1)^2 / tau
#   O part: ||O_{<2j}|| <= 2j om0(2 tau)  (Lemma C)
# lam_max(tau) = largest lam with lam <= K2 ( sqrt(2 tau (Ahat - fl(lam))) + 2 tau om0 ),  worst x, t.  Compare with the thresholds of 15.3 / 16.4.
import io,contextlib,math
with contextlib.redirect_stdout(io.StringIO()):
    import e11
from e11 import L,G,omegas,Ahat,theta
lt=math.log(1.349716)
thr=[(0.056,0.237,0.206),(0.07,0.231,0.203),(0.085,0.225,0.2),(0.1,0.219,0.197),(0.115,0.212,0.194),(0.13,0.2,0.191),(0.145,0.187,0.188),(0.16,0.181,0.184),(0.175,0.169,0.181),(0.19,0.156,0.178),(0.205,0.144,0.172),(0.22,0.131,0.165),(0.235,0.119,0.159),(0.25,0.106,0.159),(0.265,0.081,0.159),(0.288,0.037,0.150)]
def T(tau): return tau*(math.exp(tau*L)-theta**-0.5)/(2*math.sinh(tau*L))
def lam_max(tau,forced=True):
    K1=2*math.sinh(tau*L)/tau; K2=2*math.sinh(2*tau*L)/(2*tau); best=0
    for t in [tau+(0.289-tau)*i/4 for i in range(5)]:
        xs=[lt+(L*(1-t)-lt)*i/8 for i in range(9)] if L*(1-t)>lt else [L*(1-t)]
        for x in xs:
            A=Ahat(2*tau,t,x,True); w1=omegas(tau,x)[0]; w0=omegas(2*tau,x)[1]
            lam=1.5
            while lam>0:
                fl=max(0,T(tau)-G*lam*lam/K1-tau*w1)**2/tau if forced else 0
                b=K2*(math.sqrt(max(2*tau*(A-fl),0))+2*tau*w0)
                if lam<=b: break
                lam-=0.002
            best=max(best,lam)
    return best
print("tau   lam_max without / with the forced lattice term   thresholds: regular lam_0, irregular   closed?")
for tau,l0,li in thr:
    a=lam_max(tau,False); b=lam_max(tau,True)
    print("%.3f   %.3f / %.3f     %.3f  %.3f   %s"%(tau,a,b,l0,li,"YES" if b<min(l0,li) else "no"),flush=True)
