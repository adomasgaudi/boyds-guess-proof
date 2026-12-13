import numpy as np, sympy as sp
from keys_lp import Setup, logQ
from colgen import lll_candidates
S = Setup(4, 4, 41, xf=1.0, nt=400); sol = S.solve()
z, w = S.dual_points(sol); m = w > 1e-12 * w.max(); z, w = z[m], w[m]
print('mass', w.sum(), 'points', len(z), 'by radius', [round(float(w[np.isclose(abs(z), r)].sum()),4) for r in [1.0]+S.rad1+[S.r2]])
x = sp.symbols('x')
for D in (12, 24):
    c = lll_candidates(z, w, D)
    for q in c[:6]:
        l2 = float(np.sum(w * np.abs(np.polyval(np.array(q, float), z))**2) / w.sum())
        print(D, q, 'L2/|nu| %.3f' % l2, 'int log %.4f' % float(np.sum(w*logQ(q, z))), sp.factor(sp.Poly(q, x).as_expr()))
