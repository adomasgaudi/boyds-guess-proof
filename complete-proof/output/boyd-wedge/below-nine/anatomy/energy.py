"""Energy (discriminant) test functions: for probability w and conjugate measure nu of an
algebraic integer of large degree, I(nu)>=0 and I(nu-w)<=0 give  int U_w dnu >= I(w)/2."""
import numpy as np
GX,GW=np.polynomial.legendre.leggauss(6)
def F(w):
    w=np.asarray(w,dtype=complex); out=-w.real
    nz=w!=0; out[nz]+=(w[nz]*np.log(w[nz])).real
    return out
class ArcMeasure:
    def __init__(self,r,a,b,n=None,name=None):
        n=n or max(12,int(abs(b-a)*60))
        t=np.linspace(a,b,n+1)
        pts=np.r_[r*np.exp(1j*t)]
        A=np.r_[pts[:-1],np.conj(pts[:-1])]; B=np.r_[pts[1:],np.conj(pts[1:])]
        L=np.abs(B-A); self.A,self.B,self.L=A,B,L
        self.p=L/L.sum()                      # uniform arclength density, conjugate-symmetric
        self.name=name or f"arc r={r:.4f} [{np.degrees(a):.0f},{np.degrees(b):.0f}]"
        # self energy via Gauss quadrature of U on each segment
        q=(A[:,None]+(B-A)[:,None]*(GX[None,:]+1)/2).ravel(); wq=(self.p[:,None]*GW[None,:]/2).ravel()
        self.I=float(np.sum(wq*self.U(q)))
    def U(self,z):
        z=np.asarray(z,dtype=complex).ravel(); out=np.zeros(len(z))
        for k0 in range(0,len(self.A),200):
            A=self.A[k0:k0+200];B=self.B[k0:k0+200];L=self.L[k0:k0+200];p=self.p[k0:k0+200]
            e=(B-A)/L
            zeta=(z[:,None]-A[None,:])/e[None,:]
            val=(F(zeta)-F(zeta-L[None,:]))/L[None,:]
            out+=val@p
        return out
    def values(self,z): return self.U(z)-self.I/2
    def __len__(self): return 2
if __name__=="__main__":
    w=ArcMeasure(1.0,0,np.pi)   # whole unit circle: U=log max(|z|,1), I=0
    print(w.I, w.U(np.array([0,0.5,1,2,1j]))); 
    w=ArcMeasure(1.0,-np.pi/2,np.pi/2) # half circle cap=sin(pi/4)... arc of angle alpha has cap sin(alpha/4)
    print("I(uniform on semicircle pair)",w.I)
