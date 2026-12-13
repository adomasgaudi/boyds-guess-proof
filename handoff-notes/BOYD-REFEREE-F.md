Status: REFEREE REPORT on Theorem F(2) of BOYD-F.md (12 Dec 2026). AI-ONLY: written by one AI session (model Fable 5.2), continuing a stopped AI subagent; no human mathematician has read the theorem, the code or this report. Verdict: CORRECT, no mathematical gap found; five exposition nits and three trust assumptions listed in section 7. The third (Arb-free interval) check was stopped at 38 of 48 certificates: deferred by the owner. The theorem is also extended here from d >= 41 to d >= 22 (64 further certificates re-proved in Arb, all PROOF OK). Boyd's guess itself is NOT proved.

Labels: [R-P] re-derived on paper by this referee; [R-ARB] proved by Arb ball arithmetic in a run made by this referee (or by the stopped subagent, results files kept); [R-IV] proved by mpmath interval arithmetic (second library, no Arb); [R-FL] double precision with explicit padding (independent arithmetic, not a formal proof); [N] numerical sanity test.

Notation as in BOYD-F.md: P monic irreducible non-reciprocal in Z[x], degree d, k roots strictly inside the unit circle, G = house^d, L = log G, x = log M(P), theta the real root of x^3 = x + 1, L_B = (3/2) log theta (0.4217994), L0 = 4218070/10^7.

---------------------------------------------------------------------------------------------------

## 1. What was refereed

Theorem F(2) (BOYD-F.md 10.1). P monic, irreducible, non-reciprocal (P* != +-P), exactly 2 roots in |z| < 1, degree d >= 41. Then house^d >= theta^(3/2).

Material read in full: MERGED.md, BOYD-F.md (all), f_code/fverify.py, f_code/flp.py, f_code/fregion.py (float only, not part of the proof), the five certificate files k2_d41/31/27/24/22.json.

## 2. Step 1: the proof on paper [R-P]

| # | Step (BOYD-F.md) | Verdict | Reason |
|---|---|---|---|
| 1 | Lemma 0: non-reciprocal irreducible P has no root on the circle | correct | \|a\| = 1 gives P*(a) = a^d P(conj a) = 0; P, P* irreducible of degree d, so P* = cP, and comparing constant terms c = +-1. |
| 2 | Lemma 0': \|P(0)\| >= 2 gives G >= 2 | correct | G >= M(P) >= \|P(0)\|; theta^(3/2) < 2. |
| 3 | Lemma 1: f = eps P/P* in Z[[z]], log f = sum S_n z^n/n, first nonzero S_m has \|S_m\| >= m | correct | eps P(z) = prod(1 - z/a_i) uses eps = +-1; P*(0) = 1; f = 1 + (S_m/m) z^m + ... and f != 1. |
| 4 | Lemma 2 (winding): m <= k | correct | Q = eps P - P* satisfies Q* = -eps Q, so Q = z^m E, deg E <= d - 2m. psi(t) = dt - 2 arg P(e^{it}) - arg eps increases by 2 pi (d - 2k); for d > 2k it meets 2 pi Z at >= d - 2k distinct points of [0, 2 pi) (take the multiples in [psi(0), psi(0) + 2 pi (d-2k))), all roots of E. For k = 2 only d > 4 is needed. |
| 5 | Lemma 3 (Schur): \|[z^m] beta\| <= 2 sinh x | correct | Average of B over m-th roots of unity is a Schur function of w = z^m; Schwarz-Pick at 0. beta = exp(sum I_n z^n/n) uses that the inside roots are closed under conjugation. x = log M because P(0) = +-1. |
| 6 | m = 2 Schur step: \|I_2 + I_1^2\| <= 4 sinh x - 2 I_1^2/(e^x + 1) | correct | Re-derived: first Schur transform g_1 has g_1(0) = c_1/(1 - \|c_0\|^2), g_1'(0) = [c_2 (1 - \|c_0\|^2) + conj(c_0) c_1^2]/(1 - \|c_0\|^2)^2; Schwarz-Pick; c_1/c_0 = I_1, c_2/c_0 = (I_2 + I_1^2)/2, \|c_0\| = e^(-x). (Sharper, not needed: \|I_2 + coth(x) I_1^2\| <= 4 sinh x - I_1^2/sinh x.) |
| 7 | 10.1 step 2: m = 1: 1 <= 2 sinh x + \|O_1\|. m = 2: S_2 >= 2 gives 2 <= 4 sinh x + O_2; S_2 <= -2 gives 2 <= 4 sinh x + tanh(x/2) O_1^2 - O_2 | correct | From row 6: I_2 <= 4 sinh x and -I_2 <= 4 sinh x + tanh(x/2) I_1^2; S_1 = 0 gives I_1 = -O_1. |
| 8 | 10.1 step 2, "equivalent exact identity" with Schur parameters gamma_j | NOT CHECKED, not used | It is a remark; nothing in the proof or the code depends on it. |
| 9 | Certificate lemma, sharpened form (10.1 step 3) | correct | Re-derived in section 3 below. BOYD-F.md proves only the earlier form (Lemma 5); the sharpened form is stated with a one-line pointer. Exposition nit E1. |
| 10 | Range of x: 0 < x <= L (1 - k/d) < L0 (1 - k/d) | correct | x = sum of t_j over d - k outside roots, t_j <= L/d. |
| 11 | Final step: g_1 < 1 and both m = 2 right sides < 2 on the whole region contradict rows 3, 4, 7 | correct | Given rows 1 to 10 and the machine checks of sections 4 to 6. |
| 12 | Trivial bound \|O_n\| <= 2 x sinh(n tau)/tau | correct | t -> sinh(nt)/t is increasing. |

