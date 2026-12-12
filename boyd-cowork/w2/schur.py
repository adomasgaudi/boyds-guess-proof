import numpy as np, itertools
def mul(a,b,n): return np.convolve(a,b)[:n+1]
def inv(a,n):
    r=np.zeros(n+1); r[0]=1/a[0]
    for i in range(1,n+1): r[i]=-sum(a[j]*r[i-j] for j in range(1,i+1))/a[0]
    return r
def expser(I,n):
    g=np.zeros(n+1)
    for l in range(1,min(len(I),n)+1): g[l]=I[l-1]/l
    e=np.zeros(n+1); e[0]=1
    for i in range(1,n+1): e[i]=sum(j*g[j]*e[i-j] for j in range(1,i+1))/i
    return e
def schur_params(c):
    """c = c_0..c_{m-1} real -> gamma_0..gamma_{m-1}"""
    n=len(c)-1; h=np.array(c,float); gam=[]
    for j in range(len(c)):
        g=h[0]; gam.append(g)
        if j==len(c)-1: break
        num=h.copy(); num[0]-=g; num=num[1:]                    # (h-g)/z, order n-1
        den=-g*h; den[0]+=1; den=den[:len(num)]
        h=mul(num,inv(den,len(num)-1),len(num)-1)
    return gam
def from_params(gam,n):
    h=np.zeros(n+1); h[0]=gam[-1]
    for g in reversed(gam[:-1]):
        zh=np.r_[0,h[:-1]]; num=zh.copy(); num[0]+=g; den=g*zh; den[0]+=1
        h=mul(num,inv(den,n),n)
    return h
def Rm(I,x):
    """exact Schur remainder: sup |I_m|/m - 2 sinh x given I_1..I_{m-1} (real), c_0=e^{-x}.  None if infeasible"""
    m=len(I)+1; c0=np.exp(-x); e=expser(list(I)+[0.0],m); c=c0*e[:m]
    gam=schur_params(c)
    if any(abs(g)>=1 for g in gam[1:]): return None
    lo=from_params(gam+[-1.0],m)[m]; hi=from_params(gam+[1.0],m)[m]
    qm=e[m]                                    # with I_m=0 this is q_m(I)
    return max(abs(lo/c0-qm),abs(hi/c0-qm))-2*np.sinh(x)
if __name__=="__main__":
    x=0.33
    print('m=2 check',Rm([0.3],x), np.tanh(x/2)*0.09/2)
    for B in ([0.29,0.6],[0.2,0.4],[0.29,0.6,0.9],[0.25,0.5,0.75,1.0]):
        best=-1; arg=None
        for pt in itertools.product(*[np.linspace(-b,b,9) for b in B]):
            r=Rm(pt,x)
            if r is not None and r>best: best,arg=r,pt
        m=len(B)+1; from pipeline import qplus
        print('m',m,'B',B,'sup R_m %.4f'%best,'at',np.round(arg,3),'crude q+ %.4f'%(qplus(m,B)/m))
