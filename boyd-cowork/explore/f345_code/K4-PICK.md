Status: DONE (k = 4 idea agent PICK, 12 Dec 2026, AI-only, unrefereed, float experiments only). PB was NOT proved. Main findings: (1) [N] PB's value for the binding m = 4 condition is 0.9836 / 0.9877 / 0.9922 at d = 41 / 36 / 32, below the 0.993 bar at 41 and 36, borderline at 32. (2) [N] PB in its exact form is FALSE for the relaxation (A1) + (A2) + Schur geometry, but only by about 0.0003 to 0.0006. So "PB up to 0.001" is a finite statement that a computer can check: a coupled certificate over Schur-parameter boxes. (3) [N] At d = 32 the m = 3 condition (0.997, which PB-type coupling does not help as built) also binds. Nothing here changes any PROOF OK line.

Labels: [S] standard; [P] proved here on paper (unrefereed); [C] checkable conjecture; [N] float numerics; [A] analogy only.
New scripts (float): k4pick_pb.py, k4pick_cpl.py, k4pick_ridge.py. Logs: k4pick_cpl_41p.log, k4pick_cpl_41_096.log, k4pick_rand_41a.log, k4pick_rand_b.log, k4pick_ridge_41.log, k4pick_low_m.log, k4pick_pbD.log.

## 0. Margin first (rule 1). What PB would give for k = 4, condition m = k = 4

PB value := 2 sinh x + LP/4, where LP is the certificate LP for sig O_4 with zero Schur remainder and the four inside roots on the pull-back circle |z| = e^(-x/4). By section 3 this equals the k = 1 LP at D = d/4 with its single inside root at |w| = e^(-x), which is the Phi_1(x; d/4) of INSIGHT-A item 5. The maximum over x is at x = top = L0 (1 - 4/d). Ideal per-x LP (f9_tilt.CertLP, nt = 2404, keys q <= 80 plus 4j, j <= 40) [N]:

| d | x = top | 2 sinh x | unconfined, zero remainder (PB-lite) | **PB value** | k = 1 LP at D = d/4 (check) | + loss 0.001 (fc calibration) | + loss 0.006 (fork 9) |
|---|---|---|---|---|---|---|---|
| 41 | 0.3807 | 0.7798 | 0.9971 | **0.9836** | 0.9836 | 0.985 | 0.990 |
| 36 | 0.3749 | 0.7676 | 1.0028 | **0.9877** | 0.9877 | 0.989 | 0.994 |
| 32 | 0.3691 | 0.7550 | 1.0082 | **0.9922** | 0.9922 | 0.993 | 0.998 |
| 60 | | | | 0.9736 | | | |
| 400 | | | | 0.9388 | | | |
| 4000 (about infinity) | | | | 0.9246 | | | |

At x = 0.96 top the values are 0.003 to 0.005 lower (k4pick_pb.py log lines). For comparison, the current best rigorous-type float value at d = 41 (annulus confinement plus exact remainder, fc handoff) is 0.9976. "Loss 0.001" is the fc calibration: rigorous checks pass when the ideal value is <= about 0.999. "Loss 0.006" is fork 9's single-degree ideal-to-rational gap.

Verdict on the margin. If PB (or the coupled version of section 5) were available, the m = 4 condition would pass at d = 41 and 36 with room to spare, and at d = 32 under the fc calibration only. The m < 4 conditions are NOT covered by this. With the standard box method, ideal LP, and trivial confinement (fc_budget2, k4pick_low_m.log) [N]:

| d | g_1 | g_2 | g_3 | g_4 (box method) |
|---|---|---|---|---|
| 32, x = top | 0.948 | 0.976 | **0.996 to 0.997** | 1.020 |
| 32, x = 0.96 top | 0.943 | 0.972 | 0.991 to 0.993 | 1.016 |
| 36, x = top | 0.947 | 0.974 | 0.992 to 0.993 | 1.013 |
| 41 (fc) | | | <= 0.989 | |

So below about d = 34, the m = 3 condition also needs a coupled treatment (its remainder is about 0.005 per unit of m).

## 1. Tightness at Boyd's family (rule 4) [EX/N]

