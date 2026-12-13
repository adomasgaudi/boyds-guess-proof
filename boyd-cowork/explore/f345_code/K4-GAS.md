Status: DONE (k = 4 idea agent GAS, 12 Dec 2026, about 2 h, AI-only, float experiments only, unrefereed). Verdict: DEAD END at d = 41 by the brief's rule. No arithmetic constraint tested brings the m = 4 term below 0.993. The best new one, rotated self-resultants Res(P(z), P(omega z)), is binding on the whole optimal face but moves B_4 by at most about 0.01 (m = 4 term by at most about 0.0025). Nothing here changes a PROOF OK line.

Labels: [S] standard, [P] proved here on paper (sketch, unrefereed), [N] float computation (script named), [H] heuristic, [C] checkable conjecture, [A] analogy only.
Scripts (all float, new; one process at a time): k4GAS_dual.py, k4GAS_milp.py, k4GAS_q.py, k4GAS_lns.py, k4GAS_boyd.py, k4GAS_lll.py, k4GAS_lll_diag.py, k4GAS_rot.py, k4GAS_rotfw.py, k4GAS_slsqp.py.

## 0. Margin first (zero remainder, ideal LP at x0 = top, sig = -1, nt = 400; k4GAS_milp.py mode lpc) [N]

| d | 2 sinh x0 | B_4 (LP) | B_4/4 | m = 4 term | needed ΔB_4 for the term to reach 0.993 |
|---|---|---|---|---|---|
| 32 | 0.7550 | 1.0107 | 0.2527 | 1.0077 | 0.059 |
| 36 | 0.7676 | 0.9391 | 0.2348 | 1.0023 | 0.037 |
| 41 | 0.7800 | 0.8667 | 0.2167 | 0.9967 | 0.015 (0.020 against the brief's 0.998) |
| d -> inf | 0.8688 | -> about 0.4 (decays like sqrt(log d / d)) | | < 1 | none |

Every ΔB_4 below converts to the m = 4 term as ΔB_4 / 4.

## 1. The extremal measure, reproduced, and what it really is [N, P]

- k4GAS_dual.py (fB_dual.solve, (n, k, d) = (4, 4, 41)): dual value 0.86670. The outer measure mu1 sits on 23 atoms; most of their masses are fractional (0.07 to 2 conjugate pairs). The inner mass sits at z near 1 (1.06 tau) and near i (1.81 tau on |z| = 1, 0.90 tau on |z| = r2). [N]
- Carathéodory count [P, standard LP]: a basic optimal solution has at most (#active constraints + #mass constraints) support points. Here that is 26 active keys + 4 = 30 points, against 28 found. So "about 19-23 clumps" is the vertex structure, not a separate phenomenon.
- Complementary slackness [P]: every optimal dual measure is supported on the contact set {t1 + W = a + lam} of an optimal certificate. That set is finite, so clustering is intrinsic to the whole optimal face. Only the masses can move.
- New structural fact [N]: the atoms are almost invariant under z -> i z. Atom angles theta/pi = 0.049, 0.134, 0.189, 0.221, 0.279, 0.291, 0.309, 0.368, 0.414 have partners at +0.5: 0.549, 0.631, 0.689, 0.721, 0.779, 0.791, 0.811, 0.866, 0.914. So the fake measure is (up to the grid) a pull-back by z^4 of a k = 1 configuration. This matches INSIGHT-A's pull-back principle: the LP's worst case is Boyd's own mechanism.

## 2. Candidate arithmetic constraints, one by one

### 2.1 Unit charges (each root has mass exactly tau, at most d - k outer roots) [P + N]
The fake measure violates this: its masses are 0.07-1.8 pairs per atom.
- [P] No Smyth-type certificate can use it. Every auxiliary-function certificate, with any keys, integer or not, bounds a sum over roots of one single-root function. The unit-charge problem's Lagrangian dual is therefore exactly the LP, because a separable function under a count constraint is maximised by putting every root at the argmax. Exploiting quantisation needs a non-separable argument: pair terms, or case splits on root counts per arc (branch and bound).
- [N, k4GAS_q.py] Branch and bound (HiGHS MILP, outer roots as integer pairs on 402 grid angles, inner as in the LP, 26 active keys), 450 s: dual bound 0.86467, best integer point 0.73089. So the certifiable gain within one 9-minute run is ΔB_4 <= 0.002, i.e. a term drop <= 0.0005.
- The true unit-charge optimum lies in [0.73, 0.865]. Restricted-support LNS (k4GAS_lns.py) gave 0.60-0.72; SLSQP on genuine configurations (k4GAS_slsqp.py) did not reach feasibility. The window is open, but only enumeration could certify it.
- Tightness at Boyd's x^12 + x^8 - 1 [N, k4GAS_boyd.py]: true sig O_4 = 1.72064; LP 1.73849; unit-charge MILP 1.71561 at nt = 200, recovering exactly Boyd's 4 pairs at theta/pi = 0.19, 0.31, 0.70, 0.81. The 0.005 below truth is grid restriction: the grid MILP is not a strict relaxation; CELL = 1 makes it one, but is useless at nt <= 400.

### 2.2 Inner roots as genuine points (no balayage), with |P(0)| = 1 [N, k4GAS_milp.py mode ptsl]
|P(0)| >= 2 forces M >= 2 > top, so |P(0)| = 1 and sum log|beta| = -x0 exactly.

| d | LP (swept inner) | point-inner LP | ΔB_4 |
|---|---|---|---|
| 32 | 1.0107 | 1.0025 | 0.008 |
| 36 | 0.9391 | 0.9321 | 0.007 |
| 41 | 0.8666 | 0.8609 | 0.006 |
| 60 | 0.6966 | 0.6931 | 0.003 |

This is a term drop of 0.0014-0.002. It is the same mechanism as f9's confinement and very likely NOT additive to its 0.010. (With the inequality |P(0)| >= 1 instead of equality, the point model is weaker than the LP: 0.930.)

### 2.3 Resultants with adapted integer polynomials, all at once (column generation with LLL pricing) [N, k4GAS_lll.py, k4GAS_lll_diag.py]
- Method. LLL (python-flint) on the Gram form sum_w sigma(w) |Q(w)|^2 of the extremal measure, degrees 4-40, with two weightings and two regularisations. Degree <= 40 < d keeps gcd(P, Q) = 1 automatic.
- Result: no integer Q with int log|Q| dsigma* < 0. The best key is z itself (= |P(0)| >= 1, already active). So the LP measure passes every integer resultant test of degree <= 40 that LLL can find. ΔB_4 = 0.
- This holds although the potential U_sigma* is negative on about 40% of each circle. [H] The negative set is a union of small arcs around the atoms, of capacity < 1 (Fekete-Szego); integer keys of degree <= 40 cannot concentrate their conjugates there. This confirms nc_lp's 0.6% from the adapted side.

### 2.4 p-adic / congruences / Newton polygon [P sketch]
- r_q := Res(P, Phi_q) is > 0 for q >= 3.
- r_(p^a q') ≡ r_(q')^(phi(p^a)) (mod p) (reduce mod a prime above p, where zeta_(p^a) ≡ 1), and r_(p^a) ≡ P(1)^(phi(p^a)) (mod p).
- The binding pattern of the LP is "every active r_q = 1" (with |P(1)| = 1). It satisfies all of these congruences. So congruences never exclude it: ΔB_4 = 0.
- |P(0)| = 1 makes all roots p-adic units, so the Newton polygons are flat: no information.

### 2.5 Hankel / Toeplitz / power-sum integrality [P sketch]
- S_j in Z: the 4 inner roots (3 real degrees of freedom after |P(0)| = 1) absorb any 3 conditions. For J >= 4 conditions the outer configuration must lie in a codimension-(J - 3) set, but the swept-measure relaxation has 400 continuous masses, so the cost is nil in the LP.
- Hankel minors det(S_(i+j))_(r x r) are sums over r-subsets of squared Vandermondes, integers but possibly 0, so there is no lower bound below r = d (the discriminant, already dead).
- Toeplitz forms of power sums are not integral off the unit circle.
- ΔB_4 = 0.

### 2.6 Rotated self-resultants (new; the 2-body analogue of the cyclotomic keys) [P + N]
Statement [P]. Let omega be a primitive q-th root of unity and P irreducible, NOT of the form Q(z^q). Then P(z) and P(omega z) are coprime. N_(Q(omega)/Q) Res(P(z), P(omega z)) is a nonzero integer. Hence

  E_q := sum over primitive omega, sum over all ordered pairs (i, j) (i = j included) of log|alpha_i - omega alpha_j| >= 0.

- q = 1 is the discriminant (with a diagonal singularity); for q >= 2 there is no diagonal singularity.
- Fourier form for outer roots on one circle: E_q ≈ phi(q) N^2 log R - sum_N c_q(N) |W(N)|^2 / N, with c_q the Ramanujan sums and W(N) the Weyl sums. For q = 2 + 4, c(N) = 3 on multiples of 4 and -1 elsewhere. So the constraint taxes exactly the objective's frequency 4: it says the root set cannot be nearly invariant under z -> i z. That is precisely the structure of the fake measure (section 1).
- Validity on swept measures [P sketch]: log|a - omega b| is subharmonic in each variable, so sweeping only increases E_q.
- The excluded case P = Q(z^q) is a pull-back. For q = 4 that means k' = 1 with deg Q = d/4 <= 10; for q = 2, k' = 2 with deg Q <= 21. Both are presumably covered by the k = 1, 2 results [C: check the exact statements].

Numbers [N, k4GAS_rot.py, k4GAS_rotfw.py, d = 41, nt = 300, cell-averaged log at coincidences]:
- At the LP vertex, E_2 = E_4 = -inf, because atoms are at exactly i-rotated positions. E_2 + E_4 = -126 after cell-averaging. Res(P, P*) evaluated the same way is -99. E_3, E_6, E_8, E_12 are positive.
- Frank-Wolfe ascent of E_2 + E_4 over the face {value >= v* - eps}: the face is still violated at eps = 0.001 (-86) and eps = 0.005 (-40). A measure with E_2 + E_4 >= 0 was found at eps = 0.01 (+0.05), 0.02 (+13), and 0.05 (+43). E_4 alone is satisfiable at eps = 0.005.
- So the constraint is binding on the optimal face. Its effect is ΔB_4 <= about 0.01 (term <= 0.0025). This is a FW upper bound on the drop; the joint "E_2 >= 0 and E_4 >= 0" was not tested separately.

### 2.7 Coulomb-gas large deviations [A]
- Vandermonde volume heuristics give "about exp(-d^2 I(mu)) integer polynomials near mu". At d = 41 the o(d^2) terms dominate, and lattice-point existence cannot be inferred from volume for structured (lacunary) extremals like Boyd's family. No inequality.
- The one usable output of the gas picture is 2.1: the LP is the mean-field limit, and finite-N (unit-charge) corrections are invisible to every one-body certificate.

### 2.8 Stability / dynamics (cluster 6) [A]
Schur-Cohn and Jury inner-root counts are the Schur parameters already used in the remainder. No new inequality found.

## 3. Ranked table (test point d = 41; term = (2 m sinh x + B_m)/m with zero remainder, base 0.9967 at nt = 400, 0.998 in the brief)

| # | idea | ΔB_4 at d = 41 (36, 32) | m = 4 term at 41 | status | next step |
|---|---|---|---|---|---|
| 1 | Rotated self-resultants E_2, E_4 >= 0 (plus case split P = Q(z^2), Q(z^4)) | <= 0.01 (not run at 36, 32) | >= 0.994 | [P] lemma, [N] binding, small | Convex relaxation via "energy on multiples of 4 <= N^2 log R + (N/4) log 4" (disc + E_2 + E_4 combined) inside the LP, about 1 h |
| 2 | Inner roots as points, \|P(0)\| = 1 | 0.006 (0.007, 0.008) | 0.995 | [N], overlaps confinement | merge into the confinement lemma, nothing separate |
| 3 | Unit charges (case split on counts) | certifiable <= 0.002 in 450 s; true gap in [0, 0.13] | 0.997 | [P] invisible to any separable certificate; [N] | only by enumeration: not cheaper than the exact search |
| 4 | Adapted integer keys (LLL, deg <= 40) | 0 | 0.997 | [N] | none (dead) |
| 5 | p-adic / congruences / Newton polygon | 0 | 0.997 | [P] | none (dead) |
| 6 | Power sums / Hankel / Toeplitz | 0 | 0.997 | [P sketch] | none (dead) |
| 7 | Coulomb-gas LDP, stability readings | - | - | [A] | none |

Even summed optimistically (1 + 2 + 3), the term is about 0.992-0.994 before the 0.006 rationalisation loss, so it is not below 0.993 with margin. As d -> infinity all of these effects vanish (tau -> 0), except E_q, which scales like the Weyl-sum energy.

## 4. Single most promising next step and cost
Rotated self-resultants are the only new input that is (a) a valid arithmetic lemma, (b) violated by the entire optimal face, and (c) aimed at the pull-back structure that defines the worst case.

Next step: add the convex consequence

  sum over j >= 1 of (|W(4j)|^2 - N_out)/(4j) <= N_out^2 log R + (N_out/4) log 4 + (inner terms),

obtained by adding |disc| >= 1 to E_2 + E_4 >= 0 [P sketch, needs the inner-root terms written out], as an SOCP constraint in the dual at d = 36, 41. Cost: about 1-2 h, light compute.

Expected [H]: ΔB_4 0.005-0.01, i.e. not enough for d = 41 alone, but complementary to confinement. If it gives >= 0.02, the case split P = Q(z^2), Q(z^4) must be checked against the k = 1, 2 theorems.
