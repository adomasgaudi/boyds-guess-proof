# Lean agent A: recursion step k with the coefficients c_j kept as ATOMS (so ring never multiplies two large
# polynomials inside one proof); the products c_(k-j) * J_j are pre-expanded in separate modules SchMQk_j, each
# stated for an atom c with hc : c = poly.
import sys, sympy as sp
M = int(sys.argv[1]); K = int(sys.argv[2]); D = sys.argv[3]
g = sp.symbols('g0:%d' % (M + 1)); u = g[0]
f = {}
for j in range(M, -1, -1):
    f[(j, 0)] = g[j]
    for n in range(1, M - j + 1):
        conv = sum(f[(j, i)] * f[(j + 1, n - 1 - i)] for i in range(n))
        f[(j, n)] = sp.expand(f[(j + 1, n - 1)] - g[j] * conv)
c = [f[(0, n)] for n in range(M + 1)]
J = {}
for n in range(1, M + 1):
    J[n] = sp.expand(n * u ** (n - 1) * c[n] - sum(u ** (n - 1 - j) * J[j] * c[n - j] for j in range(1, n)))
def L(e):
    s = str(sp.expand(e)).replace('**', '^')
    for i in range(M, -1, -1): s = s.replace('g%d' % i, 'γ%d' % i)
    return s
gam = ['γ%d' % i for i in range(M + 1)]; Iv = ['I%d' % n for n in range(1, K + 1)]; cv = ['c%d' % n for n in range(1, K + 1)]
head = ['import Mathlib.Tactic.LinearCombination', 'import Mathlib.Tactic.Ring', 'import Mathlib.Data.Real.Basic']
opts = ['', 'set_option maxHeartbeats 40000000', 'set_option maxRecDepth 200000', '', 'namespace BoydF345A.SchurAlgebra%d' % M, '']
pre = 'GodelMonodromy.BoydF345A.'
for jj in range(1, K):
    out = ['/- Lean agent A (gen_step_atoms.py): c_%d · J_%d expanded, c an atom, m = %d. -/' % (K - jj, jj, M)] + head + opts
    out.append('theorem prodq_%d_%d (%s c : ℝ) (hc : c = %s) : c * (%s) = %s := by' % (K, jj, ' '.join(gam), L(c[K - jj]), L(J[jj]), L(sp.expand(c[K - jj] * J[jj]))))
    out.append('  subst c'); out.append('  ring')
    out += ['', 'end BoydF345A.SchurAlgebra%d' % M]
    open('%s/Sch%dQ%d_%d.lean' % (D, M, K, jj), 'w', encoding='utf-8').write('\n'.join(out) + '\n')
out = ['/- Lean agent A (gen_step_atoms.py): recursion step k = %d with atoms c_j, m = %d. -/' % (K, M)] + head
out += ['import %sSch%dQ%d_%d' % (pre, M, K, jj) for jj in range(1, K)] + opts
out.append('/-- step %d of the log-derivative recursion, coefficients as atoms. -/' % K)
out.append('theorem jstepA_%d (%s %s %s : ℝ)' % (K, ' '.join(gam), ' '.join(Iv), ' '.join(cv)))
for k in range(1, K + 1): out.append('    (hc%d : c%d = %s)' % (k, k, L(c[k])))
for j in range(1, K): out.append('    (hJ%d : γ0^%d * I%d = %s)' % (j, j, j, L(J[j])))
rhs = ' + '.join('I%d * %s' % (jj, ('c%d' % (K - jj)) if K - jj > 0 else 'γ0') for jj in range(1, K + 1))
out.append('    (hr%d : (%d : ℝ) * c%d = %s)' % (K, K, K, rhs))
out.append('    : γ0^%d * I%d = %s := by' % (K, K, L(J[K])))
for jj in range(1, K): out.append('  have q%d := prodq_%d_%d %s c%d hc%d' % (jj, K, jj, ' '.join(gam), K - jj, K - jj))
comb = ['(-γ0^%d) * hr%d' % (K - 1, K)] + ['(-(γ0^%d) * c%d) * hJ%d' % (K - 1 - jj, K - jj, jj) for jj in range(1, K)] \
     + ['(-(γ0^%d)) * q%d' % (K - 1 - jj, jj) for jj in range(1, K)] + ['(%d * γ0^%d) * hc%d' % (K, K - 1, K)]
out.append('  linear_combination %s' % ' + '.join(comb))
out += ['', 'end BoydF345A.SchurAlgebra%d' % M]
open('%s/Sch%dStepA%d.lean' % (D, M, K), 'w', encoding='utf-8').write('\n'.join(out) + '\n')
print('ok')
