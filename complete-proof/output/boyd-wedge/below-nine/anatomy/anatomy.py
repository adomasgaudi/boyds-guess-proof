from load import *
import numpy as np, flint
R=rows()
polys={}
for i,r in enumerate(R):
    for p,w in r['weights']:
        polys.setdefault(p,{})[i]=w
def cyclo_index(f):
    for n in range(1,400):
        if flint.fmpz_poly.cyclotomic(n)==f: return n
    return None
def describe(p):
    f=flint.fmpz_poly(list(reversed(p)))
    c,fac=f.factor()
    parts=[]
    for g,e in fac:
        n=cyclo_index(g)
        coeffs=[int(x) for x in g.coeffs()]
        rec = coeffs==coeffs[::-1] or coeffs==[-x for x in coeffs[::-1]]
        rts=np.roots(coeffs[::-1])
        mods=np.abs(rts)
        house=mods.max(); M=np.prod(np.maximum(mods,1))
        name = f"Phi{n}" if n else f"deg{g.degree()}[{'rec' if rec else 'nonrec'} c0={coeffs[0]} M={M:.4f} house={house:.4f} minmod={mods.min():.4f}]"
        parts.append(name+(f"^{e}" if e>1 else ""))
    return (str(c) if c!=1 else "")+" * ".join(parts)
tot=np.array([float(sum(w for _,w in r['weights'])) for r in R])
mid=[float((r['l']+r['U'])/2) for r in R]
info=[]
for p,d in polys.items():
    share=[float(d.get(i,0))/tot[i] for i in range(len(R))]
    info.append((sum(share)/len(R),p,describe(p),d))
info.sort(reverse=True)
print("rows",len(R),"distinct",len(polys))
print("total weight per row:",np.round(tot,3))
for avg,p,desc,d in info:
    print(f"{avg:.4f} n={len(d):2d} deg={len(p)-1:2d} {list(p)}  {desc}")
