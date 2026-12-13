# c1_energy_data.py (FLOAT, mpmath 50 digits).  Coulomb (log-gas) energies of real small-house polynomials vs the
# circular beta-ensemble.  For a root set A (size n):  S(A) = sum_{i != j} log|a_i - a_j|;  Fekete on the unit circle: n log n.
#   e_full(P) = (d log d - log|Disc P|)/d                      (|Disc| >= 1  <=>  e_full <= log d)
#   e_out(P)  = (N log N - S(outer roots))/N, N = #outer       (the quantity the certificate-LP energy cut sees)
#   e_ang(P)  = same with outer roots projected to the circle  (pure angular log-gas energy)
# CbetaE (n points, Haar-normalised):  E[S] = n[psi(1+beta n/2) - psi(1+beta/2)]  (Selberg/Morris integral),
#   so E[e] = log n - psi(1+beta n/2) + psi(1+beta/2) -> psi(1+beta/2) - log(beta/2)  (order 1, NO log n).
import csv, sys, mpmath as mp, numpy as np
mp.mp.dps = 50
def roots(coefs):
    return [complex(r) for r in mp.polyroots([int(c) for c in coefs], maxsteps=400, extraprec=400)]
def S(A):
    A = np.array(A); D = np.abs(A[:, None] - A[None, :]); np.fill_diagonal(D, 1.0); return float(np.sum(np.log(D)))
def energies(R):
    d = len(R); out = [a for a in R if abs(a) > 1]; N = len(out)
    ef = (d * np.log(d) - S(R)) / d
    eo = (N * np.log(N) - S(out)) / N
    ea = (N * np.log(N) - S([a / abs(a) for a in out])) / N
    return ef, eo, ea, N
def cbe(beta, n):
    return float(mp.log(n) - mp.digamma(1 + beta * n / 2) + mp.digamma(1 + beta / 2))
if __name__ == "__main__":
    print('CbetaE expected e (n=40 / n->inf):', ', '.join('beta=%g: %.3f/%.3f' % (b, cbe(b, 40), float(mp.digamma(1 + b / 2) - mp.log(b / 2))) for b in [1, 2, 4, 10, 20]))
    th = 1.3247179572447460
    print('\nBoyd family x^(3k)+x^(2k)-1 (exact pull-back of w^3+w^2-1):')
    w = roots([1, 1, 0, -1])
    for k in [1, 2, 3, 4, 5, 6, 8, 10, 13, 20]:
        R = [complex(np.exp((np.log(abs(c)) + 1j * (np.angle(c) + 2 * np.pi * j)) / k)) for c in w for j in range(k)]
        ef, eo, ea, N = energies(R)
        print('  k %2d d %3d  e_full %.4f  e_out %.4f  e_ang %.4f   (log d = %.3f)' % (k, 3 * k, ef, eo, ea, np.log(3 * k)))
    print('\nSelmer x^n - x - 1:')
    for n in [5, 10, 20, 41, 60]:
        ef, eo, ea, N = energies(roots([1] + [0] * (n - 2) + [-1, -1]))
        print('  d %3d  e_full %.4f  e_out %.4f  e_ang %.4f  (house^d %.3f)' % (n, ef, eo, ea, 0))
    rows = [r for r in csv.DictReader(open(sys.argv[1]))]
    res = []
    for r in rows:
        if r['reciprocal'] != '0': continue
        c = r['coefficients_leading_first'].split(); d = int(r['d'])
        if d < 4: continue
        ef, eo, ea, N = energies(roots(c))
        res.append((d, float(r['G']), int(r['k_inside']), ef, eo, ea, ' '.join(c)))
    res = np.array(res, dtype=object)
    print('\nAll non-reciprocal units with G <= 2.1 from search/small_G.csv: %d polynomials, d = %d..%d' % (len(res), min(res[:, 0]), max(res[:, 0])))
    for name, col in [('e_full', 3), ('e_out', 4), ('e_ang', 5)]:
        v = res[:, col].astype(float); i = int(np.argmax(v)); j = int(np.argmin(v))
        print('  %-6s  max %.4f (d %d, G %.4f, k %d: %s)   min %.4f   median %.4f' % (name, v[i], res[i, 0], res[i, 1], res[i, 2], res[i, 6], v[j], np.median(v)))
    print('  per degree, max e_out / max e_ang:')
    for d in sorted(set(res[:, 0])):
        s = res[res[:, 0] == d]
        print('   d %2d  n %3d  max e_full %.3f  max e_out %.3f  max e_ang %.3f' % (d, len(s), max(s[:, 3]), max(s[:, 4]), max(s[:, 5])))
    np.save('c1_rows.npy', res, allow_pickle=True)
