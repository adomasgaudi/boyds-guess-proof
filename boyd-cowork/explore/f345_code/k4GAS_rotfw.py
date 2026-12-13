# K4-GAS (float): decisive test for the rotated self-resultant constraints E_q(sigma) >= 0 (see k4GAS_rot.py).
# Validity on swept measures [P sketch]: log|a - omega b| is subharmonic in each variable, so sweeping the inner roots can
# only increase E_q; hence a true P gives a swept measure with E_q >= 0.  Test: over the near-optimal face of the LP
# {value >= v* - eps}, MAXIMISE E = sum_q E_q by Frank-Wolfe ascent.  If some optimal measure has E >= 0, adding the
# constraint cannot lower the value by more than eps.  Coincident points: cell-averaged log (as fB_dual.kern).
import sys, numpy as np
from math import gcd
from scipy.optimize import linprog
from k4GAS_lll import setup, keyrow_cyc
from flp import keyset
d = int(sys.argv[1]); qs = [int(t) for t in sys.argv[2].split(',')]; eps = float(sys.argv[3]); iters = int(sys.argv[4])
S = setup(4, 4, d, 300); nt = S['nt']; th = S['th']; h = np.pi / nt; tau = S['tau']
rad = [1.0, 1.0, S['R1'], S['r2']]
P = np.concatenate([r * np.exp(1j * th) for r in rad])                 # variable points (mass split +theta / -theta)
def lg(a, b, om):
    D = np.abs(a[:, None] - om * b[None, :]); return np.log(np.maximum(D, h * np.abs(a[:, None]) / 2.0 / np.e))   # cell average floor
K = np.zeros((4 * nt, 4 * nt))
for q in qs:
    for a in range(1, q + 1):
        if gcd(a, q) != 1: continue
        om = np.exp(2j * np.pi * a / q)
        K += 0.25 * (lg(P, P, om) + lg(P, np.conj(P), om) + lg(np.conj(P), P, om) + lg(np.conj(P), np.conj(P), om))
K /= tau * tau                                                         # root units
rows = [keyrow_cyc(S, q) for q in keyset(4)]; e = np.ones(nt); z = np.zeros(nt)
c = -np.r_[z, z, S['t1'], z]
A = [np.r_[e, z, e, z], np.r_[z, e, z, e], -S['Lam'] * np.r_[z, z, z, e]] + [-r for r in rows]
b = [S['L'] * (1 - S['k'] * S['s']), S['L'] * S['s'] * S['k'], -S['L'] * S['s'] * S['x0']] + [0.0] * len(rows)
Aeq = [np.r_[z, z, e, z]]; beq = [S['x0']]
r = linprog(c, A_ub=np.array(A), b_ub=np.array(b), A_eq=np.array(Aeq), b_eq=beq, bounds=[(0, None)] * (4 * nt), method='highs')
vstar = -r.fun; x = r.x
A2 = np.array(A + [c]); b2 = np.array(b + [-(vstar - eps)])
E = lambda x: x @ K @ x
print('d %d qs %s: LP %.5f; E at the LP vertex %.2f' % (d, qs, vstar, E(x)), flush=True)
for it in range(iters):
    g = 2 * K @ x
    s = linprog(-g, A_ub=A2, b_ub=b2, A_eq=np.array(Aeq), b_eq=beq, bounds=[(0, None)] * (4 * nt), method='highs').x
    dx = s - x; a2 = dx @ K @ dx; a1 = g @ dx
    if a1 <= 1e-9: break
    t = 1.0 if a2 >= 0 else min(1.0, -a1 / (2 * a2))
    t = 1.0 if E(x + dx) > E(x + t * dx) else t
    x = x + t * dx
    if it % 5 == 0 or E(x) >= 0: print('  it %d: E = %.3f  value %.5f' % (it, E(x), -c @ x), flush=True)
    if E(x) >= 0: break
print('result: max E found on the face (value >= v* - %.3g): %.3f -> %s' % (eps, E(x), 'constraint NOT binding' if E(x) >= 0 else 'binding on this face (FW, not proved)'))
