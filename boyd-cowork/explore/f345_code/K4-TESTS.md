Status: DONE (K4-TESTS agent, 13 Dec 2026 07:50-09:20, AI-only, unrefereed). FLOAT EXPERIMENTS ONLY: nothing here is a proof and no PROOF OK line changes. Tests of the cheap predictions in lean-team/phase2/CURIOSITY.md (N3, N5, R5.2, R9.3 (a)/(b), R9.6) and INSIGHTS.md (v2.10). At most 2 cores, under 1 GB. Logged in lean-team/HEAVY.txt as "K4T". No original script was edited.

Labels: [N] float numerics.

New scripts:
- k4T_lp.py: measure LP built on k4OPUC_lp.Prob, with optional extras: a forced real outer root, a forced real inside root, and norm-gap branches. Calibrated against Prob.solve: 0.99646 / 0.98286 at d = 41, nt = 400, identical to K4-OPUC.
- k4T_parity.py, k4T_parity2.py, k4T_wall.py: test 1 and R5.2.
- k4T_split.py, k4T_split_run.py: test 2. The counted multi-annulus Lemma B LP. Calibrated against f9_tilt.CertLP: 0.868885 unconfined and 0.826497 with the annulus [0.023, 0.166], identical; a trivial 2 + 2 split with equal annuli also gives the same value.
- k4T_duals.py, k4T_duals2.py: test 3.
- k4T_gap.py: test 4.

Logs: k4T_parity_41.log, k4T_parity_33.log, k4T_parity_k5_60.log, k4T_parity2.log, k4T_wall.log, k4T_split_m3_32.log, k4T_split_m4_41.log, k4T_duals.log, k4T_duals2.log (its first half repeats k4T_duals.log because of an import), k4T_gap41.log.

Default grid: nt = 1200 angles, keys 1..80 together with the multiples of m.

## Summary

| test | prediction | measured | verdict |
|---|---|---|---|
| 1. N3 parity, k = 4, d = 41 | gain >= 0.001 in g_4 | 0.0008 (current LP); 0.00003 (coupled g = 0); 0.00002 (coupled, sup along ridges) | **dead at d = 41** (kill rule) |
| 1. N3 parity, k = 4, d = 33 | same | 0.0031 (current LP); 0.0011 (coupled, sup along ridges); m = 3: 0.0021 | **alive at d = 33** |
| 1. N3 parity, k = 5, d = 60 | same | m = 5: 0.0005; m = 4: 0.0003; also forcing the real inside root: 0.00002 | **dead** |
| 1. "larger for sig = +1" | qualitative | yes: 0.018-0.055 for sig = +1, but sig = -1 binds | confirmed, but useless (wrong sign binds) |
| R5.2 (wall and excess smaller at odd d) | excess smaller with parity | excess LARGER (V(0) falls more than the ridge maximum) | refuted as stated; the sup still falls a little |
| 2a. 3 + 1 split, m = 3, d = 32 | gain >= 0.009; zero-remainder value < 0.985 | zero remainder: 0.9894 -> 0.9800 with ONE annulus, 3 + 1 adds only 0.0001. With remainder: 0.9971 -> 0.9904 (one annulus per cell) -> 0.9883 (3 + 1) | number met (0.0094 / 0.0087); **the split itself is not the cause** (0.0001 / 0.0021) |
| 2b. 2 + 2 and 3 + 1 on d = 41 corner boxes | a third to a half of 0.014; kill if < 0.002 | best split gains 0.0003-0.0005 on the binding corner boxes | **dead** (kill rule) |
| 3. key duals at the ridge optimum | q = 1, 2 tight there; duals jump top -> 0.96 top | sig = +1: q = 1, 2, 4 are the heaviest keys everywhere, not only on the ridge. sig = -1: q = 1, 2 have zero weight at the optimum but form the wall just past it. No jump between top and 0.96 top | half right (the wall is q = 1 / q = 2), "jump" refuted |
| 4. N5 norm-gap windows, d = 41 | dead if no slack is in its window | slacks ARE in windows (q = 14, 19, 21, 22, 26, 27, 34, 36, 38), but branching every inactive key q <= 40 gains 0.000000 | **dead at d = 41** (by the stronger test) |

