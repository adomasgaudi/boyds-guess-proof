STATUS: DONE (12 Dec 2026, ~2 h, float only, AI-only, unrefereed). Verdict: the O1 clusters are a red herring and an arithmetic large-deviation (ALD) principle at the β-ensemble level gives at most ~2% of B_k at (4,41)/(5,60) and a linear range around k < d/24 to d/30 (heuristic, zero remainder). It can NEVER reach the top of the wedge (k ≈ 0.29d), because Boyd's own family has an O(1) log-gas energy yet huge Weyl sums. Rank: ALD_out conjecture (small gain, unproved, as hard as O2) > ALD_full (untested in the LP) > the rest are dead ends.

# Idea 7: random-matrix / Coulomb-gas comparison

Labels: [S] standard or literature; [C] computed here (float; script and log named); [A] argued here on paper (unrefereed); [H] heuristic or conjecture.
Scripts: `c1_energy_data.py`, `c3_cluster_cost.py`, `c4_calib.py`, `c5_curve.py`/`c5b_curve.py`, `c6_saddle.py` (decisive), plus `c2*.py` (Kelley versions, too slow or unconverged, superseded by c6). They import `f345_code/fp_energy.py`, `fp_fw.py`, `fB_dual.py` and `f_code/flp.py` unchanged.

## 0. Units: one number e for "log-gas excess energy"

For n points A (or the N outer roots of P), let S(A) = sum over i ≠ j of log|a_i − a_j|. Fekete points on the unit circle give S = n log n, the maximum. Define the excess

  e(A) = (n log n − S(A)) / n.

- Full form: e_full(P) = (d log d − log|Disc P|)/d.
- Outer form: e_out(P) is e of the outer roots, N = d − k of them.

Three reference levels:
- [S] Circular β-ensemble (Selberg/Morris integral): E[S] = n[ψ(1 + βn/2) − ψ(1 + β/2)], so E[e] → ψ(1 + β/2) − log(β/2) = 0.73, 0.42, 0.23, 0.05 for β = 1, 2, 4, 20. This is O(1), with no log n. The CβE log-density relative to Fekete is −(β/2)·n·e.
- [A] Integrality: |Disc P| ≥ 1 is exactly e_full ≤ log d. For the outer roots, with the optimistic inner allowance of fp_energy, it gives e_out ≤ log N + Ein/N, which is 3.92 at (4,41) and 4.33 at (5,60).
- So integrality controls the log-gas only at level log d, while a typical β-ensemble sits at level O(1). **The missing factor log d is the same log as in Erdős–Turán's sqrt(log d / d) (INSIGHT-B §3)** [A/H]. In this language, O1 and O2 are one gap.

## 1. The task's computation: large-deviation cost of the clustered dual measure [C]

`c3_cluster_cost.log`. The LP-vertex dual measure (about 19 to 31 atoms per half circle, density up to 68× uniform) is realised by N equal-mass points at its quantiles. Points that share an atom are spread at spacing δ.

| (n,k,d) | e at δ = τ (radial scale) | e at δ = grid cell | e at δ = 1e-4 | CUE (β=2) log-prob vs Fekete, δ = τ | integrality allows e ≤ |
|---|---|---|---|---|---|
| (2,2,41) | 2.20 | 2.58 | 4.81 | −86 | 3.74 |
| (4,4,41) | 1.98 | 2.27 | 3.98 | −73 | 3.92 |
| (5,5,60) | 2.22 | 2.38 | 4.54 | −122 | 4.33 |

- In a β-ensemble the clusters are a huge deviation, about e^{−80} to e^{−120}.
- Against integrality they use only about 55% of the |Disc| ≥ 1 budget. So the discriminant cannot exclude them. This agrees with fp_IDEAS §1.

**But the clusters are not needed** [C]. `c6_saddle.log` computes E(v), the minimal relaxed outer energy over all dual measures with LP value ≥ v. It is a min-max over cosine majorants, with valid upper and lower brackets:

| (n,k,d) | Fekete, relaxed (true e = 0) | E(v*) (full LP value) | E(0.95 v*) | E(0.90 v*) |
|---|---|---|---|---|
| (4,4,41) | −0.382 | [0.350, 0.351] | [0.220, 0.227] | [0.140, 0.150] |
| (5,5,60) | −0.406 | [0.376, 0.377] | [0.226, 0.238] | [0.142, 0.153] |

- The optimal face of the LP contains measures whose relaxed energy is only about 0.73 above Fekete. In true units that is roughly 0.73 to 0.76; `c4_calib.log` shows that a smooth single cosine mode of the same Weyl sum p_n has true e = 0.74, with single-mode estimate p_n²/(nN) = 0.75.
- The binding feature of the worst case is therefore one low-frequency Weyl sum, |p_k| ≈ 0.28 N, not the clustering. Its β = 2 cost is about e^{−27}: a moderate deviation, well inside the integrality budget.

## 2. The arithmetic large-deviation principle, stated before any proof [H]

**ALD_out(c).** For every monic irreducible non-reciprocal P in Z[x] of degree d with house(P)^d ≤ 2 and k ≤ d/5, the N = d − k outer roots satisfy

  sum over i ≠ j outer of log|a_i − a_j| ≥ N log N − c·N.

**ALD_full(C).** For every monic irreducible non-reciprocal P with house(P)^d ≤ 2:

  log|Disc P| ≥ d log d − C·d.

Both are the arithmetic analogue of "β-typical energy", at O(1) per root instead of |Disc| ≥ 1's log d per root.

