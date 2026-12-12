# Smyth descent for j = 1 (c_1 = 1 after z -> -z): all prefixes with class bound < THR, breadth first.
import sys, time, pickle, sdp
from multiprocessing import Pool
THR = float(sys.argv[1]); DEPTH = int(sys.argv[2]); K = 9
def kids(c):
    out = []
    for v in range(-K, K+1):
        b = sdp.bound(c+(v,))
        if b < THR: out.append((c+(v,), b))
    return out
if __name__ == '__main__':
    level = [((1, 1), sdp.bound((1, 1)))]
    hist = {1: level}
    with Pool(3) as pool:
        for N in range(2, DEPTH+1):
            t = time.time()
            res = pool.map(kids, [c for c, b in level], chunksize=1)
            level = [x for r in res for x in r]
            hist[N] = level
            edge = sum(1 for c, b in level if abs(c[-1]) == K)
            print('depth %d: %d survivors (%.0fs)%s' % (N, len(level), time.time()-t, '  WARNING range edge' if edge else ''), flush=True)
            pickle.dump(hist, open('tree_%s.pkl' % sys.argv[1], 'wb'))
            if len(level) <= 12:
                for c, b in level: print('   ', c, '%.6f' % b)
            if not level: break
