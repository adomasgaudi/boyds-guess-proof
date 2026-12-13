Status: EXPLAIN (12 Dec 2026, OPUC agent, joint story of OPUC + PICK + KEYS). AI-only, unrefereed. No new computation: every number below is quoted from K4-OPUC.md, K4-PICK.md, K4-KEYS.md, f9_TILT.md, BOYD-F345.md and their logs. Labels: [P] proved on paper (unrefereed), [N] float numerics only, [C] checkable conjecture, [S] standard.

Diagrams:
- OPUC-PICK-KEYS-budget.svg: budget bars at d = 41, 36, 32.
- OPUC-PICK-KEYS-cover.svg: the g-cube box cover.
- OPUC-PICK-KEYS-staircase.svg: m = k - 1 binds next.

## 1. In plain language

**What is open.** Boyd's bound for k = 4 (exactly four roots inside the unit circle) is open for degrees 32 to 43. The certificate method must show, for each first index m <= 4, that a certain number g_m is below 1. At d = 41 the hardest one, m = 4, comes out at about 1.007 with the current tools. It fails by less than one percent.

**What our three lines found together.** The current method treats three things separately:
- the four inside roots;
- the low moments of the outside roots;
- the arithmetic keys.

Two observations remove most of the slack:
- **Coupling (OPUC, PICK).** When m = k = 4, the inside Blaschke product c_in is pinned down by just three Verblunsky (Schur) numbers g = (g1, g2, g3). The outside product shares these numbers. So one LP that knows the exact inside roots AND the shared low moments replaces "box + remainder + separate certificates". Per box of g, the inside roots sit in a known annulus. Near g = 0 that annulus shrinks to the pull-back circle |z| = e^(-x/4).
- **Better keys (KEYS).** Non-cyclotomic auxiliary polynomials of the form R(z^4) strengthen the arithmetic input Res(P, F) != 0.

The two gains add. In floats, on a full box cover of the g-cube, the m = 4 value becomes:

| d | m = 4 value, coupling + keys [N] |
|---|---|
| 41 | 0.976 |
| 36 | 0.980 |
| 32 | 0.983 |

**What is stuck.** Nothing is proved yet. Every number is a float LP optimum. And once m = 4 is fixed, the m = 3 condition becomes the binding one at d = 32-36 (the staircase): about 0.996 at d = 32 and 0.993 at d = 36.

## 2. Goal (the inequality)

P is a monic, irreducible, non-reciprocal integer polynomial of degree d with k = 4 roots in |z| < 1, and G = house(P)^d < theta^(3/2) (theta^3 = theta + 1) is assumed. Write x = log M(P) <= L0 (1 - 4/d) = "top". Let m be the first index with S_m != 0; then |S_m| >= m [P-ref]. A contradiction follows if, for every m <= 4, both signs and all admissible x:

  g_m := (sup over admissible data of sig S_m)/m < 1.

By the Schur identity (BOYD-F345 (S0)) [P]:

  S_m/m = 2 sinh x · prod_{j<m}(1 - gamma_j^2) · (gamma_m(c_in) - gamma_m(c_out)),

where c_in and c_out are the inside and outside Blaschke products. They have the same gamma_0 = e^-x, gamma_1, ..., gamma_(m-1).

The structural margin as d -> infinity is 1 - theta^(-1/2). Cyclotomic certificates already use most of it (INSIGHT-B).

## 3. Why the current method fails, and where the coupled one is stuck

**Current method** (box + Schur remainder + separate certificates), d = 41, m = 4, x = top [N]:

| term | value |
|---|---|
| 2 sinh x | 0.7799 |
| B_4/4 (cyclotomic LP) | 0.2172 |
| exact Schur remainder rem/4 (sig = -1) | 0.0099 |
| **total** | **1.007** |
| staging/rounding (fork 9) | about +0.006 |

Mechanism: the certificate bounds sig O_4 for ANY placement of the four inside roots with depth sum x. The remainder is the sup over a box of (O_1, O_2, O_3) values that each have their own certificate. The worst inside placement, the worst box corner and the worst outer measure are charged at the same time, although no single configuration realises all three.

**Coupled bound (OPUC section 1, PICK section 4).** For m = k the inside parameters are (e^-x, g1, g2, g3, sig). So I_n(g), for every n, and the inside roots a_i(g) are explicit. Then:

  sig S_4 <= sup_g [ sig I_4(g) + V(g) ],

where V(g) = max of sig O_4 over outer root measures satisfying:
- the key constraints with the inside roots at a_i(g);
- O_n = -I_n(g) for n < 4.

By LP duality, V(g) is a tilted certificate (f9 Lemma T) whose inside term is evaluated at the exact roots [P modulo semi-infinite LP duality].

