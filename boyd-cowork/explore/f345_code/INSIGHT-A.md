Status: DONE (insight fork A, 12 Dec 2026, AI-only, unrefereed). One picture of the analytic side, six insights (two exact identities, one unification, one explanation of the thresholds, one sharp-line observation, one precise missing input), and a mistakes analysis with rules. Nothing here changes any PROOF OK line.

Labels: [P] proved here or by a cited AI-refereed step; [EX] exact identity checked by hand and numerically; [N] numerical; [H] heuristic / conjecture.

## 1. The one picture

Every non-reciprocal unit P (degree d, k roots inside, x = log M) gives two real Schur functions with the same value at 0:
- c_in = e^(-x) exp(sum I_n z^n/n): the Blaschke product of the k inside roots (degree k);
- c_out = e^(-x) exp(-sum O_n z^n/n): the Blaschke product of the reflected outside roots 1/conj(a_j) (degree d - k; its zeros lie in the thin annulus e^(-L/d) <= |z| < 1).
Their ratio is the integer series u = c_in/c_out = eps P/P* = 1 + (S_m/m) z^m + ... in Z[[z]].

So the whole problem is: **two points of the same Schur interpolation set that are forced apart by an integer.** In Schur parameters (BOYD-F345.md (S0)) [P]:

  S_m/m = (M - 1/M) * prod_{j<m} (1 - gamma_j^2) * (gamma_m(c_in) - gamma_m(c_out)).

- The left side is a nonzero integer: arithmetic input (A1).
- The first factor is the radius of the Caratheodory-Fejer disc at order 0. The product is how much of that disc survives the common parameters. The last factor is the distance between the two functions inside the disc.

Only two arithmetic facts are used anywhere in the F-method:
- (A1): the first nonzero coefficient of u - 1 is a nonzero integer.
- (A2): Res(P, Phi_q) is a nonzero integer, i.e. the sum over all roots of log|Phi_q| is >= 0. This enters only through the certificates.

Everything else is complex analysis of the pair (c_in, c_out).

Every lemma we have proved bounds one factor of this identity:

| Lemma | Which factor it bounds | Class assumed for c_out |
|---|---|---|
| (S0) = LOCAL's Lemma S1 = Cowork's "M - 1/M >= \|c_j\|/2" (BOYD-S-SMYTH, BOYD-CURVE) | \|gamma_in - gamma_out\| <= 2, product <= 1 | any Schur function |
| BOYD-F Lemma 3 (averaging) | \|[z^m] beta\| <= 2 sinh x, the CF radius of the m-section | any Schur function |
| m = 2 closed forms (BOYD-F, sharpened by the referee) | exactly C_2 = -coth(x) I_1^2 and Sl_2 = 4 sinh x - I_1^2/sinh x from schur_poly.py [EX] | any |
| Exact Schur remainder, m = 3, 4, 5 (BOYD-F345 sec. 2) | the CF disc for given I_1..I_(m-1), exactly | any; the box on O_n comes from the certificates (A2) |
| Lemma U (f10_JOINT.md, limit model) | prod (1 - gamma_j^2)(1 + \|gamma_m\|) <= sinh L / sinh x | annulus-valued, e^(-L) <= \|c_out\| <= 1 |
| Theorem R (BOYD-F345 sec. 7.3) | the same disc, measured through max log\|u\| on \|z\| = rho | c_out with zeros outside \|z\| = rho |

So (S0), Lemma 3, the m = 2 forms and the exact remainder are not four lemmas. They are one Schur/CF disc computed at four levels of detail. Lemma U and Theorem R are the same disc after restricting the class of c_out. [P for the table entries; the "one theorem" is a reading, not a new statement.]

## 2. Why Boyd's family is extremal everywhere: two readings of theta^3 = theta + 1 [EX]

At x^(3k) + x^(2k) - 1 (computed for k = 1, 2, 3 with the w2 Schur code):
- c_in has parameters (1/theta, 0, ..., 0, -1): it is a Moebius map of w = z^k. That gives equality in Schwarz-Pick, and every gamma_j = 0 for 0 < j < k (pull-back).
- c_out has parameters (1/theta, 0, ..., 0, 1/theta): its k-th parameter EQUALS its 0-th, both 1/M.
- So the identity reads S_k/k = (M - 1/M) * (gamma_in - gamma_out) = (theta - 1/theta) * (-1 - 1/theta) = -(theta^-2)(theta^2) = -1.

