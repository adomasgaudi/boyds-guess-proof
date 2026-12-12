# Side branches of Boyd's two paths (j = 1): prefix agrees with Boyd's series up to index N-1, deviates at index N.
# Expand each side branch until every node has class bound >= THR. Reports the depth at which the branch dies.
import sys, time, pickle, sdp, tlib
from multiprocessing import Pool
from tlib import *
THR = float(sys.argv[1]); J = int(sys.argv[2]); NMIN = int(sys.argv[3]); NMAX = int(sys.argv[4]); EXTRA = int(sys.argv[5])
def children(c, thr):
    """all v with bound(c+(v,)) < thr; bound is quasi-convex in v."""
    g = 2*c[-1]-c[-2] if len(c) > 2 else c[-1]
    f = lambda v: sdp.bound(c+(v,))
    best = min((g-1, g, g+1), key=f)
    while True:
        nb = min((best-1, best+1), key=f)
        if f(nb) < f(best): best = nb
        else: break
    out = []
    if f(best) >= thr: return out
    out.append(best)
    for step in (1, -1):
        v = best+step
        while f(v) < thr: out.append(v); v += step
    return sorted(out)
def branch(arg):
    name, s, N, v = arg
    root = tuple(s[:N])+(v,)
    b0 = sdp.bound(root)
    if b0 >= THR: return (name, N, v, b0, N, 0, [])
    level = [root]; depth = N; total = 1
    while level and depth < N+EXTRA:
        nxt = []
        for c in level:
            for w in children(c, THR): nxt.append(c+(w,))
        level = nxt; depth += 1; total += len(nxt)
    return (name, N, v, b0, depth, total, [(c, sdp.bound(c)) for c in level][:6])
if __name__ == '__main__':
    jobs = []
    for nm, sg, q in models(J):
        s = series(q, 60)
        if s[J] != 1: continue
        for N in range(NMIN, NMAX+1):
            for v in children(tuple(s[:N]), THR):
                if v != s[N]: jobs.append((nm, tuple(s), N, v))
    print('side branches alive at their first node:', len(jobs), flush=True)
    t = time.time(); out = []
    with Pool(3) as pool:
        for r in pool.imap(branch, jobs, chunksize=1):
            name, N, v, b0, depth, total, alive = r
            print('%-4s N=%2d dev=%+d first bound %.6f | %s at depth %d (%d nodes)' % (name, N, v, b0, 'ALIVE' if alive else 'dead', depth, total), flush=True)
            for c, b in alive[:2]: print('      alive:', c, '%.6f' % b)
            out.append(r)
    pickle.dump(out, open('sidej%d_%s.pkl' % (J, sys.argv[1]), 'wb'))
    print('time %.0fs' % (time.time()-t))
