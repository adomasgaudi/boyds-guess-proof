"""Referee's own solver (independent of recip2_code/comb.py and of LOCAL's boyd-recip-tw.py). AI-only, floating point.
Nystrom / Chebyshev collocation for logarithmic potentials on a union of analytic pieces z_p(t), t in [-1,1]
(density = rho(t)/sqrt(1-t^2) dt on each piece).
 two_pole(pieces): U = int log|z-t| dmu - log|z| + C = 0 on E, mu(E) = 2.  gamma = -C = log(2 cap J(E)) for E invariant
                   under z -> 1/conj(z)  (U = g(J(z)); no use of the identity gamma = gamma_D + 2 log cap S).
 one_pole(pieces): equilibrium problem, returns log cap and the densities.
"""
import numpy as np
TP = 2*np.pi
def nodes(N): return np.cos((2*np.arange(N)+1)*np.pi/(2*N))
_LM = {}
def logmat(N):
    if N not in _LM:
        th = (2*np.arange(N)+1)*np.pi/(2*N); M = np.full((N, N), -np.log(2.0))
        for m in range(1, N):
            T = np.cos(m*th); M -= (2.0/m)*np.outer(T, T)
        _LM[N] = M*np.pi/N
    return _LM[N]
class Slit:   # z = e^{i phi} exp(a + b t)
    def __init__(s, phi, lo, hi): s.phi, s.a, s.b = phi, (lo+hi)/2, (hi-lo)/2
    def z(s, t): return np.exp(1j*s.phi + s.a + s.b*t)
    def dz(s, t): return abs(s.b)*np.exp(s.a + s.b*t)
class Arc:    # z = exp(i(mid + h t))
    def __init__(s, t0, t1): s.mid, s.h = (t0+t1)/2, (t1-t0)/2
    def z(s, t): return np.exp(1j*(s.mid + s.h*t))
    def dz(s, t): return abs(s.h)*np.ones_like(t)
def assemble(pieces, N):
    t = nodes(N); n = len(pieces); Z = np.concatenate([p.z(t) for p in pieces])
    D = np.abs(Z[:, None] - Z[None, :]); np.fill_diagonal(D, 1.0)
    A = (np.pi/N)*np.log(D)
    LM = logmat(N); dt = np.abs(t[:, None] - t[None, :]); np.fill_diagonal(dt, 1.0)
    for i, p in enumerate(pieces):
        sl = slice(i*N, (i+1)*N); z = Z[sl]; d = np.abs(z[:, None] - z[None, :]); np.fill_diagonal(d, 1.0)
        R = np.log(d/dt); np.fill_diagonal(R, np.log(p.dz(t)))
        A[sl, sl] = LM + (np.pi/N)*R
    return A, Z
def solve(pieces, N, two):
    A, Z = assemble(pieces, N); n = len(Z)
    B = np.zeros((n+1, n+1)); B[:n, :n] = A; B[:n, n] = 1.0; B[n, :n] = np.pi/N
    rhs = np.zeros(n+1); rhs[n] = 2.0 if two else 1.0
    if two: rhs[:n] = np.log(np.abs(Z))
    x = np.linalg.solve(B, rhs)
    return -x[n], x[:n].reshape(len(pieces), N)
def two_pole(pieces, N=16): return solve(pieces, N, True)[0]          # gamma
def one_pole(pieces, N=16): return solve(pieces, N, False)            # (log cap, rho)
def mass(rho, ta=-1.0, tb=1.0):
    """int_{ta}^{tb} rho(t)/sqrt(1-t^2) dt for the Chebyshev interpolant of rho (node values)."""
    N = len(rho); th = (2*np.arange(N)+1)*np.pi/(2*N); a, b = np.arccos(np.clip(tb, -1, 1)), np.arccos(np.clip(ta, -1, 1))
    out = np.mean(rho)*(b - a)
    for m in range(1, N):
        cm = (2.0/N)*np.sum(rho*np.cos(m*th)); out += cm*(np.sin(m*b) - np.sin(m*a))/m
    return out
# ---------------------------------------------------------------- configurations
def clean_needles(needles, tol=1e-9):
    """merge needles standing at the same angle (keep the longer)."""
    out = []
    for phi, L in sorted((np.mod(p, TP), L) for p, L in needles):
        if out and abs(phi - out[-1][0]) < tol: out[-1] = (out[-1][0], max(L, out[-1][1]))
        else: out.append((phi, L))
    if len(out) > 1 and abs(out[0][0] + TP - out[-1][0]) < tol: out[0] = (out[0][0], max(out[0][1], out[-1][1])); out.pop()
    return out
