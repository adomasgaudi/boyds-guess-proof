from load import *
R=rows()
top=[(1,-1),(1,-1,1),(1,-1,1,-1,1),(1,-1,0,1),(1,-2,3,-3,2,-1,1),(1,0,1),(1,-2,3,-3,2)]
names=['Phi1','Phi6','Phi10','z3-z2+1','sext','Phi4','quart2']
print(f"{'l':>7} {'U':>7} "+" ".join(f"{n:>8}" for n in names)+"   rest   ncols  g2..g10 (x1e3)")
for r in R:
    W=dict(r['weights']); rest=sum(float(w) for p,w in r['weights'] if p not in top)
    print(f"{float(r['l']):7.4f} {float(r['U']):7.4f} "+" ".join(f"{float(W.get(p,0)):8.4f}" for p in top)+f" {rest:7.4f} {len(W):3d}  "+" ".join(f"{float(g)*1e3:6.2f}" for g in r['gamma']))
print()
for r in R:
    print(f"{float(r['l']):.4f}", "caps:", " ".join(f"({float(d):.3f},{c:.4f})" for d,c in r['caps']), f"| a={r['a']:.4f} aS={r['aSlope']:.4f} b={r['b']:.4f} L={r['width']} h={float(r['tilt']):.2f} q={float(r['head']):.4f} sig={float(r['carlson']):.2f} t0={float(r['anchor']):.3f}")
