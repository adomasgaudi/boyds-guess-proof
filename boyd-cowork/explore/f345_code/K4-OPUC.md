Status: DONE + section 5 (finite box test at d = 41: coupled 0.9850, coupled + KEYS 0.9758; k = 4 idea agent OPUC, 12 Dec 2026, about 3 h 05 min in total, AI-only, unrefereed). FLOAT EXPERIMENTS ONLY; nothing here is a proof, and no PROOF OK line changes. Result: NOT a dead end. When m = k = 4, c_in is the degree-4 Blaschke product with Verblunsky (Schur) parameters (e^-x, g1, g2, g3, sig). If c_out's first three parameters are made EQUAL to c_in's inside the certificate LP (the "coupled LP"), the m = 4 term at the ideal LP optimum drops to [N] **0.983 at d = 41, 0.987 at d = 36, 0.992 at d = 32**. The current method gives 0.997 / 1.002 / 1.008 with zero remainder, and 1.003 to 1.007 at d = 41 once the remainder is added. Integrality of S_5..S_12 gains another 0.005 at d = 41 and almost nothing at d = 32.

Labels: [S] standard, [C] checkable conjecture, [P] proved on paper (unrefereed), [N] float only.
Scripts (all float, new): k4OPUC_lp.py (measure form of the certificate LP with couplings), k4OPUC_run.py, k4OPUC_scan.py, k4OPUC_sep.py, k4OPUC_gam.py, k4OPUC_rem.py, k4OPUC_intg.py, k4OPUC_m3.py.
Logs: k4OPUC_d41_m1*.log, k4OPUC_scan1.log, k4OPUC_scan2.log, k4OPUC_sep.log, k4OPUC_sep2.log, k4OPUC_gam41.log, k4OPUC_rem.log, k4OPUC_intg41.log, k4OPUC_intg32.log, k4OPUC_m3.log.

## 1. The coupled inequality

### Notation and the identity it rests on

Notation is as in BOYD-F345.md section 2. Take m = k = 4. Then c_in has degree 4, so its Verblunsky sequence is finite:

  (gamma_0, gamma_1, gamma_2, gamma_3, gamma_4) = (e^-x, g1, g2, g3, sig), with gamma_4 = sig = +-1  [S, Geronimus/Schur].

So c_in, its 4 zeros a_i(x, g, sig) and ALL its moments I_n(x, g, sig), n >= 1, are explicit functions of the 4 real numbers (x, g). Code: inverse Szego/Schur recursion, `cin_data`.

c_out has the same g1..g3 [P, (2.1)-(2.2)]. Hence:
- O_n = -I_n(x, g) for n < 4;
- sig S_4 = sig I_4(x, g, sig) + sig O_4.

### Statement (coupled bound) [P for the reduction; the LP side is the certificate lemma]

For every non-reciprocal unit P with k = m = 4:

  sig S_4 <= sup over g of [ sig I_4(x, g, sig) + V(x, g) ],

where V(x, g) is the maximum of sig O_4 over the outer root configurations that satisfy all three of:
- (a) the cyclotomic resultant constraints sum_out log|Phi_q(a_j)| >= -sum_i log|Phi_q(a_i(x, g, sig))|, with the inside roots at their EXACT positions;
- (b) O_n = -I_n(x, g) for n = 1, 2, 3;
- (c) optionally, O_n = S_n - I_n(x, g) with S_n in Z for 5 <= n <= K. This holds because u = c_in/c_out = eps P/P* lies in Z[[z]], so every S_n is an integer. It is the Dufresnoy-Pisot reading: c_out = c_in/u with u an integer series.

### How this differs from the current bound

The current bound is:

  sup_box F_sig + B_4,

where:
- B_4 treats the inside roots as an arbitrary set with sum of depths x;
- the box comes from separate certificates for O_1..O_3.

The coupled bound changes three things:
- it replaces the inside relaxation by the exact Blaschke zeros (OPUC: a finite Verblunsky sequence determines the measure);
- it replaces box + remainder by exact joint feasibility of (O_1, O_2, O_3) in one LP;
- it adds integer constraints at frequencies above m, which the current method never uses.

### What I computed

V is computed in measure (dual) form, i.e. the swept-root relaxation of INSIGHT-B section 1.
- Outer roots: on |z| = 1 and |z| = e^tau, with tau = L0/d.
- Calibration: with the inside roots relaxed as in flp, my LP reproduces flp.design. At d = 41, sig = -1, top: B_4/4 = 0.2172 here (nt = 1200) against 0.2173 from flp (k4OPUC_d41 runs).
- All tables below use nt = 400. That gives values about 0.0005 lower than nt = 1200 (0.99646 against 0.99700 for E0 at d = 41).

## 2. Margin budget for the m = 4 term (g_4 = bound on sig S_4 / 4; need < 1) [N]

All values are ideal per-x LP optima (no rationalisation), at x = xf * L0 (1 - 4/d). Both signs give the same numbers to 5 digits (checked at d = 41 and 36), so one sign is shown.

