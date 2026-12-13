Status: STOPPED on the owner's instruction (12 Dec 2026, about 21:15). The exact search proves Boyd's bound for every degree d <= 31, for all k at once. d = 32 is about 90% done (checkpoints kept, resumable). d = 33..40 would cost hours to weeks of CPU; the gaps 32..43 (k = 4) and 32..74 (k = 5) are out of reach; k = 3 has no gap of this kind of search. AI-only, unrefereed.

Diagram: `SEARCH-cost.svg` (cost per degree, log scale, and the three gaps).

## 1. Goal, in plain words

The certificates prove the rows k = 3, 4, 5 only from some degree on. Current certificate borders (from the coordinator): k = 3 from d = 31, k = 4 from d = 44, k = 5 from d = 75. So k = 3 has no gap left (the search covers d <= 31); for k = 4 and k = 5 we need another proof below the border. The only other tool we have is an exact exhaustive search. It lists every monic integer polynomial of degree d whose roots all lie in the closed disc |z| <= R_d, where R_d = theta^(3/(2d)) is Boyd's radius (theta is the real root of x^3 = x + 1). If every polynomial in that list is a product of cyclotomic polynomials or a member of Boyd's family, then Boyd's bound holds in degree d. That covers all k at once, which is the strength of the search. Its weakness is the cost.

## 2. The exact search (what was run)

Code: `f345_code/search/rigor_search.js`, a copy of `rigor_code/` (described in BOYD-SEARCH-RIGOR.md), plus the drivers `run_chunk6.sh`, `drive6.sh` and the checker `rigor_certify6.py`.