At x^12 + x^8 - 1 (pull-back of x^3 + x^2 - 1 by z^4):
- gamma_1 = gamma_2 = gamma_3 = 0;
- the inside roots are the 4th roots of -sig e^(-x);
- the coupled value V(0) below is the PB value;
- the k = 1 problem is attained by x^3 + x^2 - 1.
PB is tight there by construction. The coupled relaxation of section 4 reproduces the PB value at gamma = 0 to 5e-5 (0.98353 at nt = 1200 against 0.98358 at nt = 2404, d = 41, x = top).

## 2. The two-sided Nevanlinna-Pick / Caratheodory-Fejer formulation [S + P]

Notation of BOYD-F345.md. n = d - 4. zeta_j = 1/conj(a_j) are the reflected outside roots, in the annulus A_d = {e^(-L/d) <= |z| < 1}.

**Problem PICK(d, m).** Unknowns:
- a real Blaschke product c_out of degree n with zero set Z = {zeta_j} in A_d;
- a real Blaschke product c_in of degree 4.

Constraints:
- (CF) c_in(0) = c_out(0) = e^(-x), and c_in - c_out = O(z^m). This is a Caratheodory-Fejer problem with common data t_0..t_(m-1). Its Pick (Toeplitz) matrix is T_m = I - T(t) T(t)^*. The set of admissible t_m is the disc with radius r_m = det T_(m+1)/det T_m = prod_{j<m} (1 - gamma_j^2).
- (NP) c_out(zeta_j) = 0 for all j. This is a Nevanlinna-Pick condition at n interior nodes. The mixed CF + NP problem (jet of order m-1 at 0 plus zeros at Z) has a block Pick matrix [[T_m, K], [K^*, (1/(1 - zeta_i conj(zeta_j)))]]. The solution has degree exactly n iff this matrix is positive semidefinite of rank n.
- (A1) |t_m(c_in) - t_m(c_out)| = e^(-x) |S_m|/m >= e^(-x). Equivalently, by (S0): 2 sinh x · prod_{j<m}(1 - gamma_j^2) · |gamma_m(c_in) - gamma_m(c_out)| >= 1.
- (A2) The roots of P are the zeros of c_in together with the points 1/conj(zeta_j). They must satisfy sum log|Phi_q(root)| >= 0 for every q. This is the only arithmetic. Note that it couples the NP nodes to the zeros of the CF partner c_in.

Two readings that may help others:
- Aleksandrov-Clark / Szego quadrature [P, short check]. Put F = (1 + z c)/(1 - z c) (Geronimus: the Schur parameters of c are the Verblunsky coefficients of mu_c). Then mu_out is the Clark measure of z c_out (n + 1 atoms) and mu_in that of z c_in (5 atoms). c_in = c_out mod z^m gives F_in = F_out mod z^(m+1), so the two measures share their moments 1..m. For m = k = 4, mu_in is therefore the one-parameter Szego quadrature of mu_out with 5 nodes (zeros of the para-orthogonal polynomial z phi_4 - tau phi_4^*, tau = sigma = +-1 in the real case). Its next moment misses by a quantity proportional to S_4. The inside roots are the zeros of the pencil p_sigma = P_0 + sigma P_1 (the numerator recursion of Lemma A is linear in the last parameter).
- c_out only [P, = BOYD-F345 7.1]. Taking the sup over c_in gives sig S_m/m <= 2 sinh x · Q_m^sig(c_out), so the analytic part lives on c_out alone. The inside roots return ONLY through (A2): the k w0 + w1 x term of the certificates, i.e. the "inside part" of fork B (35 % of B_4). That is the "I-side" of PB.

## 3. The O-side, and the pull-back identity for the certificate LP [P modulo LP strong duality; N check]