## 1. N3: the parity-forced real root

### Method

For d - k odd, one outer root b is real, with 1 < |b| <= e^tau and tau = L0/d.
- It is added as an atom of mass 1 at angle 0 (b near +1) or angle pi (b near -1).
- Its radius e^s is a mixture over a grid of 30 values of s in (0, tau]. At x = top, s = tau is forced, because every outer root then sits at radius e^tau.
- The other N - 1 outer roots are treated as before (swept to |z| = 1 and |z| = e^tau).
- The bound is the max over the two branches (b near +1, b near -1); g_m is the max over sig.
- Two inside treatments:
  - "relaxed" = the current zero-remainder LP, g = (2 m sinh x + B_m)/m;
  - "exact" = the coupled point g = 0 of K4-OPUC (exact inside roots, O_n = -I_n for n < 4).

### Results [N]: g_4, current LP (relaxed inside)

| d | x | sig -1: base -> parity | sig +1: base -> parity | gain in max over sig |
|---|---|---|---|---|
| 41 | top | 0.99702 -> 0.99626 | 0.99702 -> 0.97189 | **0.00076** (nt 2400: 0.00078) |
| 41 | 0.96 top | 0.99205 -> 0.99142 | -> 0.96855 | 0.00063 |
| 41 | 0.90 top | 0.97926 -> 0.97852 | -> 0.95814 | 0.00074 |
| 33 | top | 1.00670 -> 1.00358 | 1.00670 -> 0.97758 | **0.00311** (nt 2400: 0.00310) |
| 33 | 0.96 top | 0.99941 -> 0.99823 | -> 0.97374 | 0.00118 |
| 33 | 0.90 top | 0.98525 -> 0.98387 | -> 0.95993 | 0.00138 |

### Results [N]: g_4, coupled point g = 0

| d | x | sig -1: base -> parity | sig +1: base -> parity |
|---|---|---|---|
| 41 | top | 0.98349 -> 0.98346 | 0.98349 -> 0.94740 |
| 41 | 0.96 top | 0.98019 -> 0.97931 | 0.98019 -> 0.95236 |
| 41 | 0.90 top | 0.96999 -> 0.96781 | 0.96999 -> 0.94527 |
| 33 | top | 0.99093 -> **infeasible** in both branches | 0.99093 -> 0.93621 |
| 33 | 0.96 top | 0.98626 -> 0.98299 | 0.98626 -> 0.95044 |

At d = 33, top, sig = -1, the point g = 0 is excluded outright by parity. Its neighbours are not, so a sup over g is needed (see R5.2 below).

### Other conditions [N]

- **k = 4, d = 33, m = 3, top:** 0.98796 -> 0.98590 (gain 0.0021). At 0.96 top the gain is 0.0014.
- **k = 5, d = 60, m = 5, top:** 0.99279 -> 0.99233 (gain 0.0005). At 0.96 top it is 0.0002 and at 0.90 top 0.0004. For m = 5 the two branches differ: the branch that is cheap for the adversary is the one with cos(5 theta0) = sig.
- **k = 5, d = 60, m = 4:** 0.98159 -> 0.98129 (gain 0.0003). At 0.96 top it is 0.0006.
- **k = 5, forced REAL INSIDE root** (odd k; depth grid in (0, L0], both angles):
  - gain 0.00002 to 0.00004 for the binding sign;
  - together with the outer real root, 0.0005 at m = 5.
  - Only the non-binding m = 4, sig = +1 case moves (0.0068 alone, 0.0255 together).

### Coupled value along the PICK ridges, with parity (R5.2) [N, k4T_wall.log]

Sup over g = 0 and the two ridge directions, t = 0.01..0.10, for the binding sign sig = -1:

| d | x | no parity | parity | gain |
|---|---|---|---|---|
| 41 | top | 0.98371 | 0.98369 | 0.00002 |
| 41 | 0.96 top | 0.98069 | 0.98010 | 0.0006 |
| 33 | top | 0.99112 | 0.99000 | **0.0011** |
| 33 | 0.96 top | 0.98684 | 0.98456 | 0.0023 |

For sig = +1, every value with parity stays below 0.96.

