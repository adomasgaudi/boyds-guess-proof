# Sharp second-order constant for the quantity that matters:  Delta := max |X| - (G - 1/G),  X = [z^j] log Psi,
# over all Psi bounded by G with Psi(0)=1 and a given head (l_1..l_(j-1)).   X is affine in the last Schur parameter:
#   max |X| = |X_0| + (G - 1/G) prod_{0<i<j} (1 - gamma_i^2).     Maximise Delta / sum_{m<j} l_m^2 over the head.
import numpy as np, sys
from scipy.optimize import minimize
from s2_opt import mul, inv, logser
def data(gam,G,j):
    n=j+1; f=np.zeros(n)
    for g in gam[::-1]:
        zf=np.concatenate([[0],f[:-1]]); num=zf.copy(); num[0]+=g; den=g*zf; den[0]+=1
        f=mul(num,inv(den,n),n)
    u=np.concatenate([[0],f[:-1]])           # gamma_j = 0
    num=G*u; num[0]+=1; den=u/G; den[0]+=1
    Psi=mul(num,inv(den,n),n); l=-logser(Psi,n)
    S=G-1/G; lam2=np.sum(l[1:j]**2)
    Delta=abs(l[j])+S*np.prod(1-np.asarray(gam)**2)-S
    return Delta,lam2
def ratio(gam,G,j):
    D,l2=data(gam,G,j); return D/l2 if l2>1e-12 else 0.0
if __name__=="__main__":
    rng=np.random.default_rng(4)
    for G in (1.5247027,1.35):
        for j in (2,3,4,6,8,12,16):
            best=-9; bg=None
            for t in range(14 if j<=8 else 8):
                x0=rng.normal(0,[0.15,0.4,1.0][t%3],j-1)
                r=minimize(lambda x:-ratio(np.tanh(x),G,j),x0,method='Nelder-Mead' if j<=4 else 'L-BFGS-B',options={'maxiter':3000})
                if -r.fun>best: best=-r.fun; bg=np.tanh(r.x)
            D,l2=data(bg,G,j)
            print("G=%.4f j=%2d: sup Delta/sum l^2 = %.4f  (at sum l^2 = %.4f, Delta = %.4f, max|gamma| %.3f)"%(G,j,best,l2,D,abs(bg).max())); sys.stdout.flush()
