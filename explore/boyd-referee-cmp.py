import json, gzip, sys, flint
V="C:/Users/fresh prince/Desktop/coding/godel-monodromy/explore/boyd-verify-runs/v3/"
th=1.3247179572447460
flint.ctx.prec=150
B=None
def boydval():
    r=[z for z,_ in flint.fmpz_poly([-1,-1,0,1]).complex_roots()]
    t=max(r,key=lambda z:z.real.mid()).real; return t**flint.arb(1.5)
B=boydval()
tot_new=0
for n in range(3,14):
    R=flint.arb(th)**(flint.arb(3)/(2*n))*(1+flint.arb('1e-12'))
    mine=[json.loads(l) for l in open(f'ind-{n}.jsonl') if l.strip()]
    theirs=set(l.strip() for l in gzip.open(V+f'boyd-{n}.jsonl.gz','rt') if l.strip())
    inside=[];amb=0;nonc=set();below=[]
    for a in mine:
        p=flint.fmpz_poly(list(reversed(a)))
        rs=[z for z,_ in p.complex_roots()]
        ub=max(abs(z).upper() for z in rs); lb=max(abs(z).lower() for z in rs)
        if ub<=R.lower(): inside.append(a)
        elif lb>R.upper(): continue
        else: inside.append(a); amb+=1
    missing=[a for a in inside if json.dumps(a,separators=(',',':')) not in theirs and str(a).replace(' ','') not in theirs]
    for a in inside:
        p=flint.fmpz_poly(list(reversed(a)))
        for f,e in p.factor()[1]:
            if f.is_cyclotomic(): continue
            d=f.degree(); rs=[z for z,_ in f.complex_roots()]
            h=max(abs(z).upper() for z in rs)
            nonc.add((tuple(int(x) for x in f.coeffs()), float(h**d)))
            if (h**d)<B.lower(): below.append(f)
    print(n,'myleaves',len(mine),'all-roots-inside',len(inside),'ambiguous',amb,'their survivors',len(theirs),'MISSING from theirs',len(missing),missing[:3],'noncyclo factors',sorted(nonc,key=lambda x:x[1])[:4],'below Boyd',len(below))
