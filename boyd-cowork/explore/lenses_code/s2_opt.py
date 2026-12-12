# (S2) test: maximise |N_j| / sum_{m<j} l_m^2 over ALL jets of functions bounded by G (Schur parameters gamma_1..gamma_{j-1}).
#  Psi = (1 + G u)/(1 + u/G), u = z Phi_1, Phi_1 Schur with parameters gamma_1.. ; N_j = [z^j] exp(-sum_{m<j} l_m z^m), l = -log Psi.
import numpy as np, sys
from scipy.optimize import minimize
def mul(a,b,n): return np.convolve(a,b)[:n]
def inv(a,n):
    out=np.zeros(n); out[0]=1/a[0]
    for i in range(1,n): out[i]=-np.dot(a[1:i+1],out[i-1::-1][:i])/a[0]
    return out
def logser(a,n):   # a[0]=1
    l=np.zeros(n)
    for i in range(1,n): l[i]=a[i]-sum(k*l[k]*a[i-k] for k in range(1,i))/i
    return l
def expser(l,n):
    e=np.zeros(n); e[0]=1
    for i in range(1,n): e[i]=sum(k*l[k]*e[i-k] for k in range(1,i+1))/i
    return e
def ratio(gam,G,j,full=False):
    n=j+1; f=np.zeros(n)                      # inverse Schur: f = (g + z f_next)/(1 + g z f_next)
    for g in gam[::-1]:
        zf=np.concatenate([[0],f[:-1]]); num=zf.copy(); num[0]+=g; den=g*zf; den[0]+=1
        f=mul(num,inv(den,n),n)
    u=np.concatenate([[0],f[:-1]])
    num=G*u; num[0]+=1; den=u/G; den[0]+=1
    Psi=mul(num,inv(den,n),n); l=-logser(Psi,n); l[j]=0
    Nj=expser(-l,n)[j]; S=np.sum(l[1:j]**2)
    if full: return Nj,S,l,Psi
    return abs(Nj)/S if S>1e-14 else 0
if __name__=="__main__":
    G=1.524703; rng=np.random.default_rng(1)
    for j in (2,3,4,6,8,12,16,24,32,48):
        best=0; bx=None
        for t in range(12 if j<=16 else 5):
            x0=rng.normal(0,0.3 if t%2 else 1.0,j-1)
            r=minimize(lambda x:-ratio(np.tanh(x),G,j),x0,method='Nelder-Mead' if j<=4 else 'L-BFGS-B',options={'maxiter':4000})
            if -r.fun>best: best=-r.fun; bx=np.tanh(r.x)
        Nj,S,l,Psi=ratio(bx,G,j,True)
        print("j=%2d: sup |N_j|/sum l^2 = %.4f   at sum l^2 = %.4f, max|gamma| = %.3f, sum Psi_n^2(n<j) = %.4f"%(j,best,S,abs(bx).max(),np.sum(Psi[1:j]**2)))
        sys.stdout.flush()
