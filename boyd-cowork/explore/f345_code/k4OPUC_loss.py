# k4OPUC: rounding loss of the rational coupled certificates (float): design-box value with the LP constants (lp)
# against the value with the rounded weights and grid-sup constants (Bn, M1, So, Si), at x0 = level top.
import sys, json, numpy as np
from fractions import Fraction as Fr
sys.path.insert(0, '.')
from k4OPUC_lp import cin_data
d = int(sys.argv[1]); L0 = 0.4218070; top = L0 * (1 - 4 / d)
for sig in (-1, 1):
    cs = json.load(open('certs/k4OPUC_d%d_s%+d.json' % (d, sig))); worst = []
    for c in cs:
        if c.get('universal'): continue
        x = c['level'][0] * top; f = lambda v: float(Fr(v))
        tau = np.log(f(c['R1'])); N = d - 4
        uo = -np.log(f(c['rho_out'])); ui = -np.log(f(c['rho_in'])); So = f(c['So']); Si = f(c['Si'])
        D = (Si - So) / (ui - uo); C = So - D * uo
        cert = f(c['M1']) * x / tau + f(c['Bn']) * (N - x / tau) + 4 * C + D * x
        b = [f(v) for v in c['beta']]; lo, hi = c['box']
        G = np.random.default_rng(0).uniform(lo, hi, (3000, 3))
        G = np.vstack([G, [[l if (i >> j) & 1 else h for j, (l, h) in enumerate(zip(lo, hi))] for i in range(8)]])
        s = max(sig * I[3] + np.dot(b, I[:3]) for I in (cin_data(x, g, sig, 4)[1] for g in G))
        worst.append(((s + cert) / 4, c['lp'], c['level'], lo, hi))
    worst.sort(key=lambda t: -t[0])
    print('sig %+d: rounded value max %.5f; loss (rounded - lp) max %.5f, median %.5f' % (sig, worst[0][0], max(w[0] - w[1] for w in worst), float(np.median([w[0] - w[1] for w in worst]))))
    for w in worst[:4]: print('   rounded %.5f lp %.5f level %s box %s..%s' % w)
