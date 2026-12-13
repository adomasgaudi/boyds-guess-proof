Status: DONE (new-idea fork, 12 Dec 2026, AI-only, float experiments only; nothing here is a proof and nothing changes a PROOF OK line). (1) Energy constraint (discriminant or Res(P,P*)) added to the certificate LP: NEGATIVE, it does not move k = 4 or k = 5 toward d = 41. (2) Pull-back principle PB: no counterexample among 162 height-1 polynomials (d <= 11), equality exactly on pull-backs; not proved; even if true, by itself it does not reach d = 41 for k = 4 or 5.

Labels: [P] derived here on paper (unrefereed); [N] float computation (script named); [H] heuristic.
Scripts (new, float): fp_energy.py, fp_fw.py, fp_pb.py. Logs: fp_fw_441.log, fp_fw_441_ein0.log, fp_pb_5_9.log, fp_pb_10_11.log.

## 1. Energy constraint in the certificate LP (INSIGHT-B item 5(i))

### 1.1 The valid lemma [P]
Let T(th) = b0 + sum_{k=1}^K b_k cos(k th) with b_k <= 0 (k >= 1) majorise h on [0, 2 pi].
- Discriminant. For outer roots a_i = r_i e^{i th_i}, r_i in [1, R], R = e^tau:
  |a_i - a_j|^2 = (r_i - r_j)^2 + 4 r_i r_j sin^2((th_i - th_j)/2) <= (R - 1)^2 + 4 R^2 sin^2((th_i - th_j)/2),
  so with h(th) = (1/2) log((R-1)^2 + 4 R^2 sin^2(th/2)):
  sum_{i != j outer} log|a_i - a_j| <= b0 N(N-1) + sum_k b_k (p_k^2 - N),  p_k = sum_j cos(k th_j) (real: roots closed under conjugation).
  |disc P| >= 1 (P irreducible) then gives  sum_k |b_k| p_k^2 <= b0 N(N-1) + N sum_k |b_k| + E_in,
  where E_in bounds the pairs that involve one of the k inner roots.
- Res(P, P*) != 0 (P non-reciprocal irreducible): sum over ALL ordered pairs (i = j included) of log|1 - a_i a_j| >= 0.
  For outer pairs |1 - a_i a_j|^2 <= (R^2 - 1)^2 + 4 R^2 sin^2((th_i + th_j)/2), which gives
  sum_k |b_k| p_k^2 <= b0 N^2 + E_in'   (no diagonal term).
Both are convex constraints on the outer angle measure (an ellipsoid in the Weyl sums), so in the dual of the certificate LP they are legitimate extra constraints. Their primal form is "certificate W plus a multiple of this Erdos-Turan energy inequality".
Tool tightness [N]: on 37 equally spaced outer roots at radius R the majorant bound is 147.5 against the true value 147.3 (K = 40..160).

### 1.2 The test [N, fp_energy.py, fp_fw.py]
Maximise the dual LP value at x0 = top, sig = -1, nt = 400 (LP optimum 0.86670 at (n,k,d) = (4,4,41), 1.25569 at (5,5,41)) with the energy constraint added. Decisive form (fp_fw.py): minimise the energy over the OPTIMAL face of the LP by Frank-Wolfe. If some optimal measure satisfies the constraint, the value cannot drop at all.

| case | constraint | E_in (inner allowance) | result |
|---|---|---|---|
| (4,4,41) | discriminant | 2kN tau + k(k-1) log 2 | slack +111 at the LP vertex: no effect |
| (5,5,41) | discriminant | same | slack +117: no effect |
| (4,4,41) | Res(P,P*) | k^2 log 2 + 2kN tau (about 14) | an optimal measure satisfies it (margin +0.47): value stays 0.86670 |
| (5,5,41) | Res(P,P*) | about 21 | an optimal measure satisfies it (margin +6.6): value stays 1.25569 |
| (4,4,41) | Res(P,P*) | 0 (NOT a valid lemma; most optimistic) | value with energy lies between 0.807 and about 0.85 (feasible at 0.8067, not reached at 0.8467 in 40 FW steps) |
| (5,5,41) | Res(P,P*) | 0 (not valid) | value stays above about 1.20 |

Target for k = 4 at d = 41 was about 0.78 (B_4/4 from 0.217 to about 0.195). Not reached even with the invalid E_in = 0.

