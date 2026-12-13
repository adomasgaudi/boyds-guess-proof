Status: DONE (k = 4 idea agent KEYS, 12 Dec 2026, about 2 h 10 min, AI-only, unrefereed, FLOAT ONLY). Keyword clusters 4 (trace problem / Smyth auxiliary polynomials) and 5 (Beurling-Selberg, Vaaler, large sieve). Main result [N]: non-cyclotomic keys of the form R(z^4), with R a small NON-reciprocal integer polynomial (height 1 to 3, degree 9 to 15, M(R) about 1.4 to 2, 3 or 4 roots inside), found by dual-guided column generation (LLL plus exhaustive pricing), lower the certificate LP optimum for the m = 4 term at d = 41 from B_4 = 0.8692 to 0.8255 (-5.0 %). That gives g_4(rem = 0) = 0.9862 < 0.993. Cluster 5 is a dead end by an LP argument.

Labels: [S] standard, [P] proved here on paper, [N] float numerics (script named), [H] heuristic. No [ARB] claims. Nothing here changes any PROOF OK line.

Scripts (new, mine only): k4KEYS_lp.py (LP with extra keys, dual measure, LLL generator v1), k4KEYS_cg2.py (regularised LLL and efficiency pricing), k4KEYS_enum.py (exhaustive pull-back family R(z^4) plus LLL), k4KEYS_check.py (re-solve at nt = 3001, then an honest value on a 100 000-point grid with 10 radii in [1, R1]), k4KEYS_conf.py (combined with the unproved confinement of f9_TILT.md). Logs: k4KEYS_cg41.log, k4KEYS_cg2_41*.log, k4KEYS_enum41.log, k4KEYS_runall.log, k4KEYS_run2.log. Key sets: k4KEYS_enum_d41_s-1d.json, k4KEYS_enum_d36_s-1w.json, k4KEYS_enum_d32_s-1w.json, k4KEYS_pool.json.

## 0. Margin first (before tools)

- Target: g_4 = 2 sinh x + B_4/4 at x_top = L0(1 - 4/d), remainder 0. At d = 41, 2 sinh x_top = 0.7799. Getting below 0.993 needs B_4 <= 0.852, i.e. a cut of 0.017 (2 %) from 0.8692.
- Ceiling for cluster 4 [N, INSIGHT-B pot3]: any certificate with arbitrary integer-polynomial keys is >= 0.510. So duality allows the needed 2 %.
- Ceiling for cluster 5 [P, section 3]: Beurling-Selberg/Vaaler constructions add no arithmetic. Their value is >= the LP optimum over the same cone. The only new root-sum input in that cluster (harmonic terms with S_n = 0, n < m) is the tilted certificate, already measured at 0.001. Hence a dead end before any tool.
- d -> infinity: by INSIGHT-B section 3 the key-set loss decays like sqrt(log d / d), so the relative gain of extra keys shrinks with d. The useful range is the window 32-43 itself. I measured no d -> infinity value.

## 1. Method (cluster 4: Smyth / Aguirre-Peral / Flammang / Wu auxiliary polynomials)

