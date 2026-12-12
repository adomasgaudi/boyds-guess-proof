# Full j = 1 tree at a threshold (adaptive children, quasi-convexity): node counts per depth and the alive prefixes.
import sys, warnings, sdp, pickle
from multiprocessing import Pool
warnings.filterwarnings('ignore')
THR = float(sys.argv[1]); DEPTH = int(sys.argv[2])
def children(c):
    f = lambda v: sdp.bound(c+(v,))
    g = 2*c[-1]-c[-2] if len(c) > 2 else c[-1]
    best = min((g-1, g, g+1), key=f)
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
    level = [(1, 1)]          # c_1 = 1 (sign z -> -z); |c_1| >= 2 costs the golden ratio
    with Pool(2) as pool:
        for d in range(2, DEPTH+1):
            level = [x for ch in pool.map(children, level) for x in ch]
            print('depth %2d: %d nodes' % (d, len(level)), flush=True)
            pickle.dump(level, open('tree_s1_%s.pkl' % sys.argv[1], 'wb'))
            if len(level) <= 12:
                for c in level: print('     ', c[1:], '%.6f' % sdp.bound(c), flush=True)
