Status: DONE (gap-pattern agent, 12 Dec 2026, about 80 min, AI-only, unrefereed; float experiments plus reading). Verdict: the thresholds 22, 31, 44, 75 follow a law of the certificate method, not of the problem. The method's own float limits are d*(k) = 7, 17.6, 31.0, 47.5, 66.9, 89.7, 113.6 for k = 1..7. They fit d* = a k^2 + b k (quadratic, not linear, not exponential), and the fit predicted k = 6 and 7 before those runs finished. The law: the cyclotomic loss decays only like 1/sqrt(D) in D = d/k, while the margin it must fit into is the fixed constant mu = 1 - theta^(-1/2). Every extra root inside adds a roughly constant amount to the loss coefficient. The jump to 75 at k = 5 is mostly campaign position: the method's own float limit is about 67. The gaps are where the certificate curve meets the search wall at d about 31 (cost about 1.6x per degree). That meeting is a coincidence of two tools' costs; Boyd's extremal ratio d/k = 3 plays no role in it. Nothing here changes a PROOF OK line.

Labels: [P] proved here on paper (elementary), [N] float computation, [H] heuristic, [R] read from logs or notes. Scripts (new, float, one process): gp_budget.py, gp_fit.py, gp_law.py, gp_true.py in this folder; raw output gp_run1.log, gp_run2.log.

Notation: L_B = (3/2) log theta; x_top = L_B (1 - k/d) (the largest admissible x = log M); D = d/k.
- mu = 1 - 2 sinh L_B = 1 - theta^(-1/2): the d -> infinity margin.
- eps = 2 L_B (cosh L_B - 1): the 1/D correction, explained in section 2.
- g_m(k, d, x) = (2 m sinh x + rem_m + B_m)/m: the float budget of condition m. B_m is the ideal per-x cyclotomic LP optimum (f9_tilt.CertLP, keys q <= 80 plus multiples of m up to 40 m, nt >= 2400). rem_m is the Schur remainder over the box of lower moments (f9_tilt.supbox). It is the same quantity as fork 9's "base" (it reproduces 1.0071 at (k, d) = (4, 41) and 1.0049 at (5, 60)).

## 1. Data: three different kinds of "threshold" are mixed in 22, 31, 44, 75 [R + N]

| k | certified d0 (region.log, after the bug marker) | what stopped it there | float method limit d* (g_k = 1 at x_top) | d*/k | calibration: float g_k at the certified d0 |
|---|---|---|---|---|---|
| 1 | - | - | 6.9 | 6.9 | (BOYD-F: certified 9) |
| 2 | 22 | effort: never pushed lower, the search covers d <= 31 (BOYD-F first session: 20, 21 pass as float, 19 fails) | 17.6 | 8.8 | 0.9907 |
| 3 | 31 | the method limit, which happens to equal the search frontier: 31 needed adaptive cells and failed with four other certificate sets | 31.0 | 10.3 | 1.0000 |
| 4 | 46 standard; 44 with the confinement lemma | the method limit; confinement buys 2 degrees | 47.5 | 11.9 | 1.0014 (46), 1.0035 (44) |
| 5 | 75 (73, 74 pass probes, unverified) | campaign position: fork 3 works downward from 75 and has not yet hit the wall | 66.9 | 13.4 | 0.9953 (75) |
| 6 | - | - | 89.7 | 14.9 | - |
| 7 | - | - | 113.6 | 16.2 | - |

Calibration [N + R]. The rigorous pipeline matched or beat the float budget at k = 3 and k = 4: it certified 31 at float 1.0000 and 46 at float 1.0014. So "float g_k = 1 at the top" is a fair proxy for the method's limit, to within about 1 to 2 degrees. At k = 5 the certified 75 still has float slack 1 - 0.9953 > 0, about 8 degrees of room.

Prediction for fork 3 [N]: the k = 5 downward campaign should certify down to about 66-69 and then stall. The binding x for k = 5 is slightly below the top (section 3), and the pipeline beat the float budget by 1 to 2 degrees at k = 4. This matches the coordinator's "32 to about 65".