- [S] Lemma 5 stays valid with W = sum c_q log|Phi_q| + sum c_F log|F|, c_F >= 0, for any F in Z[x] with Res(P, F) != 0.
- [P] That holds automatically when F is irreducible and F != +-P. It is enough that deg F != d, or that F has a number of roots in |z| < 1 different from k = 4. Every R(z^4) key below has 8 to 36 inside roots, so keys of degree 36 or 40 are allowed even at d = 36 or 40.
- Roots of F may lie in 1 < |z| < R1, and most keys here do. So (C1) must hold on the whole annulus 1 <= |z| <= R1, not only on |z| = R1 (as in nc_lp.py). In floats I imposed it on 3 radii (4 in the re-solve) and checked it on 10.
- Column generation (Wu's algorithm, as used for the Schur-Siegel-Smyth trace problem):
  1. Solve the LP and read off the dual measure sigma: at d = 41 it is 25 outer atoms on |z| = R1, mass 0.381, plus inner mass 0.041 [N].
  2. Find integer F with J(F) = int log|F| dsigma < 0. Any such F is a violated Res-constraint.
  3. Add F and repeat.
- Generators:
  - (v1) LLL on the Gram matrix of sigma (the weighted integer Chebyshev / L2 step). For degree <= 40 only monomials came out: Jensen's L2 bound is too weak near the circle. Above degree ~58 the atomic sigma is easily violated, but adding raw violators gains only 1 % in 25 rounds (k4KEYS_cg41.log: 0.8691 -> 0.8602), because those keys have large sup norm.
  - (v2) Gram regularised by eps x (uniform measure on |z| = R1, r2), with candidates ranked by efficiency J(F) / max(1, sup log|F|). Result: 0.8451 in 15 rounds.
  - (v3) Exhaustive pricing of R(z^4), R of height 1, degree <= 13 and then 15, plus LLL. Result: 0.8252.
- Every active key came out of the form R(z^4) (support in 4Z) on its own, even though plain LLL in z was offered. That is the pull-back principle at work: frequency 4 at degree 41 behaves like frequency 1 at degree about 10.

## 2. Results [N] (sig = -1 unless stated; "honest" = LP weights re-checked on 100 000 angles x 10 radii, with a and w0 raised by the measured violation)

| d | x | baseline B_4 (cyclotomic) | g_4 baseline | B_4 with R(z^4) keys (honest) | g_4 new (rem = 0) | gain in g_4 |
|---|---|---|---|---|---|---|
| 41 | top | 0.8692 | 0.9971 | 0.8255 | **0.9862** | 0.0109 |
| 41, sig = +1 | top | 0.8692 | 0.9971 | 0.8293 | 0.9872 | 0.0099 |
| 41 | 0.96 top | 0.9797 | 0.9921 | 0.9347 | 0.9809 | 0.0112 |
| 36 | top | 0.9412 | 1.0029 | 0.8922 | **0.9906** | 0.0123 |
| 32 | top | 1.0126 | 1.0082 | 0.9589 | **0.9947** | 0.0134 |

- d = 36 and d = 32 were warm-started from the union of all key sets (41 keys) and then priced again. From scratch with degree <= 13 only, they reached 0.9962 and 0.9950.
- Key sets are small: 12 to 17 active keys. Degrees 20 to 128, heights 1 to 13, all supported on multiples of 4. Typical active R, low to high coefficients:
  - [-1,0,1,1,0,-1,-1,0,1,1] (M = 1.370);
  - [1,1,1,1,1,1,1,0,0,1,1] (M = 1.477);
  - [1,1,1,1,0,-1,-1,-1,0,0,0,1,1] (M = 1.487).
  They are non-reciprocal, with house^deg near 1.5 = theta^(3/2): small polynomials at degree d/4 that are close to the extremal problem itself. Small Mahler measure alone is NOT the criterion. nc_lp.py (M < 1.45, reciprocal or degree <= 7) missed almost all of them, which explains its 0.6 %.
- Combined with the confinement device of f9_TILT.md (inside roots in u in [0.023, 0.166]; the confinement lemma is UNPROVED), at d = 41 (k4KEYS_conf.py; keys not re-optimised for confinement):
  - cyclotomic only: B_4 = 0.8268, g_4 = 0.9865;
  - with the new keys: B_4 = 0.7873, g_4 = **0.9766**.
  The two gains add (0.0105 + 0.0099).

Budget at d = 41, sig = -1, x = top (zero-remainder values from this table; rem/4 = 0.0099 and rationalisation 0.006 are taken from f9_TILT.md and the brief):

| | keys only | keys + confinement |
|---|---|---|
| g_4 (rem = 0) | 0.9862 | 0.9766 |
| + rem/4 | 0.9961 | 0.9865 |
| + rationalisation | about 1.002: fails | about 0.9925: passes, margin about 0.0075 |

sig = +1 has rem/4 = 0.0054, so it is less tight. Hence:
- the new keys alone do NOT close d = 41 once the remainder and rationalisation are added [N];
- keys plus confinement would [N + unproved lemma];
- at d = 36 and d = 32 even keys plus confinement (about 0.010 more) give about 0.990 + rem/4 + 0.006, which is about 1.006 or more: not closed.

## 3. Cluster 5: Beurling-Selberg majorants, Vaaler polynomials, large sieve: dead end [P + N]

- [P] The certificate's only arithmetic is a set of root-sum facts:
  - sum log|F(a_i)| >= 0 (keys);
  - sum log|a_i| = 0 (x);
  - sum Re(a^n - conj(a)^(-n)) = S_n = 0 for n < m.
  A Beurling-Selberg or Vaaler majorant M of log|z - zeta| (zeta not algebraic, or the majorant a trigonometric polynomial) has root sum equal to an unknown combination of power sums s_j in Z, with no sign. So it can enter W only as a combination of the functions above. Any certificate built that way is a feasible point of the (tilted) LP, so its value is >= the LP optimum.
- B-S/Vaaler are the analytic route to explicit near-optimal certificates and to the Erdos-Turan-type rate sqrt(log d / d) of INSIGHT-B section 3. They are not a route below the LP value.
- The only new input in the cluster, the harmonic S_n = 0 terms, is exactly the tilted certificate of f9_TILT.md: gain <= 0.001 [N, earlier].
- The large sieve is likewise an inequality about well-spaced Farey points, which the LP already sees exactly through Phi_q, q <= 120. Not tried numerically: the argument settles it.

## 4. Tightness and validity

- Boyd's family x^12 + x^8 - 1 (d = 12) is outside the range of a d0 = 41 certificate, so there is no direct tightness test.
- The structural check passes: the keys are pull-backs by z^4, consistent with the pull-back extremal structure (gamma_j = 0 for j < 4).
- Validity needs only Res(P, F) != 0 [P, section 1].
- For an Arb proof each key needs:
  - (C1) verified on the closed annulus 1 <= |z| <= R1 by 2-D cells: 8 to 60 roots of each key lie in 1 < |z| < R1, and r -> log|F(r e^{it})| is not monotone there;
  - Arb evaluation of polynomials of degree <= 128, which is cheap.
  fverify.verify_cert checks circles only, so it needs this extension.

## 5. Ranked table

| idea | g_4 (rem = 0) at d = 41 / 36 / 32 | status | next step |
|---|---|---|---|
| R(z^4) keys by dual-guided column generation (cluster 4) | 0.9862 / 0.9906 / 0.9947 (baselines 0.9971 / 1.0029 / 1.0082) | [N], valid by [P]; not rationalised | annulus (C1) check in Arb; staged design |
| same + confinement (f9) | 0.9766 at d = 41 | [N] + UNPROVED confinement lemma | prove confinement; joint design |
| raw LLL violators of high degree (Wu v1) | 0.9949 at d = 41 after 25 rounds | [N] | superseded by v2/v3 |
| small-M keys (nc_lp.py, earlier) | 0.9958 at d = 41 | [N] | dead end |
| Beurling-Selberg / Vaaler / large sieve (cluster 5) | >= LP value | [P] dead end | none |

## 6. Single most promising next step

Design the d = 41 (then 36) staged certificate set with the R(z^4) key pool and measure the real budget with the exact remainder in floats: `pipe.py`-style region check with the extra keys, about 1 to 2 CPU hours. This needs:
- a 15-line extension of flp.design / fverify (keys given by coefficient lists; (C1) on the annulus);
- one pricing pass per design point, about 1 min each with k4KEYS_enum.py.

Expected outcome [H]:
- keys alone: about 1.000 at d = 41 (fails by about 0.002);
- keys + confinement: about 0.992 (passes).
So the real prerequisite for d0(4) = 41 is the confinement lemma. These keys are the second half of the margin.

Further cheap gains, not yet tried:
- height 2 R of degree <= 10;
- R(z^2) and R(z) families with efficiency pricing at a finer grid;
- re-pricing under the confinement LP (the keys were tuned without it).
