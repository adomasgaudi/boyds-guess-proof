"""Re-solve each row's sampled LP (optimize.fit) with restricted auxiliary pools."""
import json, sys, os
from pathlib import Path
HERE=Path(__file__).resolve().parent
sys.path.insert(0,str(HERE.parent/"lean-cert"))
import flint
from optimize import fit, Q, ctx
raw=json.loads((HERE.parents[1]/"review"/"Below-certificates-29"/"columns-29.json").read_text())
def cyc(n): return tuple(int(c) for c in reversed(flint.fmpz_poly.cyclotomic(n).coeffs()))
FULL=sorted({tuple(p) for r in raw for p,_ in r["weights"]})
CUBIC=(1,-1,0,1); SEXT=(1,-2,3,-3,2,-1,1)
POOLS={
 "none":[],
 "Phi1":[cyc(1)],
 "Phi1,6":[cyc(1),cyc(6)],
 "Phi1,6,10":[cyc(1),cyc(6),cyc(10)],
 "cyc<=30":[cyc(n) for n in range(1,31)],
 "cyc<=30+cubic":[cyc(n) for n in range(1,31)]+[CUBIC],
 "cyc<=30+cubic+sext":[cyc(n) for n in range(1,31)]+[CUBIC,SEXT],
 "full74":FULL,
}
def task(args):
    i,name=args
    ctx.prec=100
    r=raw[i]
    depths=[Q(d) for d,_ in r["caps"][1:]]
    try:
        row,gap=fit(Q(r["left"]),Q(r["upper"]),r,depths,pool=POOLS[name],degree=10,
                    width=r["width"],tilt=Q(r["tilt"]),anchor=Q(r["anchor"]),iterations=70,size=513)
        w=[(p,wt/1e8) for p,wt in row["weights"]]
        return dict(row=i+1,pool=name,gap=gap,weights=w,gamma=row["gamma"])
    except Exception as e:
        return dict(row=i+1,pool=name,gap=None,error=repr(e))
if __name__=="__main__":
    names=sys.argv[1].split(";"); rowsel=[int(x) for x in sys.argv[2].split(",")] if len(sys.argv)>2 else range(1,30)
    tasks=[(i-1,n) for n in names for i in rowsel]
    from concurrent.futures import ProcessPoolExecutor
    out=[]
    with ProcessPoolExecutor(max_workers=int(os.environ.get("JOBS","4"))) as ex:
        for res in ex.map(task,tasks):
            print(res["row"],res["pool"],res.get("gap"),res.get("error",""),flush=True); out.append(res)
    Path(sys.argv[3] if len(sys.argv)>3 else "ablate.json").write_text(json.dumps(out))