No step is marked gap or wrong.

## 3. The certificate lemma, re-derived [R-P]

Data: n, sig, d0; rationals R1 >= exp(L0/d0), r2 <= exp(-L0), Lam >= log(1/r2), kap >= sinh(y)/y with y = n L0/d0; c_q >= 0; w1 <= 0; a, lam, w0 real; W = sum c_q log|Phi_q|. Hypotheses, for all th:
(C0) W(e^{i th}) <= min(a, w0); (C1) 2n (kap c^+ - c^-) + W(R1 e^{i th}) <= a + lam, c = sig cos(n th); (C2) W(r2 e^{i th}) <= w0 + w1 Lam.
Claim: for P as in section 1 with d >= d0, k inside roots, L < L0: sig O_n <= lam x + (L0/d) max(0, a (d - k) + k w0 + w1 x).

Proof check. tau := L/d < L0/d <= L0/d0.
(i) Psi(z) = sig Re(z^n - conj(z)^(-n))/tau + W(z) - a - lam log|z|/tau is subharmonic on 1 < |z| < e^tau (the first and last terms are harmonic there, W is subharmonic as c_q >= 0) and upper semicontinuous on the closed annulus. On |z| = 1 it is W - a <= 0 by (C0). On |z| = e^tau it is 2n [sinh(n tau)/(n tau)] c + W(e^tau e^{i th}) - a - lam; the bracket lies in [1, kap], so the first term is <= 2n (kap c^+ - c^-); |r e^{i th} - zeta|^2 = r^2 - 2 r cos(.) + 1 is increasing in r >= 1, so W(e^tau e^{i th}) <= W(R1 e^{i th}); (C1) gives <= 0. Each outside root a_j = e^{t_j + i th_j} lies in the closed annulus, so sig 2 sinh(n t_j) cos(n th_j) <= tau a + lam t_j - tau W(a_j). (W(a_j) is finite: a_j is not a root of unity.)
(ii) V(z) = W(z) - w0 + w1 log|z| is subharmonic on r2 < |z| < 1. On |z| = 1: <= 0 by (C0). On |z| = r2: W - w0 - w1 log(1/r2) <= W - w0 - w1 Lam <= 0, because w1 <= 0 and Lam >= log(1/r2) (direction checked), and (C2). Every inside root has |a_i| = e^(-u_i) with u_i <= x < L0, so |a_i| > e^(-L0) >= r2 and W(a_i) <= w0 + w1 u_i. Sum: sum_in W <= k w0 + w1 x.
(iii) Res(P, Phi_q) is a nonzero integer, so the sum of W over all roots is >= 0 and -sum_out W <= k w0 + w1 x.
Sum of (i) over the d - k outside roots: sig O_n <= lam x + tau [a (d - k) + k w0 + w1 x], and 0 < tau < L0/d gives the claim. QED. Signs of a and lam are free. No gap.

## 4. Step 2: audit of fverify.py (line numbers of the original file)

