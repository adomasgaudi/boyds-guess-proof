"""Backward elimination: smallest auxiliary pool with positive sampled LP gap."""
import json, sys
from ablate import raw, FULL, fit, Q, ctx
def gap(i,pool,support=None):
    r=raw[i]; depths=[Q(d) for d,_ in r["caps"][1:]]
    try:
        row,g=fit(Q(r["left"]),Q(r["upper"]),r,depths,pool=list(pool),degree=10,width=r["width"],
                  tilt=Q(r["tilt"]),anchor=Q(r["anchor"]),iterations=70,size=513,support=support)
        return g,row
    except Exception as e:
        return -1,None
def run(i):
    ctx.prec=100
    g,row=gap(i,FULL)
    S=[tuple(p) for p,_ in row["weights"]]
    g,row=gap(i,S); hist=[(len(S),g)]
    while len(S)>1:
        trials=[(gap(i,[q for q in S if q!=p])[0],p) for p in S]
        best,p=max(trials)
        if best<=0: break
        S.remove(p); g=best; hist.append((len(S),g))
        print(i+1,len(S),round(g*1e3,3),flush=True)
    _,row=gap(i,S)
    return dict(row=i+1,size=len(S),gap=g,history=hist,weights=row["weights"],gamma=row["gamma"])
if __name__=="__main__":
    from concurrent.futures import ProcessPoolExecutor
    sel=[int(x)-1 for x in sys.argv[1].split(",")]
    with ProcessPoolExecutor(max_workers=len(sel)) as ex:
        out=list(ex.map(run,sel))
    json.dump(out,open(sys.argv[2],"w"))
