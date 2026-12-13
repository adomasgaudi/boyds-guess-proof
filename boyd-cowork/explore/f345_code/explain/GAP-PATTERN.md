Status: EXPLAIN (gap-pattern agent, 12 Dec 2026, about 21:30; AI-only, unrefereed). No new computation: every number comes from f345_code/GAP-PATTERN.md and the logs it cites (gp_run1.log, gp_run2.log, gp_true_14.log, region.log, search/SEARCH-LOG.md, K4-OPUC.md). Diagrams: GAP-PATTERN-overview.svg (the whole project on a (d, k) chart) and GAP-PATTERN-law.svg (why the front sits where it does).

Labels:
- [P]: proved (Arb lines in region.log after the bug marker, or the exact search);
- [N]: float computation;
- [C]: projection or conjecture;
- [H]: heuristic.

## 1. In plain language

We have two tools.

**The exact search** checks every candidate polynomial up to degree 31.
- It does not care about k.
- Each extra degree costs about 1.6 times more CPU, so it creeps forward slowly: ten times more CPU buys about 5 degrees.

**The certificates** prove the bound for all large degrees at once, for one k at a time.
- They work as soon as the degree per inside root, D = d/k, is large enough.
- How large depends on k:
  - about 7 for k = 1;
  - about 12 for k = 4;
  - about 13 to 14 for k = 5;
  - about 16 for k = 7.
- So the first degree they reach, d0 = k times D, grows roughly like k squared.

The open gaps (k = 4: 32-43, k = 5: 32-74) are simply the stretch between the search front at 31 and this quadratic certificate front.

**Why the certificate front moves right.**
- The inequality has a fixed safety margin: mu = 1 - theta^(-1/2), the room that is left as d -> infinity.
- The certificates waste part of that margin. The waste shrinks as roots get more room, but slowly: like 1 over the square root of D.
- Each extra inside root adds a roughly fixed amount of waste. Half comes from not knowing where the inside roots are; half from the Schur remainder (coupling to the lower moments).
- So the waste fits under the margin only at a larger D.