def two_systems(switch):
    th = sorted(np.mod(switch, TP)); m = len(th); assert m % 2 == 0
    A = [(th[i], th[i+1]) for i in range(0, m, 2)]
    B = [(th[i], th[i+1]) for i in range(1, m-1, 2)] + ([(th[-1], th[0] + TP)] if m else [])
    return A, B
def inarc(phi, arcs, tol=1e-12):
    for a, b in arcs:
        x = a + np.mod(phi - a, TP)
        if a + tol < x < b - tol: return (a, b, x)
    return None
def build_E(needles, arcs):
    """pieces of E = slits [e^{-L}, e^{L}] e^{i phi} + Dirichlet arcs; arcs and slits are split where they cross."""
    pieces = []; cuts = {i: [] for i in range(len(arcs))}
    for phi, L in needles:
        hit = inarc(phi, arcs)
        if hit is None: pieces.append(Slit(phi, -L, L))
        else:
            pieces += [Slit(phi, 0.0, L), Slit(phi, -L, 0.0)]
            cuts[[i for i, (a, b) in enumerate(arcs) if (a, b) == hit[:2]][0]].append(hit[2])
    for i, (a, b) in enumerate(arcs):
        pts = [a] + sorted(cuts[i]) + [b]
        pieces += [Arc(pts[j], pts[j+1]) for j in range(len(pts)-1)]
    return pieces
def gammas(needles, switch, N=16):
    needles = clean_needles(needles)
    if len(switch) == 0: return (two_pole(build_E(needles, []), N),)
    A, B = two_systems(switch)
    return two_pole(build_E(needles, A), N), two_pole(build_E(needles, B), N)
def cap_arcs(arcs, N=24):
    arcs = [(a, b) for a, b in arcs if b - a > 1e-12]
    return float(np.exp(one_pole([Arc(a, b) for a, b in arcs], N)[0]))
def uniformise(needles, switch, N=24):
    """All-Dirichlet problem on K_D = closed disc + needles.  Returns gamma_D, omega_N and, for each cut system,
    the image set S_i on the uniformised circle (list of arcs, angles), its number of gaps J_i and gap measure a_i."""
    needles = clean_needles(needles); n = len(needles); assert n >= 1
    feet = [p for p, L in needles]
    pieces = [Slit(p, 0.0, L) for p, L in needles] + [Arc(feet[k], feet[(k+1) % n] + (TP if k == n-1 else 0.0)) for k in range(n)]
    lc, rho = one_pole(pieces, N)
    omn = [mass(rho[k]) for k in range(n)]
    def hm_between(k, x0, x1):          # harmonic measure of the part [x0,x1] (angles) of circle arc k
        p = pieces[n+k]; return mass(rho[n+k], (x0 - p.mid)/p.h, (x1 - p.mid)/p.h)
    out = dict(gammaD=lc, omN=float(sum(omn)), needle_hm=omn)
    if len(switch) == 0: systems = [[]]
    else: systems = list(two_systems(switch))
    res = []
    for arcs in systems:
        S = []; pos = 0.0     # walk: needle 0, arc 0, needle 1, arc 1, ...
        for k in range(n):
            S.append((pos, pos + TP*omn[k])); pos += TP*omn[k]
            a0 = feet[k]; a1 = pieces[n+k].mid + pieces[n+k].h
            # Dirichlet parts of circle arc k
            for (a, b) in arcs:
                for sh in (-TP, 0.0, TP):
                    lo, hi = max(a + sh, a0), min(b + sh, a1)
                    if hi > lo + 1e-13:
                        S.append((pos + TP*hm_between(k, a0, lo), pos + TP*hm_between(k, a0, hi)))
            pos += TP*hm_between(k, a0, a1)
        tot = pos
        S.sort(); M = [list(S[0])]
        for a, b in S[1:]:
            if a <= M[-1][1] + 1e-9: M[-1][1] = max(M[-1][1], b)
            else: M.append([a, b])
        if len(M) > 1 and M[0][0] + tot - M[-1][1] < 1e-9: M[0][0] = M[-1][0] - tot; M.pop()
        covered = sum(b - a for a, b in M)
        J = len(M) if (tot - covered) > 1e-9 else 0
        res.append(dict(S=[(a*TP/tot, b*TP/tot) for a, b in M], J=J, a=1 - covered/tot))
    out['tot'] = tot/TP; out['sys'] = res
    return out
