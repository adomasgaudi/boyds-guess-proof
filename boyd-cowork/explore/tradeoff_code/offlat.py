# Off-lattice checks at the alive j = 1 nodes of the (S1) tree: for each prefix a of an alive node, the j-free bound
# (second relaxation, valid for every lattice step g and offset r with g/gcd(g, r) >= 3) for a deviation
# f = a(z^g) + e z^(m g + r) + ..   Nodes below THR are listed; they need the strip relaxation or a subtree.
import pickle, sys, warnings, vec2, sdp
warnings.filterwarnings('ignore')
THR = float(sys.argv[1]); MMAX = int(sys.argv[2])
lv = pickle.load(open(sys.argv[3], 'rb'))
for m in range(1, MMAX+1):
    nodes = sorted({c[:m+1] for c in lv})
    low = []
    for a in nodes:
        b = min(vec2.vbound2(a, 1, 'A'), vec2.vbound2(a, 1, 'B'))
        if b < THR: low.append((b, a))
    print('m=%2d: %d prefixes; least off-lattice bound %s; below %.4f: %d' % (m, len(nodes), '%.6f' % min([b for b, a in low]) if low else '>= thr', THR, len(low)), flush=True)
    for b, a in sorted(low): print('      %.6f  a=%s  (class bound of a: %.6f)' % (b, a[1:], sdp.bound(a)), flush=True)
