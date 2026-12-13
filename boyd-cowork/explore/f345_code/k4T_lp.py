# K4-TESTS (AI-only, FLOAT, NOT rigorous). Measure (dual) form of the m-condition certificate LP, extended for the
# cheap tests of K4-TESTS.md.  Built on k4OPUC_lp.Prob (imported, not edited).  Masses count ROOTS (raw units).
#  parity = (theta0, sgrid): one outer root is REAL, at angle theta0 (0 or pi), radius e^s with s in sgrid (a probability
#           mixture over the grid: dual of "for every s in the grid"), the other N-1 outer roots as before.
#  inatom = (theta0, ugrid): (k odd) one inside root real, at angle theta0, depth u in ugrid (relaxed inside only).
#  gap    = list of (q, 'zero' | 'ge', logn): E_q = 0, or E_q >= log n_q (norm-gap branches, N5).
import numpy as np
from scipy.optimize import linprog
from k4OPUC_lp import Prob, g_of, logPhi, cin_data, logPhi_c, keyset, L0
def lphi_pt(q, r, th):
    return float(logPhi(q, r, np.array([th]))[0])
def solve(P, eq=None, parity=None, inatom=None, gap=None, full=False):
    nt = len(P.TH); nk = len(P.keys); rel = P.inside == 'relaxed'
    blocks = []                      # (name, F (nk x n), h_n function, count_out, depth_out, count_in, depth_in)
    R = np.exp(P.tau)
    cols = {}
    def add(name, F, hfun, cout, dout, cin, din):
        cols[name] = (sum(b[1].shape[1] for b in blocks), F.shape[1]); blocks.append((name, F, hfun, cout, dout, cin, din))
    z = np.zeros(nt); o = np.ones(nt)
    add('mu0', P.F0, lambda n: z, o, z, z, z)
    add('mu1', P.F1, lambda n: P.h(n), o, P.tau * o, z, z)
    if rel:
        add('nu0', P.F0, lambda n: z, z, z, o, z)
        add('nu2', P.F2, lambda n: z, z, z, o, P.Lam * o)
    if parity is not None:
        th0, sg = parity; sg = np.asarray(sg, float)
        G = np.array([[lphi_pt(q, np.exp(s), th0) for s in sg] for q in P.keys])
        add('y', G, lambda n, sg=sg, th0=th0: 2 * np.sinh(n * sg) * np.cos(n * th0), np.ones(len(sg)), sg, 0 * sg, 0 * sg)
    if inatom is not None:
        th0, ug = inatom; ug = np.asarray(ug, float)
        G = np.array([[lphi_pt(q, np.exp(-u), th0) for u in ug] for q in P.keys])
        add('zin', G, lambda n, ug=ug: 0 * ug, 0 * ug, 0 * ug, np.ones(len(ug)), ug)
    nv = sum(b[1].shape[1] for b in blocks)
    F = np.hstack([b[1] for b in blocks]); H = lambda n: np.concatenate([b[2](n) for b in blocks])
    vec = lambda i: np.concatenate([b[i] for b in blocks])
    cout, dout, cin, din = vec(3), vec(4), vec(5), vec(6)
    inc = P.inc.copy() if P.inside == 'exact' else np.zeros(nk)
    c = -P.sig * H(P.m)
    Aub = [-F]; bub = [inc]; Aeq = [dout[None]]; beq = [P.x]
    Aub.append(cout[None]); bub.append([P.N])
    if rel:
        Aub.append(cin[None]); bub.append([P.k]); Aub.append(-din[None]); bub.append([-P.x])
    for name, cnt in (('y', 1.0), ('zin', 1.0)):
        if name in cols:
            r = np.zeros(nv); s0, ln = cols[name]; r[s0:s0 + ln] = 1; Aeq.append(r[None]); beq.append(cnt)
    for n, v in (eq or {}).items():
        Aeq.append(H(n)[None]); beq.append(v)
    for q, kind, logn in (gap or []):
        i = P.keys.index(q)
        if kind == 'zero': Aeq.append(F[i][None]); beq.append(-inc[i])
        else: Aub.append(-F[i][None]); bub.append([inc[i] - logn])
    res = linprog(c, A_ub=np.vstack(Aub), b_ub=np.concatenate([np.atleast_1d(t) for t in bub]),
                  A_eq=np.vstack(Aeq), b_eq=np.array(beq, float), bounds=(0, None), method='highs')
    if res.status != 0: return None if not full else (None, None)
    val = -res.fun
    if not full: return val
    E = F @ res.x + inc                                   # E_q = sum over roots of log|Phi_q| (raw units)
    duals = -res.ineqlin.marginals[:nk]                   # = certificate key weights c_q (>= 0)
    return val, dict(x=res.x, cols=cols, E=E, c=duals, res=res)
