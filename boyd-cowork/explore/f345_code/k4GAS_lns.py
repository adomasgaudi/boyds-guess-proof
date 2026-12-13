# K4-GAS: lower bounds for the quantised (unit-charge) problem by restricted-support MILP (outer roots only allowed within
# +-w grid cells of the support of the continuous LP optimum), then large-neighbourhood re-solves around the incumbent.
import sys, numpy as np
import k4GAS_milp as M
n, k, d, mode, nt, w, tl = int(sys.argv[1]), int(sys.argv[2]), int(sys.argv[3]), sys.argv[4], int(sys.argv[5]), int(sys.argv[6]), float(sys.argv[7])
rounds = int(sys.argv[8]) if len(sys.argv) > 8 else 3
M.KEYS = [int(q) for q in sys.argv[9].split(',')] if len(sys.argv) > 9 else None
v, res = M.run(n, k, d, 'lpc', nt, tl, verbose=False); print('continuous %.5f' % v, flush=True)
supp = res.x[:nt + 2] > 1e-6
def grow(s, w):
    m = s.copy()
    for j in range(1, w + 1): m[j:] |= s[:-j]; m[:-j] |= s[j:]
    m[0] = m[-1] = True; return m
M.OUTMASK = grow(supp, w).astype(float); best = None
for r in range(rounds):
    out = M.run(n, k, d, mode, nt, tl)
    if out is None: break
    v, res = out; x = res.x[:nt + 2] > 0.5
    M.OUTMASK = (grow(x, w) | grow(supp, max(1, w // 2))).astype(float)
