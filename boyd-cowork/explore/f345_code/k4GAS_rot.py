# K4-GAS (float): rotated self-resultants at the extremal LP measure.  For P irreducible, not a polynomial in z^q up to a
# twist, and omega a primitive q-th root of unity, N_{Q(omega)/Q} Res(P(z), P(omega z)) is a nonzero integer, i.e.
#   E_q(sigma) := sum_{omega primitive q} sum_{i,j} log|alpha_i - omega alpha_j| >= 0  (all ordered pairs, i = j included).
# Quadratic (2-body) in the root measure and, for q >= 2, without a diagonal singularity.  Evaluated on the atoms of the
# extremal measure (inner part = swept atoms: a heuristic stand-in for the 4 inner points).  Also Res(P,P*) for comparison.
import numpy as np
from math import gcd
from k4GAS_lll import setup, keyrow_cyc, solve, atoms
from flp import keyset
for d in (32, 41):
    S = setup(4, 4, d, 400); v, X = solve(S, [keyrow_cyc(S, q) for q in keyset(4)]); at = atoms(S, X)
    z = np.array([w for w, m in at]); m = np.array([m for w, m in at])
    out = []
    for q in (2, 3, 4, 5, 6, 8, 12):
        E = 0.0
        for a in range(1, q + 1):
            if gcd(a, q) != 1: continue
            om = np.exp(2j * np.pi * a / q); E += np.sum(m[:, None] * m[None, :] * np.log(np.abs(z[:, None] - om * z[None, :])))
        out.append('q=%d: %+.2f' % (q, E))
    Er = np.sum(m[:, None] * m[None, :] * np.log(np.abs(1 - z[:, None] * z[None, :])))
    print('d %d LP %.5f  rotated self-resultant energies (need >= 0):' % (d, v), ', '.join(out), '| Res(P,P*): %+.2f' % Er, flush=True)