| Lines | What | Verdict |
|---|---|---|
| 9-10 | exact conversion Fraction -> fmpq -> arb | correct |
| 11-19 check_constants | R1 > exp(L0/d0), log(1/r2) > L0, Lam > log(1/r2), kap > sinh(y)/y, all as Arb strict comparisons (True only if certain); theta < 13247180/10^7 by an exact sign change; exp(2 L0) > (13247180/10^7)^3 | correct. flp.radii and flp.kappa compute these constants in floats, but they are re-proved here, so the floats do not matter. |
| 25 | w1 <= 0, all c_q >= 0 | correct (both are needed, both are checked) |
| 26-29 | one entry (c_q/2, 2j/q) per primitive q-th root of unity | correct: log\|Phi_q(r e^{i pi u})\| = sum (1/2) log(r^2 + 1 - 2 r cos pi(u - 2j/q)) |
| 30-37 Wup | upper bound of W over a ball u: upper end of each ball v, then log (increasing), weights >= 0 | correct. If the upper end is not certainly > 0 it is replaced by 2^(-200): then v <= 0 on the whole cell, the true term is -infinity, so this is still an upper bound. |
| 38 | thresholds min(a, w0), a + lam, w0 + w1 Lam | match (C0), (C1), (C2) |
| 40 | u = arb(mid, rad) | checked in python-flint 0.9: the radius is added by arb_add_error, the ball contains the whole cell (tested: arb(1/3, 1/3) contains 0 and 2/3) |
| 42-46 | c -> 2n (kap c^+ - c^-) is increasing in c, so the upper end cu of sig cos(n pi u) may be used; cu > 0: 2 n kap cu; cu < 0: 2 n cu; cu = 0: 0 | correct, directions right |
| 41, 47, 48 | strict Arb comparisons "<" | correct |
| 50-59 | start cover [i/256, (i+1)/256], i = 0..255, of u in [0, 1], i.e. th in [0, pi]; bisection; a cell that fails at width < 2^(-26) makes the whole certificate FAIL | correct: the cover is the whole interval, endpoints 0 and 1 included (closed cells). th in [-pi, 0] by evenness (the roots of Phi_q are closed under conjugation, cos is even). |
| 61-64 | sinh x <= x + x^3/6 + x^5/120 + x^7/5040 + 2 x^9/9! and sinh(y)/y <= 1 + y^2/6 + y^4/120 + 2 y^6/5040 for 0 <= x, y < 1 | correct (tail <= twice the first omitted term) |
| 65-67 bound | lam x + L0 max(0, a (1 - k s) + s (k w0 + w1 x)), s = 1/d | equals the claim of section 3 |
| 71 R | Fr(int(v rnd) + 1, rnd) | rounds UP for every sign of v (int truncates toward 0) |
| 72-77 | s-cells cover [s_lo, s_hi]; for s in [s1, s2] the x-cells cover [0, L0 (1 - k s1)], which contains (0, L0 (1 - k s)] | correct, the cover is the whole region and more |
| 75 | a certificate is used only if s2 d0 <= 1, i.e. every degree in the cell is >= d0 | correct |
| 80 | trivial bound with sinh(y)/y at y = n L0 s2 >= n tau | correct |
| 85 | maximum of the bound over the 4 corners of the cell | correct, but the reason in BOYD-F.md ("bilinear") is not exact: the bound is convex in s for fixed x and convex in x for fixed s (linear plus max(0, linear)), so its maximum over a rectangle is at a corner. Exposition nit E2. |
| 88-90 | g_1 = 2 sinh + max of the two signs of B_1; g_2 = max(4 sinh + B(2,+), 4 sinh + (x2/2) B_1^2 + B(2,-))/2 with tanh(y) <= y | matches row 7 of section 2. B_1 >= \|O_1\| >= 0, so squaring is monotone. |
| 106 | d -> infinity: s_lo = 0, the corner s = 0 is included; all bounds are continuous in s | correct |
| 107 | `region ... all` would use unproved certificates; the "proved" flag is read from the JSON file without any hash | procedural weakness P1; not used in the claimed run. This referee's runs take the flags from fresh re-proofs. |

No wrong inequality direction, no rounding in the wrong direction, no hole in either cell cover was found.

Changes needed to run on Windows: NONE to fverify.py, flp.py or the certificate files (they contain no absolute path). Only the command: `python` instead of `python3`, run from f_code/. fregion.py contains `sys.path.insert(0,'/home/claude/boyd/w2')` and imports `schur` from there; it is float-only, not part of the proof, and was not run. No original file was edited; `fverify.py ... verify` (which rewrites the JSON) was never run, the referee driver `reff_code/run_verify.py` calls the original `verify_cert` and writes to `reff_code/results/`.