Why [H]. The discriminant budget is about d log d (147 for equally spaced roots), while two roots at distance R - 1 cost only about 2 log(R - 1) = -9. The LP's fake measure (about 19 clusters of about 2 roots) therefore costs little energy. Res(P,P*) has no diagonal budget and is stronger, but the pairs involving the k inner roots consume what remains. Energy is an Erdos-Turan-type constraint at the same sqrt(log d / d) rate as the cyclotomic certificates (INSIGHT-B section 3), so the two are largely redundant at d = 41.

## 2. Pull-back principle PB (INSIGHT-A item 5)

### 2.1 Test on actual polynomials [N, fp_pb.py]
For P with first index m >= 2, k inner roots, degree d, L = d log house, x = log M, with the certificate LP run at P's own L:
- PB: |S_m|/m <= 2 sinh x + B_1(D = d/m, k' = k/m; x, L);
- PB-lite (stronger): |S_m|/m <= 2 sinh x + B_m(d, k; x, L)/m, i.e. NO Schur remainder at all.

All monic height-1 polynomials with P(0) = +-1, irreducible, non-reciprocal, m >= 2: d = 5..9 with G <= 2.6 (51 distinct), d = 10..11 with G <= 3.0 (111 distinct):
- No violation of PB or PB-lite. Equality (ratio 1.0000 to float precision) exactly on pull-backs: x^10 - x^5 - 1 = (x^2 - x - 1)(x^5), ratio 1.0000; Boyd's x^6 + x^4 - 1 and x^9 + x^6 - 1, ratio 0.9994 (the gap is LP discretisation).
- The Schur remainder actually USED by these polynomials, |I_m|/m - 2 sinh x, is positive in only 2 of 162 cases, at most +0.0031 (d = 11, G = 2.48, coefficients +0+0+0+-+-0-; and d = 10, G = 2.46). So "the remainder can be dropped" is FALSE as a universal statement for real polynomials, but nearly true. Every positive case found has G far above theta^(3/2).
This is weak evidence: height 1, d <= 11, no polynomial near the k = 4, 5 borders.

### 2.2 What can be proved [P]
- The O-side of PB holds: H := -log c_out + const maps the disc into a strip, and the average of H over the m-th roots of unity is a strip-valued function of w = z^m whose first coefficient is O_m/m. That is the pull-back B_m(d)/m <= B_1(d/m) (BOYD-F.md 10.3(c)), already known.
- The I-side is open. Two natural averagings were tried; both are DEAD ENDS:
  - averaging log c_in: prod_omega c_in(omega z) is a Schur function of z^m, which gives only |I_m| <= 2 sinh(m x) (worse than 2 m sinh x);
  - averaging c_in itself is Lemma 3 / the Schur remainder, which brings back q_m(I_1..I_{m-1}).
  The missing step is to couple the two sides (c_in = c_out up to order m) inside one averaged function. The limit-model attempts of fork 10 (f10_JOINT.md) failed the same way.

### 2.3 Would PB be enough? [N, using numbers of BOYD-F345.md sec. 6 and f9_TILT.md]
PB bounds the remainder by 0 at best, since the direct frequency-m LP is at least as good as the pulled-back one. At d = 41 the zero-remainder sums are:
- k = 4: 2 sinh x + B_4/4 = 0.781 + 0.217 = 0.998 (ideal LP). The loss from the ideal LP to staged rational certificates is about 0.006, so 1.004 > 1. PB alone does NOT reach 41. PB plus inside-root confinement (-0.010, f9_TILT.md) would give about 0.994: plausible, but it needs two unproved lemmas.
- k = 5: 0.757 + 0.252 = 1.009 > 1 already at the ideal LP with zero remainder. Even PB plus confinement gives about 0.999 + 0.006 > 1. k = 5 at d = 41 needs a better bound for O_5 itself, which neither energy nor PB provides.

## 3. Conclusion for the planning
- Energy (discriminant / Res(P,P*)) in the LP: dead end at d = 41. It is redundant with the cyclotomic resultants at this scale.
- PB: consistent with every polynomial tested and tight on pull-backs, but unproved, and insufficient on its own for k = 4, 5 at d = 41.
- The only route with a computed path to k = 4 at d = 41 is PB (or another way to kill the remainder) PLUS a rigorous inside-root confinement lemma PLUS staged certificates with less than 0.004 rationalisation loss. For k = 5 at d = 41 no candidate input is known.
