r"""BOYD-N2 section 8 sanity check [Computed]: the Schur prune must never fire on a genuine unit.
Genuine non-reciprocal units with j = 2 (reversals of Garth's complex Pisot table, and irreducible factors of z^n + Q with
two inside roots): build g = P/P*, give schur_prune the TRUE tail energies, and check it returns False at every depth."""
import importlib.util, math, os
import numpy as np, flint
from fractions import Fraction as Fr
os.environ.setdefault("TSPLIT", "19/20")
spec = importlib.util.spec_from_file_location("c", "boyd-n2-certify.py")
C = importlib.util.module_from_spec(spec); spec.loader.exec_module(C)
RS = [Fr(x) for x in ("0.6", "0.8", "0.9", "0.95", "0.97")]

def gseries(Palpha, MT):
    if Palpha[-1] < 0: Palpha = [-x for x in Palpha]
    Pstar = Palpha[::-1]
    sg = 1 if Pstar[0] == 1 else -1
    Pstar = [sg * x for x in Pstar]; Palpha = [sg * x for x in Palpha]
    g = [0] * MT
    for m in range(MT):
        s_ = Palpha[m] if m < len(Palpha) else 0
        for i in range(1, min(m, len(Pstar) - 1) + 1): s_ -= Pstar[i] * g[m - i]
        g[m] = s_
    if g[0] == -1: g = [-x for x in g]
    return g

garth = [[1, 0, -1, 1], [1, 0, -1, 0, 0, 0, 1], [1, -1, 0, 1, -1, 1], [1, 1, 0, -1, -1, 0, 1], [1, 0, -1, 0, 0, -1],
         [1, 0, 0, 0, 0, 0, -1, 1], [1, 0, 0, 0, 0, 0, -1, 0, -1], [1, 0, 0, 0, 0, -1, 1], [1, 0, 0, -1, 1], [1, 1, 0, 0, 1]]
units = [Pg[::-1] for Pg in garth]
for Q in ([1, 0, -1, 0, -1], [1, 0, 0, 0, 0, 0, -1, 0, -1]):
    for n in (20, 30):
        co = Q + [0] * (n + 1 - len(Q)); co[n] += 1
        _, fac = flint.fmpz_poly(co).factor()
        for f, e in fac:
            cs = [int(x) for x in f.coeffs()]
            if cs != cs[::-1] and cs != [-x for x in cs[::-1]] and len(cs) > 6: units.append(cs)
fires = 0; tested = 0
for P in units:
    rts = np.roots(P[::-1]); ins = [z for z in rts if abs(z) < 1]
    if len(ins) != 2: continue
    g = gseries(P, 4000)
    for depth in (12, 16, 24, 32, 40):
        G = g[:depth + 1]
        if max(abs(x) for x in G) > 10 ** 6: break
        taus = []
        for r in RS:
            t = sum(Fr(x * x) * r ** (2 * k) for k, x in enumerate(g[:600]) if k > depth and abs(x) < 10 ** 30)
            taus.append(t * Fr(11, 10) + Fr(1, 10 ** 9))
        for case in ("A", "B"):
            tested += 1
            if C._schur_prune(G, depth, taus, RS, 2, case):
                inside = sorted(abs(z) for z in ins)
                real_case = "A" if inside[1] < 0.95 else "B"
                prod = inside[0] * inside[1]
                inwin = float(C.PMIN) < prod <= float(C.PMAX)
                if case == real_case and inwin:
                    fires += 1
                    print("  FALSE PRUNE:", P, depth, case)
print("(prunes of units whose inside-root product lies outside the violator window (e^-B0, 1/theta0] are legitimate)")
print(f"tested {tested} (unit, depth, case) triples; false prunes in the unit's own case: {fires}")

# Part 2: the Toeplitz test alone (no window), at the TRUE inside roots (tiny balls), must never fire on a genuine unit.
bad = 0; cnt = 0
for P in units:
    rts = np.roots(P[::-1]); ins = [z for z in rts if abs(z) < 1]
    if len(ins) != 2: continue
    g = gseries(P, 400)
    balls = [C.acb(C.arb(repr(float(z.real)), "1e-12"), C.arb(repr(float(z.imag)), "1e-12")) for z in ins]
    for depth in (8, 16, 24, 40):
        G = g[:depth + 1]
        cnt += 1
        if C.toeplitz_violation(G, balls, depth):
            bad += 1; print("  TOEPLITZ FIRED on genuine unit:", P, depth)
print(f"Toeplitz test at true roots: {cnt} cases, fired {bad} times (must be 0)")