Checks on real polynomials [C, `c1_energy_data.log`, 361 non-reciprocal units with G ≤ 2.1, d ≤ 33, plus Boyd's family to d = 60]:
- **Boyd's family x^{3k} + x^{2k} − 1.**
  - e_full = log 3 − (log 23)/3 = 0.0534 exactly, for every k. [A] Disc(P(x^k)) = ±k^{dk} Disc(P)^k P(0)^{k−1} with |Disc(w³ + w² − 1)| = 23, so e_full is invariant under pull-back.
  - In log-gas units that is β ≈ 19: a very rigid configuration.
  - e_out = 0.29 (k = 1), 0.22, 0.20, …, 0.165 (k = 13), 0.161 (k = 20). e_ang = 0.435 for every k.
- **All 361 polynomials:** e_full ∈ [−0.136, 0.330], against the log d ≤ 3.5 that integrality would allow. Every known small-house unit is a log-gas at β ≳ 3. This is a striking empirical regularity.
- **e_out depends strongly on k/d:**

  | k/d | n | max e_out | median e_out |
  |---|---|---|---|
  | < 0.2 | 25 | −0.03 | −0.24 |
  | 0.2 to 0.3 | 72 | 1.27 | 0.13 |
  | ≈ 1/3 | 119 | 3.95 | 0.37 |

  When k/d is large, the inner roots open angular gaps in the outer configuration. So ALD_out holds only for small k/d, which is why it is stated for k ≤ d/5.
- **Selmer x^n − x − 1** (large G, outside the class): e_full ≈ 0, but e_out grows linearly in d (4.65 at d = 41), because its outer roots fill only an arc.
- **Valid on Boyd's family:** ALD_out(c) holds on the whole family iff c ≥ 0.295 (k = 1). For d ≥ 39 it needs only c ≥ 0.165. ALD_full(C) holds iff C ≥ 0.0534.

## 3. Margins at the test points (zero Schur remainder; the remainder must still fit) [C, c6]

Implication used [A]: ALD_out(c) implies relaxed e ≤ c (the majorant is an upper bound for S), hence B_n ≤ v whenever E(v) ≥ c.

| principle | (4,41): 2 sinh x0 + B_4/4 | (5,60): 2 sinh x0 + B_5/5 | d → ∞ |
|---|---|---|---|
| none (LP as is) | 0.9965 | 0.9918 | linear range k < d/38 (paper) |
| \|Disc\| ≥ 1, Res(P,P*) (c ≈ 3.9) | 0.9965 (no gain) | 0.9918 (no gain) | no gain |
| ALD_out(0.30), smallest c valid on all of Boyd's family | ≈ 0.992 | ≈ 0.987 | [H] k < d/30 |
| ALD_out(0.165), Boyd's value at d ≈ 40 | ≈ 0.978 | ≈ 0.975 | [H] k < d/24 |
| ALD_out(0) (Fekete-perfect) | ≈ 0.95 (extrapolated) | ≈ 0.95 (extrapolated) | [H] k < d/17 |
| top of wedge, k = 0.289 d | — | — | needs c < −0.34: impossible (below Fekete) |

How the d → ∞ column was obtained [H]:
- The single-mode bound with relaxation offset, |p_k| ≲ sqrt(k(c + 0.4)N), matches c6 at (4,41).
- Combined with B_k/k ≈ 2 x0 |p_k|/N (checked: 2·0.3807·10.53/37 = 0.217), the condition is 0.8688 + 0.8436·sqrt(ε(c + 0.4)/(1 − ε)) < 1, with ε = k/d.

**Why energy can never close the wedge** [C + A]. Boyd's family has e_out ≈ 0.17, yet |p_k|/N = |cos α| = 0.76 at k = d/3 (α = arg of a complex root of w³ + w² − 1). An O(1) log-gas energy does not control Weyl sums at frequency k ≈ N/2. Pull-backs keep e_full fixed while making p_k of order d. So any energy principle valid on Boyd's family is useless near k = d/3. It can only help in the lower part of the wedge.

## 4. Ranked table

| # | idea | gain at (4,41) / (5,60), zero remainder | d → ∞ | status | next step |
|---|---|---|---|---|---|
| 1 | ALD_out(c) for k ≤ d/5, c ≈ 0.17 to 0.30 | 0.9965 → 0.978 to 0.992 / 0.9918 → 0.975 to 0.987 | k < d/24 to d/30 [H] | conjecture. Consistent with Boyd's family and the 25 data points with k/d < 0.2 (weak: d ≤ 33, all G ≥ 2). Unproved; it is a "no-log" equidistribution statement, so at least as hard as O2 | check e_out on small-house lists at d = 40 to 80 (search runs); sharpen the relaxation (the 0.38 Fekete offset), which could double the usable c |
| 2 | ALD_full(C), C = 0.33 (all data) | not computed: needs a joint inner + outer energy LP; inner Weyl sums can cancel outer ones (\|p_in\| ≤ k) | [H] single-mode k < d/26 | conjecture; the most natural form; holds on all 361 units and on Boyd (0.0534 exactly) | joint LP with inner masses (ν0, μ2) in the energy |
| 3 | Exclude the O1 clusters (separation / cluster LD) | 0 / 0 | 0 | DEAD END [C]: the optimal face contains unclustered measures, E(v*) = 0.35 relaxed | — |
| 4 | \|Disc\| ≥ 1 or Res(P,P*) as the β-ensemble energy | 0 / 0 (budget e ≈ 3.9 ≫ 0.35) | 0 | DEAD END (reconfirms fp_IDEAS §1, now explained: integrality is a log d-level constraint) | — |
| 5 | Literal β-ensemble LDP at speed N² (macroscopic) | 0 | 0 | DEAD END [A]: the relevant deviations are moderate (energy O(N), macroscopic rate 0) | — |

**Bottom line.**
- The Coulomb-gas comparison turns O1 and O2 into one precise gap. Integrality controls the log-gas energy at level log d. Gains need control at level O(1) (ALD).
- Even full O(1) control helps only modestly (about 2% of the budget at the test points, k < d/24 asymptotically). It provably cannot reach k ≈ d/3, because Boyd's family shows that an O(1) energy is compatible with Θ(d) Weyl sums.
- So ALD is not the missing input for the wedge; at best it is a small lower-wedge improvement, and it is unproved.