## 5. Runs

All runs: Windows 11, Python 3.12, python-flint 0.9.0 (Arb), at most 8 worker processes.

### 5.1 Original code, original flags
`python fverify.py certs/k2_d41.json region 2 41 inf` -> `certs proved 48 of 48 | degrees 41 .. inf | worst g1 0.96591 worst g2/2 0.99158 ... | PROOF OK` (16 s). Reproduces BOYD-F.md.

### 5.2 Original verify_cert, every certificate re-proved from scratch [R-ARB] (log: reff_code/verify_all.log)
| File | Certificates | PROVED | Stage |
|---|---|---|---|
| k2_d41.json | 48 | 48 | d >= 41 |
| k2_d31.json | 16 | 16 | 31 <= d <= 41 |
| k2_d27.json | 16 | 16 | 27 <= d <= 31 |
| k2_d24.json | 16 | 16 | 24 <= d <= 27 |
| k2_d22.json | 16 | 16 | 22 <= d <= 24 |
Total 112 of 112, 1 616 226 cells, 1390 CPU seconds. (BOYD-F.md 10.5 had 12 of 16 for d31 and 0 for the others.)

### 5.3 Original check_region with the referee's re-proofs as flags [exact rationals] (reff_code/run_region.py, log region_all.log)
| Stage | worst g_1 | worst g_2/2 | Result |
|---|---|---|---|
| 41 .. inf (40 x 300 cells) | 0.96591 | 0.99158 | PROOF OK |
| 41 .. inf (80 x 600 cells) | 0.96454 | 0.99019 | PROOF OK |
| 31 .. 41 | 0.96148 | 0.98735 | PROOF OK |
| 27 .. 31 | 0.96235 | 0.98965 | PROOF OK |
| 24 .. 27 | 0.96448 | 0.99329 | PROOF OK |
| 22 .. 24 | 0.96566 | 0.99574 | PROOF OK |
The value 0.99158 depends on the cell size (0.99019 with cells half as wide): it is an upper bound of the supremum, not the supremum.