- (i) Push-forward [P]. P_m(w) := prod (w - a^m) = Res_y(P(y), w - y^m) is in Z[w], has degree d, k inside roots, x_m = m x, house(P_m) = house(P)^m and S_1(P_m) = S_m(P). Also Res(P_m, Phi_q) is a nonzero integer, because the a^m are not roots of unity. Applying the certificate lemma at frequency 1 to P_m: every quantity scales by m (d - k outside roots at radius <= e^(L/D), D = d/m). This gives B_m(d)/m <= B_1(d/m; k' = k/m). This is the O-side of fp_IDEAS 2.2, now with an explicit integer polynomial.
- (ii) Pull-back identity [P modulo strong duality of the semi-infinite LP]. Let LP_4^circ(d) be the frequency-4 certificate LP with the inside condition only on the circle |z| = e^(-x/4) (Lemma B with rho_in = rho_out). Let LP_1^pt(D) be the frequency-1 LP with its single inside root at |w| = e^(-x). Then LP_4^circ(d) = 4 LP_1^pt(d/4).
  - Proof of "<=": W_1(z^4) is a nonnegative combination of log|Phi_e(z)|. Its (C0), (C1), (C2') at d are exactly those of W_1 at D, because kap_4(d) = kap_1(D) and R1(d)^4 = R1(D). The objective scales: a = 4 a_1, lam = 4 lam_1, w0 = 4 w0_1, w1 = 16 w1_1, s = 1/(4D).
  - Proof of ">=": the dual measures of the D-problem pull back to 4-fold symmetric dual measures of the d-problem. For a symmetric measure, the constraint for log|Phi_e| equals (1/4) of the constraint for prod_omega Phi_e(omega z) = Phi_(e')(z^4)^j, so it is feasible.
  - This needs key sets that are closed under the two maps.
  - [N] Agreement to 1e-4 at x = top for d = 41, 36, 32 (table above). At x = 0.8 top, sig = -1, the direct LP is 0.006 worse, because its keys stop at 160 while the pulled-back keys reach 320 (key truncation, not a counterexample).
  - Consequence: the best possible content of PB is "zero remainder AND inside roots exactly on the pull-back circle". Confinement to the pull-back circle is worth 0.0135 at d = 41 (0.9971 -> 0.9836). That is more than the annulus confinement (0.010), because the annulus [0.023, 0.166] is replaced by the single radius 0.095.

## 4. The I-side: attempt, and why PB is not a theorem of the relaxation [P for the set-up, N for the outcome]

What a proof must show. In the binding case m = k = 4, c_in is determined by the common parameters g = (gamma_1, gamma_2, gamma_3) and sigma = sig. So the problem is one function of g:

  V(g) := (1/4) [ sig I_4(g) + sup { sig O_4(mu) : mu feasible, O_n(mu) = -I_n(g) (n < 4), inside roots = zeros of c_in(g) } ].

Here mu is an outer measure in 1 <= |z| <= e^(L0/d) with depth sum x and (A2) including the exact inside roots.
- By LP duality, the sup equals min over (W, mu-multipliers) of the tilted certificate (Lemma T of f9_TILT.md), with the inside sum taken at the exact roots:
  sig O_4 <= lam x + (L0/d)(a (d - 4) + sum_i W(a_i(g))) + mu . I_low(g)   (bracket >= 0 imposed).
- This is a valid upper bound for every real polynomial with those parameters (float LP, (kap_n - 1)(.)^+ bounded by (kap_n - 1)|.|).
- PB in the relaxation <=> max_g V(g) = V(0).

The natural proof would be a second-order argument at g = 0: the remainder is O(g^2) and the inside sum moves at second order by the 4-fold symmetry. It cannot work in general, because:

Result [N] (k4pick_cpl.py, k4pick_ridge.py):
- Along the axes V drops fast. At d = 41, x = 0.96 top, sig = +: gamma_1 = 0.05: -0.0022; gamma_2 = 0.05: -0.013; gamma_3 = 0.05: -0.002; gamma_j = 0.1: -0.01 to -0.06. On the corners (+-0.1)^3: -0.07 to -0.22, or infeasible. At x = top many g with |gamma| >= 0.1 are infeasible: the LP is unbounded below, so there is no outer measure with those lower moments.
- There is a narrow ridge where V exceeds the PB value. The ridge is gamma_3 about -gamma_1 for sig = +, and gamma_3 about +gamma_1 for sig = -. Largest excess found by Nelder-Mead (these are lower bounds for the true excess):

| d | x | sig | V(0) | max V - V(0) | at g |
|---|---|---|---|---|---|
| 41 | 0.96 top | + | 0.98021 | +0.00033 | (0.054, 0.003, -0.057) |
| 41 | 0.96 top | - | 0.98044 | +0.00059 | (0.077, 0.017, 0.084) |
| 41 | top | + | 0.98353 | +0.00014 | (-0.034, 0.003, 0.036) |
| 41 | top | - | 0.98353 | +0.00022 | (-0.042, -0.016, -0.042) |
| 32 | 0.96 top | + | 0.98717 | +0.00037 | (0.061, 0.005, -0.064) |

- The excesses are above the grid error (V(0) is stable to 5e-5 between nt = 1200 and 2404), so they are probably real.
- Hence **PB in its exact form is not a consequence of (A1) + (A2) + Schur geometry** [N]. Whether it holds for actual integer polynomials stays [C]. fp_IDEAS found 0 violations in 162 cases, all far from the k = 4 border. If it holds, the proof needs arithmetic beyond Res(P, Phi_q) != 0.
- The two averaging routes of fp_IDEAS 2.2 remain dead. A further idea checked on paper: averaging u = c_in/c_out over the 4th roots of unity (Lemma U / Theorem R) needs |c_out| bounded below, which fails at finite d (f10_JOINT 3). The Szego-quadrature reading gives no inequality by itself.

**What does hold numerically, and is enough:** the coupled relaxation (two-sided Pick problem with arithmetic) has max_g V(g) <= PB value + about 0.001 at d = 41 and 32. So the coupled bound is about 0.984 to 0.985 at d = 41, against the decoupled box + annulus value 0.9976. The 0.013 gained by coupling is about the size of the remainder plus the confinement loss. The decoupled method pays both because it puts the remainder's worst corner and the certificate's worst outer measure together, and the coupled LP shows these cannot occur at the same time.

## 5. Ranked ideas

| # | idea | predicted m = 4 value at d = 41 / 36 / 32 (ideal; + loss 0.001-0.006) | status | next step |
|---|---|---|---|---|
| 1 | **Coupled certificate over gamma-boxes** (two-sided Pick with exact-g tilt and inside roots localised to small discs per box) | about 0.985 / 0.989 / 0.993 + box-resolution loss | [N] relaxation computed at points; [C] that box loss stays below 0.005 | rigorous B&B, see below |
| 2 | PB exactly (pull-back extremal) | 0.9836 / 0.9877 / 0.9922 | [C] for integers; FALSE for the relaxation by up to +0.0006 [N] | needs new arithmetic; not recommended |
| 3 | Pull-back identity for the LP (sec. 3) | (reduces the m = 4 LP to k = 1 at D = d/4) | [P] modulo strong duality, [N] to 1e-4 | use it to design coupled certificates at D = d/4 (smaller LP) |
| 4 | Szego quadrature / Aleksandrov-Clark reading (sec. 2) | none by itself | [S]/[P] reformulation | only useful together with #1 (gives the inside-root pencil) |
| 5 | m = 3 at d <= 34 | g_3 = 0.996-0.997 at d = 32 (box method) | [N] binding | coupled treatment with gamma_3(c_in) free (2-parameter Clark family); not attempted |

## 6. Single most promising next step, with cost

Build the **coupled region check for m = k = 4** (idea 1) at d = 41 first. B&B over boxes G in (gamma_1, gamma_2, gamma_3), using box coordinates as the playbook says. Invariant: "every box covers its feasible (x, g)". For each box:
- (a) Arb root enclosure of the pencil p_sig over G. Lemma A of fc_NOTE, refined from an annulus to 4 small discs (Schur-Cohn on p(c_i + r_i z), or Rouche).
- (b) Arb intervals for I_1..I_4 over G.
- (c) One tilted certificate (Lemma T, with Lemma B's inside condition replaced by "W <= w_i on the boundary circle of disc i"; W is subharmonic, so the maximum principle applies). The certificate is taken from a small pool designed at box centres.
- (d) Check sup_G sig I_4 + lam x + (L0/d)(a (d - 4) + sum_i w_i) + max_G mu . I_low < 4.
- Boxes whose LP is unbounded are closed by the existing separate O_n box certificates (infeasibility).

Costs:
- Float pre-study, decisive and cheap (about 1 to 2 CPU h): the same LP with inside discs of radius r and g-boxes of width h. It measures the box-resolution loss as a function of (r, h) at d = 41. If the loss is below 0.008 at h of about 0.02, go on.
- Rigorous version: about (0.3/0.02)^3 = 3400 boxes at most, many closed by infeasibility or the cap rule. Certificate pool of about 30 to 60, Arb verification about 2 min each (fc_region verify_conf rates), so 1 to 2 CPU h per degree. B&B cheap. Total about 3 to 5 CPU h per degree, so about 40 to 60 CPU h for d = 32..43. Below about d = 34 the m = 3 condition also needs coupling (extra, not estimated).

Stop rule: if the float pre-study shows a box loss above 0.01 at d = 41, idea 1 is a dead end at the current key set, with the number 0.9836 + loss.