So the honest sequence of method limits is d* = 6.9, 17.6, 31.0, 47.5, 66.9 for k = 1..5. The ratios d*/k = 6.9, 8.8, 10.3, 11.9, 13.4 rise by an almost constant amount, about 1.5 per extra inside root. The user's ratios 11, 10.3, 11, 15 look erratic only because 22 and 75 are effort artefacts.

## 2. The law [P for the algebra, N for the constants]

Condition m = k at x = x_top, written in D = d/k:

  g_k = 2 sinh(L_B (1 - 1/D)) + B_k/k + rem_k/k < 1.

Split B_k/k = ideal(D) + loss_k(D). Here ideal(D) = (2 L_B/pi) sin(pi/D) is the equidistribution value (INSIGHT-B (b), the bathtub at the top). Expanding to first order in 1/D [P]:
- 2 sinh(L_B(1 - 1/D)) = theta^(-1/2) - 2 L_B cosh(L_B)/D + O(1/D^2);
- ideal(D) = 2 L_B/D + O(1/D^3).

The two 1/D terms almost cancel, leaving -eps/D with eps = 2 L_B (cosh L_B - 1), which is small. So the condition is exactly

  **Lambda_k(D) := loss_k(D) + rem_k(D)/k  <  mu + eps/D,   mu = 1 - theta^(-1/2).**

In words: the threshold is the degree ratio at which the certificate loss plus the Schur remainder fits under the margin 1 - theta^(-1/2). This is the "0.12 loss vs 0.131 margin" of the coordinator note, made exact. At every threshold the loss is between 0.122 and 0.145 [N, table below].

The loss decays at the Erdos-Turan rate [N, consistent with INSIGHT-B section 3]: sqrt(D) Lambda_k(D) is nearly flat in D over 8 <= D <= 20. Write Lambda_k(D) = lambda_k/sqrt(D). Solving the quadratic in 1/sqrt(D) [P]:

  **sqrt(D*_k) = 2 eps / (lambda_k - sqrt(lambda_k^2 - 4 eps mu)),   d0(k) = k D*_k,**

and for large lambda_k, D*_k is about (lambda_k/mu)^2.

Measured at the thresholds [N, gp_law.py and the inline run; lambda is evaluated at D*]:

| k | D* | 2 sinh x_top | B_k/k | ideal | loss | rem_k/k | lambda_k | D* from the formula | k D* |
|---|---|---|---|---|---|---|---|---|---|
| 1 | 6.90 | 0.737 | 0.263 | 0.118 | 0.145 | 0 | 0.381 | 7.2 | 7.2 |
| 2 | 8.80 | 0.765 | 0.231 | 0.094 | 0.137 | 0.004 | 0.418 | 9.0 | 17.9 |
| 3 | 10.33 | 0.781 | 0.213 | 0.080 | 0.133 | 0.006 | 0.447 | 10.4 | 31.3 |
| 4 | 11.88 | 0.792 | 0.200 | 0.070 | 0.130 | 0.008 | 0.475 | 11.9 | 47.7 |
| 5 | 13.38 | 0.801 | 0.189 | 0.063 | 0.127 | 0.010 | 0.502 | 13.4 | 67.2 |
| 6 | 14.95 | 0.808 | 0.180 | 0.056 | 0.124 | 0.012 | 0.527 | 15.0 | 89.8 |
| 7 | 16.23 | 0.812 | 0.174 | 0.052 | 0.122 | 0.014 | 0.548 | 16.3 | 113.9 |

Growth in k [N]. lambda_k rises by about 0.03 per extra inside root. The increments are 0.037, 0.029, 0.028, 0.027, 0.026, 0.021: linear with a slight concavity. Because D* depends almost linearly on lambda in this range, D*_k is about linear in k, and d0 is quadratic.

