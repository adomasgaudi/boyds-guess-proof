Status: EXPLANATION ONLY (agent GAS, k = 4, 12 Dec 2026). AI-only, unrefereed. No new computations: every number below is taken from ../K4-GAS.md and the files it cites. The diagrams were drawn from those logged numbers; the drawing script computes nothing new.

Diagrams: GAS-atoms.svg (the extremal measure and its z^4 image), GAS-constraints.svg (what each arithmetic constraint buys), GAS-why.svg (one-body against two-body inputs, and what is needed).
Labels: [P] proved here on paper (sketch, unrefereed), [N] float computation, [H] heuristic, [C] checkable conjecture, [A] analogy.

Named constants:
- theta: the real root of x^3 = x + 1.
- L_B = (3/2) log theta.
- Total margin delta_inf = 1 - theta^(-1/2).
- tau = L0/d: the mass of one root in the dual LP.
- R1 = e^(L0/d): the outer radius at the top.

## 1. Goal (plain language first)

To prove Boyd's guess for k = 4 at a degree d, the row m = 4 of the final inequality must hold at every x up to the top x0 = L0 (1 - 4/d):

  T_4(d) := (2 m sinh x + Schur remainder + B_4)/m < 1,   m = 4.

B_4 is the value of the certificate LP: Smyth-type auxiliary functions with keys log|Phi_q|.

With zero remainder, at x0 = top [N, K4-GAS sec. 0]:

| d | 2 sinh x0 | B_4 | T_4 | drop of T_4 needed to reach 0.993 |
|---|---|---|---|---|
| 32 | 0.7550 | 1.0107 | 1.0077 | 0.0147 |
| 36 | 0.7676 | 0.9391 | 1.0023 | 0.0093 |
| 41 | 0.7800 | 0.8667 | 0.9967 | 0.0037 (plus 0.006 lost to rationalisation, so about 0.01 in practice) |

0.993 is the playbook's working threshold; it leaves room for the rationalisation loss.

My assignment (clusters 6 and 7: log-gas, Coulomb gas, stability) was to find an arithmetic property of real integer polynomials that the LP's worst-case ("extremal") measure violates, and to measure how much imposing it would lower B_4.

## 2. Why the extremal measures cluster (GAS-atoms.svg)

Plain language. The LP sees a polynomial only through its roots, each smeared into a measure of mass tau. It sees integrality only through the numbers Res(P, Phi_q) >= 1. The worst "fake polynomial" it cannot exclude puts its outer mass on 23 points (plus conjugates). Those points are not where real roots would be forced to sit: they are where the optimal certificate touches its bound.

