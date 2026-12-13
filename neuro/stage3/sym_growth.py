# NUMERICAL (AI-written): S_4-equivariant integer networks W[g,h] = w(g^-1 h) on 24 neurons.
# (1) exact: factor charpoly(W) over Z, check every irreducible factor has degree <= 3 (= max irrep dimension of S_4).
# (2) search: smallest growth rho(W)^3 among non-eventually-periodic W with small integer kernels w.
import itertools, random, numpy as np, sympy as sp
G = list(itertools.permutations(range(4))); idx = {g: i for i, g in enumerate(G)}
inv = lambda g: tuple(sorted(range(4), key=lambda i: g[i])); mul = lambda g, h: tuple(g[h[i]] for i in range(4))
GI = [[idx[mul(inv(g), h)] for h in G] for g in G]
def Wmat(w): return np.array([[w[GI[i][j]] for j in range(24)] for i in range(24)])
x = sp.symbols('x'); random.seed(1)
for trial in range(3):
    w = [random.randint(-2, 2) if random.random() < 0.3 else 0 for _ in range(24)]
    f = sp.Matrix(Wmat(w).tolist()).charpoly(x).as_expr()
    degs = sorted(sp.Poly(fa, x).degree() for fa, m in sp.factor_list(f)[1] for _ in range(m))
    print('kernel', w, '\n  irreducible factor degrees:', degs, ' max', max(degs))
th = 1.324717957244746; target = th ** 1.5; best = []
for trial in range(20000):
    supp = random.sample(range(24), random.randint(1, 4)); w = [0] * 24
    for s in supp: w[s] = random.choice([-1, 1])
    ev = np.linalg.eigvals(Wmat(w)); r = max(abs(ev))
    if r > 1 + 1e-3: best.append((r ** 3, tuple(w)))   # float filter only; exact check below
best.sort(); print('theta^(3/2) =', target); seen = set(); exact = []
for r3, w in best:                       # exact: house of the non-cyclotomic irreducible factors of charpoly(W)
    if len(exact) >= 6: break
    f = sp.Matrix(Wmat(w).tolist()).charpoly(x).as_expr(); hs = []
    for fa, m in sp.factor_list(f)[1]:
        P = sp.Poly(fa, x); rts = [abs(complex(z)) for z in P.nroots(n=30)]
        if max(rts) > 1 + 1e-12: hs.append((max(rts) ** 3, P.degree(), str(fa)))   # Kronecker: house 1 <=> cyclotomic or x
    if hs and max(hs)[2] not in seen:
        top = max(hs); seen.add(top[2]); exact.append(top); print('rho^3 = %.6f  top factor (deg %d): %s' % top)
print('min rho^3 / theta^(3/2) =', min(exact)[0] / target)
