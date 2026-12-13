import numpy as np, sympy as sp
from keys_lp import Setup, logQ
from colgen import lll_candidates, price
S = Setup(4, 4, 41, xf=1.0, nt=400); sol = S.solve()
z, w, f = S.price_fn(sol)
leh = [1, 1, 0, -1, -1, -1, -1, -1, 0, 1, 1]
L4 = [0]*41
for i, v in enumerate(leh): L4[4*i] = v
print('Lehmer(z^4) price (max radius) %.4f  (rad1[0]) %.4f' % (f(L4), S.reduced(sol, L4)))
pr = price(S, sol, 64, n_irls=1)
print('best LLL candidates:', [(len(q)-1, round(r, 4)) for q, r in pr[:8]])
c = lll_candidates(z, w, 64)
l2 = sorted(float(np.sum(w*np.abs(np.polyval(np.array(q, float), z))**2)/w.sum()) for q in c)
print('LLL L2/|nu| smallest:', [round(v, 3) for v in l2[:8]])
print('atoms (angle/pi, radius, mass):', [(round(float(np.angle(a))/np.pi, 4), round(float(abs(a)), 4), round(float(b), 4)) for a, b in zip(z, w) if b > 1e-3])