**This is not a property of Boyd's problem.**
- The problem is tight only at d/k = 3 (Boyd's family x^(3k) + x^(2k) - 1).
- At d/k of 6 and more, small examples have a lot of room.
- The gaps are where two tools stop. They do not mark where the truth gets hard.

## 2. Goal

- **Rows:** k = 4, degrees 32..43; k = 5, degrees 32..74. Also k >= 6 for all d >= 32, which nobody has run.
- **Inequality:** house(P)^d >= theta^(3/2) for every non-reciprocal unit P of degree d with k roots inside the unit circle.
- **What the certificates must show:** at every admissible x = log M <= x_top = L_B (1 - k/d) and every first index m <= min(k, d - k), with L_B = (3/2) log theta,

  g_m = (2 m sinh x + rem_m + B_m)/m < 1.

  This is a contradiction with |S_m| >= m.

## 3. Where it is stuck: the exact quantity

The binding condition is always m = k at the top x [N, gp_run1.log, every row with k = 2..7]. Write D = d/k.

Split the certificate bound as B_k/k = ideal(D) + loss_k(D), where ideal(D) = (2 L_B/pi) sin(pi/D) is the equidistribution value. To first order in 1/D [P, elementary], the condition g_k < 1 is

  loss_k(D) + rem_k(D)/k  <  mu + eps/D,

with
- mu = 1 - theta^(-1/2);
- eps = 2 L_B (cosh L_B - 1), a small correction (about 0.08).

The left side behaves like lambda_k / sqrt(D): the Erdos-Turan rate that the cyclotomic certificates achieve (INSIGHT-B section 3). Hence the front is at

  sqrt(D*_k) = 2 eps / (lambda_k - sqrt(lambda_k^2 - 4 eps mu)),  roughly D*_k = (lambda_k/mu)^2,  d0(k) = k D*_k.

**Values at the front** [N, gp_run1.log via GAP-PATTERN.md section 2]:

| k | 1 | 2 | 3 | 4 | 5 | 6 | 7 |
|---|---|---|---|---|---|---|---|
| lambda_k | 0.381 | 0.418 | 0.447 | 0.475 | 0.502 | 0.527 | 0.548 |
| D* | 6.9 | 8.8 | 10.3 | 11.9 | 13.4 | 14.9 | 16.2 |
| d0 = k D* (float) | 6.9 | 17.6 | 31.0 | 47.5 | 66.9 | 89.7 | 113.6 |
| certified [P] | - | 22 | 31 | 44 (46 without confinement) | 75 | - | - |

- Fit: d0 = a k^2 + b k with a = 1.54 and b = 5.67, fitted on k <= 5.
- The fit predicted k = 6 and 7 as 89.7 and 115.4; the float runs gave 89.7 and 113.6.
- Linear and exponential fits are rejected.

**Needed.** To close k = 4 at d = 32 we would need lambda_4 near 0.36. That is lower than lambda_1, the k = 1 value. For k = 5 at d = 32 we would need D* = 6.4, also below the k = 1 front.

**Conclusion.** With cyclotomic certificates as they are, no amount of tuning closes 32-43 or 32-74. Even the pure k = 1 method only starts at D about 7.

**Mechanism** (one paragraph for a mathematician). The certificate LP is Smyth's auxiliary-function method with cyclotomic resultants as the only arithmetic. Its dual is a swept root measure that may cluster between low-order roots of unity, so it controls the outer Weyl sum at frequency k only at rate about 1/sqrt(D). The margin mu = 1 - theta^(-1/2) is fixed. So the front sits where lambda/sqrt(D) meets mu.

The k-dependence of lambda has two sources, measured at D = 10 [N]:

| k | 2 | 3 | 4 | 5 | 6 | 7 |
|---|---|---|---|---|---|---|
| inside-root relaxation (concave in k) | 0.019 | 0.032 | 0.041 | 0.049 | 0.055 | 0.060 |
| Schur remainder (convex in k) | 0.010 | 0.020 | 0.032 | 0.046 | 0.061 | 0.078 |

- The inside-root relaxation comes from allowing inside roots anywhere in the certificate, including under the peaks of W.
- The Schur remainder is the coupling to I_1..I_(k-1).
- Pull-back z -> z^k explains the k = 1 floor d0 >= 7 k. The excess above it is exactly what the pull-back principle (INSIGHT-A section 5) would forbid.

**The k = 5 "jump".** Going from 55 to 67 is this law. Going from 67 to 75 is campaign position: fork 3 works downward from 75, and the float slack at 75 is still 1 - 0.9953. The binding x for k = 5 sits slightly below the top, which moves the expected stall point to about 66-69 [N, gp_run2.log].

**The search wall** [P for d <= 31; extrapolation [H]]:
- nodes grow by a factor of 1.62 per degree (d = 28..31);
- 20103 CPU s at d = 31;
- extrapolated: about 23 CPU h at 34, about 1.7e3 CPU h at 43, about 1e8 CPU h at 66.

**Why gap-free k <= 3 is luck.** d0(3) = 31.0 coincides with the search wall at 31, which is set by the CPU budget.

## 4. Strategies tried (in this line and in the ones it depends on)

| idea | result | why it failed / what it gave | file |
|---|---|---|---|
| Fit d0/k as a constant (about 11) | wrong: predicts 55 for k = 5 | D* rises about 1.5 per k | GAP-PATTERN.md section 1 |
| Ideal per-x LP budget for k = 1..7 (float) | limits 6.9, 17.6, 31.0, 47.5, 66.9, 89.7, 113.6 | the law above; k = 6, 7 predicted before measured | gp_run1.log |
| Check that m = k binds | yes, at every k = 2..7; g_(k-1) is lower by 0.010 to 0.020 at the front | m < k walls sit at about d0(k-1) ("staircase") | gp_run1.log |
| x-profile at the fronts | top x binds for k <= 4; plateau just below the top for k = 5 (about 0.0013 higher) | moves the k = 5 limit by about 2 degrees | gp_run2.log |
| True slack of the problem (height 1, d <= 14) | log(house^d)/L_B is exactly 1 at d/k = 3 and >= 1.65 at every d/k >= 6 sampled | the problem has room exactly where the method has none | gp_true_14.log |
| (other agents) more keys, non-cyclotomic keys, tilt, energy terms, literature equidistribution | 0 to 0.6 % gain, or dead ends | dual saturation; self-energy cost | INSIGHT-B.md, K4-EQUI.md, f9_TILT.md |
| (other agents) confinement lemma | k = 4: 46 -> 44 [P] | lowers lambda_4 by about 0.01 to 0.02 only | fc_NOTE.md |
| (other agents) coupled Verblunsky LP at m = k | g_4(41): 1.0071 -> 0.983 [N] | removes the whole k = 4 excess (lambda drop about 0.077) | K4-OPUC.md |

## 5. Plan (ranked; owner's rule now: no runs, so these are proposals)

| # | step | expected gain | cost | what would kill it |
|---|---|---|---|---|
| 1 | Coupled Verblunsky LP at m = k, made finite (g-boxes, Lemma T + Lemma B), then rigorous | k = 4 to about 32-36 [C]; k = 5 to about 48 (then the m = 4 wall binds) [C] | float about 1 CPU h; Arb: many hours; about 3 agent h + a referee pass | the discretised sup over g losing more than about 0.01 at d = 41 |
| 2 | An m < k analogue: bound the free inside parameters gamma_m..gamma_(k-1) jointly with the outside | needed for each further step down the staircase | paper first, about 2 agent h | no usable joint bound (c_in is not determined) |
| 3 | Lower lambda_1 itself (a better Erdos-Turan constant for conjugates: energy/discriminant inside the LP) | about 0.6 k degrees per 0.01 of lambda, for every k at once | paper + a small LP | K4-EQUI's self-energy floor: no explicit input reaches this at D about 10 |
| 4 | Let fork 3 finish k = 5 downward | 75 -> about 66-69 | already queued (Arb hours) | none; it is predicted to stall there |
| - | Not worth doing: sharper remainder alone (at most about 4 degrees), more cyclotomic keys, more search CPU (about 5 degrees per factor 10) | | | |

## 6. Honest risk

- The float budget uses ideal per-x LPs (keys q <= 80, multiples up to 40 m) and a sampled box remainder (f9_tilt.supbox). It is not an upper bound.
  - Calibration exists only at k = 3 (certified 31 at float 1.0000) and k = 4 (certified 46 at float 1.0014). For k >= 5 the pipeline could differ by more.
- The "law" is an exact rewriting plus fitted constants.
  - lambda_k is measured, not derived.
  - The closed formula reproduces d0 by construction. The real test was the k = 6, 7 prediction, and k = 7 was only checked at the top x.
  - The long-range growth (k^2, k^3, or k (log k)^2) is not determined by k <= 7.
- For D >= 50 the LP's fixed key cap inflates the loss (a tool artefact). It does not affect D <= 20, where all fronts lie.
- The coupled-LP projections (32-36, about 48) rest on K4-OPUC's float numbers at d = 41 and on scaling them to k = 5. Both are [C].
- The "true slack" table covers height 1 and d <= 14 only. It is a heuristic about where the problem is hard, not evidence about d >= 32.
- The certified rows rely on the unrefereed pipeline. 44-45 for k = 4 rely on the unrefereed confinement lemma.
