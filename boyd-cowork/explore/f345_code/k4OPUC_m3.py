# k4OPUC: zero-remainder budget of the lower conditions m < k = 4 (relaxed inside, float).  python k4OPUC_m3.py nt d:m:xf ...
import sys; sys.path.insert(0, '.')
import numpy as np, warnings; warnings.filterwarnings('ignore')
from k4OPUC_lp import Prob, g_of
nt = int(sys.argv[1])
for spec in sys.argv[2:]:
    d, m, xf = spec.split(':'); d = int(d); m = int(m); xf = float(xf)
    for sig in (-1, 1):
        P = Prob(4, d, xf, m=m, sig=sig, nt=nt); v = P.solve()
        print('k 4 d %d m %d sig %+d xf %.2f: 2 sinh x + B_m/m = %.5f' % (d, m, sig, xf, g_of(P, v)), flush=True)
