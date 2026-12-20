import json, numpy as np
from ablate import raw, FULL, POOLS, fit, Q, ctx
ctx.prec=100
out={}
for i in [0,15,28]:
    r=raw[i]; depths=[Q(d) for d,_ in r["caps"][1:]]
    for name in ["cyc<=30","full74"]:
        sup={}
        row,g=fit(Q(r["left"]),Q(r["upper"]),r,depths,pool=POOLS[name],degree=10,width=r["width"],tilt=Q(r["tilt"]),anchor=Q(r["anchor"]),iterations=70,size=513,support=sup)
        pts=sup["points"]; m=sup["mass"]; m=m/m.sum()
        # price every pool polynomial against this measure
        price={str(list(p)):float(np.sum(m*np.log(np.abs(np.polyval(p,pts))))) for p in FULL}
        out[f"{i+1}:{name}"]=dict(gap=g,points=[[float(z.real),float(z.imag)] for z in pts],mass=m.tolist(),price=price,
              weights=row["weights"])
        print(i+1,name,round(g*1e3,3),"atoms",len(pts))
        for z,mm in sorted(zip(pts,m),key=lambda t:-t[1])[:40]:
            print(f"   |z|={abs(z):.4f} arg={np.degrees(np.angle(z)):6.1f}  mass={mm:.4f}")
        neg=sorted(price.items(),key=lambda t:t[1])[:8]
        print("   most negative log-averages:",[(k[:40],round(v,4)) for k,v in neg])
json.dump(out,open("dual.json","w"))