### 5.4 Independent checks (none imports f_code)
(a) reff_code/indep_check.py (written by the stopped subagent, read and accepted by this referee) [R-ARB]: own tight constants R1, r2, Lam, kap; supremum of each term taken at the exactly computed farthest point of the cell instead of a ball cosine; 300 start cells (non-dyadic); 128 bits; region with Arb sinh and tanh on 64 x 400 cells. Result: 112 of 112 PROVED (indep_all.log); regions PROOF OK with worst g_2/2 = 0.990872 (41..inf), 0.986656, 0.988962, 0.992605, 0.995058 (indep_region.log).
(b) reff_code/ref2_check.py (this referee's own) uses NO Arb. Constants by exact rational series bounds. Stable form |r e^{i pi u} - zeta|^2 = (r - 1)^2 + 4 r sin^2(pi delta/2).
  - `float` mode [R-FL]: IEEE doubles with explicit padding 10^(-12): 112 of 112 OK (ref2_float.log).
  - `iv` mode [R-IV]: mpmath.iv, 100 bits: 38 of 48 certificates of k2_d41.json proved, the rest deferred by the owner; see section 5.5.
  - `region` mode [exact rationals], sinh(y)/y <= 1 + (y^2/6)/(1 - y^2/20), 50 x 500 cells: PROOF OK for all five stages, worst g_2/2 = 0.990472, 0.986281, 0.988595, 0.992245, 0.994705.
(c) Mutation test (reff_code/mutation_test.py): certificates 0 and 44 of k2_d41.json damaged in six ways (a, lam, w0 lowered by 1/1000; w1 raised by 1/100; one c_q raised by 1/100; sig flipped). fverify.verify_cert and ref2 reject 11 of the 12 damaged certificates; the twelfth (certificate 0, w1 raised by 1/100) is accepted by both, which is right: w1 stays <= 0 and (C2) has slack there. So the verifier is not vacuous.
(d) Lemma test on real polynomials [N] (reff_code/lemma_test.py): the inequality of step (i)-(iii), sig O_n <= lam x + tau (a (d - k) + k w0 + w1 x) (valid without L < L0 when house <= R1 and all inside roots have modulus > r2), on 166 irreducible non-reciprocal factors of A(z) + z^N B(z) of degree 41 to 160 with k = 2, 3, 4 (80 with k = 2; includes LOCAL's families z^N + Q), all 48 certificates: 7968 inequalities, 0 violations, smallest slack 0.52974. The Schur bounds of rows 5-6 hold with smallest slack 0 up to rounding (-2.45e-13), i.e. they are attained. Smallest L = d log house among the k = 2 test polynomials: 0.792, far above L_B, so this test exercises the lemma but not the border.

### 5.5 mpmath interval proof [R-IV]
INCOMPLETE: DEFERRED BY THE OWNER (run stopped on the owner's instruction, 12 Dec 2026). State when stopped, k2_d41.json only, mpmath.iv at 100 bits, each certificate split into 4 pieces of the theta range (reff_code/ref2_iv_all.py, log ref2_iv_all.log, results/ref2iv.*.part*.json):
- 150 of 192 pieces run, 150 PROVED, 0 FAILED.
- Certificates fully proved (all 4 pieces): 37 of 48, numbers 0 to 36 (all 24 with n = 1; 13 of 24 with n = 2).
- Certificate 44 (n = 2, sig = -1, design d = infinity, x0 at the top: the one that gives the worst cell) was also proved whole in an earlier single run (ref2_iv.log, 17 896 cells), as were 0, 8, 12, 20 (the same run was cut before 24, 32, 36 printed).
- So 38 of 48 have an Arb-free interval proof; NOT done: 37 to 43 and 45 to 47 (10 certificates, all n = 2). The four lower-stage files were not started.
- To resume: `python ref2_iv_all.py 6 ../f_code/certs/k2_d41.json 350` repeatedly (finished pieces are skipped).
Consequence: an Arb-free INTERVAL proof of Theorem F(2) is not complete. The Arb proofs (5.2, 5.4a) and the Arb-free float check (5.4b, all 112) are complete.

## 6. Steps 3 and 4

### 6.1 Step 3 (BOYD-F.md 10.6): k = 2, 22 <= d < 41
Done: sections 5.2 and 5.3. Result, AI-only: **Theorem F(2) holds for every d >= 22** (same hypotheses). Three implementations agree (5.2+5.3, 5.4a, 5.4b float).

### 6.2 Step 4: match with the local exhaustive search
- LOCAL claim (explore/BOYD-VERIFY.md sec. 3, repaired in explore/BOYD-REFEREE.md item 2): for every n <= 40, EVERY monic integer polynomial with all roots in |z| <= theta^(3/(2n)) (1 + 10^(-12)) was found; the only non-cyclotomic irreducible factors are +-Q(+-x^k), Q = x^3 + x^2 - 1. So house^n >= theta^(3/2) for every non-cyclotomic algebraic integer of degree n <= 40, reciprocal or not, any number of inside roots.
- Dictionary: LOCAL "j = 2 inside conjugates" = COWORK "k = 2". LOCAL "k" is the number of OUTSIDE roots.
- Hypotheses: the search has no hypothesis beyond "degree <= 40, non-cyclotomic", so it contains the class of F(2) for d <= 40. F(2) covers d >= 41 (and now d >= 22). There is no degree and no subclass left between them. **The two together close the line "non-reciprocal, exactly 2 roots inside the unit circle" for every degree**, with these qualifications:
  1. Both parts are AI-only.
  2. The search prunes in floating point with margins, not interval arithmetic (BOYD-VERIFY sec. 7). Its independent rigorous re-search covers only n <= 13 (BOYD-REFEREE item 3).
  3. With the extension to d >= 22 the search is needed only for d <= 21. That range is inside Rhin-Wu 2007 (n <= 28), which LOCAL cites second hand (their paper was not read). So the k = 2 line needs from outside either the float search for 14 <= d <= 21 or the published Rhin-Wu table.
  4. Degrees 22 to 40 are now covered twice, by unrelated methods (search; certificates). They agree.
  5. NOT covered by F(2): exactly 2 roots OUTSIDE the circle (k = d - 2), and reciprocal P.
- Equality case: F(2) gives only >=. For d >= 22 the certificates give g < 1 strictly at every L < L0, so no k = 2 polynomial of degree >= 22 has L < L_B; equality L = L_B is not excluded by this proof (the Boyd family x^(3m) + x^(2m) - 1 has k = m, so k = 2 is only x^6 + x^4 - 1, degree 6).

### 6.3 Comparison with explore/BOYD-N2.md (border d >= 1400)
- BOYD-N2: j = 2 inside conjugates, n >= 1400, by resultant Res(P, P*) energy + Lebedev-Milin + certified zero-structure search + Schur-Toeplitz lemma [LOCAL: Proved + CAP, unrefereed]. Open range there: 41 <= n <= 1399.
- Same class of polynomials, same conclusion; F(2) (d >= 22) contains the N2 statement and closes N2's open range. The methods share only the integer series eps P/P* and the index lemma m <= k (BOYD-N2 sec. 7.2 (i) = BOYD-F Lemma 2), so the overlap n >= 1400 is consistent but is not a check of either.
- N2's binding obstruction ("Boyd's cubic plus a second inside root tending to the circle", prefixes 1 - z - z^5, 1 - z^2 - z^3) is no obstruction for F(2): there x stays near log theta (0.2812), where the margin is wide: for x <= 3/10 and d >= 41 the exact check gives g_1 <= 0.8963 and g_2/2 <= 0.9221 (the worst cells are at x -> L0 (1 - 2/d)). Test 5.4(d) includes the families z^N + Q of N2 and finds no violation.
- N2 is not needed any more for k = 2 if F(2) is accepted. It was not refereed here.

## 7. Verdict and list of gaps

**Verdict: CORRECT** (AI-only). No mathematical gap and no code error was found in Theorem F(2). Extended here to d >= 22.

Mathematical gaps: none.

Exposition nits (do not affect the theorem):
- E1. The sharpened certificate lemma (10.1 step 3) has no written proof in BOYD-F.md, only a pointer to Lemma 5. Proof: section 3 above.
- E2. "The bounds are bilinear, so the cell maximum is at a corner" should read: convex in each variable separately.
- E3. BOYD-F.md sec. 0 prints "L_B = log B = 0.4218070" and flp.py line 9 prints "LB = 0.42180696". The true (3/2) log theta is 0.4217994; 0.4218070 is the rational L0. Harmless: the code proves L0 > (3/2) log theta, and L0 - L_B (7.6e-6) only costs slack.
- E4. The "equivalent exact identity" with Schur parameters in 10.1 step 2 is unproved and unused; it should be labelled a remark.
- E5. "Worst ratio 0.99158" (status line, 10.4) is a cell-cover upper bound, not a constant of the problem: 0.99019 with finer cells.

Procedural weakness:
- P1. fverify.py trusts the "proved" flag stored in the JSON and has an `all` switch. A final version should bind flags to a hash of the certificate, or always re-prove.

Trust assumptions (cannot be removed by an AI referee):
- T1. Correctness of Arb / python-flint 0.9 and of CPython's Fraction. Mitigated by 5.4(b): a float check of all 112 certificates and an mpmath.iv proof of 38 of the 48 certificates of k2_d41.json (section 5.5, unfinished: deferred by the owner), neither using Arb.
- T2. For d <= 21 the k = 2 line rests on the float-pruned search of BOYD-VERIFY or on Rhin-Wu 2007 as cited (6.2).
- T3. Everything is AI-only. Three AI sessions (author, stopped subagent, this referee) share possible blind spots; a human check of sections 2 and 3 (two pages) plus one certificate would settle the mathematics.

Not refereed here: the float tables of BOYD-F.md 10.2 (k = 3, 4, 5), 10.3, sections 6-8, and BOYD-N2.md.

## 8. Files (boyd-cowork/explore/reff_code/)
- run_verify.py, verify_all.log, results/k2_*.json: original verify_cert, from scratch.
- run_region.py, region_all.log: original check_region with those flags.
- indep_check.py, indep_all.log, indep_region.log, results/indep.*.json: second Arb implementation.
- ref2_check.py, ref2_iv_all.py, ref2_float.log, ref2_iv.log, results/ref2*.json: third implementation, no Arb.
- mutation_test.py/.log, lemma_test.py/.log.
Reproduce (from reff_code/): `python run_verify.py 8 k2_d41.json k2_d31.json k2_d27.json k2_d24.json k2_d22.json`; `python run_region.py k2_d41.json 2 41 inf`; `python indep_check.py verify 8 ../f_code/certs/k2_d41.json`; `python ref2_check.py float ../f_code/certs/k2_d41.json`; `python ref2_iv_all.py 8 ../f_code/certs/k2_d41.json`; `python ref2_check.py region ../f_code/certs/k2_d41.json 2 41 inf`.