| d | xf | E0: current, zero remainder (2 sinh x + B_4/4) | E2: coupled, sup over g | E3: E2 + S_5..S_8 in Z | E3 with S_5..S_12 in Z |
|---|---|---|---|---|---|
| 41 | 1.00 | 0.9965 (rem/4 adds 0.005-0.010, fork 9) | **0.9830** | 0.9815 | **0.9777** (at g = 0); sup over 8 sampled g: 0.9783 |
| 41 | 0.96 | 0.9916 | 0.9795 | 0.9791 | - |
| 36 | 1.00 | 1.0023 | **0.9873** | 0.9867 | - |
| 32 | 1.00 | 1.0077 | **0.9919** | 0.9916 | 0.9916 (g = 0); sampled g lower |
| 32 | 0.96 | 1.0004 | 0.9868 | 0.9866 | - |
| 32 | 0.90 | - | 0.9750 | - | - |
| 100 | 1.00 | - | 0.9605 | - | - |

### Where the sup over g sits [N]

The coupled value is maximal at g = 0 (pull-back, Boyd-type parameters), or within 0.0002 of it. Evidence:
- **Coordinate profiles** (k4OPUC_gam41.log). Every step away from 0 lowers it: g1 = 0.05 gives 0.9797, g2 = 0.10 gives 0.9486. Beyond these the joint LP is infeasible: |g1| >= 0.1, |g2| >= 0.2, |g3| >= 0.2.
- **Random and Nelder-Mead search** (|g_j| <= 0.25) returns to g = 0.
- **Adversarial test** (k4OPUC_rem.log). At the g with the LARGEST Schur remainder among 20,000 samples, the coupled value is at most 0.9830 (d = 41) and 0.9919 (d = 32); larger-remainder points are infeasible.

So the Schur remainder of the current method (0.005-0.010 at d = 41) is absorbed completely. The box corners that produce it are jointly infeasible once O_1..O_3 sit in one LP with the exact inside roots.

### Where the gain comes from [N, k4OPUC_sep.log]

Inside roots placed on the single circle |z| = e^(-x/4), with free angles, give the same value as the exact roots to 1e-5: 0.98285 against 0.98286 at d = 41, and likewise at 36, 32 and 100.
- So the gain is purely RADIAL: the equal moduli e^(-x/4) of the pull-back.
- The exact angles of the inside roots (z^4 = -sig e^-x) sit under the peaks of W and are worthless. This confirms BOYD-F345 section 6 item 4.
- The confinement fork used one annulus u in [0.023, 0.166] over the whole box and got 0.010. The coupled problem gets 0.014 because:
  - near g = 0 the annulus shrinks to the point u = x/4;
  - away from g = 0, the cost of forcing O_1..O_3 != 0 outweighs both the wider annulus and the remainder.

### Integrality of higher frequencies [N, k4OPUC_intg41.log]

