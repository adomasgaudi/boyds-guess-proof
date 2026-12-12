# tlib.py -- helpers for WEDGE-TRADEOFF.md.  Polynomials: ascending integer coefficient lists.
import numpy as np, pickle, csv, math
theta = 1.3247179572447460
B = theta**1.5
def rev(p): return p[::-1]
def stats(p):
    r = np.roots(p[::-1]); a = np.abs(r)
    k = int((a < 1).sum()); d = len(p)-1
    M = float(np.prod(a[a > 1])) * abs(p[-1])
    return d, k, M, float(a.max())**d, float(np.min(np.abs(a-1)))
def series(p, N):
    """integer series eps*P/P* mod z^N (P monic, P(0)=+-1)."""
    eps = p[0]; num = [eps*c for c in p]; den = rev(p)  # den[0]=1
    out = []
    num = num + [0]*(N)
    for i in range(N):
        c = num[i] - sum(den[m]*out[i-m] for m in range(1, min(i, len(den)-1)+1))
        out.append(c)
    return out
def first_index(s):
    for i in range(1, len(s)):
        if s[i] != 0: return i, s[i]
    return None, 0
def subst(p, l, s=1):
    q = [0]*((len(p)-1)*l+1)
    for i, c in enumerate(p): q[i*l] = c*(s**i)
    return q
CUBIC = [-1, 0, 1, 1]            # x^3+x^2-1 : 1 root inside, 2 outside
def models(l):
    out = []
    for s in (1, -1):
        for nm, base in (('B', CUBIC), ('Brev', rev(CUBIC))):
            q = subst(base, l, s)
            if q[-1] < 0: q = [-c for c in q]
            out.append((nm, s, q))
    return out
def agreement(p, q, N):
    a = series(p, N); b = series(q, N)
    for i in range(N):
        if a[i] != b[i]: return i
    return N
def mul(p, q):
    r = [0]*(len(p)+len(q)-1)
    for i, a in enumerate(p):
        for j, b in enumerate(q): r[i+j] += a*b
    return r
def load_exact():
    t = pickle.load(open('../curve_code/exact_table.pkl', 'rb'))
    out = []
    for key, dd in t.items():
        for poly, rec in dd.items():
            out.append(rec)
    return out
def load_smallG():
    out = []
    for row in csv.DictReader(open('../../search/small_G.csv')):
        c = [int(x) for x in row['coefficients_leading_first'].split()][::-1]
        out.append(c)
    return out
