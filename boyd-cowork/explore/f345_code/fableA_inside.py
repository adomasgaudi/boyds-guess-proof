import numpy as np
rng=np.random.default_rng(1)
ORD=9
def mul(a,b): return np.convolve(a,b)[:ORD]
def inv(a):
    r=np.zeros(ORD); r[0]=1/a[0]
    for n in range(1,ORD): r[n]=-sum(a[j]*r[n-j] for j in range(1,n+1))/a[0]
    return r
def layer(g,f):
    zf=np.concatenate([[0],f[:-1]])
    num=zf.copy(); num[0]+=g
    den=g*zf; den[0]+=1
    return mul(num,inv(den))
def cin(x,g,sig):
    f=np.zeros(ORD); f[0]=sig
    for gam in [g[2],g[1],g[0],np.exp(-x)]:
        f=layer(gam,f)
    return f
def logder(c):
    # I_n = n*[z^n] log(c/c0)
    a=c/c[0]; l=np.zeros(ORD)
    for n in range(1,ORD):
        l[n]=n*a[n]-sum(l[j]*a[n-j] for j in range(1,n))
    return l
# check
x=0.38; c=cin(x,[0,0,0],1); print('pullback I:',logder(c)[1:5], '8 sinh x',8*np.sinh(x))
worst=-9; arg=None
for it in range(400000):
    x=rng.uniform(0.2812,0.4218); 
    sc=rng.choice([0.05,0.2,0.5,1.0]); g=rng.uniform(-sc,sc,3); sig=rng.choice([-1,1])
    I=logder(cin(x,g,sig)); S=np.sinh(x); K=np.cosh(x)
    v=sig*I[4]/4-2*S*(1+(K-1)*np.sum(g*g))
    if v>worst: worst=v; arg=(x,g,sig,I[1:5])
print('max of sig I4/4 - 2S(1+(K-1)|g|^2):',worst,arg)
# also the true sup of sig I4/4 - 2S over |g|<=r
for r in [0.05,0.1,0.2,0.3]:
    w=-9
    for it in range(60000):
        x=0.3807; g=rng.uniform(-r,r,3); sig=rng.choice([-1,1])
        I=logder(cin(x,g,sig)); w=max(w,sig*I[4]/4-2*np.sinh(x))
    print('r',r,'sup sigI4/4-2S',w,' 2S(K-1)*3r^2=',2*np.sinh(x)*(np.cosh(x)-1)*3*r*r)
