# Exact Smyth tree for one value of j at a threshold: all prefixes (1, 0, .., 0, c_j = +-1, ...) with class bound < THR.
# Alive nodes are matched against the series of known polynomials (data with M < 1.3813, all orientations, inflated to this j).
# usage: python alltree.py THR DEPTH_IN_BLOCKS j1 j2 ...
import sys, warnings, pickle, math, sdp
from functools import reduce
from multiprocessing import Pool
from tlib import *
warnings.filterwarnings('ignore')
THR = float(sys.argv[1]); BL = float(sys.argv[2]); JS = [int(x) for x in sys.argv[3:]]
def known(j, L):
    polys = {}
    for f in ['stress_stage2.pkl', 'stress_stage2_six.pkl']:
        for r in pickle.load(open(f, 'rb')): polys[tuple(r[-1])] = r[2]
    for rec in load_exact(): polys.setdefault(tuple(rec['poly'][::-1]), rec['M'])
    for c in load_smallG(): polys.setdefault(tuple(c), stats(c)[2])
    out = {}
    for p, M in polys.items():
        if M >= THR+1e-7: continue
        p = list(p)
        for q in (p, rev(p)):
            if q[-1] < 0: q = [-x for x in q]
            for sg in (1, -1):
                q2 = [x*sg**i for i, x in enumerate(q)]
                if q2[-1] < 0: q2 = [-x for x in q2]
                s = series(q2, 4)
                j0 = next((i for i in range(1, len(q2)) if series(q2, i+1)[i] != 0), None)
                if j0 is None or j % j0: continue
                g = j//j0
                for sg2 in (1, -1):          # sign of the inflated variable
                    q3 = subst(q2, g, sg2)
                    if q3[-1] < 0: q3 = [-x for x in q3]
                    out[tuple(series(q3, L))] = M
    return out
def children(c):
    f = lambda v: sdp.bound(c+(v,))
    cands = {0, 2*c[-1]-c[-2]}
    best = min(sorted(cands), key=f)
    while True:
        nb = min((best-1, best+1), key=f)
        if f(nb) < f(best): best = nb
        else: break
    if f(best) >= THR: return []
    out = [best]
    for step in (1, -1):
        v = best+step
        while f(v) < THR: out.append(v); v += step
    return [c+(v,) for v in sorted(out)]
def run(j):
    D = int(BL*j); K = known(j, D+2); log = []
    level = [(1,)+(0,)*(j-1)+(1,)] + ([(1,)+(0,)*(j-1)+(-1,)] if j % 2 == 0 else [])
    for d in range(j+1, D+1):
        level = [x for c in level for x in children(c)]
        unk = [c for c in level if not any(k[:len(c)] == c for k in K)]
        ms = sorted({round(M, 6) for k, M in K.items() if any(k[:len(c)] == c for c in level)})
        log.append('j=%d index %d (%.2f blocks): %d alive, %d not on a known path; known measures alive: %s' % (j, d, d/j, len(level), len(unk), ms))
        if unk and len(unk) <= 6: log.append('      unknown: ' + '; '.join('%s %.6f' % (str([(i, v) for i, v in enumerate(c) if v and i]), sdp.bound(c)) for c in unk))
        if not level: break
    return j, log
if __name__ == '__main__':
    with Pool(3) as pool:
        for j, log in pool.imap_unordered(run, JS):
            print('\n'.join(log), flush=True)