Both factors are theta^3 = theta + 1 in disguise:
- M - 1/M = theta - 1/theta = theta^(-2)   (theta^2 - 1 = 1/theta);
- 1 + 1/M = 1 + 1/theta = theta^2           ((theta + 1)/theta = theta^3/theta).
Conversely, (M - 1/M)(1 + 1/M) = 1 is EQUIVALENT to M^3 = M + 1. So Boyd's family is the unique place where:
- the integer constraint |S_m| = m,
- extremality of c_in (gamma_in = -1, no lower parameters), and
- "the outside product is as symmetric as its own centre allows" (gamma_m(c_out) = gamma_0(c_out))
hold at once. That one equation produces Smyth's constant.

A natural next guess, that gamma_m(c_out) <= 1/M always, would give Smyth's theorem as a pure Schur statement. It is FALSE: x^4 + x^2 - 1 has |S_2|/2 = 2 and M = phi [N]. Smyth's bound needs |c_m| = 1 plus something beyond the disc; when |c_m| = 1 the inequality is just Smyth again (80,940 height-1 polynomials, d <= 11, no violation, equality only at Boyd's family) [N, consistent, not new].

The second identity at the heart:
- 2 sinh L_B = theta^(3/2) - theta^(-3/2) = (theta^3 - 1)/theta^(3/2) = theta^(-1/2) [EX].
- The constant "0.86877" of BOYD-F 10.3 is theta^(-1/2). The d -> infinity margin of the whole method is 1 - theta^(-1/2) (0.1312).

## 3. The sharp line d = 3k comes out of Theorem R exactly [EX + H]

Theorem R's ideal count needs log(1/rho) > L/d and rho^(-m) 2 sinh L < 1. At L = L_B the second condition is log(1/rho) < (1/m) log(theta^(1/2)) = (1/2m) log theta, so

  d/m > L_B / ((1/2) log theta) = ((3/2) log theta)/((1/2) log theta) = 3, exactly.

The "3" is not a numerical accident (BOYD-F345 sec. 7.3 wrote "3.0"). It is Boyd's ratio d/k = 3, forced by 2 sinh L_B = theta^(-1/2).

Reading [H]: in the equidistributed model (outside-root density <= L/(2 pi) at the angular scale of the kernel, roughly 1/k), Theorem R would give Boyd's bound on the WHOLE wedge k < d/3. The sharp line would appear as the boundary of the method, not as a coincidence.

Caveat [N]: Boyd's family itself is NOT equidistributed. Along x^(3k) + x^(2k) - 1, Theorem R loses the factor min_r (M_r - 1/M_r)/r = 1.647 (ratio_tight.py) for every k, by pull-back invariance.

So the missing input is exactly an equidistribution statement for the outside roots at angular scale 1/k:

  (E_k) #{outside roots in an arc of length l} <= (1 + eps) d l/(2 pi) + (error) for l >= c/k.

- Erdos-Turan-type discrepancy, of order sqrt(d log d) if available for small-M polynomials, would give (E_k) only for k << sqrt(d/log d). That is a power range, not a linear one. This matches the heuristic of BOYD-F 10.3 and the dead end of sec. 7.4 [H].
- A linear range needs O(1)-relative discrepancy at scale 1/k. Both bodies of work agree nothing in hand gives that.
- The cyclotomic certificates are a dual, one-sided form of Erdos-Turan with cyclotomic test functions. That is why ratio_lp.py's loss is governed by the kernel width, not by the number of roots per spacing [H].

## 4. Why the thresholds sit at 9k to 15k [N + H]

Write the condition at m = k as 1 <= 2 sinh x + (rem_k)/k + B_k/k. Three separate costs:
1. **Top frequency, by pull-back.** Frequency-k certificates at degree d behave like frequency-1 certificates at degree d/k (BOYD-F 10.3(c)). The cyclotomic LP's own k = 1 threshold is d = 9. Hence a floor near 9k.
2. **Inside roots off their pull-back positions.** The inside part of the certificate, (L0/d)(k w0 + w1 x), allows the k inside roots anywhere with sum u_i = x, including next to the circle under the peaks of W. At (k = 4, d = 41) it is 35% of B_4 (0.303 of 0.870). When the lower parameters are small the true inside roots sit near the pull-back radius e^(-x/k) (confine_explore.py), and telling the LP so gains 5% of B_4 (confine_lp.py).
3. **Coupling of lower frequencies** (the exact remainder; about 0.15 (m-1) beta^2 at x = 0.4, BOYD-F 10.3(d)).

Data, D(k) = first certified degree, from BOYD-F, BOYD-REFEREE-F and region.log probes:

| k | D(k) | D(k)/k | excess D(k) - 9k |
|---|---|---|---|
| 1 | 9 | 9 | 0 |
| 2 | 22 | 11 | 4 |
| 3 | 41, probes down to 38 | 12.7 to 13.7 | 11 to 14 |
| 4 | 54, probes 52 | 13 to 13.5 | 16 to 18 |
| 5 | 76 | 15.2 | 31 |

The excess grows roughly like 1.5 k(k - 1) (fit only, noisy: it depends on staging and design points). **Consequence:** the box + remainder + separate-root certificate method cannot give a linear range. The quadratic part is costs 2 and 3, the parts that pull-back would remove.

The method's d = infinity value is NOT the equidistribution value: for k = 2 the certified worst ratio tends to 0.99158 while the ideal is theta^(-1/2) = 0.86884. The cyclotomic certificate loss, about 0.12, eats almost all of the 0.131 margin even at d = infinity. It is an LP constant of the cyclotomic test functions, unchanged by bigger key sets (sec. 6 item 1) [N]. **This is the real bottleneck of the method at every degree.**

## 5. The statement that would make everything a corollary [H]

**Pull-back principle PB(k, d).** For every non-reciprocal unit P of degree d with k inside roots and first index m,

  |S_m|/m <= Phi_1(x; d/m),

where Phi_1(x; D) is the supremum of |S_1| over the k = 1 analytic relaxation at "degree" D: n outside points with moduli <= e^(L/D), one inside point, and the cyclotomic resultant constraints.

In words: the m-th frequency problem at degree d is never harder than the first-frequency problem at degree d/m. Pull-back attains it, with gamma_j = 0 and the inside roots at the m-th roots of one point.
- **If PB holds:**
  - Theorem F(k) holds for d >= 9k with the existing k = 1 certificates. That gives k = 3, 4, 5 from d = 27, 36, 45, all below 41 for k <= 4.
  - It also gives the linear range k <= d/9. With Theorem A (k >= d/3), only d/9 < k < d/3 would remain.
  - With ideal (equidistribution) certificates it gives k < d/3, the full non-reciprocal Boyd's guess.
- **Evidence:**
  - Conjecture J (limit model, m <= 6, f10_JOINT.md) is PB at D = infinity.
  - The excess of section 4 is made only of the two costs that PB forbids.
- **Against:** none found. PB is unproved at every finite D; it needs a joint bound on (gamma_1(c_out), ..., gamma_m(c_out)) AND a localisation of the inside roots by (gamma_1(c_in), ...).
- **Cheapest partial version to try next:** "inside-root confinement". Given |gamma_j| <= g for 0 < j < k, the k inside roots lie in an explicit annulus. Schur-Cohn / Rouche on the degree-k Blaschke product with those parameters is a finite, provable statement.

## 6. Mistakes and slow paths of this session (root cause, rule, first move next time)

| # | What happened | Root cause | Rule | First move next time |
|---|---|---|---|---|
| 1 | B&B in (x, I_1..I_(m-1)) coordinates: half the boxes "undecided" near \|gamma\| = 1 | used the coordinates of the data, in which the feasible set is a curved image of a cube with a singular chart | parametrise a constraint set by coordinates in which it is a product (here Schur parameters in [-1,1]); then everything is polynomial and constraints become contractions | write the parametrisation before the search code |
| 2 | arb ** returned nan on balls containing 0 | untested library primitive | smoke-test each primitive on edge inputs (0 inside the ball, negatives) before building on it | 2-minute primitive test |
| 3 | prove_box v1-v3 restricted a box to a face by monotonicity and then contracted/discarded points of the face | two different sets (feasible superset vs majorising set) kept in one variable; no written invariant. Random tests cannot catch over-optimistic pruning when the sup has slack (fork 8 confirmed) | write the loop invariant first ("R contains the feasible points of R; up >= sup over them"); check each operation against it; soundness by argument, tests second | invariant comment at the top of the loop, then code |
| 4 | machine-wide taskkill by image name killed sibling sessions' jobs | treated a shared machine as private | kill only by PID you started; record PIDs | keep a pid file per job |
| 5 | "2 CPU days" vs 130 CPU hours | summed from memory, not from the source table | quote and add the source numbers in the message | paste the table line, then sum |
| 6 | worked to push k = 4, 5 to d0 = 41 before seeing that 2 sinh x + B_k/k > 1 there with ZERO remainder | optimised one term before tabulating all terms at the target | margin budget first: evaluate every term of the final inequality at the target (d, k, x_top) with the best available bound | a 5-line budget table per target |
| 7 | Theorem R LP runs before the tightness test at Boyd's family (1.647) | skipped the owner's rule | tightness at Boyd's family FIRST for every new tool | ratio_tight before ratio_lp |
| 8 | sympy series + solve for C_5 timed out (> 10 min); direct Laurent -> Chebyshev conversion took seconds | generic solver where a structured transform exists | prefer structured exact transforms; time m = 3 before m = 5 | |
| 9 | greedy certificate pruning by repeated region runs (many minutes); replaced by "keep the certificates active in some cell" | trial and error instead of reading the LP / min structure | use active sets / duals | |
| 10 | background jobs died at turn end; Pool DuplicateHandle errors under background launch | environment not probed | foreground chunks with resumable caches; test the parallel harness on a toy job in the real environment | |
| 11 | resume cache keyed without code version | caches treated as data, not as proofs | key proof caches by hash of code + data | |
| 12 | sampled remainder used as evidence for d0 (inherited from Cowork) | "evidence" not labelled as such early | run the rigorous version on the single hardest cell first; it decides whether sampling misleads | |

**Faster plan in hindsight (about 3 h instead of about 6 h):**
1. Budget table at the targets: it shows realistic d0 near 40 / 54 / 76 at once.
2. Schur-parameter cube and exact polynomials.
3. B&B with a written invariant, plus a brute-force check on small boxes.
4. Hashed resumable pipeline.
5. All stages in parallel.

## 7. How to think and plan (for the other agents)

1. Know which arithmetic you use: only (A1) |first coefficient of eps P/P* - 1| >= 1 and (A2) Res(P, Phi_q) != 0. Everything else is Schur/CF geometry of the pair (c_in, c_out). A new idea must add arithmetic or improve the geometry; say which.
2. Every Boyd-tight inequality is tight at x^(3k) + x^(2k) - 1 for a reason:
   - c_in is a Moebius map of z^k;
   - gamma_j = 0 for 0 < j < k;
   - gamma_k(c_out) = 1/M;
   - theta^3 = theta + 1, read as 1 + 1/theta = theta^2 and theta - 1/theta = theta^(-2).
   If a new bound is not tight there, find the factor it loses (as with 1.647 for Theorem R) before investing.
3. Remember the constants: 2 sinh log theta = theta^(-2); 2 sinh L_B = theta^(-1/2); the d = infinity margin is 1 - theta^(-1/2) (0.131); the sharp ratio is d/k = 3. Any method whose ideal limit does not reproduce d/k = 3 is lossy in its geometry.
4. Margin budget before tooling. Loop invariant before code. Tightness at Boyd before optimisation. Exact source numbers before estimates.
5. For a linear range, the missing input is (E_k), equidistribution of the outside roots at angular scale 1/k, or the pull-back principle PB. More cyclotomic keys, a better remainder or more CPU will not produce it.
