# k4OPUC: evaluate the coupled bound at the gamma with the LARGEST Schur remainder (adversarial for coupling). float.
# python k4OPUC_rem.py nt d sig xf
import sys; sys.path.insert(0, '.')
import numpy as np, time, warnings; warnings.filterwarnings('ignore')
from k4OPUC_lp import Prob, g_of, cin_data, L0
nt, d, sig, xf = int(sys.argv[1]), int(sys.argv[2]), int(sys.argv[3]), float(sys.argv[4])
x = xf*L0*(1-4/d); rng = np.random.default_rng(7)
for R in (0.03, 0.06, 0.1):
    G = rng.uniform(-R, R, (20000, 3)); rems = []
    for g in G:
        _, I = cin_data(x, g, sig, 4); rems.append((sig*I[3] - 8*np.sinh(x))/4)
    idx = np.argsort(rems)[::-1][:5]; out = []
    for i in idx:
        P = Prob(4, d, xf, sig=sig, nt=nt, inside='exact', gs=list(G[i]), K=4)
        v = P.solve({n: -P.I[n-1] for n in range(1, 4)})
        out.append('rem %+.4f -> %s' % (rems[i], 'infeas' if v is None else '%.5f' % g_of(P, v)))
    print('d %d |gamma_j|<=%.2f top-remainder points:' % (d, R), '; '.join(out), flush=True)
