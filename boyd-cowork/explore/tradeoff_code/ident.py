# Identify alive nodes: rational reconstruction of the series (Berlekamp-Massey over Q), then f = U/V; if U = +-V* the
# node is the path of the polynomial P = V* (reported with M, d, k); otherwise U/V is reported as a candidate limit series.
import sys, pickle, numpy as np
from fractions import Fraction as Fr
from tlib import *
def bm(s):
    C = [Fr(1)]; Bp = [Fr(1)]; L = 0; m = 1; b = Fr(1)
    for n in range(len(s)):
        d = Fr(s[n]) + sum(C[i]*s[n-i] for i in range(1, L+1))
        if d == 0: m += 1; continue
        T = C[:]; coef = d/b
        C = C + [Fr(0)]*(len(Bp)+m-len(C))
        for i, v in enumerate(Bp): C[i+m] -= coef*v
        if 2*L <= n: L = n+1-L; Bp = T; b = d; m = 1
        else: m += 1
    return C[:L+1], L
def ident(c):
    V, L = bm(list(c))
    if 2*L+2 > len(c): return None
    if any(v.denominator != 1 for v in V): return ('non-integer denominator', V)
    V = [int(v) for v in V]
    U = [sum(V[i]*c[n-i] for i in range(0, min(n, L)+1)) for n in range(len(c))]
    while U and U[-1] == 0: U.pop()
    while V and V[-1] == 0: V.pop()
    P = V[::-1]
    Us = U+[0]*(len(V)-len(U))
    if len(U) <= len(V) and (Us == P or Us == [-v for v in P]):
        if P[-1] < 0: P = [-v for v in P]
        d, k, M, G, mg = stats(P)
        return ('polynomial', P, round(M, 6), d, min(k, d-k))
    return ('rational U/V', U, V)
if __name__ == '__main__':
    lv = pickle.load(open(sys.argv[1], 'rb')); res = {}
    for c in lv:
        r = ident(c)
        key = str(r[:1]+r[2:]) if r and r[0] == 'polynomial' else str(r)
        res.setdefault(key, []).append(c)
    print(len(lv), 'nodes at index', len(lv[0])-1)
    for k, v in sorted(res.items()): print('  x%d  %s' % (len(v), k[:200]))
