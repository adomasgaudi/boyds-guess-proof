"""Greedy cover of [1/9,1/3] by as few intervals as possible, one V per interval (full74 pool)."""
import json, sys
from ablate import raw, FULL, fit, Q, ctx
ctx.prec=100
THR=float(sys.argv[1]) if len(sys.argv)>1 else 3e-4
pool=FULL if (len(sys.argv)<3 or sys.argv[2]=="full") else None
def template(u):
    return min(raw,key=lambda r: abs((Q(r["left"])+Q(r["upper"]))/2-u))
def gap(l,U):
    best=-1
    for r in {id(template(l)):template(l),id(template(U)):template(U),id(template((l+U)/2)):template((l+U)/2)}.values():
        depths=[Q(d) for d,_ in r["caps"][1:]]
        try:
            _,g=fit(l,U,r,depths,pool=FULL,degree=10,width=r["width"],tilt=Q(r["tilt"]),anchor=Q(r["anchor"]),iterations=70,size=513)
        except Exception: g=-1
        best=max(best,g)
    return best
grid=[Q(1,9)+ (Q(1,3)-Q(1,9))*k/400 for k in range(401)]
l=0; cover=[]
while l<400:
    lo,hi=l+1,400
    if gap(grid[l],grid[lo])<THR: print("stuck at",float(grid[l])); break
    while lo<hi:
        mid=(lo+hi+1)//2
        if gap(grid[l],grid[mid])>=THR: lo=mid
        else: hi=mid-1
    g=gap(grid[l],grid[lo]); cover.append((str(grid[l]),str(grid[lo]),g)); print(float(grid[l]),float(grid[lo]),round(g*1e3,3),flush=True); l=lo
print("intervals:",len(cover)); json.dump(cover,open(f"cover-{THR}.json","w"))
