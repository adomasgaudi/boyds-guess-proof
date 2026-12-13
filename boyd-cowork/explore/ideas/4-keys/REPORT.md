Status: DONE (12 Dec 2026, ~95 min). Verdict: DEAD END for O1 at the test points. Best measured gain of any integer-key family at (4,41): 0.82% of B_4 (g 0.99649 -> 0.99471), against ~40% allowed by the Serre-type barrier. Congruence gap 0.004%, structured families 0.37% (4,41) / 1.09% (5,60, converged), rotated grids / Boyd factors never price negative. Only positive finding: no Serre obstruction at d = infinity [A], so the loss is a finite-key-degree effect.

# Idea area 4: integer keys beyond cyclotomic (Smyth / trace-problem method), attack on O1

Labels: [S] standard/literature, [C] computed here (float, not rigorous), [A] argued here on paper (AI-only, unrefereed).

## 0. Precise inequality and baseline budget [C]

Certificate lemma (BOYD-F Lemma 5, BOYD-REFEREE-F (i)-(iii)) with W = sum_q c_q log|Phi_q| + sum_j e_j log|Q_j|, Q_j in Z[x], c, e >= 0:
sig O_n <= lam x + (L0/d) max(0, a (d-k) + k w0 + w1 x - sum_j e_j log N_j),
valid when (C0) W <= min(a, w0) on |z| = 1, (C1) on EVERY radius in (1, R1] (monotonicity in r is lost for roots of Q_j off the circle), (C2) at r2, and |Res(P, Q_j)| >= N_j >= 1. Res(P, Q_j) != 0 is automatic for deg Q_j < d0. [A, same proof as BOYD-REFEREE-F; log|Q| subharmonic]

Budget at m = k with ZERO remainder: g(x) = 2 sinh x + B_k(x)/k < 1 needed; g >= 1 means dead end for any remainder.

| point | x0/top | B_k/k (cyclotomic) | 2 sinh x0 | g |
|---|---|---|---|---|
| (k,d) = (4,41) | 1.00 | 0.2172 | 0.7798 | 0.9971 |
| (4,41) | 0.90 | 0.2806 | 0.6987 | 0.9793 |
| (5,60) | 1.00 | 0.2001 | 0.7927 | 0.9928 |
| (5,60) | 0.90 | 0.2668 | 0.7101 | 0.9769 |
| d -> inf proxy (k=2, d=2000) | 1.00 | 0.0686 | 0.8679 | 0.9365 |

Zero-remainder margins are 0.003 (4,41) and 0.007 (5,60); the real remainder eats more, so a key idea must cut B_k/k by several percent to matter. Serre-type barrier for ANY integer keys (fB_dual pot3, INSIGHT-B): 0.510 vs 0.869 at (4,41), i.e. B_4/4 could drop to 0.128, g to 0.908. So duality allows a large gain; the question is whether finite-degree keys realise it.

## 1. Congruence / gap input on cyclotomic keys - DEAD END [A + C]

[A] For q >= 3, Res(P, Phi_q) = prod over conjugate pairs |P(zeta)|^2 > 0; for every prime p | q (q = q' p^a, p not dividing q'), Phi_q = Phi_q'^(p^(a-1)(p-1)) mod p, so Res(P, Phi_q) = Res(P, Phi_q')^(p^(a-1)(p-1)) = 0 or 1 mod p (Fermat). Hence Res(P, Phi_q) in {1} u [N_q, inf), N_q = least n > 1 with n mod p in {0,1} for all p | q (N_p = p for primes). Dual form: int log|Phi_q| dmu in {0} u [tau log N_q, inf). Valid on Boyd's family (case split, no loss).
[C] gap_test.py / gap_branch.py at (4,41), keys q <= 300: 22 keys have dual slack inside the forbidden gap (e.g. q = 18: 0.0023 < 0.0113), but the branch where those keys (and the active ones) take Res = 1 with free-sign weights and all others get the log N_q gain has value 0.86667 vs 0.86670: **gain <= 0.004%**. Reason: tau log N_q ~ 0.01-0.05 is tiny next to the slack scale; the extremal measure moves a hair. Dead.

## 2. Structured key families - DEAD END at (4,41) [C]

structured.py, all keys of degree < 41 (Res != 0 automatic), priced against the cyclotomic dual, 10 best per family added, 3 rounds:
- R "rotated root grids" a z^(2j) - b z^j + a (2 <= a <= 6; all roots on |z| = 1 at any rational-cosine rotation, Mahler measure a), 880 keys: best reduced cost +0.085 (> 0: never helps). The log a cost is far larger than what moving test points onto the clusters buys.
- B Boyd-family factors z^(3j) + z^(2j) - 1, reversals, z -> -z (52 keys): best reduced cost +0.022: never helps.
- T trinomials z^a +- z^b +- 1, a <= 30, non-cyclotomic factors (1686 keys, contains the Pisot x^n - x - 1): small negative reduced costs.
- S Lehmer's polynomial under z -> +-z^j (8 keys): best reduced cost -0.249 (Lehmer(z^4)).
Result: LP 0.86670 -> 0.86351, **gain 0.37%**, g 0.99649 -> 0.99569. Active new keys: Lehmer(z^4)-type and one trinomial. Same order as nc_lp.py (0.6%). Dead.

## 3. Barrier numbers and the d -> infinity limit [C + A]