Mathematics.
- **Vertex support [P, standard LP].** A basic optimal solution has at most (#active constraints + #mass constraints) points of support. At (4, 4, 41) there are 26 active keys and 4 mass constraints, so at most 30 atoms. 28 were found (23 outer, 3 on |z| = 1 inside, 1 on |z| = r2, 1 negligible).
- **Clustering is forced on the whole optimal face, not only at a vertex [P].** By complementary slackness every optimal measure lives on the contact set {theta : t1(theta) + W(R1 e^(i theta)) = a + lam} of an optimal certificate W. That set is finite. Within the face only the masses move (0.01 to 4.00 root units per atom); the positions do not.
- **The clusters are a z^4 pull-back [N].** Rotating the atoms by pi/2 maps them almost onto each other: 0.049 -> 0.549, 0.134 -> 0.631, 0.189 -> 0.689, 0.221 -> 0.721, 0.279 -> 0.779, 0.309 -> 0.811, 0.368 -> 0.866, 0.414 -> 0.914 (units of pi). Under z -> z^4 the 23 atoms merge pairwise into about 12 image points (right panel). The images avoid the low-order roots of unity and lean toward the peak of the objective at 4 theta = pi.
  - So the worst case is a k = 1 configuration pulled back by z^4. That is exactly the mechanism of Boyd's extremal x^12 + x^8 - 1 = (x^3 + x^2 - 1) composed with x^4. On that polynomial our unit-charge model recovers his 4 root pairs exactly (B_4 model 1.71561 at grid size 200, against the true 1.72064; the difference is grid loss).
- **Reading.** The LP is the "mean-field" (continuum) limit of a log-gas whose only interactions are the one-body potentials log|Phi_q|. Its optimum is a crystal of 23 sites with pull-back symmetry. No repulsion between roots is in the model, so nothing stops several roots from sharing a site.

## 3. Why each arithmetic constraint gives so little (GAS-constraints.svg, GAS-why.svg)

The m = 4 term must drop by 0.0037 (by about 0.01 once rationalisation is counted).

| idea | result (drop of B_4 / of T_4 at d = 41) | mechanism of failure | status / file |
|---|---|---|---|
| Unit charges: each root has mass exactly tau, so counts are integers | certified <= 0.002 / <= 0.0005 after 450 s of branch and bound (dual bound 0.86467). Best integer point 0.731, so the true gap lies anywhere in [0, 0.034] of T_4 | [P] Every Smyth certificate bounds a sum over roots of ONE function. The Lagrangian dual of the unit-charge problem is therefore exactly the LP: put all roots at the argmax. Only enumeration (case splits on counts per arc) can use integrality, and that is a search, not a certificate. | P + N, k4GAS_q.py, k4GAS_lns.py |
| Inner roots as genuine points, \|P(0)\| = 1 | 0.006 / 0.0014 (0.007 at d = 36, 0.008 at d = 32) | A real gain, but it is the same mechanism as the inner-root confinement of f9_TILT (0.010). Most likely not additive. | N, k4GAS_milp.py (ptsl) |
| Adapted integer keys Res(P, Q), Q found by LLL to be small on the atoms, deg <= 40 | 0 / 0 | No Q violates the measure. The region where the potential of the measure is negative is a union of small arcs of capacity < 1 (Fekete-Szego), so integer Q of moderate degree cannot put enough conjugates there [H]. | N, k4GAS_lll*.py |
| p-adic congruences among Res(P, Phi_q); Newton polygon | 0 / 0 | [P] The binding pattern is "every active resultant = 1". That pattern satisfies every congruence r_(p^a q') ≡ r_(q')^(phi(p^a)) (mod p). \|P(0)\| = 1 makes the Newton polygons flat. | P sketch |
| Power sums S_j in Z; Hankel / Toeplitz minors | 0 / 0 | [P sketch] The 4 inner roots absorb 3 conditions, and the swept-measure LP has hundreds of free masses. Hankel minors are integers that may vanish, so they give no lower bound below the discriminant. | P sketch |
| Discriminant, Res(P, P*) (earlier work) | 0 / 0 | A cluster of roots costs only about log(R1 - 1) per pair against a budget of about d log d (fp_IDEAS). | N, fp_*.py |
| Rotated self-resultants Res(P(z), P(omega z)), q = 2, 4 | <= 0.01 / <= 0.0025 (Frank-Wolfe upper bound on the drop; not run at d = 36, 32) | [P] The only input that is violated by the WHOLE optimal face; it is the 2-body form of the pull-back test (details below). But the face holds a measure with E_2 + E_4 >= 0 within 0.01 of the optimum. | P + N, k4GAS_rot*.py |

How the rotated self-resultants work [P]:
- For omega a primitive q-th root of unity and P irreducible, P not of the form Q(z^q):

  E_q = sum over primitive omega, sum over i, j of log|alpha_i - omega alpha_j| >= 0.

- In Fourier form this penalises the Weyl-sum energy on frequencies that are multiples of q. That is exactly the "almost invariant under z -> iz" structure of section 2.
- Why it is still weak: the energy budget, about N^2 log R1 + (N/4) log 4 with N = 37 outer roots, is comparable to the energy the near-pull-back clusters need. Moving the atoms slightly off exact 4-fold symmetry pays for it with little loss of the objective.

The common reason, in one paragraph (a mathematician's version). Every arithmetic constraint we can feed to a linear certificate has the form sum over roots of f(alpha) >= 0. Then the LP's dual is a measure problem with one-body potentials. Its extremals are atomic on the contact set and blind to how many roots share an atom. Two-body constraints (discriminant, Res(P, P*), Res(P(z), P(omega z))) do see the atoms. But their energy budget is O(N^2 log R1 + N), with N log R1 = x0 = O(1). That is the same order as the energy of a configuration in which each of the roughly 12 pull-back sites is split into a few roots slightly off the 4-fold symmetric positions. So each two-body constraint removes only an O(1/N)-thin slice of the optimal face. INSIGHT-B section 3 gives the matching scale: both the cyclotomic certificate and energy arguments are Erdos-Turan bounds at rate sqrt(log d / d), so they are largely redundant with each other.

## 4. What new kind of arithmetic input would be needed (GAS-why.svg, blue box)

Requirements, read off from the failures:
1. **Not one-body.** One-body inputs are powerless against clustering: section 3, row 1.
2. **It must detect near-invariance of the whole root set under z -> i z at angular scale about 1/k.** Not pairwise coincidences (the discriminant), which are cheap.
3. **It must spare exact pull-backs P = Q(z^4) and Q(z^2).** Those are legitimate and are handled by the k = 1 and k = 2 results [C: to be checked against the exact statements].
4. **Its budget must not grow like d log d.** Res(P, P*) and E_q avoid the diagonal; the discriminant does not.

Candidates, ranked:

| # | idea | expected drop of T_4 at d = 41 | cost | what would kill it |
|---|---|---|---|---|
| 1 | Convex consequence of disc + E_2 + E_4: sum_j (\|W(4j)\|^2 - N)/(4j) <= N^2 log R1 + (N/4) log 4 + inner terms, as an SOCP constraint in the dual | 0.001-0.0025 [H] (B_4: 0.005-0.01) | about 1-2 agent h, under 1 CPU h, once computing is allowed again | an optimal SOCP measure with the constraint and value within 0.005 of 0.8667 (as already seen for Res(P, P*)) |
| 2 | Higher Galois norms of many-body resultants, e.g. Res over z of P(z) and prod_j P(omega^j z), or resultants of P with its Graeffe image P_4(z^4) = prod_omega P(omega z) | unknown [C] | paper first, about 2 agent h | if it reduces to a sum of the E_q (likely by multiplicativity), it gives nothing new |
| 3 | Equidistribution at scale 1/k with explicit constants (keyword cluster 3, other agents) | the only route to a range result | research-level | no explicit constant small enough at d about 40 |
| 4 | Enumerating unit-charge counts per arc (branch and bound, made rigorous) | up to 0.034 in principle | at least the cost of the exact search (d = 34: about 20-30 CPU h) | B&B bound already moves only 0.002 in 450 s |

My honest ranking: none of these reaches d = 41 on its own. Item 1 is the cheapest real test and complements confinement.

## 5. Honest risks in our own claims
- **Grid effects.** All LPs and MILPs use 300-400 angles. Point-grid MILPs are not strict relaxations (Boyd test: 0.005 grid loss at grid size 200). The "drop" numbers could be off by the same order (about 0.005 in B_4).
- **Frank-Wolfe on a non-concave quadratic.** It finds feasible measures (an upper bound on the drop) but can miss better ones. E_2 and E_4 were tested only as a sum, not jointly as two separate constraints, so the true drop could be somewhat larger than 0.01 in B_4.
- **LLL is a heuristic search.** "No violated key" is not a proof that none exists of degree <= 40.
- **Inner roots in the two-body tests are the LP's swept atoms**, not genuine points. Validity relies on subharmonicity in each variable (sketch, unrefereed).
- **The pull-back exclusion** (P = Q(z^2), Q(z^4)) depends on the exact statements of the k = 1, 2 results; not checked.
- **2 sinh x0 values** are my hand evaluations at x0 = L_B (1 - 4/d); they agree with the brief's 0.781 at d = 41 to the stated digits.
- **The p-adic and Hankel arguments** are sketches. A clever combination of congruences across many q could in principle exclude the "all ones" pattern only together with other information; I did not find one.
