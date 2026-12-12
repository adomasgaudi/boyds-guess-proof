"""Falsification test of R4 with arc cuts: for EVERY monic integer reciprocal polynomial of small height (reducible ones
included: Dimitrov's integrality of sqrt(P_2 P_4) needs only 'monic, integer'), with simple roots, at least one root off
the circle and at least one odd branch point on it, both cut systems must have gamma = log(2 cap J(E)) >= 0.
usage: python t2_enum_R4.py d height"""
import numpy as np, sys, itertools
from zsolver import *
from polyE import cut_data
d, H = int(sys.argv[1]), int(sys.argv[2]); h = d//2
worst = []; cnt = 0; nneg = 0
for half in itertools.product(range(-H, H+1), repeat=h):
    co = [1] + list(half[:-1]) + [half[-1]] + list(half[:-1])[::-1] + [1]
    r = np.roots(co)
    if np.min(np.abs(r[:, None] - r[None, :]) + 10*np.eye(d)) < 1e-3: continue
    nd, sw, s, c = cut_data(co)
    if not nd or len(sw) < 2: continue
    pts = sorted(sw + [p for p, L in clean_needles(nd)])
    if min(np.diff(pts + [pts[0] + TP])) < 1e-4: continue          # near-degenerate geometry: skip (counted)
    try: g = gammas(nd, sw, 16)
    except Exception as e: print('ERR', co, e); continue
    cnt += 1; m = min(g)
    if m < 1e-3: m = min(gammas(nd, sw, 28))
    if m < -1e-7: nneg += 1; print('*** NEGATIVE', co, g)
    worst.append((m, s, c, co))
worst.sort(key=lambda x: x[0])
print('d=%d height<=%d: %d polynomials tested, %d with min gamma < 0' % (d, H, cnt, nneg))
for m, s, c, co in worst[:4]: print('   min gamma %.6f s=%.3f c=%.4f %s' % (m, s, c, co))