- **Tree.** The coefficients a_1, a_2, ... are chosen one at a time. A node is a prefix (a_1..a_j). The power sums s_1..s_j are exact integers (Newton's identities).
- **Pruning (exact).** If all roots lie in |z| <= R_d, then with a dyadic rho <= 1/R_d the numbers c_k = s_k rho^k are Fourier coefficients of a positive measure. So every Toeplitz matrix [c_|i-j|] is positive semidefinite. With an integer test vector U this gives the necessary condition
  -Q - REST <= U_0^2 s_m rho^m <= Q - REST.
  It is checked in BigInt; floating point is only used to choose U. Further reductions: a_1 >= 0 (the symmetry x -> -x), a_d = +-1, and a leaf test up to s_(3d).
- **Classification (exact plus Arb balls).** Every survivor is factored. Each factor is either cyclotomic, a family member, or certified to have a root outside the disc. Then the in-disc set is compared with an independently generated list of all cyclotomic products plus family members. They must be equal.
- **Results** (SEARCH-LOG.md). The seconds column is wall time per worker summed; it equals CPU time only on an idle machine.

| d | nodes | worker seconds | survivors | in disc | verdict |
|---|---|---|---|---|---|
| 28 | 816,951,691 | 6,436 | 219,283 | 219,281 | PROVED |
| 29 | 1,330,616,071 | 10,552 | 282,273 | 282,265 | PROVED |
| 30 | 2,154,928,969 | 13,557 | 395,010 | 395,010 (includes x^30 + x^20 - 1) | PROVED |
| 31 | 3,471,022,927 | 20,103 | 505,364 | 505,362 | PROVED |
| 32 | about 5.18e9 of an estimated 5.5e9 to 6e9 | | | | stopped, not proved |

  Degrees 1..27 were already proved in BOYD-SEARCH-RIGOR.md. No fallback and no negative Q occurred anywhere.
- **Change made here.** Each degree was split into 6 workers on 3 slots instead of 3, which removes the idle slot at the end of a degree. A test at d = 12 and 13 gave exactly the same survivor sets as the W = 3 split.

## 3. Why the cost grows by about 1.6 per degree

Measured node ratios: 1.629 (28 to 29), 1.619 (29 to 30) and 1.611 (30 to 31). The partial d = 32 run fits the same ratio. The number is close to phi, but I know no reason for that, so treat it as coincidence [C].

Mechanism, in plain words: the tree is not paying for the answer. It pays for prefixes that look feasible but have no completion.
- The answer set is small and grows slowly. It is the cyclotomic products, so the survivors grow only by about 1.3 per degree (219k, 282k, 395k, 505k).
- At Boyd's radius the disc is only very slightly larger than the unit disc: R_d^d = theta^(3/2) is fixed. Every polynomial close to a product of cyclotomics has prefixes (a_1..a_j) that pass every Toeplitz test of order <= j. A partial prefix carries information only on the first j moments of the root measure. Many integer prefixes are compatible with some positive measure on the circle of radius R_d. The contradiction appears only near full depth, when the moments of order around d are forced.
- The number of such feasible prefixes is a lattice-point count in the moment region (Carathéodory-Toeplitz body) of dimension j. That count grows geometrically in d. Adding one degree adds one more free coefficient and widens all the earlier ones a little. The measured factor is about 1.62.

This is an explanation of the mechanism, not a proof of the rate [C].

Consequences, using the measured rate of about 1.5e5 nodes per core-second and the ratio 1.62 [N, extrapolation]:

| d | nodes (est.) | core time |
|---|---|---|
| 32 | 5.6e9 | about 10 h |
| 34 | 1.5e10 | about 1 day |
| 36 | 3.9e10 | about 3 days |
| 40 | 2.7e11 | about 3 weeks (BOYD-SEARCH-RIGOR.md says 12 days; range 12 to 21 days) |
| 43 | 1.1e12 | about 3 months |
| 74 | 3.5e18 | impossible |

k = 3 needs no search beyond 31. The search cannot realistically close the k = 4 gap (32..43, last degree about 3 core-months) and can never close the k = 5 gap (32..74).

## 4. Strategies tried or considered

| Idea | Result | Why | Where |
|---|---|---|---|
| Plain exact search, W = 3, then W = 6 | d = 28..31 proved; d = 32 at about 90% | cost about 1.62 per degree | SEARCH-LOG.md |
| Running detached from the app | worked; survived until the stop | an app restart had killed the first driver (15 min lost) | handoff/search-28-33.md |
| AboveNormal priority (approved by the user) | rate back from 12k to about 120k nodes/s per worker | another session used about 8 cores | prio_watch.ps1 |
| k-restricted search (only polynomials with k = 3, 4, 5 roots inside) | DEAD END, not implemented | The Toeplitz pruning sees only moments of the root measure; the number of roots inside the unit circle is not visible from a prefix. All roots are within R_d of the circle, so moving one root across the circle changes no prefix test. k only becomes decidable at the leaf (Schur-Cohn on the whole polynomial), where it saves nothing. | parent session's plan, 12 Dec |
| More test vectors U per node | not tried; source says pruning is already near the PSD limit | the bound is a necessary condition of the moment problem; extra vectors cannot remove prefixes that have a positive measure | BOYD-SEARCH-RIGOR.md |

## 5. What a smarter search would need

Ranked by expected value. None has been tried; all are [C].

1. **Search only irreducible non-cyclotomic P (largest possible gain).** Almost every surviving leaf is a cyclotomic product, and most dead prefixes are near cyclotomic products. Arithmetic necessary conditions on prefixes would cut those branches: the integer trace sequence, the resultant conditions Res(P, Phi_q) != 0 behind the certificates, and the measure window theta < M(P) <= theta^(3/2) for non-reciprocal P (Smyth). These are the auxiliary-function searches of Rhin-Wu, who reached the minima for d <= 28 this way. Expected gain: the factor 1.62 per degree should drop, maybe to about 1.3. That is still exponential, and would bring d = 40 to days and d = 49 to months. Cost: a new rigorous pruning lemma plus about 2 agent-days of code. What kills it: if the conditions only act near full depth, like the Toeplitz ones.
2. **A k-restricted search through the asymmetric part (non-reciprocal case only).** Write P = (S + T)/2 with S = P + eps P* (self-inversive) and T = P - eps P* = z^m E. By the index lemma, m <= k. By BOYD-WEDGE R2, E is self-inversive with at least d - 2k distinct roots on the unit circle. For k = 3, 4, 5, E is "almost all on the circle". One could enumerate the pair (m, E) and then S, instead of P. Whether that set is small is unknown. Cost: about 1 agent-day of thinking before any code. What kills it: if self-inversive polynomials with d - 2k circle roots and bounded height are as numerous as the prefixes now.
3. **Plain CPU.** Not needed for k = 3 (no gap). For k = 4, finishing d = 32..43 would take roughly 6 core-months in total at the measured rate; it does nothing for k = 5.

## 6. Honest risk

- The search proof rests on unrefereed JavaScript (BigInt pruning) and Python (factor classification). The original author found and documented no fallback cases. The W = 6 split was validated only at d = 12, 13 against the W = 3 runs.
- The time column mixes wall and CPU time. Node counts are the reliable cost measure.
- The gap bounds in the diagram use the certificate borders reported in the coordinator's PLAYBOOK (as corrected by the coordinator: k = 3 from 31, k = 4 from 44, k = 5 from 75). I did not re-check those here.
- The rate 1.62 is fitted on 4 points; extrapolating it to d = 74 is a statement about orders of magnitude only.
