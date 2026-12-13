Status: NEGATIVE (fork 7, 12 Dec 2026, AI-only, about 75 minutes, one worker). A search restricted to "exactly k roots inside" is NOT meaningfully cheaper than the full Boyd-disc search for k = 4, 5. Measured on a prototype, it is far more expensive. The best structural restriction found (the case m = k, where P - eps P* = +-z^k E with E a product of cyclotomic polynomials) can save a small constant factor at most, not the factor 10^3 to 10^9 that d = 34..48 and 34..77 would need. Reasons are below. All numbers are floating-point prototypes ([N]); nothing here is a proof.

Code: `f345_code/f7_ks/` (f7_pick_check.py, f7_ksearch.py, f7_profile.py). Python, float, for node counts only.

## 1. Cost to beat

The full exact search costs about 20, 31 and 49 CPU h at d = 34, 35, 36 and grows about 1.6x per degree (coordinator's figures; consistent with the node growth 1.6 to 1.7 in BOYD-SEARCH-RIGOR.md sec. 9). The k = 4 border is now 49 (49..53 proved by fork 7, region.log 12:16), so the k = 4 window to close is 32..48:
- k = 4, d = 32..48: sum of 20 x 1.6^(d-34) is about 3.8 x 10^4 CPU h (about 4 core-years).
- k = 5, d = 32..75: d = 75 alone is about 49 x 1.6^39, roughly 4 x 10^9 CPU h. Out of reach by any constant factor.
So a k-restricted search is useful only if it cuts at least 10^3 for k = 4 (and 10^8 or more for k = 5).

## 2. Why the top-down tree cannot see k

The tree fixes a_1, a_2, ... in order. At depth j it knows only s_1..s_j, the positive power sums, i.e. positive moments of the root measure. A k-test needs to know that d - k roots lie in the annulus 1 < |z| <= R (R = theta^(3/(2d)), log R = 0.42/d) and k lie inside. Positive moments up to order j < d cannot tell a root at radius 1 - 0.01/d from one at 1 + 0.01/d. Annulus moment conditions need NEGATIVE moments s_(-n), which are the low coefficients a_d, a_(d-1), ... . The tree chooses those last, at the leaves. The same holds for:
- the index lemma (m <= k: a_i = eps a_(d-i) for i < m, and not for i = m);
- Schur-Cohn: it needs the whole polynomial;
- the Mahler-measure bound M <= theta^((3/2)(1 - k/d)) and Smyth's M >= theta: M is not a function of a prefix.
Check: Toeplitz matrices at radius 1 cannot count the roots outside. One point w with |w| > 1 already gives N - 1 negative eigenvalues in the N x N matrix (computed for |w| = 1.05, 1.3, 2; N = 3, 8, 15). So "radius-1 Toeplitz has at most k negative eigenvalues" is FALSE. Dead end.

Where the nodes are (full top-down tree, float profile `f7_profile.py`; nodes per depth j = 1..d+1):
- d = 10: 1, 11, 80, 334, 913, 1858, 2961, 3937, 4439, 4414, 1707 (total 20,655; the exact search gives 18,948)
- d = 14: 1, 15, 149, 835, 3039, 8098, 16848, 28579, 40620, 50114, 54187, 52570, 45698, 37014, 10545 (total 348,312)
About 85% of the nodes sit beyond depth d/2, where the per-level branching is already about 1. Most nodes are prefixes of cyclotomic-like polynomials. They are killed only by the strong top test at radius 1/R, and only near the leaves.

## 3. Bidirectional tree with an exact k-test: measured, much worse

This is the natural way to bring k into the tree: fix (a_j, a_(d-j)) together at level j. Each level gets three tests.
- (T) The top Toeplitz test at radius 1/R.
- (B) The bottom Toeplitz test. The roots 1/z_i of eps P* lie in |w| <= e^(x_max), x_max = (3/2) log(theta) (1 - k/d), because an inside root has |z| >= e^(-x).
- (P) A coupled test, new here: the Krein-Langer / Pick inertia test. g = eps P*/P = B_out/B_in is unimodular on the circle with exactly k poles in the disc, so it is in the generalised Schur class with exactly k negative squares. Hence I - T_N T_N^T (T_N = lower-triangular Toeplitz of the integer coefficients of g) has at most k negative eigenvalues for every N. These are exact integer matrices, monotone in N (interlacing), so the test is a valid prefix test. Float check `f7_pick_check.py` on 303 polynomials: the index is <= k at N = 5 and 15 in every case, and equals k at N = 15. At N = 40 doubles lose accuracy because the coefficients of g grow, so an exact LDL^T would be needed.
- (I) The index lemma, at level j >= k: g_1 = ... = g_k = 0 is excluded.

Node counts (`f7_ksearch.py`, all four tests, k = 2) against the full search (BOYD-SEARCH-RIGOR.md):

| d | k-restricted bidirectional | full exact search | ratio |
|---|---|---|---|
| 6 | 27,052 | 529 | 51x worse |
| 7 | 263,482 | 1,420 | 186x worse |
| 8 | 1,893,364 | 3,531 | 536x worse |
| 9 (k = 3) | did not finish in 170 s | 8,418 | |

The ratio grows by about 3x per degree. Cause: the bottom side has no thin disc. The low coefficients are constrained only by |w| <= e^(x_max), about 1.5, independent of d, while the top disc radius R tends to 1. The Pick test only starts to bite for N > k, and it is weak while N is small. Even with an ideal confinement of the inside roots to |z| >= 0.84 (the float range of BOYD-F345.md sec. 6 item 4, unproved), the bottom radius is 1.19, still far wider than R = 1.0157 at d = 40. Dead end.

## 4. The best structural restriction: case m = k [P, short]

Lemma S0 (BOYD-F345.md 2.2) gives |S_m|/m <= 4 sinh x < 4 sinh((3/2) log theta) < 2, so |S_m/m| = 1. With the index lemma's proof (eps P - P* = z^m E, E +-reciprocal of degree d - 2m with at least d - 2k roots on the circle), the first coefficient of E is +-1. For m = k, E is monic up to sign with all roots on the circle, so by Kronecker E = +-(product of cyclotomic polynomials). Then a_(d-i) = eps (a_i + e_(i-k)): the second half of P is fixed by the first half plus E.

What this buys in the tree: the second-half branching becomes "next coefficient of some cyclotomic product of degree d - 2k" instead of "any integer in the Toeplitz interval". The profile (sec. 2) shows the second-half branching is already about 1 per level, and the first half (about 15% of nodes at d = 14) is unchanged. Realistic gain: a factor of a few at most. Enumerating E first is worse: there are roughly 10^6 cyclotomic products of degree 32..40, each needing a half-depth tree. The cases m < k get no comparable restriction, because E may carry up to 2(k - m) off-circle roots and has no a priori bound.

A combination that might be worth something, not done here: certificates for the conditions m <= k - 1, and a search for m = k only. At d = 41 the float margins are g_1, g_2, g_3 = 0.952, 0.974, 0.9935 < 1 for k = 4. So for k = 4, d = 41..48 only m = 4 remains, and that is exactly the case where E is cyclotomic. For k = 5, g_4 = 1.0115 at d = 41 and still above 1 at d = 50, so m = 4 is open too there. Even for k = 4 the remaining search cost is still that of a full-disc tree to depth d up to a constant, so it does not change the verdict.

## 5. Honest cost estimate

- k = 4, d = 32..48: a k-restricted search costs at least the full search's first half plus an essentially unchanged second half. Best case about 10^4 CPU h, against 3.8 x 10^4 for the full search. With the measured bidirectional variant: many orders of magnitude more. Not feasible on this machine in useful time. Improving certificates and confinement downward from 49 is cheaper.
- k = 5, d = 32..75: infeasible by any search of this kind (the full search is 10^9+ CPU h at d = 75; nothing here cuts exponents).
- What would change the picture: a prefix test that sees negative moments. That means a different tree order with a THIN bottom disc, which would need the inside roots confined to within O(1/d) of the circle. For general k-class polynomials that is false (inside roots can sit at radius e^(-x/k)). So no.