Fits on the float limits [N]:
- Fitted on k = 1..5: d* = a k^2 + b k with a = 1.54, b = 5.67, residuals below 0.4.
- Out-of-sample prediction from that fit: k = 6: 89.7, observed 89.7; k = 7: 115.4, observed 113.6.
- Fit on k = 1..7: a = 1.48, b = 5.93.
- The lambda-linear form (lambda_k = 0.355 + 0.030 k, fitted on k <= 5) predicts 92 and 121; it overshoots because the increments are slightly concave.
- Linear d0 = c k: residuals of +-3 with a systematic sign pattern. Rejected.
- Exponential: successive ratios d*(k+1)/d*(k) = 2.55, 1.76, 1.53, 1.41, 1.34, 1.27 keep falling. Rejected.
- Long range [H]: if lambda_k kept growing linearly, D* would grow like (lambda_k/mu)^2, i.e. d0 like k^3. If lambda_k grows like log k (also a fair fit: lambda = 0.367 + 0.086 log k), d0 grows like k (log k)^2. The data at k <= 7 cannot separate these.

Predictions (float method limits; certified values typically 0 to 2 lower with effort):

| k | d0 |
|---|---|
| 6 | about 88-90 |
| 7 | about 112-115 |
| 8 | about 140-150 |

## 3. What makes lambda_k grow with k, and which m binds [N + R]

Decomposition of sqrt(D) (g_k - g_1(D)), i.e. the excess of k over the pulled-back k = 1 problem, at D = 10 [N, gp_law.py]:

| k | excess | from the inside-root relaxation | from the Schur remainder |
|---|---|---|---|
| 2 | 0.029 | 0.019 | 0.010 |
| 3 | 0.052 | 0.032 | 0.020 |
| 4 | 0.074 | 0.041 | 0.032 |
| 5 | 0.095 | 0.049 | 0.046 |
| 6 | 0.116 | 0.055 | 0.061 |
| 7 | 0.138 | 0.060 | 0.078 |

- The total excess is almost exactly linear, about 0.022 per extra inside root.
- Its two parts behave oppositely:
  - The inside-root relaxation (the term (L0/d)(k w0 + w1 x), with inside roots allowed under the peaks of W) is concave in k: increments 0.013, 0.009, 0.008, 0.006, 0.005.
  - The remainder is convex: increments 0.010, 0.012, 0.014, 0.015, 0.017.
  - They are equal at k = 5. From k = 6 on, the remainder dominates.
- Pull-back check [N]. With the inside allowance removed, frequency k at degree k D costs what frequency 1 costs at degree D. That is the floor d0 >= k D*_1, about 7 k. All the superlinear growth comes from the two excess terms, and pull-back would forbid both (INSIGHT-A section 5, PB). This sharpens INSIGHT-A section 4 with cleaner data. INSIGHT-A's older table (41, 54, 76) predates the fixed pipeline and the per-x ideal LP.

Which m binds [N + R]:
- In every row computed (k = 2..7, every d) the maximum over m of g_m is at m = k. The next one, g_(k-1), is lower by 0.010 to 0.020 near the threshold. Examples: k = 5, d = 65: g4 = 0.9885 against g5 = 1.0012; k = 7, d = 115: g6 = 0.9913 against g7 = 0.9994.
- The m = k - 1 conditions reach 1 much earlier. For k = 5, g4 = 1 at d about 47.5 (this is the "m = 4 fails below about 56" of BOYD-F345 section 6, now about 47.5 with the ideal LP). For k = 6, g5 = 1 at d about 69; for k = 7, g6 = 1 at d about 92.
- **Staircase.** The m = k - 1 wall with k inside roots sits within about 2 degrees of the m = k wall of k - 1 (47.5 against d*(4) = 47.5; 69 against 66.9; 92 against 89.7). So any tool that improves only the top condition m = k can at best move d0(k) down to about d0(k - 1). Below that, the next condition binds.
- The failing cells in region.log are at x/top of 0.98 to 1. Examples: (k, d) = (3, 31) fails at x in [0.3714, 0.3804], with top 0.3804; (4, 46) fails at m = 4, sig = -1, x = 0.3827, with top 0.3851.
- Index lemma: m <= min(k, d - k). Since d0 >= 7 k, d - k never restricts, so m ranges over 1..k and the binding m is always the largest, m = k.