### Verdict on N3

- **Kill rule at d = 41: dead.** The gain is 0.0008 in the current LP and 0.00003 at the coupled optimum.
- **At d = 33: alive.** The gain is 0.003 in the current LP and 0.001 for the coupled ridge sup.
- **The mechanism prediction is confirmed:** sig = +1 gains 0.02 to 0.05. The q = 1 and q = 2 keys are heavy for sig = +1: in test 3 their weights are 5.4 against 0 for sig = -1.
- **But it does not help:** both signs have the same base value, so the max over sig is set by sig = -1, which parity hardly touches.
- **k = 5, d = 60: dead.**

### Verdict on R5.2

- **Refuted as stated.** With parity the PB excess max V - V(0) gets LARGER, not smaller:
  - d = 41, 0.96 top, sig -1: 0.00050 -> 0.00079;
  - d = 33, 0.96 top: 0.00059 -> 0.00157.
- The cause: parity lowers V(0) more than it lowers the ridge maximum.
- The wall does move inward in one direction: at d = 41, top, sig -1, direction (1, 0.225, 1.091), V - V(0) at t = 0.03 goes from +0.00012 to -0.00035.

## 2. Split (counted) confinement

### The LP (k4T_split.py)

The LP is the counted multi-annulus Lemma B of CURIOSITY R9.3 (a):
- Groups are formed by sorting the root depths: the deepest n_1 roots form group 1. This assignment is valid for every configuration.
- Each group j has its own profile (w0_j, w1_j) on its own two circles.
- The depth sums X_1 + X_2 = x are handled exactly by a max over the two endpoints of the interval for X_1.
- Annuli come from sampling, padded by 0.002, both gamma_4 = +-1, as in fc_budget2.

### 2a. m = 3, k = 4, d = 32, x = top [N, k4T_split_m3_32.log]

Set-up:
- c_in has parameters (e^-x, g1, g2, t, eps).
- t in [-1, 1] is cut into 17 cells, finer near +-1.
- In each cell: sup sig I_3 (affine in t) + B_3(confinement of the cell).
- "Full" means the (I_1, I_2) box from the base LPs, split 3 x 3.

