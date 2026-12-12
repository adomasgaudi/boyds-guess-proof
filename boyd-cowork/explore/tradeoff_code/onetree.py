# Expand one node of the tree (any j) at a threshold: python onetree.py THR DEPTH c0 c1 ... cN
import sys, warnings, sdp
warnings.filterwarnings('ignore')
THR = float(sys.argv[1]); DEPTH = int(sys.argv[2]); root = tuple(int(x) for x in sys.argv[3:])
def children(c):
    f = lambda v: sdp.bound(c+(v,))
    g = 0; best = min((g-1, g, g+1), key=f)
    while True:
        nb = min((best-1, best+1), key=f)
        if f(nb) < f(best): best = nb
        else: break
    if f(best) >= THR: return []
    out = [best]
    for step in (1, -1):
        v = best+step
        while f(v) < THR: out.append(v); v += step
    return sorted(out)
print('root', root, '%.6f' % sdp.bound(root), flush=True)
level = [root]
for d in range(DEPTH):
    nxt = [c+(v,) for c in level for v in children(c)]
    print('index %d: %d nodes alive' % (len(root)+d, len(nxt)), [(c[len(root):], round(sdp.bound(c), 6)) for c in nxt][:8], flush=True)
    level = nxt
    if not level: break
