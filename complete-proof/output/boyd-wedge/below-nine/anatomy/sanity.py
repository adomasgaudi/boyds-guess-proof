from load import *; from vfun import *
R=rows()
for i,r in enumerate(R):
    s=[]
    for y,c in r['caps']:
        v=V(circle(np.exp(-float(y))),r['weights'],r['gamma']).max()
        s.append(c-v)
    print(i+1, f"{float(r['l']):.4f}", " ".join(f"{x:+.4f}" for x in s))
