exec(open(__file__.replace('fser','consts')).read().split('th=max')[0])
def F(c,N):  # c low->high monic, P(0)=+-1
    n=len(c)-1; Ps=list(reversed(c)) # P*
    num=[c[0]*x for x in c]+[0]*N
    # series num/Ps, Ps[0]=1
    out=[]
    r=num[:N]
    for i in range(N):
        q=r[i]; out.append(q)
        for j in range(1,len(Ps)):
            if i+j<N: r[i+j]-=q*Ps[j]
    return out
cub=[-1,0,1,1]
print('cubic F',F(cub,12))
print('x6+x2-1 F',F([-1,0,1,0,0,0,1],12))
for m in (2,3): c=[0]*(3*m+1); c[0]=-1;c[2*m]=1;c[3*m]=1; print('x^{3m}+x^{2m}-1 m',m,F(c,4*m))
e={30:1,29:1,27:-1,19:1,16:-1,8:1,3:1,2:1,0:-1}; c=[e.get(i,0) for i in range(31)]
p=P(c); print('deg30 irr',irr(p),stats(p)); print('prefix',F(c,8),'vs',F(cub,8))
th=1.324717957244746
# zn+z+1 limit, k/n at n=30,60,120
for n in (30,60,120):
    c=[1,1]+[0]*(n-2)+[1]; s=stats(P(c)); print('z^n+z+1',n,s['k'],s['k']/n,math.exp(s['logM']), irr(P(c)))
