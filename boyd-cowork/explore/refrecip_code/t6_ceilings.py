# Referee test 6: hedgehog "ceilings" (R5), own code; extra patterns the note did not try.
import sys, time, numpy as np, itertools
from hog import ceiling, unpack, loglen
logB = 1.5*np.log(1.3247179572447460)
def necklaces(counts):
    """distinct arrangements of the multiset {4:n4, 2:n2, 0:n0} up to rotation and reflection."""
    items = [4]*counts[0] + [2]*counts[1] + [0]*counts[2]; seen = set(); out = []
    for perm in set(itertools.permutations(items)):
        p = len(perm); reps = [tuple(perm[i:]+perm[:i]) for i in range(p)]; reps += [tuple(reversed(x)) for x in reps]
        key = min(reps)
        if key not in seen: seen.add(key); out.append(key)
    return sorted(out)
mode = sys.argv[1]
t0 = time.time()
if mode == "base":
    for s, e in [(1, [4, 2]), (1, [4, 4, 2, 2]), (0.8, [4, 2, 0]), (2/3, [4, 0, 2, 0]), (0.5, [4, 0, 0, 2, 0, 0]), (0.4, [4, 0, 0, 0, 2, 0, 0, 0]), (1/3, [4, 0, 0, 0, 0, 2, 0, 0, 0, 0])]:
        c, v = ceiling(e, 2-s, tries=6); print("s=%.4f pattern %s  c=%.8f  (Boyd %.6f) t=%.0fs" % (s, e, c, logB, time.time()-t0), flush=True)
    print("non-reciprocal Dimitrov hedgehog [4,2], nu=2:", ceiling([4, 2], 2.0, tries=4)[0])
else:
    s = float(eval(sys.argv[2])); mult = int(sys.argv[3])       # mult copies of the basic ratio
    n4 = n2 = mult; n0 = round(mult*4*(1-s)/s)                  # per long spike: 2(1-s)d/(s d/2) unit spikes
    res = []
    for e in necklaces((n4, n2, n0)):
        c, v = ceiling(list(e), 2-s, tries=5, seed=3); res.append((c, e))
        print("s=%.4f pattern %s c=%.8f t=%.0fs" % (s, e, c, time.time()-t0), flush=True)
        if time.time()-t0 > 95: print("TIME LIMIT, stopped"); break
    res.sort(); print("best:", res[:3])