x-profile [N, gp_run2.log; x/top = 1, 0.97, 0.93, 0.87, 0.78]:

| (k, d) | g_k at x/top = 1 / 0.97 / 0.93 / 0.87 / 0.78 |
|---|---|
| (2, 22) | 0.9907 / 0.9890 / 0.9847 / 0.9732 / 0.9438 |
| (3, 31) | 1.0000 / 0.9986 / 0.9939 / 0.9831 / 0.9532 |
| (4, 46) | 1.0014 / 1.0012 / 0.9984 / 0.9902 / 0.9640 |
| (5, 74) | about 0.9958 (interpolated) / 0.9966 / 0.9971 / 0.9929 / 0.9723 |

- For k <= 4 the binding point is the top x, or a flat plateau just below it.
- For k = 5 the maximum moves slightly below the top (x/top about 0.93 to 0.95) and is higher by about 0.0013. This shifts the k = 5 limit up by about 2 degrees, to d* about 67-69. The k = 6, 7 values in the tables are top-x values, so they may be optimistic by a similar 1 to 3 degrees. The S0 cap rule (4 sinh x < 1, i.e. x < asinh(1/4)) is irrelevant there: 4 sinh x_top is about 1.6.

The remainder and S0 [R + N]:
- (S0) bounds the whole of |S_m|/m by 4 sinh x prod (1 - gamma_j^2). It is the crude CF radius, not the remainder that matters.
- The exact Schur remainder per root, rem_k/k, at the threshold is 0.004, 0.006, 0.008, 0.010, 0.012, 0.014 for k = 2..7, i.e. about 0.002 k.
- At fixed D = 10, sqrt(D) rem_k/k is 0.010, 0.020, 0.032, 0.046, 0.061, 0.078 for k = 2..7: convex, with increments rising from 0.010 to 0.017.
- This is the growth "with m" the user asked about. It enters lambda at about 1/10 of the loss, but it is the part that grows fastest.

## 4. Why k = 5 jumps (75 instead of the 55 of a linear extrapolation) [R + N]

Two separate effects:
1. **55 to 67 is the law, not a jump.** The constant-ratio extrapolation d0/k = 11 is wrong. D* rises by about 1.5 per k, because lambda rises by about 0.03 per k and D* goes like (lambda/mu)^2. At k = 5, lambda = 0.50 gives D* = 13.4, so d* = 67.
   - Of the extra 12 degrees over a k = 4-like ratio, about half comes from the remainder at m = 5: rem/k = 0.010, against 0.008 at k = 4. The m = 5 remainder is 48 % of the excess at D = 10, up from 43 % at k = 4.
   - The other half comes from the inside-root relaxation with five roots.
   - The pulled-back frequency-1 part of the LP is the same for every k at the same D.
2. **67 to 75 is campaign position, not the method.**
   - Fork 3 started from 75 and works down. 74 and 73 pass rigorous probes; 72..66 were queued at 19:56 (f3_down.sh).
   - The float budget at 75 is 0.9953, with 1 - 0.9953 of slack left.
   - The k = 5 pipeline is also costlier per degree: m = 5 B&B with 4-cell groups, nx = 480, 50-80 certificates per degree, about 1 h of Arb per degree in the logs. That slows the descent but does not move the limit.
   - The grid is not the cause: k = 5 used finer x-cells than k = 4.

## 5. Two methods meeting, or the problem itself? [R + N + H]

