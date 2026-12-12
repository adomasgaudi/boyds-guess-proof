# Referee test 4: R4 on real data.  For a Salem polynomial all of J(E) is real:
# needle J([tau^-4,tau^4]) = [1, cosh(4 log tau)], circle branch points cos(2 phi_j), cos(4 phi_j).
# R4 claims 2 cap(J(E)) >= 1 for BOTH complementary arc systems.
import itertools, numpy as np, json
from capint import cap
import cypari2
pari = cypari2.Pari(); pari.default("realprecision", 40)
pari("CH=vector(16); CH[1]=2; CH[2]=y; for(k=2,15, CH[k+1]=y*CH[k]-CH[k-1]);")
pari("trp(P)= my(m=poldegree(P)/2); polcoeff(P,m)+sum(k=1,m,polcoeff(P,m+k)*CH[k+1])")
def systems(co):
    P = pari.Pol(co); d = len(co)-1
    Q = pari("trp")(P)
    ys = sorted(float(v) for v in pari.polrootsreal(Q))
    inside = [v for v in ys if -2 < v < 2]; out = [v for v in ys if abs(v) > 2]
    assert len(inside) == d//2-1 and len(out) == 1, (co, ys)
    tau = (abs(out[0]) + np.sqrt(out[0]**2-4))/2
    Y = np.cosh(4*np.log(tau))
    phis = [np.arccos(v/2) for v in inside]
    xs = sorted([np.cos(2*p) for p in phis] + [np.cos(4*p) for p in phis])
    assert min(np.diff(xs)) > 1e-9, "coincident branch points"
    n = len(xs)
    A = [(-1, xs[0])] + [(xs[i], xs[i+1]) for i in range(1, n-1, 2)] + [(xs[-1], Y)]
    B = [(xs[i], xs[i+1]) for i in range(0, n, 2)] + [(1, Y)]
    return tau, 2*cap(A), 2*cap(B)
named = {"Lehmer d10": [1,1,0,-1,-1,-1,-1,-1,0,1,1], "Salem d4": [1,-1,-1,-1,1], "Salem d6": [1,0,-1,-1,-1,0,1],
         "Salem d8": [1,0,0,-1,-1,-1,0,0,1]}   # x^8-x^5-x^4-x^3+1 (1.280638)
for k, co in named.items():
    tau, cA, cB = systems(co); d = len(co)-1
    print("%-11s tau=%.9f G=tau^d=%.4f  2cap(system A, arcs through 1)=%.6f  2cap(system B)=%.6f"%(k, tau, tau**d, cA, cB))
# all height-1 Salem polynomials, d <= 14
worst = (9, None); cnt = 0; viol = 0
for d in range(4, 15, 2):
    m = d//2
    for half in itertools.product((-1,0,1), repeat=m):
        co = [1]+list(half); full = co+co[-2::-1]
        P = pari.Pol(full)
        if not pari.polisirreducible(P) or pari.poliscyclo(P): continue
        Q = pari("trp")(P)
        if int(pari.polsturm(Q, [-2, 2])) != m-1: continue
        try: tau, cA, cB = systems(full)
        except AssertionError as e: print("skip", full, e); continue
        cnt += 1; mn = min(cA, cB)
        if mn < 1: viol += 1; print("VIOLATION", full, tau, cA, cB)
        if mn < worst[0]: worst = (mn, (full, tau, cA, cB))
print("height-1 Salem polynomials d<=14 tested:", cnt, " violations of R4:", viol, " smallest min(2capA,2capB):", worst)