Measured [N]:
- **At g = 0** (pull-back, Boyd type): 0.9829 at d = 41, 0.9873 at d = 36, 0.9919 at d = 32.
- **All the gain is radial.** Inside roots on the circle e^(-x/4) with free angles give the same value to 1e-5. PICK proves the pull-back identity LP_4^circ(d) = 4 LP_1^pt(d/4) [P modulo duality].
- **g = 0 is not the exact maximum.** PICK found a ridge g3 ~ +-g1 with excess up to +0.0006. So the pull-back principle is FALSE for the relaxation by that amount, and a finite box cover is needed.
- **Finite cover** (OPUC section 5): per box, an annulus of the inside depths plus one LP combining Lemma T (tilt beta on O_1..O_3) and Lemma B (inside roots on two circles). Worst leaf 0.9850 with 114 boxes (d = 41, cyclotomic keys). With R(z^4) keys: 0.9758 / 0.9799 / 0.9829 at d = 41 / 36 / 32 (68 / 58 / 58 boxes, x = top only for 36 and 32).
- **The tilt is essential.** Without it, 406 of 430 boxes fail, up to 1.31 near |g| = 1. The tilt does the job of the separate O_n certificates: it shows that large g are jointly infeasible.
- **Measured staging loss:** about 0.0017 per box (rational weights, fine grid, x-staged annulus; 2 boxes only), plus about 0.0006 from the angle grid. The full staged cover was killed before it printed (owner's stop).

**Where it is stuck now.**
- (a) **No proof.** The float sup over each box, the float annulus and the key validity must all be made rigorous (section 6).
- (b) **The staircase.** With m = 4 fixed, g_3 is the maximum at d = 32 and 36: 0.996 to 0.997 and 0.992 to 0.993 with the box method and exact remainder (K4-PICK table). Zero-remainder value at d = 32: 0.9889 [N, k4OPUC_m3.log].
  - The m = 3 coupling is harder. c_in has degree 4 > 3, so gamma_3(c_in) is free. sig S_3 >= 3 then forces gamma_3(c_in) close to sig, so one inside root approaches the unit circle.
  - A one-annulus Lemma B degenerates there. A two-annulus version (3 roots near e^(-x/3), 1 root in a thin annulus near |z| = 1) is needed.
  - Its value is unknown: the script k4OPUC_m3c.py exists but was never run.

## 4. Strategies tried (joint table)

| idea | result (m = 4, x = top) [N] | verdict | file |
|---|---|---|---|
| current box + remainder (baseline) | 0.9971 (+rem) / 1.0029 / 1.0082 at d = 41 / 36 / 32 | fails | BOYD-F345 s.6, f9 |
| tilted certificates alone | gain <= 0.001 | dead end | f9_TILT.md |
| annulus confinement, one annulus | gain 0.010 | superseded by per-box annuli | f9_TILT.md |
| exact c_in coupling at g = 0 | 0.9829 / 0.9873 / 0.9919 | works at a point | K4-OPUC.md s.2 |
| exact inside ANGLES (para-orthogonal positions) | +1e-5 over radius only | dead end | k4OPUC_sep.log |
| integrality S_n in Z, n = 5..12 (c_out = c_in/u, u in Z[[z]]) | -0.005 at d = 41, -0.0003 at d = 32 | small; costs branching | k4OPUC_intg41.log |
| pull-back principle PB exactly | value 0.9836 / 0.9877 / 0.9922; FALSE for the relaxation by up to +0.0006 | needs new arithmetic | K4-PICK.md s.4 |
| two-sided Pick / Clark reading | reformulation, no inequality by itself | gives the inside-root pencil | K4-PICK.md s.2 |
| finite g-box cover, coupled | 0.9850 at d = 41 (114 boxes) | survives about 85 % of the point gain | k4OPUC_bb41_0985.log |
| R(z^4) keys, no coupling | 0.9862 / 0.9906 / 0.9947 (rem = 0) | fails at 41 once remainder + loss are added | K4-KEYS.md |
| coupled + R(z^4) keys, full cover | 0.9758 / 0.9799 / 0.9829 | passes in floats | k4OPUC_bb4*_keys.log |
| Beurling-Selberg / Vaaler / large sieve | >= LP value | dead end [P] | K4-KEYS.md s.3 |
| energy / discriminant in LP | no change | dead end | fp_IDEAS.md |

## 5. Plan (ranked)

1. **Rigorous coupled + keys check for m = 4 at d = 41, then 40..37.**
   - Expected: m = 4 closes at d = 41-43 and very likely down to about 36. Projected certified values about 0.978 at d = 41, about 0.982 at d = 36 (ideal + 0.0023).
   - Cost: about 1 agent day to write the combined lemma and the Arb code, then roughly 3-5 CPU h per degree (PICK's estimate; 100-300 distinct certificates).
   - Killed if: the rational staged cover with keys exceeds 0.995 at d = 41, or the (C1) annulus check of the R(z^4) keys fails in Arb.
2. **Coupled m = 3 with a two-annulus Lemma B** (gamma_3(c_in) free, three continuous parameters plus a sign).
   - Expected: unknown; needed for d <= 36.
   - Cost: a 30-minute float pre-study (k4OPUC_m3c.py is ready), then the same pipeline.
   - Killed if: the point value at g1 = g2 = 0 with gamma_3 near sig is not below about 0.985 at d = 32.
3. **Higher-frequency integrality** (S_5..S_12) as a last 0.003-0.005 at d = 41-43 only. It costs 10-40 branches per box. Not needed if 1 succeeds.
4. **Keys re-priced under the coupled LP** (KEYS keys were tuned without confinement). Cheap, maybe 0.002-0.005.

### Proof design (rigorous version of 1)

For each x-cell group X and each g-box G of a cover of the closed cube [-1,1]^3:
- (i) **Lemma A (Arb).** A Schur-Cohn test on p(rho z) and on its reversal gives an annulus e^(-u2) <= |a_i| <= e^(-u1) for the zeros of c_in, uniformly over X x G, for both signs.
- (ii) **Combined Lemma T+B.** For rational c_q >= 0 (cyclotomic and R(z^4) keys), rational beta, and constants (Bn, M1, C, D) satisfying, on all theta:
  - W <= Bn on |z| = 1;
  - sig h_4 + sum beta_n h_n + W <= M1 on |z| = e^tau, plus the intermediate radii if keys have roots in the annulus;
  - W <= C + D u on the circles e^(-u1), e^(-u2);

  every P of degree d with x in X and inside roots in the annulus satisfies

    sig O_4 + sum beta_n O_n <= M1 x/tau + Bn (d - 4 - x/tau) + 4 C + D x.

  Proof sketch [P, unrefereed]: balayage of each outer root onto |z| = 1 and |z| = e^(L0/d) preserves the harmonic h_n and does not decrease log|key|. Balayage of each inside root onto the two annulus circles gives mass 4 and depth sum x. Then sum over all roots of log|key| = log|Res| >= 0. At a single degree no kap factor is needed; for a range of degrees use the kap form of f9 Lemma T.
- (iii) **Reduction.** sig S_4 = sig I_4(g) + sig O_4 and O_n = -I_n(g) for n < 4. Hence

    sig S_4 <= sup_G [sig I_4 + sum beta_n I_n] + RHS(ii).

  The sup is a polynomial B&B over G (schur_poly.py exact polynomials, gamma_4 = sig), as in schur_rig3 with an added linear term.
- (iv) **Check** sup < 4, else bisect G. No box may be dropped as "infeasible" without its own certificate; tilt certificates do this job.

### Referee steps

1. Lemma A in Arb, including boxes that reach |g_j| = 1 (annulus degenerates to u1 -> 0).
2. Combined Lemma T+B:
   - balayage directions and signs;
   - the free sign of D;
   - non-cyclotomic keys with roots inside 1 < |z| < R1, so (C1) is needed on the whole closed annulus via 2-D cells, as KEYS notes;
   - Res(P, F) != 0 for every key (KEYS' degree/inside-count argument).
3. Exactness of the I_n(g) polynomials and correctness of the sup B&B (the schur_rig3 face-pruning lesson: write the invariant first).
4. The cover is complete over the closed cube for every x-cell, and the x-dependence of the annulus and of I_n is handled over intervals.
5. Rationalisation and Arb re-check of all sups; cache keys by sha256 of code + data; log lines written before a fix are void.
6. The conditions m = 1, 2, 3 are checked separately (unchanged pipeline, or the coupled m = 3 version).

## 6. Honest risks

- **Everything is float.** The per-box sup over g used multistart optimisation with cutting planes. An early sample-only version under-estimated large boxes (0.94 on a box containing g = 0, whose true value is >= 0.983). Hidden under-estimation of this kind is the main risk.
- **Covers with keys were run at x = top only** for d = 36 and 32. Lower x was checked only at d = 41 without keys (0.9849 at 0.96 top).
- **Sign symmetry** (sig = +-1 giving equal values) was observed, not proved. KEYS found the sign +1 slightly worse with its keys (0.9872 against 0.9862).
- **Staging loss** was measured on 2 boxes only, without keys. KEYS' non-cyclotomic keys need (C1) on intermediate radii, which may cost more.
- **The validity argument** for the single-degree measure LP (balayage, no kap) is mine and unrefereed. The combined Lemma T+B is unwritten in final form.
- **The staircase:** even with m = 4 closed, d <= 36 needs m = 3 coupling, whose value is unknown. So the realistic claim is "41-43 likely, 37-40 plausible, 32-36 open".