| | sig +1 | sig -1 |
|---|---|---|
| zero remainder (g1 = g2 = 0): unconfined | 0.98902 | 0.98941 (= K4-OPUC's 0.9889) |
| ... one annulus per t-cell | 0.97969 | 0.97995 |
| ... 3 + 1 split | 0.97959 | 0.97988 |
| full, with remainder: current method (box + unconfined) | 0.99665 | 0.99705 |
| ... one annulus per (I-box, t-cell) | 0.99010 | 0.99042 |
| ... 3 + 1 split | **0.98764** | **0.98833** |
| ... 2 + 2 split | 0.98996 | 0.99028 |

Shape of the binding cell (t within 0.001 of sig): three roots at depths [0.115, 0.125] (about x/3) and one root at [0, 0.008], as N4 predicted.

But the single annulus [0, 0.125] already takes almost all of the gain:
- the gain comes from the INNER radius e^(-0.125), against e^(-L0) = e^(-0.42) in the current LP;
- it does not come from separating the escaping root.

Verdict:
- **Kill rule: passed.** The zero-remainder value is 0.980 < 0.985, and the gain of 0.0094 matches "at least 0.009".
- **Mechanism: wrong.** The 3 + 1 split contributes 0.0001 at zero remainder and 0.0021 with remainder (corner I-boxes). The rest is plain confinement of m = 3, which fc never applied to m < k.
- **Practical reading:** m = 3 at d = 32 drops from about 0.997 to about 0.988-0.990 with the remainder included. The 3 x 3 I-partition is coarse, so finer boxes should do better.
- **Needed for a proof:** Lemma A for the m = k - 1 pencil (t free), with the t-interval in the box.

### 2b. m = 4, d = 41: per-box annuli and splits [N, k4T_split_m4_41.log]

Set-up: the I-box from the base LPs, cut into 3^3 = 27 sub-boxes. Per box, the bound is sup_box sig I_4 + B_4(confinement of the box); the value reported is the max over the boxes.

| x | sig | no confinement | global annulus (fc) | global 3 + 1 | per-box, one annulus | per-box, best split | split gain on the binding box |
|---|---|---|---|---|---|---|---|
| top | -1 | 1.00699 | 0.99611 | 0.99535 | 0.99476 | 0.99447 | 0.00029 |
| top | +1 | 1.00247 | 0.99159 | 0.99083 | 0.98964 | 0.98958 | 0.00006 |
| 0.96 top | -1 | 1.00555 | 0.99723 | 0.99615 | 0.99529 | 0.99491 | 0.00038 |
| 0.96 top | +1 | 0.99918 | 0.99077 | 0.98970 | 0.98816 | 0.98808 | 0.00007 |

Calibration: fc reported a confined maximum over x of 0.9976 (nt 2404, pad 0.005). Here the maximum is 0.99723, at 0.96 top.

What the binding boxes look like:
- They are the corner boxes (0,0,0) and (2,0,2), the ones with the largest Schur remainder (supF 3.159).
- Their roots fill [0.057, 0.163]. The 2 + 2 and 3 + 1 groups overlap ([0.07, 0.163] with [0.057, 0.097]), so counting separates little.

Verdict:
- **Kill rule: dead.** The split gains at most 0.0005 on the binding corner boxes, against the predicted 0.005-0.007 (a third to a half of 0.014).
- Per-box annuli alone gain 0.002 over the global annulus.

## 3. Key duals at the ridge optimum (INSIGHTS v2.10) [N, k4T_duals.log, k4T_duals2.log]

Set-up: the coupled certificate of k4pick_cpl at d = 41, nt = 1200. The key weights c_q are the duals of the key constraints of the outer-measure LP.

### Key weights at g = 0 and at the logged optima

| | c_1 | c_2 | c_4 | heaviest keys |
|---|---|---|---|---|
| sig +1, top, g = 0 | 5.39 | 5.39 | 5.39 | 1, 2, 4 (75 % of sum c), then 24, 40 |
| sig +1, top, ridge optimum (-0.034, 0.003, 0.036) | 5.46 | 5.34 | 5.34 | same |
| sig +1, 0.96 top, ridge optimum (0.054, 0.003, -0.057) | 5.00 | 5.08 | 5.07 | same |
| sig -1, top, g = 0 | 0 | 0 | 0 | 8 (5.39), 3, 6, 12 (2.07 each) |
| sig -1, top, ridge optimum (-0.042, -0.016, -0.042) | 0.009 | 0 | 0 | 8, 6, 12, 3 |
| sig -1, 0.96 top, ridge optimum (0.077, 0.017, 0.084) | 0.043 | 0 | 0 | 8, 3, 12, 6 |

### Along the ridge, same direction at both x

| | where the wall is | which weight jumps |
|---|---|---|
| sig -1, direction with g1 < 0 | top: between t = 0.04 and 0.05; 0.96 top: between 0.06 and 0.07 | c_1: 0.01 -> 1.29 -> 9.6 (top), 0.06 -> 1.5 -> 8.5 -> 28 (0.96 top) |
| sig -1, direction with g1 > 0 | top: about 0.035; 0.96 top: about 0.085 | c_2: up to 43 (top), up to 989 (0.96 top) |
| sig +1 | top: 0.035-0.04; 0.96 top: 0.06 | c_1 (g1 < 0) or c_2 (g1 > 0) |

The tilt multiplier mu_1 on O_1 grows together with the jumping weight.

### Verdict on v2.10

- **Confirmed:** the wall is an O_1 wall made by the q = 1 and q = 2 keys. Which of the two depends on the SIGN of g1: q = 1 for g1 < 0 (outer mass pushed towards angle 0), q = 2 for g1 > 0.
- **Not confirmed:** "q = 1, 2 tight AT the ridge optimum".
  - For sig = +1 they are tight, but equally so at g = 0: they are the heaviest keys everywhere.
  - For sig = -1 they carry no weight at the optimum. They become active only beyond it, where they make the wall.
- **Refuted:** "the duals jump between top and 0.96 top". At equal g on the plateau the weights scale smoothly (5.39 -> 5.08). The identity of the wall key is the same at both x. What changes with x is only the wall POSITION: t* goes from about 0.035-0.045 to about 0.06-0.085, as v2.10 read off the logs.
- **The two logged optima have opposite signs of g1** (top: g1 < 0; 0.96 top: g1 > 0). So their "different wall keys" are a direction effect, not an x effect.

## 4. N5: inactive-key slacks against the mass gap [N, k4T_gap41.log]

### Units

The LP's masses count roots, so the slack of key q is E_q = log|Res(P, Phi_q)| itself, and the dichotomy is E_q = 0 or E_q >= log n_q. Explore.MassGap.md's window tau log n_q (tau = 0.01029) is the same statement in tau-normalised units. Its window numbers match the column "tau log n_q" of the log.

n_q, q <= 40, is the smallest prime-ideal norm in Z[zeta_q]:
- it is exact where the class number is 1;
- it is a lower bound for q = 23, 29, 31, 37, 39 (39: >= 13);
- it agrees with the MassGap table for q <= 12.

### Slacks at the LP optimum (d = 41, top)

| LP | sig | keys with 0 < E_q < log n_q |
|---|---|---|
| current (relaxed) | -1 | q = 26 (tau E = 0.0121 vs 0.0264), q = 38 (0.0018 vs 0.0303) |
| current | +1 | q = 14 (0.0091 vs 0.0200), 19 (0.0058 vs 0.0303), 22 (0.0178 vs 0.0247) |
| coupled g = 0 | -1 | q = 34 (0.0067 vs 0.0292), 36 (0.0157 vs 0.0226) |
| coupled g = 0 | +1 | q = 21 (0.0122 vs 0.0200), 27 (0.0095 vs 0.0113) |

So the "cheapest check" of N5 (no slack inside a window means dead) does NOT kill the idea by itself.

### Decisive check

For EVERY key q <= 40 with c_q = 0, I re-solved twice, once with E_q = 0 and once with E_q >= log n_q, and took the max of the two branches.
- **Largest gain: 0.000000 in all four LPs.**
- The optimum is degenerate: one of the two branches always reattains it. Example: q = 24 with E = 0 drops the coupled value to 0.97965, but the branch E >= log 4 keeps 0.98349.

### Verdict on N5

Dead at d = 41, single-key branching, both signs, both LPs. Multi-key branching was not run: every single-key branch is already non-binding, so a joint gain would need branches that interact, which I did not test.

This matches N5's own mechanism: the extremal configuration is an all-units configuration, and the inactive keys have alternative optima.

## What this means for the k = 4 / k = 5 gap (float, ideal LP values only)

- **Nothing new helps the binding m = 4, sig = -1 condition at d = 41.** Parity, counted splits and the norm gap all give 0.0008 or less. K4-OPUC (coupling) and K4-KEYS (R(z^4) keys) remain the only levers there.
- **At odd d near 33, parity is a real but small lever:** 0.003 in the current LP, 0.001 in the coupled ridge sup. It is valid for real P with d - k odd and costs one atom.
- **The m = 3 condition at d = 32-34, called binding in K4-OPUC section 2 and K4-PICK section 0, can be confined.** With the remainder included it drops from about 0.997 to 0.988, of which 0.0066 is plain per-cell confinement and 0.0021 is the 3 + 1 split. This needs:
  - a Lemma A for the m = k - 1 family (t free in the box);
  - the counted Lemma B, which is the R9.7 Lean item, if the extra 0.002 is wanted.
- **k = 5, d = 60:** parity, outer or inside, is worth under 0.0005.

Not run, possible next steps: parity combined with the full coupled cover at d = 33-35, i.e. k4OPUC_bb.py plus an atom (about 30 min per degree); m = 3 confinement at d = 32-36 with a finer I-partition; the k = 5 m = 4 wall (about 47.5) with parity at odd d.

## Theorem R test (FABLE-B, coordinator request, 13 Dec 2026 about 09:30-10:30) [N]

Question: are the certificate LP bounds small enough for SOFT(d): |S_5| < 5, |S_6| < 6, |S_7| < 7, S_8 > -12 on the m = k = 4 region, d = 32..43? Kill rule: B_n/n > about 0.45 for some n in {5, 6, 7}.

Scripts:
- k4T_thmR.py:
  - "table": B_n/n for n = 1..8. Untilted, unconfined certificate LP, the f9_tilt.CertLP form via k4T_split.SplitLP, nt = max(2400, 601 n), keys 1..80 and the multiples nj, j <= 40.
  - "sweep": the coupled per-g measure LP.
- k4T_thmR_x.py: B_n/n below the top.
- k4T_thmR_reg.py: the decoupled region sweep.
- k4T_thmR_opt.py: multi-start maximisation over the region.

Logs: k4T_thmR_table_a.log, k4T_thmR_table_b.log, k4T_thmR_x32.log, k4T_thmR_x43.log, k4T_thmR_reg.log, k4T_thmR_opt.log, k4T_thmR_sweep_a.log, k4T_thmR_sweep_b.log.

### 1. Certificate LP values B_n/n

B_n bounds sig O_n for every admissible P. The two signs agree to 1e-4 except n = 2, 3; the max over sig is shown.

| d | x | n=1 | 2 | 3 | 4 | **5** | **6** | **7** | 8 |
|---|---|---|---|---|---|---|---|---|---|
| 32 | top | 0.193 | 0.218 | 0.234 | 0.253 | **0.273** | **0.291** | **0.308** | 0.325 |
| 32 | 0.96 top | 0.220 | 0.245 | 0.259 | 0.277 | 0.298 | 0.318 | 0.334 | 0.350 |
| 36 | top | 0.180 | 0.204 | 0.219 | 0.235 | 0.253 | 0.270 | 0.286 | 0.302 |
| 36 | 0.96 top | 0.207 | 0.232 | 0.246 | 0.261 | 0.279 | 0.298 | 0.313 | 0.328 |
| 41 | top | 0.167 | 0.190 | 0.203 | 0.217 | 0.233 | 0.250 | 0.264 | 0.278 |
| 41 | 0.96 top | 0.195 | 0.220 | 0.232 | 0.245 | 0.260 | 0.277 | 0.292 | 0.306 |
| 43 | top | 0.162 | 0.186 | 0.198 | 0.211 | 0.227 | 0.242 | 0.256 | 0.270 |
| 43 | 0.96 top | 0.191 | 0.216 | 0.227 | 0.240 | 0.254 | 0.270 | 0.285 | 0.298 |

Below the top, B_n/n grows:

| d | x | n=1 | 2 | 3 | 4 | 5 | 6 | 7 | 8 |
|---|---|---|---|---|---|---|---|---|---|
| 32 | 0.93 top | 0.239 | **0.262** | 0.277 | 0.295 | 0.315 | 0.337 | 0.353 | 0.365 |
| 32 | 0.90 top | **0.254** | **0.279** | **0.293** | **0.311** | 0.331 | 0.352 | 0.366 | 0.378 |
| 32 | 0.80 top | 0.291 | 0.323 | 0.336 | 0.348 | 0.361 | 0.376 | 0.392 | 0.408 |
| 43 | 0.90 top | 0.232 | **0.255** | 0.265 | 0.277 | 0.290 | 0.306 | 0.322 | 0.339 |
| 43 | 0.80 top | 0.276 | 0.306 | 0.316 | 0.326 | 0.338 | 0.349 | 0.360 | 0.372 |

Bold in the second table marks a value above FABLE-B's assumed region input (0.25, 0.25, 0.28, 0.30).

**Kill rule: passed.** n = 5, 6, 7 stay at or below 0.334 at x >= 0.96 top and at or below 0.392 down to 0.8 top, against the 0.45 kill line and the 0.465 threshold.

**Caveat on FABLE-B's region inputs.** The assumed omega_1..omega_4 = 0.25, 0.25, 0.28, 0.30 hold at x >= 0.96 top for every d tested. They FAIL below that:
- d = 32: B_2/2 = 0.262 at 0.93 top; at 0.90 top B_1/1 = 0.254 and B_4/4 = 0.311;
- d = 43: B_2/2 = 0.255 at 0.90 top.

So FABLE-B's fixed-omega region (and its "empty below 0.9 top") is not justified there as stated. The decoupled sweep below uses the measured, x-dependent B_n instead.

### 2. Worst case over the region [N]

Region R(x) (FABLE-B section 4, with the MEASURED bounds):
- -B_n^+ <= I_n(g) <= B_n^- for n <= 3;
- S_4 = +-4 reachable, i.e. |I_4(g)| >= 4 - B_4 on the matching side;
- gamma_4 = eps = +-1.

On R(x):
- max |S_n|/n <= sup_R |I_n|/n + B_n/n;
- S_8 >= inf_R I_8 - B_8^-.

Search: 50 000 random g in [-0.6, 0.6]^3 (plus 12 500 in [-0.15, 0.15]^3) per x, refined by Nelder-Mead; and a separate penalised multi-start maximisation (40 starts per sign) at d = 43, 41, 36, 32.

| d | x | region | max \|S_5\|/5 | max \|S_6\|/6 | max \|S_7\|/7 | min S_8 |
|---|---|---|---|---|---|---|
| 43 | top | non-empty | 0.462 | 0.470 | 0.551 | -9.23 |
| 43 | 0.96 top | non-empty | 0.515 | 0.530 | 0.612 | -9.25 |
| 43 | 0.93, 0.90, 0.85, 0.80 top | EMPTY | - | - | - | - |
| 41 | top | non-empty | 0.486 | 0.486 | 0.573 | -9.27 |
| 36 | top | non-empty | 0.545 | 0.537 | 0.631 | -9.40 |
| 32 | top | non-empty (5108 hits) | 0.605 | 0.588 | 0.685 | -9.53 |
| 32 | 0.96 top | non-empty | 0.637 | 0.640 | 0.730 | -9.55 |
| 32 | 0.93 top | non-empty (273 hits) | 0.664 | 0.671 | 0.746 | -9.55 |
| 32 | 0.90 top | non-empty (46 hits; sampling only) | 0.680 | 0.699 | **0.787** | -9.50 |
| 32 | 0.85, 0.80 top | EMPTY | - | - | - | - |

Each entry is the larger of the sampling and multi-start results; the needed values are |S_n|/n < 1 and S_8 > -12.

SOFT holds with room everywhere tested: the worst is |S_7|/7 = 0.787 at d = 32, 0.90 top, and min S_8 is about -9.5.

The real thresholds on B_n/n (1 - sup_R |I_n|/n) are 0.58-0.78. They are higher than FABLE-B's 0.465 because the measured n <= 4 bounds make the region smaller than the assumed omegas did.

All maximisers have eps = gamma_4 = -1.

### 3. Coupled per-g check

Set-up: measure LP with exact inside roots, O_1..O_3 = -I_n(g), O_4 = 4 a_4 - I_4(g), a_4 = +-1. 150 random g in [-0.6, 0.6]^3 plus g = 0, both eps, at:
- d = 43, x = top and 0.96 top;
- d = 41, x = top and 0.96 top;
- d = 32, x = top, 0.96 top and 0.90 top.

Result: **0 feasible (g, eps, a_4) in every case.** The coupled LP already finds no outer measure with S_4 = +-4 at these points, consistent with the coupled value 0.98-0.99 < 1 of K4-OPUC. So on the coupled route SOFT is never even needed in floats. I stopped the d = 36 runs and d = 43 at 0.9 top early (my own processes) to stay within 2 cores.

### Verdict

FABLE-B's plan passes the float test:
- B_5/5, B_6/6, B_7/7 <= 0.31 at the top and <= 0.39 down to 0.8 top, against the 0.45 kill line;
- the direct region sweep gives max |S_n|/n <= 0.79 and S_8 >= -9.6.

Caveats:
- these are ideal LP values, not rationalised (fork 9: loss about 0.006 per n, negligible here);
- the region sup is a sampled / multi-start float sup, not a B&B;
- the x-grid is coarse (top, 0.96, 0.93, 0.9, 0.85, 0.8);
- FABLE-B's fixed omegas are wrong below about 0.93 top (d = 32) and 0.90 top (d = 43). A rigorous version must take the region from x-dependent certificates, as here, or use omegas such as (0.30, 0.33, 0.34, 0.35), which cover down to 0.8 top. Not re-run with those fixed omegas.
