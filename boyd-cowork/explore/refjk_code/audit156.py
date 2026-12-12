import json, sympy as sp, numpy as np, collections, sys
x=sp.symbols('x')
D=json.load(open('/home/claude/boyd/explore/jk_code/data/w1_wedge_d26.json'))
def info(f):
    p=sp.Poly(f,x); co=[int(c) for c in p.all_coeffs()]; d=p.degree()
    r=np.roots(co); H=max(abs(r)); kin=int(sum(abs(r)<1-1e-9)); on=int(sum(abs(abs(r)-1)<=1e-9))
    rec = (co[::-1]==co) or ([-c for c in co[::-1]]==co)
    return d,kin,on,H,rec
out=[]; cnt=collections.Counter(); good=[]
for row in D:
    G,d,k,j=row[0],row[1],row[2],row[3]; asc=row[-1]
    if G>2.1+1e-9: continue
    fl=sp.factor_list(sp.Poly(asc[::-1],x).as_expr())[1]
    irr = len(fl)==1 and fl[0][1]==1
    cnt['total']+=1
    if irr:
        dd,kin,on,H,rec=info(fl[0][0])
        ok = (on==0 and not rec and 2<=kin<dd/3)
        cnt['irreducible']+=1; cnt['irreducible & genuine wedge' if ok else 'irreducible but NOT wedge']+=1
        if ok: good.append((float(H**dd),dd,kin,j,asc))
        continue
    cnt['reducible']+=1
    desc=[]; hascyc=False
    for f,m in fl:
        dd,kin,on,H,rec=info(f)
        if on==dd: hascyc=True; desc.append(('cyc',str(f),m))
        else: desc.append((dd,kin,on,round(float(H**dd),5),m,'recip' if rec else 'nonrec','WEDGE' if 2<=kin<dd/3 else 'notwedge'))
    if hascyc: cnt['reducible with cyclotomic factor (roots ON circle)']+=1
    else: cnt['reducible, no cyclotomic factor']+=1
    out.append((round(G,5),d,k,j,desc))
print(cnt)
good.sort(); print('genuine irreducible wedge, smallest:'); 
for g in good[:8]: print(g)
print('per degree min genuine:', {d:round(min(g[0] for g in good if g[1]==d),5) for d in sorted(set(g[1] for g in good))})
for o in sorted(out): print(o)
json.dump({'good':good,'bad':out},open('/home/claude/boyd/explore/refjk_code/audit156.json','w'),default=str)
