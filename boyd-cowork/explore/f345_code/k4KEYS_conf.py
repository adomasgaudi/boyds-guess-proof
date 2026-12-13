# K4 KEYS (float, NOT rigorous): the new keys COMBINED with the (unproved) inside-root confinement of f9_TILT.md:
# inside roots in e^(-u2) <= |z| <= e^(-u1); (C2) replaced by W(e^(-u) e^(i th)) <= w0 + w1 u for u = u1, u2,
# "W <= w0" dropped from (C0), w0 and w1 free.  Same objective.  The confinement lemma itself is NOT proved.
# usage: python k4KEYS_conf.py keys.json u1 u2 [xf]
import sys, json, numpy as np
from k4KEYS_lp import LP
from scipy.optimize import linprog

class LPC(LP):
    def __init__(self, *a, u=(0.023, 0.166), **kw):
        LP.__init__(self, *a, **kw)
        self.u = u
        self.blocks = [1.0, np.exp(-u[0]), np.exp(-u[1])] + self.radl
        self.cols = [self.column_cyc(q) for q in self.cyc]
    def solve(self):
        nt = self.nt; F = np.array(self.cols).T; nN = F.shape[1]; nb = len(self.blocks)
        one = np.ones((nt, 1)); zer = np.zeros((nt, 1))
        aux = [np.hstack([-one, zer, zer, zer]), np.hstack([zer, zer, -one, -self.u[0] * one]), np.hstack([zer, zer, -one, -self.u[1] * one])]
        aux += [np.hstack([-one, -one, zer, zer])] * len(self.radl)
        A = np.vstack([np.hstack([F[b * nt:(b + 1) * nt], aux[b]]) for b in range(nb)])
        bvec = np.concatenate([np.zeros(3 * nt)] + [-self.t1] * len(self.radl))
        L, s, k, x0 = self.L, self.s, self.k, self.x0
        obj = np.r_[np.zeros(nN), L * (1 - k * s), x0, L * s * k, L * s * x0]
        res = linprog(obj, A_ub=A, b_ub=bvec, bounds=[(0, None)] * nN + [(0, None), (None, None), (None, None), (None, None)], method='highs')
        assert res.status == 0, res.message
        self.val = res.fun; self.w = res.x[:nN]; self.aux = res.x[nN:]
        return self.val

if __name__ == "__main__":
    D = json.load(open(sys.argv[1])); u = (float(sys.argv[2]), float(sys.argv[3])); xf = float(sys.argv[4]) if len(sys.argv) > 4 else 1.0
    for withkeys in (False, True):
        lp = LPC(4, 4, D['d'], D['sig'], nt=3001, nrad=4, xf=xf, u=u)
        if withkeys:
            for key in D['keys']: lp.addc('Q', key)
        v = lp.solve()
        print('d %d sig %+d xf %.2f confinement u in [%.3f, %.3f], %s: B_4 %.5f  g4(rem=0) %.5f' % (D['d'], D['sig'], xf, u[0], u[1],
              'new keys' if withkeys else 'cyclotomic only', v, 2 * np.sinh(lp.x0) + v / 4), flush=True)
