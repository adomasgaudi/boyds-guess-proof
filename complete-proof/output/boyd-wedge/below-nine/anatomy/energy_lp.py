import sys, json, numpy as np
from fitx import fit, Q, ctx, C
from ablate import raw, POOLS
from energy import ArcMeasure
ctx.prec=100
rowsel=[int(x)-1 for x in sys.argv[1].split(",")]
step=float(sys.argv[2]) if len(sys.argv)>2 else 10
out=[]
for i in rowsel:
    r=raw[i]; U=float(Q(r["upper"])); depths=[Q(d) for d,_ in r["caps"][1:]]
    radii=[np.exp(float(C)*U),1.0,np.exp(-float(Q(r["caps"][3][0])))]
    ang=np.radians(np.arange(0,180.01,step))
    arcs=[ArcMeasure(rad,a,b) for rad in radii for a in ang for b in ang if b>a]
    for base in ["cyc<=30","cyc<=30+cubic+sext"]:
        pool=list(POOLS[base])+arcs
        row,g=fit(Q(r["left"]),Q(r["upper"]),r,depths,pool=pool,degree=10,width=r["width"],tilt=Q(r["tilt"]),anchor=Q(r["anchor"]),iterations=70,size=513)
        used=[(w if isinstance(w,str) else str(w),round(x,4)) for w,x in row["weights"]]
        print(i+1,base,"+energy arcs:",round(g*1e3,3),"e-3",used,flush=True)
        out.append(dict(row=i+1,base=base,gap=g,used=used))
json.dump(out,open(f"energy-{sys.argv[1].replace(',','_')}.json","w"))
