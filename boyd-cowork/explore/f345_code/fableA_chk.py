import numpy as np
ORD=10
def mul(a,b): return np.convolve(a,b)[:ORD]
def inv(a):
    r=np.zeros(ORD); r[0]=1/a[0]
    for n in range(1,ORD): r[n]=-sum(a[j]*r[n-j] for j in range(1,n+1))/a[0]
    return r
def ser(p):  # poly coeffs low->high to series
    s=np.zeros(ORD); s[:min(ORD,len(p))]=p[:ORD]; return s
def blaschke(roots):
    # real Blaschke product with zeros 'roots' (conj-closed), normalised c(0)>0 ; returns series
    num=np.poly(roots)[::-1].real   # low->high of prod (z-a)
    den=np.poly(1/np.array(roots))[::-1].real  # prod (z-1/a) ~ prod(1-a z) up to const
    den=den/den[0]
    s=mul(ser(num),inv(ser(den)))
    return s*np.sign(s[0])
def schur_params(c,n):
    g=[]; f=c.copy()
    for j in range(n):
        g0=f[0]; g.append(g0)
        num=f.copy(); num[0]-=g0
        den=-g0*f; den[0]+=1
        q=mul(num,inv(den)); f=np.concatenate([q[1:],[0]])
    return np.array(g)
def test(pc):   # pc: coefficients high->low
    r=np.roots(pc); ins=r[np.abs(r)<1]; out=r[np.abs(r)>1]
    cin=blaschke(ins); cout=blaschke(1/np.conj(out))
    f=mul(cin,inv(cout)); x=-np.log(cin[0])
    gi=schur_params(cin,5); go=schur_params(cout,5)
    print('f coeffs',np.round(f[:9],6)); print('x',x,'gamma_in',np.round(gi,5),'gamma_out',np.round(go,5))
    m=[j for j in range(1,ORD) if abs(f[j])>1e-6][0]; a=f[m]
    Pi=np.prod(1-gi[1:m]**2); sig=gi[m]
    print('m',m,'a_m',a,'sigma',sig,' predicted gamma_out_m', sig-a/(2*np.sinh(x)*Pi), ' echo rhs',2*np.sinh(x)*Pi*(gi[m]-go[m]))
    if m==len(ins):
        # Caratheodory moments of mu_out: F=(1+z c)/(1-z c) = 1+2 sum c_n z^n
        zc=np.concatenate([[0],cout[:-1]]); num=zc.copy(); num[0]+=1; den=-zc; den[0]+=1
        F=mul(num,inv(den)); mom=np.concatenate([[1],F[1:]/2])
        # node polynomial B = sigma*(z N - D), N/D = c_in
        N=np.poly(ins)[::-1].real; D=np.poly(1/ins)[::-1].real; D=D/D[0]; s=np.sign(N[0]); N=N*s  # c_in=N/D with N(0)>0 ; lead of N is s
        zN=np.concatenate([[0],N]); Dp=np.concatenate([D,[0]])
        B=(zN-Dp); B=B/B[-1]
        k=len(ins); T=np.array([[mom[abs(i-j)] for j in range(k+2)] for i in range(k+2)])
        print('int |B|^2 dmu_out =',B@T@B,'  2*sigma*a*exp(-x)=',2*sig*a*np.exp(-x),' B(0)',B[0],' nodes |z|',np.abs(np.roots(B[::-1])))
test([1,0,0,0,1,0,0,0,0,0,0,0,-1])
test([1,0,0,0,0,0,0,0,0,-1,0,0,0,1])   # z^13 - z^4 + 1 ? generic
test([1]+[0]*32+[-1,0,0,0,-1,0,0,0,1]) # z^41 - z^8 - z^4 + 1
