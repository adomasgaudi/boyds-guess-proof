# Exact Smyth tree for one j at a threshold, with the Rotation Lemma used to shrink the semidefinite programmes:
# a prefix supported on multiples of g has the class bound of its contraction by g.
# Alive nodes are matched against known polynomial series (data, M < THR) and against the limit paths 1 + z, 1/(1 + z) (inflated).
# usage: python alltree2.py THR j DEPTH_INDEX [NPROC]
import sys, warnings, pickle, math, sdp
from functools import reduce
from multiprocessing import Pool
from tlib import *
warnings.filterwarnings('ignore')
THR = float(sys.argv[1]); J = int(sys.argv[2]); DEPTH = int(sys.argv[3]); NP = int(sys.argv[4]) if len(sys.argv) > 4 else 2
def cb(c):
    g = reduce(math.gcd, [i for i, v in enumerate(c) if v and i], 0)
    return sdp.bound(c[::g]) if g > 1 else sdp.bound(c)
def known(j, L):
    polys = {}
    for f in ['stress_stage2.pkl', 'stress_stage2_six.pkl']:
        for r in pickle.load(open(f, 'rb')): polys[tuple(r[-1])] = r[2]
    for rec in load_exact(): polys.setdefault(tuple(rec['poly'][::-1]), rec['M'])
    for c in load_smallG(): polys.setdefault(tuple(c), stats(c)[2])
    out = {}
    def add(q2, M):
        j0 = next((i for i in range(1, len(q2)) if series(q2, i+1)[i] != 0), None)
        if j0 is None or j % j0: return
        for sg2 in (1, -1):
            q3 = subst(q2, j//j0, sg2)
            if q3[-1] < 0: q3 = [-x for x in q3]
            out[tuple(series(q3, L))] = M
    for p, M in polys.items():
        if M >= THR+1e-7: continue
        for q in (list(p), rev(list(p))):
            for sg in (1, -1):
                q2 = [x*sg**i for i, x in enumerate(q)]
                if q2[-1] < 0: q2 = [-x for x in q2]
                add(q2, M)
    # limit paths: 1 + z^a and 1/(1 + z^a) with signs, a | j ... only a = j matters (first index j)
    for sg in (1, -1):
        s = [0]*L; s[0] = 1; s[j] = sg; out[tuple(s)] = 1.3813564
        s = [0]*L
        for m in range(0, L, j): s[m] = (-sg)**(m//j)
        out[tuple(s)] = 1.3813564
    return out
def children(c):
    f = lambda v: cb(c+(v,))
    best = min(sorted({0, 2*c[-1]-c[-2]}), key=f)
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
if __name__ == '__main__':
    K = known(J, DEPTH+2)
    level = [(1,)+(0,)*(J-1)+(1,)] + ([(1,)+(0,)*(J-1)+(-1,)] if J % 2 == 0 else [])
    with Pool(NP) as pool:
        for d in range(J+1, DEPTH+1):
            level = [x for ch in pool.map(children, level, chunksize=1) for x in ch]
            unk = [c for c in level if not any(k[:len(c)] == c for k in K)]
            ms = sorted({round(M, 6) for k, M in K.items() if any(k[:len(c)] == c for c in level)})
            print('j=%d index %d (%.2f blocks): %d alive, %d unknown; known alive: %s' % (J, d, d/J, len(level), len(unk), ms), flush=True)
            for c in unk[:8]: print('      unknown: %s' % [(i, v) for i, v in enumerate(c) if v and i], flush=True)
            pickle.dump(level, open('alltree2_%s_j%d.pkl' % (sys.argv[1], J), 'wb'))
            if not level: break