The binding branch is S_5 = S_6 = S_7 = 0, S_8 = -7, S_9..S_11 in {-1, 0, 1}, S_12 = -10 or -11. (Boyd's x^12 + x^8 - 1 has S_4 = S_8 = S_12 = -4; its d is 12, not 41.)
- At d = 41 the gain is 0.005 at K = 12 and survives the sup over 8 sampled g (worst 0.9783).
- At d = 32 it is 0.0003: the free LP optimum already sits near integers.
- Weak evidence: local lattice search, 8 g points.

### Rule check: below 0.993 at d = 41?

Yes:
- 0.983 coupled;
- 0.978 with K = 12 integrality.

The known rationalisation and staging loss is about 0.006 (fork 9), so the projected certified values are:

| d | projected (coupled, + 0.006) |
|---|---|
| 41 | 0.989 (0.984 with integrality) |
| 36 | 0.993 |
| 32 | 0.998 |

### Caveat on the other conditions

The lower conditions m < 4 are NOT helped: c_in is not determined there. Zero-remainder budgets [N, k4OPUC_m3.log]:

| condition | d = 41 | d = 32 |
|---|---|---|
| m = 3 | 0.9814 | 0.9889 |
| m = 2 | - | 0.9701 |

With the m = 3 remainder (about 0.005) and the rationalisation loss, m = 3 becomes the binding condition near d = 32-34.

### Tightness at Boyd's family [N]

The reduction is exact on real polynomials. For x^12 + x^8 - 1 and 6 random height-1 polynomials with k = m = 4, the parameters g recovered from I_1..I_3 reproduce I_n for n <= 12 from the inside Blaschke product to 1e-7. The S_n come out integral (k4OPUC run, test t1). At Boyd's family g = 0 exactly, the sup point found above.

## 3. Ranked table

| # | Idea (coupled Verblunsky inequality) | d = 41 | d = 36 | d = 32 | Status | Next step |
|---|---|---|---|---|---|---|
| 1 | Exact c_in (finite Verblunsky sequence) + joint O_1..O_3 = -I_n(g), sup over g. Equivalent: per-g-box tilted certificate (Lemma T, f9) + per-box annulus (Lemma A/B, handoff/confinement.md) | 0.983 | 0.987 | 0.992 | [N]; reduction [P]; ingredients [P] unrefereed | float test with a FINITE g-partition (below) |
| 2 | #1 + integrality S_n in Z, 5 <= n <= 12 (c_out = c_in/u, u in Z[[z]]) | 0.978 | (0.987 at K = 8) | 0.992 | [N], weak (local lattice search) | only if #1 falls short at d = 41: about 10-40 branches per box |
| 3 | Exact inside angles (para-orthogonal positions) beyond the radius | +0.00001 | +0.00001 | +0.00001 | [N] dead end | none |
| 4 | Joint low-frequency coupling WITHOUT exact inside roots (= tilt) | about 0.001 | | | known (f9) | none |

## 4. Single most promising next step, with cost

Make #1 finite, in floats first.
1. Partition the feasible g-region (|g1| < 0.1, |g2|, |g3| < 0.2) into boxes, about 3-5 per axis near 0 and coarser outside.
2. For each box:
   - Schur-Cohn/Arb annulus [u1(box), u2(box)] for the inside roots (Lemma A, confinement.md);
   - one LP in the primal form: Lemma T with multipliers beta_1..beta_3 for O_1..O_3, plus Lemma B's two-circle inside condition.
3. The box bound is:

   sup_box [sig I_4(g) + sum_n beta_n I_n(g)] + Cert(box).

   Its first term is the same polynomial B&B as schur_rig3, with an added linear term.
4. Measure how much of 0.997 -> 0.983 survives the discretisation at d = 41.

Cost:
- **Float test:** about 30-60 min, one process (each LP about 3 s at nt = 400).
- **Rigorous version:** one Arb certificate verification per box, up to about 50-150 boxes if each box needs its own certificate. In practice the boxes can share certificates, as the confinement fork's sorted-annulus scheme does. Hours of Arb, plus a soundness note combining Lemmas T and B (they constrain disjoint parts of the root set, so the combination looks routine, but it needs a referee).

### Expected outcome

- The open window 32-43 for k = 4 narrows from the top: d = 41-43 plausibly closes, and so may 37-40. The projected certified margin at d = 41 is about 0.011, and about 0.016 with the K = 12 integrality branches.
- 36 looks borderline (0.993 projected).
- 32 does not look reachable by this route alone, because of the 0.006 loss and the m = 3 condition.

## 5. Finite box version at d = 41 (coordinator step 1, float only, 1 core, about 75 min)

### Method

Scripts: k4OPUC_box.py (one box), k4OPUC_bb.py (adaptive partition). Logs: k4OPUC_bb41_099.log, k4OPUC_bb41_0985.log, k4OPUC_bb41_x096.log, k4OPUC_bb41_notilt.log, k4OPUC_nt.log, k4OPUC_keys.log.

For a box Bx of (g1, g2, g3), at fixed x:
- **Annulus [u1, u2]** for the depths of the inside roots over Bx. This stands in for Lemma A. It is found by float max/min (grid, random points, L-BFGS-B) and padded by 0.002.
- **One primal LP** that combines Lemma T and Lemma B: cyclotomic keys, tilt beta_1..beta_3 on O_1..O_3, the inside condition on the two circles e^(-u1) and e^(-u2) (w0, w1 free), and a variable t with t >= sig I_4(g) + sum beta_n I_n(g) at sample points of Bx.
- **Cutting-plane loop:** after each solve, the float sup over Bx of sig I_4 + beta.I is recomputed, the maximiser is added to the samples, and the LP is re-solved until the two agree.
- **Box bound:** (sup_Bx[sig I_4 + beta.I] + Cert(beta, annulus))/4.
- **Partition:** the whole cube [-1,1]^3 is bisected adaptively until every leaf is below the target. No box is discarded as infeasible: every leaf gets a finite bound.

Point checks:
- At the single point g = 0, the box LP reproduces the coupled value (0.98285). This is LP duality: the tilt is the multiplier of O_n = -I_n.
- A first version that used samples only gave bounds below the value at g = 0 on large boxes (0.94 on a box containing 0). That was overfitting of beta to the samples, which is why the cutting-plane loop was added.

### Results [N], sig = -1 (the sign symmetry of section 2 holds), d = 41

| run | target | LPs | leaves | max leaf bound |
|---|---|---|---|---|
| x = top, cyclotomic keys | 0.990 | 91 | 46 (widths 1, 1/2, 1/4) | 0.9896 |
| x = top, cyclotomic keys | 0.985 | 227 | 114 (finest 1/32, 10 leaves) | **0.9850** |
| x = 0.96 top | 0.985 | 95 | 48 | 0.9849 |
| x = top, NO tilt (beta = 0, annulus only) | 0.990 | 859 | 430 | fails: 406 leaves above target, up to 1.31 near \|g\| = 1 |
| x = top, cyclotomic + KEYS R(z^4) pool (k4KEYS_pool.json + k4KEYS_enum_d41_s-1d.json, 175 keys) | 0.976 | 135 | 68 | **0.9758** |

Grid check (k4OPUC_nt.log): nt = 800 instead of 400 raises every value by about 0.0006 (0.98285 -> 0.98347; worst leaf 0.98499 -> 0.98557).

### What survives

- **Coupled only:** about 0.9856 at nt = 800, for 114 boxes. The drop 0.997 -> 0.983 at the point g = 0 becomes 0.997 -> 0.9855 for a finite cover of the WHOLE g-cube.
  - About 85 % survives (0.0115 of 0.0136).
  - Against the current method with its remainder (1.003-1.007 at d = 41), the gain is about 0.02.
  - The remaining loss is spread over many boxes, not concentrated at g = 0.
- **Tilt is essential.** It replaces the separate O_1..O_3 certificates in excluding |g| near 1. Without it, boxes near the boundary of the cube give up to 1.31.
  - A hybrid is possible: existing O_n-box certificates far out, annulus-only boxes near 0.
  - The tilts actually used are small, |beta_n| <= 0.16.

### Coupled + keys, side by side [N]

| | d = 41 | d = 36 | d = 32 |
|---|---|---|---|
| keys only (K4-KEYS.md, rem = 0) | 0.9862 | 0.9906 | 0.9947 |
| coupled only, finite cover | 0.9850 (114 boxes; about 0.9856 at nt = 800) | 0.9873 (point g = 0, section 2) | 0.9919 (point g = 0) |
| coupled + keys, point g = 0 | 0.9726 | 0.9755 (keys k4KEYS_enum_d36_s-1w + pool) | 0.9785 (k4KEYS_enum_d32_s-1w + pool) |
| coupled + keys, box \|g_j\| <= 0.05 | 0.9728 | 0.9762 | 0.9791 |
| coupled + keys, finite cover of the cube | **0.9758** (68 boxes) | not run (time cap) | not run |

The two gains add almost exactly: at g = 0 and d = 41, 0.997 - 0.0136 - 0.011 = 0.9724, measured 0.9726. The finite covers at d = 36 and 32 were NOT run within the cap. The |g| <= 0.05 boxes suggest they would land near 0.977-0.980, but that is untested.

With the about 0.006 rationalisation and staging loss of fork 9, the projected certified m = 4 terms are:

| d | coupled + keys (projected) |
|---|---|
| 41 | about 0.982 |
| 36 | about 0.983 (from the point/small-box values) |
| 32 | about 0.986 (from the point/small-box values) |

At d = 32 the m = 3 condition (0.989 + remainder + loss, section 2) is then the binding one.

### Arb version: box count estimate

- **Per x-cell group near the top:**
  - about 50 g-boxes (target 0.99, coupled only);
  - about 70 boxes (target 0.976, coupled + keys);
  - about 115 boxes (target 0.985, coupled only).
- **x-cells far below the top** have more slack and need few boxes.
- **Signs:** two, possibly identical by the observed symmetry, but that must be checked, not assumed.
- **x-cell groups:** the current pipe uses 160 x-cells grouped by 8, so 20 groups. Only the top 5-8 groups are tight.
- **Rough total:** 300-1000 (g-box, x-group) certificates. Many boxes can share one certificate (beta = 0 and the same annulus near the centre, or symmetric pairs g -> -g with beta -> -beta), probably giving 100-300 distinct certificates, each with one Arb verify_cert-type run.

### Soundness steps a referee must check

1. **Lemma A in Arb:** a Schur-Cohn test on p(rho z) and on its reversal, uniform over the g-box x the x-interval, for both radii. Make sure the box can reach |g_j| -> 1, where the annulus degenerates to u1 -> 0, and handle that case.
2. **Combined Lemma T + Lemma B:** one statement in which the outer condition (C1T) carries the tilt, the inside condition holds on the two circles e^(-u1), e^(-u2) with w0, w1 free, and the resultant step is unchanged.
   - The outer part needs the per-n kap factors, because tau < L0/d0 within a stage.
   - The inside part needs the subharmonicity of W - w0 + w1 log|z| on the annulus.
   - Since c_q >= 0, W is subharmonic for any integer-polynomial keys, the R(z^4) keys included. Their coprimality with P needs the K4-KEYS.md argument.
3. **Reduction:** for g in the box, sig S_4 = sig I_4(g) + sig O_4, and sum_n beta_n O_n = -sum_n beta_n I_n(g) because S_n = 0 for n < 4. The bound is then sup_box[sig I_4 + beta.I] + Cert.
   - I_n(g) are the exact polynomials of schur_poly.py, with gamma_4 = sig.
   - The sup must be a rigorous B&B (schur_rig3-style, plus the linear tilt term). It must NOT use the sampled/cutting-plane sup used here.
4. **Covering:** the union of the boxes is the whole closed cube [-1,1]^3 for every x-cell. No box may be dropped for infeasibility without its own certificate.
5. **x-dependence:** the annulus, the I_n and the cell conditions must be handled over x-intervals (the corner/convexity rule of confinement.md), and the max form must cover L < L0.
6. **Hygiene:** rationalisation of beta, c_q, a, lam, w0, w1, with sup conditions re-checked in Arb; cache keys by sha256 of code + data; log lines written before any fix are void.

### Verdict

The coupling survives a finite box cover at d = 41: 0.9850 coupled only, 0.9758 with the KEYS pool, against a budget of about 0.993.
- **Next:** the same finite cover at d = 36 and d = 32 with keys, about 10 min each at 1 core.
- **After that:** a staged rational design at d = 41 to measure the real rationalisation loss before any Arb work.

## 6. Full key covers at d = 36, 32; staged rational design at d = 41 (partial; stopped by the owner's "no more number crunching")

Float only, 1 core. Logs: k4OPUC_bb36_keys.log, k4OPUC_bb32_keys.log. Scripts: k4OPUC_stage.py (staged design), k4OPUC_m3c.py (m = 3 check; written, NEVER RUN).

### Full covers of the g-cube with the KEYS pool, x = top, sig = -1 [N]

| d | keys | target | LPs | leaves | worst leaf |
|---|---|---|---|---|---|
| 41 | k4KEYS_pool + enum_d41_s-1d | 0.976 | 135 | 68 | 0.9758 (section 5) |
| 36 | k4KEYS_pool + enum_d36_s-1w | 0.980 | 115 | 58 | **0.9799** |
| 32 | k4KEYS_pool + enum_d32_s-1w | 0.983 | 115 | 58 | **0.9829** |

All covers were run at x = top only. Section 5 found the 0.96-top cover no worse at d = 41, but that was not re-checked with keys at 36 and 32. Add about 0.0006 for the angle grid (nt 400 -> 800).

### Staged rational design at d = 41 (coupled, cyclotomic keys only) [N, 2 boxes only]

Method (k4OPUC_stage.py):
- Per box, certificates are designed at x0/top in {1, 0.93, 0.7}.
- Weights are rounded: c_q down to 1e-5, beta to 1e-4.
- All constants are then recomputed as sups on a 12,000-point theta grid:
  - Bn = max W on |z| = 1;
  - M1 = max of the tilted outer function on |z| = e^tau;
  - (C, D) = the line through max W on the two annulus circles.
- The annulus is recomputed for each x over [x - dx/2, x + dx/2], with dx = 0.025 top.
- The bound is evaluated on an x-grid in [0.85, 1] top, minimised over the three designs, and maximised over x.

Single-degree validity: for every L <= L0, the outer roots lie in 1 <= |z| <= e^(L0/d) and the inside roots in the annulus. Balayage onto the two circles keeps the h_n and raises the log|key| sums, so no kap factor is needed at a single degree. This is [P]-level reasoning, to be written out for a referee.

| box | ideal LP (x0 = top) | staged rational (worst x) | loss |
|---|---|---|---|
| \|g_j\| <= 0.03 | 0.98307 | 0.98464 (at x = top) | 0.0016 |
| [-0.25,0]x[0,0.25]x[-0.25,0] (a worst leaf of the 0.99 cover) | 0.98957 | 0.99125 (at x = top) | 0.0017 |

So the per-box rationalisation and staging loss at a single degree is about 0.0017. That is well below fork 9's 0.006, which came from a much coarser certificate set shared over many cells.

The full staged cover (target 0.988, minw 1/32) was KILLED on the owner's order before it printed anything, so there is no cover-level staged number. Projected from the measured per-box loss:

| d | coupled only, staged (projected) | coupled + keys, staged (projected) |
|---|---|---|
| 41 | about 0.9850 + 0.0017 + 0.0006 = 0.987 | about 0.978 |
| 36 | - | about 0.982 |
| 32 | - | about 0.985 |

With keys, the rounding of the non-cyclotomic weights and the (C1) check on intermediate radii (K4-KEYS.md) were NOT measured. Assume a similar loss, but this is unverified.

### m = 3 condition at d = 32-34: NOT RUN

The only number available is the zero-remainder budget [N, k4OPUC_m3.log]: 0.9889 at d = 32, 0.9814 at d = 41.

Assessment of a coupled m = 3 version (brains only):
- c_in has degree 4 > 3, so its parameters are (e^-x, g1, g2, gamma_3^in, eps), with gamma_3^in free and eps = gamma_4 = +-1.
- The coupling still fixes O_1, O_2 = -I_1, -I_2 and gives the inside roots exactly for each (g1, g2, gamma_3^in, eps). So the same box scheme applies, in 3 continuous variables plus a sign.
- But sig S_3 >= 3 forces gamma_3^in close to sig (Sl_3 is about 6 sinh x, about 2.3). Then c_in is close to a degree-3 product: three roots near depth x/3, and the fourth root close to the unit circle at an angle fixed by the parameters.
- One annulus for all four roots therefore degenerates (u1 -> 0). The fix is a two-annulus Lemma B, with each root swept to its own annulus (3 roots in one, 1 root in a thin outer annulus). That is a small change to the LP and to Lemma A (Schur-Cohn separates the root counts in the two annuli).
- Plausible gain: similar in kind to m = 4 for the three pull-back roots; the fourth root near the circle costs about what the current relaxation already charges.
- Feasible as a design; value unknown. k4OPUC_m3c.py computes exactly this point estimate and is ready to run when compute is allowed again.

## 7. Rigorous version, d = 41 first (13 Dec 2026; computation re-approved; AI-only, unrefereed)

Code: k4OPUC_rig.py (Arb primitives), k4OPUC_reg.py (design / verify / region), k4OPUC_keycheck.py (Res(P, F) != 0 for the integer keys). Standard certificates for m <= 3: certs/k4OPUC_d41_std.json (the n <= 3 entries of k4_d41_41_M.json). Coupled certificates: certs/k4OPUC_d{d}_s{+-1}.json. The paper part below was written BEFORE the final runs.

### 7.1 Lemma C (coupled certificate, single degree) [P, unrefereed]

**Data.**
- A degree d and a sign sig.
- Rationals:
  - c_q >= 0 for cyclotomic keys;
  - w_F >= 0 for integer polynomials F (the R(z^4) keys);
  - beta_1, beta_2, beta_3;
  - R1 with log R1 > L0/d;
  - 1 >= rho_out > rho_in > 0;
  - Bn, M1, So, Si.
- Put W = sum c_q log|Phi_q| + sum w_F log|F|, h_n(z) = Re(z^n - conj(z)^(-n)) and H = sig h_4 + sum_{n<4} beta_n h_n.

**Hypotheses, for all theta:**
- (K1) W(e^{i th}) <= Bn;
- (K2) H(R1 e^{i th}) + W(R1 e^{i th}) <= M1;
- (K3) W(rho_out e^{i th}) <= So (if rho_out = 1, So := Bn);
- (K4) W(rho_in e^{i th}) <= Si.

**Conclusion.** Let P be monic, irreducible and non-reciprocal, with |P(0)| = 1 (a unit; the case |P(0)| >= 2 needs nothing, since then house^d >= M(P) >= |P(0)| >= 2 > theta^(3/2)), of degree d, with exactly 4 roots in |z| < 1 and log G < L0, and suppose:
- Res(P, F) != 0 for every key;
- all 4 inside roots lie in rho_in <= |z| <= rho_out.

Put tau = log R1, N = d - 4, u_o = -log rho_out, u_i = -log rho_in, D = (Si - So)/(u_i - u_o), C = So - D u_o. Then

  sig O_4 + sum_{n<4} beta_n O_n <= M1 x/tau + Bn (N - x/tau) + 4 C + D x =: Cert(x).

**Proof.**
1. **Outer roots.** An outer root a satisfies 1 < |a| <= e^{L/d} < R1. Let omega_a be the harmonic measure of a for the annulus 1 < |z| < R1. Its mass on |z| = R1 is t/tau with t = log|a|, and on |z| = 1 it is 1 - t/tau, because log|z| is harmonic. Then:
   - H is harmonic on C \ {0} and vanishes on |z| = 1, so H(a) = integral of H d omega_a over |z| = R1;
   - W is subharmonic (c_q, w_F >= 0), so W(a) <= integral of W d omega_a.
   Adding, and using (K1), (K2): H(a) + W(a) <= M1 t/tau + Bn (1 - t/tau).
2. **Inside roots.** For an inside root b at depth u in [u_o, u_i], with the harmonic measure of the annulus rho_in < |z| < rho_out and (K3), (K4):
   W(b) <= So (u_i - u)/(u_i - u_o) + Si (u - u_o)/(u_i - u_o) = C + D u.
3. **Sum.** Sum over the N outer roots (sum t = x) and the 4 inside roots (sum u = x, since prod |b| = e^-x as |P(0)| = 1). Since sum over all roots of W = sum c_q log|Res(P, Phi_q)| + sum w_F log|Res(P, F)| >= 0, we get
   sum_out H <= M1 x/tau + Bn (N - x/tau) + 4C + D x.
   Finally sum_out h_n = O_n. QED

No kap factor and no condition on intermediate radii is needed, because the balayage is onto the two circles themselves. That is why integer keys with roots inside 1 < |z| < R1 are harmless here.

### 7.2 Use for the condition m = 4

Suppose m = 4, i.e. S_1 = S_2 = S_3 = 0 and S_4 != 0. Then:
- c_in is the degree-4 Blaschke product with Schur parameters (e^-x, g1, g2, g3, s), with s = gamma_4(c_in) = +-1;
- O_n = -I_n(x, g) for n < 4;
- by Lemma C:

  sig S_4 = sig I_4(x, g, s) + sig O_4 <= sig I_4 + sum beta_n I_n(x, g) + Cert(x).

A cell [x1, x2] x G (G a g-box) is closed for (sig, s) if one of the following holds:
- (cap, Lemma S0) 4 sinh(x2) prod_j max_G (1 - g_j^2) < 1; or
- a certificate is Arb-proved, and Lemma A (Schur-Cohn in Arb on p(rho_out z) and on the reversal of p(rho_in z), over [x1, x2] x G) proves the annulus, and the Arb bound of sup_{[x1,x2] x G} (sig I_4 + beta . I) + max(Cert(x1), Cert(x2)) is < 4.
  - The sup uses the exact polynomials C_n of schur_poly.py: the natural interval extension, or the mean value form with a forward-mode AD gradient over balls, with bisection.

A universal certificate per sig (rho_out = 1, rho_in = 0.6558 < e^-L0, beta = 0) needs no Lemma A: every inside root has e^-x <= |b| < 1.

**Invariant of the B&B.** Every box popped is a box of the closed cube [-1,1]^3 still to be closed. A box is discarded only by the cap or by a proved certificate inequality valid on the whole box. Bisection keeps the union. Cells of x with 4 sinh x2 < 1 need nothing (S0).

**Res(P, F) != 0** (k4OPUC_keycheck.py, exact flint factorisation and Arb root balls). For d in 32..43, every irreducible factor of every key either has degree != d, or has a certified number of roots in |z| < 1 different from 4 (12, 16 or 18 roots inside). So no key factor can be +-P.
- Result: 55 key entries (41 distinct) in k4KEYS_pool.json + k4KEYS_enum_d41_s-1d.json, 0 not excluded (k4OPUC_keycheck.log). The certified inside counts of the degree-d factors are 12, 16 or 18 (key 25, degree 42).
- For d = 41 no key factor even has degree 41.

### 7.3 Step 1: staged rational design at d = 41 (float design, rational certificates) [N for the design; the certificates are then proved]

`k4OPUC_reg.py design 41 sig k4KEYS_pool.json k4KEYS_enum_d41_s-1d.json`:
- x in [0.58 top, top] is split into 7 levels (1-0.97, 0.97-0.94, 0.94-0.90, 0.90-0.85, 0.85-0.78, 0.78-0.70, 0.70-0.58 of top). Below 0.65 top, 4 sinh x < 1 and nothing is needed.
- Per level there is a float box cover of the g-cube, target 0.990, with one certificate per leaf:
  - annulus taken over the leaf and over the whole x-level;
  - weights c_q, w_F floored to 1e-6;
  - beta rounded to 1e-5;
  - rho_out rounded up and rho_in rounded down to 1e-5.
- Then the constants Bn, M1, So, Si are recomputed as sups on an 80,000-point theta grid, plus 3e-5.
- There is one universal certificate per sign.
- Result: 84 certificates (sig = -1) and 68 (sig = +1).

**Rounding loss** (k4OPUC_loss.py, design-box value with the rational constants against the LP value, at the top of the level):

| | median | worst rational certificate |
|---|---|---|
| sig = -1 | about 0.002 | 0.9927 |
| sig = +1 | 0.0018 | 0.9981 (one coarse leaf of the 0.94-0.90 level) |

A first version with a 2e-4 margin lost about 0.005. That margin was replaced by 3e-5 on the finer grid.

**Three corrections found by the probe runs** (logged here so nobody repeats them):
1. **Wrong cap direction in the design.** The design's cap rule used a LOWER bound of prod(1 - g_j^2) and skipped boxes that the region check must close. It now uses the upper bound.
2. **Cert(x) and sig I_4 must be bounded jointly in x.** Cert(x) = a0 + a1 x has slope (M1 - Bn)/tau + D, about -7.8 at d = 41: outer roots below the top can sit on |z| = 1, where W is large. sig I_4 has slope about +8.6. Bounding the two maxima separately over an x-cell of width top/48 lost about 0.06. The box check now bounds sig I_4 + beta . I + Cert(x) as ONE function of (x, g).
3. **Lemma A by plain interval Schur-Cohn failed** on boxes of width 1/64 (the last Schur-Cohn quantity is about 0.003, swamped by interval dependency). Each step is now proved in mean value form: c_n^2 - c_0^2 at the box centre minus |gradient over the box| x radius, with the gradient by forward-mode AD over balls.

**Single-cell probe** (top x-cell [95/96, 1] top, all four (sig, s)): all PROVED with unverified certificates. Box counts and times:

| sig | s | boxes | time |
|---|---|---|---|
| +1 | +1 | 13,083 | 144 s |
| +1 | -1 | 27 | 5 s |
| -1 | -1 | 32,315 | 337 s |
| -1 | +1 | 171 | 3 s |

Most boxes sit on the cap boundary 4 sinh x prod(1 - g_j^2) = 1, where neither the cap nor a coarse box closes.

**Conditions m <= 3 at d = 41:** standard certificates (the 30 entries n <= 3 of k4_d41_41_M.json), all 30 Arb-proved (k4OPUC_ver_std41.log). The region part m <= 3 passes on 160 x-cells (crude remainder or schur_rig3.prove_box).

### 7.4 Steps 2-3 at d = 41: Arb box cover and region check — PROOF OK (AI-only, unrefereed)

**Certificates.** All 152 coupled certificates were Arb-proved by `k4OPUC_reg.py verify` (k4OPUC_ver41m.log: 84 of 84; k4OPUC_ver41p.log: 68 of 68; 0 failures; 20-80 s each).
- What is proved: the four circle conditions (K1)-(K4) for all theta in [0, pi], with 512 initial cells bisected down to 2^-24.
- Keys and roots: cyclotomic roots are exact; R(z^4) key roots are flint/Arb balls; log|lead| enters exactly.

**Region check.** `k4OPUC_reg.py region 41 2` (k4OPUC_region41.log), with code hash 94d22b368aa7bf22 (sha256 of k4OPUC_rig.py, schur_rig2.py, schur_poly.py):
- **m = 1, 2, 3:** 160 x-cells, standard Arb-proved certificates, crude remainder or schur_rig3.prove_box. All pass.
- **m = 4, coupled:** 96 x-cells of [0, top], of which the 34 with 4 sinh x2 >= 1 are checked, for both signs sig and both values s = gamma_4(c_in). That is 136 (x-cell, sig, s) tasks, each a B&B over the closed cube [-1,1]^3 down to width 1/256. All 136 are closed; 128,724 boxes in total.
- Each box is closed either by the cap (S0) or by one Arb-proved certificate together with:
  - Lemma A (Schur-Cohn chain, mean value form);
  - the Arb bound sup [sig I_4 + beta . I + Cert(x)] < 4, by interval and mean value forms with bisection.

region.log line:

  2026-12-13 10:20 k4OPUC_d41 | k 4 degree 41 coupled m=4 [k4OPUC, code 94d22b368aa7bf22] std m<=3 certs k4OPUC_d41_std (Arb-proved only) : PROOF OK  2324s

The earlier line at 09:42 with "(ALL, incl. unproved)" is the probe and proves nothing.

**Claim (AI-only; AI-refereed SOUND WITH FIXES, K4-OPUC-REFEREE.md).** Every monic, irreducible, non-reciprocal P in Z[x] of degree 41 with exactly 4 roots in |z| < 1 has house(P)^41 >= theta^(3/2).

It rests on:
1. Lemma C (7.1), Lemma S0 and the Schur identity (BOYD-F345 section 2), and Lemma A (Schur-Cohn, classical "if" direction);
2. the certificate lemma for m <= 3 (refereed earlier by an AI);
3. Res(P, F) != 0 for the 55 key entries (41 distinct keys; k4OPUC_keycheck.py, log k4OPUC_keycheck.log);
4. the correctness of k4OPUC_rig.py and k4OPUC_reg.py (new, about 350 lines, NOT refereed);
5. python-flint / Arb.

**Referee checklist** (the six steps of section 5 of the plan, specialised):
- (a) Lemma C: balayage signs, the free sign of D, rho_out = 1 handled with So := Bn.
- (b) `_chain_mv`: the mean value enclosure of c_n^2 - c_0^2 per Schur-Cohn step, and that the chain is applied to p(rho z) and to the reversal of p(rho_in z).
- (c) `inside_sup`: the joint bound with Cert(x), and that I_vals matches schur_poly (checked numerically against the Blaschke product).
- (d) The cap: 4 sinh(x2) prod (1 - min_G |g_j|^2) < 1.
- (e) The covering: x-cells cover [0, top]; cells with 4 sinh x2 < 1 are skipped by S0; g-boxes are bisections of [-1,1]^3; both s.
- (f) Universal certificates: |b| >= e^-x2 > rho_in is proved in Arb.

The cache (certs/k4OPUC_d41.cache.json) is keyed by the code hash plus the task data; the final run started from an empty cache.

### 7.5 Referee fixes (K4-OPUC-REFEREE.md: SOUND WITH FIXES, no soundness error; the d = 41 result stands)

All fixes were applied before any final check at d = 42, 43. The new code hash is 9ce57490d6b19e09 (it was 94d22b368aa7bf22 for the d = 41 run).

| # | Fix | Where |
|---|---|---|
| F1 | `code_hash` is now sha256 over every file the proof depends on: k4OPUC_rig.py, k4OPUC_reg.py, k4OPUC_keycheck.py, schur_rig.py, schur_rig2.py, schur_rig3.py, schur_poly.py, pipe.py, f_code/flp.py, f_code/fverify.py, k4KEYS_pool.json, k4KEYS_enum_d41_s-1d.json. The certificate files are already part of each m = 4 cache key. The cache is keyed by this hash, so the final d = 42 and 43 runs necessarily start empty. | k4OPUC_rig.HASH_FILES |
| F2 | In Wup, a non-finite upper end (NaN or inf) now returns arb(inf), i.e. "not proved". The 2^-200 fallback remains only for a finite upper end <= 0, where v = 0 and log = -inf. The coupled certificates for d = 42 and 43 had been partly verified with the old code, so those flags were cleared and all of them are being re-verified with the fixed code. | k4OPUC_rig.Wup |
| F3 | `check_cert` asserts the Lemma C hypotheses: c_q >= 0, w_F >= 0, nonzero key leading coefficients, 0 < rho_in < rho_out <= 1, R1 > 1, certificate sig equal to the file/task sign, certificate d equal to d. It is called in verify_circles and on every certificate loaded by region. | k4OPUC_rig.check_cert |
| F4 | Lemma C and the Claim now state \|P(0)\| = 1, with the one-line reduction for \|P(0)\| >= 2. | 7.1, 7.4 |
| F5 | Key counts corrected: 55 entries, 41 distinct; inside counts 12, 16, 18. The keycheck run is logged in k4OPUC_keycheck.log ("keys 55 ... : 0" not excluded, d = 32..43). | 7.2, 7.4 |
| F6 | The m4_cell docstring now reads "sig S_4 >= 4 cannot happen". The log line now prints "tasks to run / total / cached". | k4OPUC_reg |
| F7 | The tasks with sig != s are skipped. By S_4/4 = 2 sinh x prod_{j<4}(1 - g_j^2)(s - gamma_4(c_out)) and \|gamma_4(c_out)\| < 1 (c_out has degree d - 4 > 4), sign S_4 = s, so sig S_4 >= 4 is impossible for s != sig. This halves the m = 4 tasks. (At d = 41 these tasks were run and closed anyway.) | k4OPUC_reg.region |

**Remark on fverify (not my code, refereed earlier).** f_code/fverify.Wup has the same 2^-200 fallback. It is harmless there because only cyclotomic roots, which are exact, are used. I did not edit it.

The d = 41 line keeps the old hash. Its scope limitation (F1) was checked by the referee from file timestamps and an empty cache.