- Serre-type barrier (fB_dual.py pot3: measures with nonnegative potential on all three circles, a lower bound for every certificate with ANY integer keys, by Frostman-Maria) [C]: (4,41) 0.510 vs cyclotomic 0.869 (g could fall to 0.908); (5,60) 0.560 vs 0.995 (B_5/5 0.199 -> 0.112, g 0.993 -> 0.905). At d = 2000 the pot3 LP is numerically infeasible on the 400-point grid (R1 - 1 = 2e-4 is below the grid scale), no number.
- d = infinity [A, short]: as d -> infinity with n fixed, R1 -> 1 and the inner mass k tau -> 0, so the dual is a measure of mass ~L0 on |z| = 1. For a measure on the unit circle the potential has circle-mean 0, so "potential >= 0 on the circle" forces the potential to vanish a.e., i.e. Haar measure. **So there is no Serre-type obstruction at d = infinity**: the all-integer-key barrier equals the equidistributed (ideal) value. O1 is therefore a finite-degree-key phenomenon, not a duality wall. [S, analogy only] This matches Smith's theorem for the real trace problem (auxiliary functions vs arithmetic measures) and Bilu equidistribution (height -> 0 forces Haar).
- What finite keys cost [A, heuristic]: a non-cyclotomic key Q has slack log M(Q) >= log(Lehmer) = 0.162 per unit mass on Haar (Kronecker), i.e. >= 0.068 in the LP's mass units L0; cyclotomic keys have slack 0 but test only roots of unity. The fake extremal measure is ~28 atoms (dbg2.py: 27 atoms on |z| = R1 at angles avoiding low-order roots of unity, masses 0.003-0.039, plus one inner atom at angle pi/2). To cut it robustly a key must be < 1 on neighbourhoods of all atoms in the (r, theta)-annulus, which for small-degree integer polynomials costs more than it gains (sections 2, 4).

## 4. Column generation with LLL (Wu / Flammang auxiliary-function search) - DEAD END [C]

colgen.py: solve LP -> dual measure -> Gram matrix of the measure (robust version: each atom spread over +-J grid angles and all radii of its annulus) -> LLL (python-flint) on degree-D integer vectors, IRLS reweighting, factor, keep non-cyclotomic factors -> price by int log|Q| d(dual) with the adversary's best radius per angle -> add negative-priced keys -> repeat until none.
- Plain Gram (J = 0), D = 24, 38, 64, 100: LLL finds Q with int |Q|^2 dnu/|nu| down to 0.255 (so negative log-integral at the atoms), but every one prices POSITIVE (+2.8 or more) once the atoms may move radially within (1, R1]: the keys are small at 28 points and large right next to them. Gain 0.
- Robust Gram, D = 40, J = 2: 2 negative keys, LP gain 0.00% (degenerate dual).
- Robust Gram, D = 80, J = 3: converged after 3 rounds, **LP 0.86670 -> 0.85960, gain 0.82%, g 0.99649 -> 0.99471**. Active keys are z -> z^4 images of small sparse polynomials, e.g. z^36 + z^32 - z^24 - z^20 + z^12 - z^4 - 1 (i.e. Q(z^4), Q = x^9 + x^8 - x^6 - x^5 + x^3 - x - 1) and degree-44 relatives. Keys of degree >= d0 need the finite check "P is not a factor of Q" (finitely many P).
Same order as nc_lp.py (0.6%) and section 2. Reading: the extremal fake measure is ~28 atoms (27 on |z| = R1 at angles avoiding low-order roots of unity, one inner); a key cuts it only if it is < 1 on (r, theta)-neighbourhoods of all atoms, and a small-degree integer polynomial that does this pays more in log M(Q) (>= Lehmer, Kronecker) than the cut gains; the LP then moves the atoms slightly.

## 5. Powers |Res|^alpha [A]

alpha log|Res(P, Q)| >= 0 is the same linear constraint rescaled; weights are already free nonnegative reals. No new information. Dead by definition.

## Ranked table

| # | idea | predicted / measured gain at (4,41) | (5,60) | d -> inf | status | next step |
|---|---|---|---|---|---|---|
| 1 | LLL column generation, robust Gram (Flammang/Wu keys adapted to the cluster measure) | -0.82% of B_4, g 0.9965 -> 0.9947 [C] | barrier allows g 0.993 -> 0.905; not run (CPU) | no Serre wall: all-key barrier = ideal [A] | DEAD at d <= 60 | only worth it as d -> inf with key degree growing with d; would need an Erdos-Turan-type rate for integer keys, i.e. O2 again |
| 2 | Structured families: Lehmer/Salem z^j images, trinomials (Pisot x^n - x - 1) | -0.37% [C] | -1.09%, converged (Lehmer(z^5) image the only active key), g 0.9918 -> 0.9896 [C] | - | DEAD | none |
| 3 | Congruence gap Res(P, Phi_q) in {1} u [N_q, inf) | <= 0.004% [A+C] | - | tau log N_q -> 0 | DEAD | none |
| 4 | Rotated root grids a z^2j - b z^j + a; Boyd-family factors as keys | 0 (reduced cost > 0) [C] | - | - | DEAD | none |
| 5 | Powers abs(Res)^alpha | 0 [A] | - | - | DEAD (trivial) | none |

Zero-remainder margin to beat at (4,41) is only 0.003 and every key idea moves g by < 0.002; with the true remainder g > 1 stays. Integer keys of moderate degree do not address O1. The barrier gap (0.869 vs 0.510) is real but needs information that rules out ATOMIC clusters, i.e. quadratic (discriminant / energy, INSIGHT-B item 1) or equal-mass input, not more linear keys.

## Files

keys_lp.py (LP with general keys, multi-radius (C1), duals), gap_test.py, gap_branch.py, structured.py, colgen.py, dbg_lll.py, dbg2.py; logs cg_*.log, st_*.log. All float, NOT rigorous.