The search wall [R, search/SEARCH-LOG.md]:
- Nodes: 8.17e8, 1.33e9, 2.15e9, 3.47e9 for d = 28..31, a ratio of 1.62 per degree.
- CPU: 6436, 10552, 13557, 20103 s.
- The search is k-blind (it covers all P with house^d <= theta^(3/2)).
- Extrapolation at 1.61x per degree from 20103 s at d = 31:
  - d = 34: about 23 CPU h;
  - d = 43: about 1.7e3 CPU h;
  - d = 66: about 1e8 CPU h.
- So the search frontier is d_S = 31 + log(T / 5.6 CPU h)/log(1.61). Ten times more CPU moves it by about 5 degrees.

The certificate frontier is d0(k), about a k^2 + b k. The gap for given k is [d_S + 1, d0(k) - 1]. It is empty for k <= 3 only because d0(3) = 31.0 happens to equal d_S = 31. That is a coincidence of two independent cost curves: a CPU budget on one side, and theta-constants plus the cyclotomic Erdos-Turan constant on the other.

The gaps are therefore the meeting region of a logarithmic front (search) and a quadratic front (certificates). They are not a feature of the problem [H, supported by the points below]:
- **Where the problem is tight.** Boyd's guess is tight only at d/k = 3 (Boyd's family; INSIGHT-A section 2). The open cells (k = 4: D from 8 to 10.75; k = 5: D from 6.4 to 14.8) are at 2 to 5 times that ratio.
- **The ideal method has no wall there.** With equidistribution-quality certificates the loss would be 0 and the condition would read 2 sinh(L_B(1 - 1/D)) + ideal(D) < 1. That holds for every D > 1 [N]. Theorem R's ideal limit puts the method's own boundary exactly at D = 3 [EX, INSIGHT-A section 3]. So D* about 7 to 16 is entirely the cyclotomic loss: its decay is only lambda/sqrt(D) where the ideal would be about 1/D. Nothing about Boyd's ratio 3 sits at 7..16.
- **Pull-back.** house^d and k/d are invariant under z -> z^j. So the true extremal value at (k D, k) is at most the one at (D, 1), and the k = 1 problem has no special difficulty near D = 7 (search: no counterexample for any d <= 31).
- **True slack** [N, gp_true.py; heuristic only: height 1, d <= 14, reducible P included]. Take the minimum of log(house^d)/L_B over monic non-reciprocal P with coefficients in {-1, 0, 1} and |P(0)| = 1, by (d, k). Including reducible P can only lower the minimum, so the numbers are conservative.
  - It is exactly 1 at D = d/k = 3 (Boyd's family: d = 3, 6, 9, 12).
  - It is 1.17 at D = 3.5, and 1.33 to 1.44 at D = 4 to 4.3.
  - It is 1.36 at D = 5.
  - At every cell with D >= 6 in the sample it is at least 1.65: for example (d, k) = (14, 2) gives 1.650, (13, 2) gives 1.769, (12, 2) gives 1.854, and k = 1 gives 1.65 to 1.90.
  - So the problem has about 65 % slack in log(house^d) at exactly the ratios D = 6..16 where the method has none. This is consistent with pull-back: the (k D, k) value equals the (D, 1) value along pulled-back polynomials, e.g. (12, 2) = (6, 1) = 1.854.

## 6. Verdict and the single most effective change

Verdict [N + H]:
- The pattern is a law of the tool, not a coincidence and not a property of Boyd's problem.
- d0(k) = k D*(lambda_k), with sqrt(D*) = 2 eps/(lambda_k - sqrt(lambda_k^2 - 4 eps mu)), mu = 1 - theta^(-1/2) and eps = 2 L_B (cosh L_B - 1).
- lambda_k is the 1/sqrt(D) coefficient of (cyclotomic loss + Schur remainder per root). It starts at the k = 1 value (0.38) and grows by about 0.03 per inside root.
- The deep part is real but belongs to the method:
  - cyclotomic certificates are an Erdos-Turan theorem at rate 1/sqrt(D) (INSIGHT-B section 3);
  - the margin 1 - theta^(-1/2) is fixed;
  - so the crossing sits near (lambda/mu)^2, i.e. D about 7 to 16.
- The meeting with the search at 31 is an accident of CPU budgets.

Single change that would shrink the gaps most [N, from the formula]:
- **Lower lambda_k at m = k by removing the inside-root relaxation and the remainder together.** That is the coupled Verblunsky LP of K4-OPUC.md: exact c_in when m = k, with O_1..O_(k-1) tied to the inside parameters inside one LP. It is the only candidate that attacks both excess terms of section 3.
- K4-OPUC measured g_4 going from 1.0071 (with remainder) to 0.983 at d = 41. In this note's units that is a drop of lambda_4 by (1.0071 - 0.983) sqrt(41/4), about 0.077. That is the whole k = 4 excess over the pulled-back k = 1 floor (0.074 at D = 10): the coupling removes both excess terms at once.
- By the formula, lambda_4 = 0.398 gives D* = 8.0, i.e. 32 for m = 4 alone. Adding K4-OPUC's rationalisation loss (about 0.006 in g, i.e. 0.02 in lambda) gives lambda about 0.42, D* about 9.1 and d0(4) about 36. This matches K4-OPUC's own projection (36 borderline, 41 safe).
- At about 32 the m = 3 wall takes over (staircase, section 3).
- For k = 5 the same coupling, if it again removes the excess, brings the m = 5 condition to about 40-45. Then the m = 4 wall at about 47.5 binds, so d0(5) would be about 48.
- So the coupled LP closes k = 4 down to about 32-36 and k = 5 down to about 48. Closing further needs an m < k analogue: when m < k, c_in is not determined, because its parameters gamma_m..gamma_(k-1) are free.
- All of these are float projections, not proofs.
- Cheaper partial versions:
  - confinement only: lambda down about 0.01 to 0.02, worth 2 to 3 degrees (as observed: 46 to 44);
  - more keys or more CPU: 0.
- Anything that lowers lambda_1 itself (a better Erdos-Turan constant for conjugates, e.g. an energy/discriminant input, INSIGHT-B section 5 item 1) would shift every k at once by k (dD*/dlambda) (delta lambda), about 0.6 k degrees per 0.01 of lambda. K4-EQUI found no explicit input that does this at D about 10.

What would NOT help: a sharper remainder alone. At k = 4 it is 43 % of the excess, so it is worth at most about 4 degrees. More cyclotomic keys or finer key sets (dual saturation, INSIGHT-B section 2). Exact search (5 degrees per factor 10 of CPU).

## 7. Raw data and checks

- gp_run1.log: one JSON line per (k, d), x = x_top: z_m (zero remainder) and g_m (with remainder) for every m <= k. k = 1: d = 6..400; k = 2..6: grid around the threshold up to 400 (k = 6 to 110); k = 7: d = 60..115 (the run was stopped after the crossing).
- Large-D caveat [N]: sqrt(D) B_1 rises again for D >= 50 (0.70 at D = 50, 1.28 at 400). That is the fixed key cap (q <= 80, multiples to 40 m) of CertLP, as INSIGHT-B section 2 predicts. It does not affect D <= 20, where every threshold lies.
- gp_law.py also tests a cruder variant: a D-independent shift beta_k(D) = beta_1(D) + gamma (k - 1). It underfits small k (by 1 to 3 degrees for k = 2..4), because the excess is larger at small D. The lambda form of section 2, evaluated at D*, is the one to use.
- Calibration against fork 9: g_4(41) = 1.0071 and g_5(60) = 1.0049, identical to f9_runs.log "base".
- x-profile: gp_run2.log (table in section 3).
- True slack: gp_true_14.log, one line per d, minimum log(house^d)/L_B for each k (section 5). Run time about 1 min.
- Not done: a rigorous version of anything here. The thresholds d* are float budgets with ideal per-x LPs and a sampled box remainder, calibrated against the rigorous pipeline only at k = 3 and 4.
