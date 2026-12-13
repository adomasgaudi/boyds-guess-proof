Status: REFEREE REPORT on K4-OPUC.md section 7 (k = 4, d = 41, coupled Schur bound + R(z^4) keys). 13 Dec 2026, AI-only (model Opus 5.5), independent referee who did not write the code. Nothing here was read by a human.

Object: the proof line in region.log, line 207:

  2026-12-13 10:20 k4OPUC_d41 | k 4 degree 41 coupled m=4 [k4OPUC, code 94d22b368aa7bf22] std m<=3 certs k4OPUC_d41_std (Arb-proved only) : PROOF OK  2324s

## Verdict

**SOUND WITH FIXES.** I found no soundness error in the mathematics or in the code paths that the PROOF OK line depends on. Every interval step I checked encloses outward. No box is accepted on a face or on a sample point. The cover of (x, g) is complete. The keys are valid for d = 32..43. Only Arb-proved certificates were used. The code hash in the log matches the code on disk.

The fixes are procedural and documentary, plus one latent rigour hazard that the d = 41 data does not trigger:
- F1: the hash does not cover the region driver.
- F2: the NaN fallback in Wup.
- F3: missing input assertions.
- F4-F6: the statement and documentation errors.

None of them changes the d = 41 result. F1 and F2 should be fixed before the same code is used for d = 42, 43 or other degrees.

Files read in full: K4-OPUC.md sections 1-2 and 7; k4OPUC_rig.py; k4OPUC_reg.py; k4OPUC_keycheck.py; k4OPUC_region41.log; handoff/PLAYBOOK.md; f8_REFEREE-SCHUR.md. Also the relevant parts of schur_rig.py (Jet), schur_rig2.py (poly_eval) and pipe.py (region, _task, cell_B, qplus_m).

Referee scripts are in the session scratchpad, not in the repository: ref_t1.py, ref_t2.py, ref_t2b.py, ref_t3.py. No author file was edited. The runs are logged in lean-team/HEAVY.txt as "REF-K4OPUC"; at most 2 cores were used.

## Findings

| # | Severity | Where | Finding |
|---|---|---|---|
| F1 | Procedural (moderate) | k4OPUC_rig.py 28-32; K4-OPUC.md 416, 446; PLAYBOOK rule 7 | `code_hash` covers only k4OPUC_rig.py, schur_rig2.py and schur_poly.py. It leaves out the files that carry the logic of the proof: k4OPUC_reg.py (`m4_cell`: the B&B, the cap, the x-cells, the certificate filter; `region`: the m <= 3 loop and the cache), schur_rig.py (the `Jet` used by every mean value form and by Lemma A), schur_rig3.py, pipe.py, flp.py, the key files and k4OPUC_keycheck.py. So the hash in the log does NOT pin the code that produced PROOF OK, and the cache keys (reg.py line 158) are not keyed to the version of reg.py. **Mitigated for this run:** k4OPUC_reg.py was last written at 08:52:34, k4OPUC_rig.py at 08:28:46, and schur_rig*.py / pipe.py on 12 Dec, all before the run started (about 09:41:20). certs/k4OPUC_d41.cache.json has CreationTime 09:41:24 (first write at reg.py line 186), so the cache was empty at the start, as section 7.4 says. The log shows 136 of 136 m = 4 tasks run. **Fix:** hash all files above (and the cert/key files) into `code_hash`. |
| F2 | Minor (latent rigour hazard, not triggered) | k4OPUC_rig.py 108-109 | `vu = arb(v.upper()); if not (vu > 0): vu = arb(2) ** (-200)`. If v is NaN, `nan > 0` is False and the NaN is replaced by 2^-200, which gives a FALSE (too small) upper bound of log\|z - root\|. The fallback is valid only for a finite upper end <= 0, which forces v = 0. **Not triggered at d = 41:** cyclotomic roots are exact, and every R(z^4) key root used (21 distinct keys) has a finite Arb argument and modulus >= 0.886 (checked by the referee). So v is a finite ball everywhere. **Fix:** `if not vu.is_finite(): return arb('inf')`, i.e. not proved. |
| F3 | Minor (missing assertions; data checked) | k4OPUC_rig.py 119-141; k4OPUC_reg.py 150-154 | Neither `verify_circles` nor `region` asserts the hypotheses of Lemma C on the inputs: c_q >= 0 and w_F >= 0; 0 < rho_in < rho_out <= 1; cert['sig'] equal to the sign of the file (`inside_sup` and `Hup` use cert['sig'], `m4_cell` is called with the task sig); cert['d'] = d. **The referee checked all 152 d = 41 certificates:** all weights > 0, all 0 < rho_in < rho_out <= 1, sig and d consistent, exactly one universal certificate per sign, all `proved: true`, and the 21 R(z^4) keys used form a subset of the keys checked by keycheck. **Fix:** assert these in `verify_circles` and when loading in `region`. |
| F4 | Documentation (statement) | K4-OPUC.md 327 (Lemma C), 429 (Claim) | Lemma C does not assume \|P(0)\| = 1, but step 3 of the proof (line 342) uses it (sum u = x). The Claim is stated for all monic irreducible non-reciprocal P. The gap is harmless: if \|P(0)\| >= 2, then house^41 >= M(P) >= \|P(0)\| >= 2 > theta^(3/2) = 1.5247. The proof should say so, or add "unit" to the hypothesis. |
| F5 | Documentation (wrong numbers) | K4-OPUC.md 366-367, 434 | "84 keys" is wrong. k4KEYS_pool.json + k4KEYS_enum_d41_s-1d.json have 55 entries (41 distinct); 84 is the number of sig = -1 certificates. "All such factors have 12 or 16" is also wrong: key 25 has a degree-42 factor with 18 roots inside. No keycheck log file exists. **The referee re-ran** `python k4OPUC_keycheck.py 32,...,43 k4KEYS_pool.json k4KEYS_enum_d41_s-1d.json`: "keys 55 with a factor of degree in [32..43] : 0" not excluded, and no factor of degree 41. **Fix:** correct the text and keep the log. |
| F6 | Cosmetic | k4OPUC_reg.py 112, 187 | The `m4_cell` docstring says "sig S_4 < 4 cannot happen"; it should say ">= 4". The log line prints "(cached %d)" with a hard-coded 0, so it cannot show cache hits. It was harmless here only because tasks = 136 = 4 x 34. |
| F7 | Observation (no error) | k4OPUC_reg.py 182-185 | By the identity S_4/4 = 2 sinh x prod_{j<4}(1 - g_j^2)(s - gamma_4(c_out)) with \|gamma_4(c_out)\| < 1 (c_out has degree 37 > 4), sign(S_4) = s. The two tasks with sig != s are vacuous. That is why they close in 19-171 boxes. It is harmless and could halve the work. Confirmed on real polynomials: every m = 4 case in ref_t1 had sign(S_4) = s. |

No item was found that is Critical or Major (a wrong proof step).

## Section 7.4 checklist

| Item | Verdict | Reason (exact lines) |
|---|---|---|
| (a) Lemma C: balayage signs | correct | See the mathematics section below. rig.py 142-148 (`cert_affine`) matches the formula Cert(x) = M1 x/tau + Bn(N - x/tau) + 4C + Dx with N = d - 4. |
| (a) free sign of D | correct | Cert is affine in x and bounded jointly with the inside term as one function of (x, g) (rig.py 163-168). No monotonicity in x is assumed. |
| (a) rho_out = 1 with So := Bn | correct | W <= Bn on \|z\| = 1 is (K1), so the outer circle of the inside annulus is the unit circle. Inside roots satisfy \|b\| < 1 automatically. rig.py 129 skips (K3); 145-146 set u_o = 0, So = Bn. lemmaA (84-86) skips the outer chain when rho_out >= 1. rho_out > 1 never occurs (all are <= 1) and would be treated as 1, which is also sound. |
| (b) `_chain_mv` | correct | rig.py 60-73. It uses the real Schur-Cohn transform c'_j = c_n c_{j+1} - c_0 c_{n-1-j} (this is conj(c_n) p - c_0 p* divided by z, for real coefficients). Each step requires c_n^2 - c_0^2 > 0 on the whole box: mean value lower bound q(centre) - sum \|dq(box)\| r_i, or the natural interval. The Jets of the later steps are computed by polynomial operations from the earlier Jets over the same box, so each step encloses the actual coefficient functions. The classical "if" direction suffices. |
| (b) applied to p(rho_out z) and to the reversal of p(rho_in z) | correct | rig.py 86: coefficients p_j rho_out^j. rig.py 88: coefficient j is p_{4-j} rho_in^{4-j} = [z^j] z^4 p(rho_in/z), whose zeros are rho_in/b, inside the disc iff \|b\| > rho_in. |
| (b) blaschke_p | correct | rig.py 44-50: the inverse Schur step f_j = (gamma_j + z f_{j+1})/(1 + gamma_j z f_{j+1}) on p/q. ref_t1 compared the zeros with the actual inside roots of 40 random integer polynomials: maximum error 1.2e-12. |
| (c) `inside_sup` joint bound | correct | rig.py 158-189. The natural extension over (X, G) balls, then the mean value form f(c) + sum \|df(box)\| r_i with an exact rational centre, then bisection. It returns True only if every sub-box is proved. Cert(x) = a0 + a1 x is inside the same expression with the same X ball. |
| (c) I_vals matches schur_poly | correct | rig.py 34-43 is (2.2), I_n = C_n + 2n sinh x prod_{j<n}(1 - g_j^2) g_n, with g_4 = s. Independent test ref_t1: 40 random monic integer polynomials (degree 12-24, \|P(0)\| = 1, 4 inside roots). The Schur parameters were computed by the series Schur algorithm. I_vals agrees with sum_in (b^n - b^-n) to 8e-14. I_n + O_n is an integer to 7e-14, with O_n = sum_out (a^n - a^-n) = sum_out h_n(a), which is the convention of Lemma C. gamma_4 = +-1 in every case. |
| (d) cap | correct | reg.py 118-122: the product of the maxima of (1 - g_j^2) over the box (1 if the interval contains 0), times 4 sinh(x2) in Arb, must be < 1. That is Lemma S0 for m = 4 (product over j <= 3), refereed in f8. |
| (e) x-cells cover [0, top] | correct | reg.py 179-181: 96 cells top*j/96. Cells with 4 sinh_up(x2) < 1 are skipped (S0 with every product <= 1). top = L0(1 - 4/41) = 0.380655, and x <= 37 log house < L0 * 37/41. |
| (e) g-boxes, both s, both sig | correct | reg.py 114-138: the stack starts at [-1,1]^3 and bisects the widest side, pushing both halves. A box is removed only by the cap or by (lemmaA and inside_sup) for one certificate. If width <= 1/256 is reached without closing, the cell fails (return False). Loops 182-183 cover sig and s. The certificate pre-filters (reg.py 124 "contains the box centre", 128 "level") only choose which certificates to TRY. Lemma C holds for every certificate whose annulus is proved, so they do not affect soundness. |
| (f) universal certificates | correct | rig.py 77: `rho_out >= 1 and A(rho_in) < exp(-A(x2))` is proved in Arb. Since all \|b_i\| < 1, \|b\| >= prod\|b_i\| = e^-x >= e^-x2. Here rho_in = 0.6558 < e^-top = 0.6834. |

## Mathematics of Lemma C (section 7.1), re-derived

- **Outer roots.** Every outer root a satisfies 1 < \|a\| <= house < e^{L0/d} < R1. verify_circles proves log R1 > L0/d in Arb (rig.py 124); the margin is 1.2e-9. Since L0 = 0.4218070 > (3/2) log theta = 0.4217994, the hypothesis log G < L0 covers the claim.
  - Unimodular roots are impossible for an irreducible non-reciprocal P.
  - h_n(z) = Re(z^n - conj(z)^-n) is harmonic on C \ {0} and vanishes on \|z\| = 1. On \|z\| = R1 it equals (R1^n - R1^-n) cos n theta (Hup, rig.py 112-118).
  - W is subharmonic because all weights are >= 0 (checked, F3).
  - The harmonic measure of the annulus 1 < \|z\| < R1 at a puts mass t/tau on the outer circle, with t = log\|a\| in (0, tau). Hence H(a) + W(a) <= M1 t/tau + Bn(1 - t/tau). Correct.
- **Inside roots.** On rho_in < \|z\| < rho_out the harmonic function equal to 1 on the outer circle and 0 on the inner one is (u_i - u)/(u_i - u_o). This gives W(b) <= C + D u with C = So - D u_o, as stated. The proof needs u_i > u_o (true for all certificates, F3).
- **Sum.** sum_out H = sum_out (H + W) - sum_out W <= sum_out (H + W) + sum_in W, because sum_all W = sum c_q log\|Res(P, Phi_q)\| + sum w_F log\|Res(P, F)\| >= 0 (P monic, so Res(P, F) = prod_alpha F(alpha), and the leading coefficient of F is included in W; rig.py 99). It also uses sum t = x (definition of x = log M) and sum u = x (needs \|P(0)\| = 1, F4).
- **Identification.** O_n = sum_out (a^n - a^-n) = sum_out h_n(a), since the root set is closed under conjugation. Verified numerically (ref_t1).
- **Use for m = 4.** O_n = -I_n for n < 4, so sig S_4 <= sig I_4 + sum beta_n I_n + Cert(x). The contradiction needs sig S_4 >= 4, by (A1) \|S_4\|/4 >= 1 with sig = sign S_4. The threshold arb(4) with a strict < (reg.py 129) is right. m <= 4 always, since gamma_4(c_in) = +-1 while \|gamma_4(c_out)\| < 1.
- **Evenness.** verify_circles checks theta in [0, pi] only. W and H are even in theta because every key has real coefficients (the cyclotomic root set and every integer key root set are closed under conjugation).

## Interval enclosures (outward)

| Place | Verdict |
|---|---|
| `arb(Q(mid), Q(rad))` boxes (rig.py 76, 80, 126, 165-166) | outward: arb(mid, rad) adds \|rad\| as error to a ball containing mid. Tested: arb(1/3, 1/3) contains 0 and 2/3. |
| Wup (103-111) | outward: \|r e^{i pi u} - root\|^2 = r^2 + m^2 - 2rm cos(pi(u - al)) over balls; the upper end is taken before the log; weights >= 0. Exception: the NaN path (F2), not triggered. |
| Hup (112-118) | outward ball, compared as a whole ball (`<` on arb). |
| cert_affine (142-148) | Arb from exact rationals. |
| Jet (schur_rig.py 30-61: exp, sinh, cosh, *, /, pow) | outward value and gradient enclosures; refereed in f8 and re-read here. |
| Mean value forms (rig.py 66-69, 176-181) | f(p) is within f(c) +- sum \|grad f(box)\| r_i, with c the exact rational centre. Both are proved by Arb comparisons on whole balls. |
| Cap (reg.py 118-122) | upper bound of the product and of sinh. |
| m <= 3 (reg.py 160-178) | the same rational logic as pipe.region (pipe.py 71-85): R() rounds up, sinh_up, qplus_m, and prove_box(sub = True, cap = True). All refereed in f8. |
| float `up`/`dn` (rig.py 26-27) and `constants` | design only. The constants are then PROVED by verify_circles, so their rounding is irrelevant to soundness. |

## Pruning and acceptance

- No acceptance is made on a sample or on a face.
- **Certificates (verify_circles).** A theta cell is accepted only if all four inequalities hold for the whole Arb ball u. Otherwise it is bisected; below 2^-24 the certificate is rejected.
- **Region (m4_cell).** A g-box is accepted only by:
  - the cap on the whole box; or
  - for ONE certificate, lemmaA on the whole [x1, x2] x box together with inside_sup on the whole [x1, x2] x box. inside_sup recursion accepts only if every child is proved.
- **No infeasibility pruning.** Nothing is ever dropped for infeasibility; there is no contraction step in the m = 4 code. The m <= 3 part uses the f8-refereed prove_box, whose contraction is proved sound there.

## Keys (Res(P, F) != 0), d = 32..43

- **The argument is valid.** P is irreducible, so Res(P, F) = 0 iff P divides F, iff some irreducible factor f of F equals +-P. That requires deg f = d and exactly 4 roots of f in \|z\| < 1. keycheck certifies the inside/outside count with Arb balls, and counts a factor with a root ball meeting \|z\| = 1 as "not excluded" (conservative). F.factor() returns primitive irreducible factors, and the content does not matter.
- **Re-run by the referee:** 0 not excluded over all 55 keys and all d in 32..43. For d = 41 no factor has degree 41.
- **Scope.** All 21 distinct R(z^4) keys used by certs/k4OPUC_d41_s-1.json are in the checked list. The sig = +1 file uses no integer keys.
- **Limitation.** This covers only these two key files. Certificates for other degrees must be re-checked against the key files they actually use.

## Proof line: Arb-proved only, hash, cache

- **Arb-proved only.**
  - The command was `region 41 2` (no "all"), and the line says "(Arb-proved only)".
  - reg.py 150 and 154 filter on `c.get('proved')`. Certificates: std 30/30, s-1 84/84 and s+1 68/68 are `proved: true`, with 0 FAILED in k4OPUC_ver41m.log and k4OPUC_ver41p.log, and "proved 30 failed 0 of 30" in k4OPUC_ver_std41.log.
  - The 09:42 line ("ALL, incl. unproved") is correctly marked as not a proof.
- **Hash.** Recomputed now from the files on disk: 94d22b368aa7bf22, the same as the log. For its scope, see F1.
- **Log consistency.** 136 m = 4 tasks, all "ok". The boxes sum to 128,724, the same as section 7.4. The x-cells run from 0.24584 (cell 62; 4 sinh(0.24584) = 0.9933 < 1 for the skipped cell 61) to 0.38066 = top.

## Independent tests by the referee [N, plus Arb re-runs]

1. **ref_t1 (identity test).** Described in item (c) above. All errors are below 1.2e-12.
2. **ref_t2 / ref_t2b (adversarial; seeds 7 and 11; 80 + 150 random boxes).**
   - Box sizes: x width 1/256-1/4096 in [0.24, 0.38]; g width 1/8-1/512.
   - lemmaA was asked to prove radii just INSIDE the sampled range of root moduli (eps 1e-3 to 1e-5). inside_sup was asked to prove "< sampled max - 1e-6" with random real certificates of both signs.
   - Result: **0 violations in 230 + 230 must-fail calls.**
   - Power: with safe margins the same calls proved 132 of 150 (lemmaA) and 150 of 150 (inside_sup), so the test is not vacuous.
3. **ref_t3 (Arb re-verification and mutation test).** The referee re-ran verify_circles on 4 certificates: s+1 #67 (universal), s+1 #10, s-1 #4 (14 integer keys, 957 roots) and s-1 #83 (universal). All four PROVED. Lowering any one of Bn, M1, So, Si by 2e-4 makes the verification FAIL in every case run, so the verifier is not vacuous.

As in f8, the random tests rule out gross errors only. Soundness rests on the arguments above.

## Required fixes (before reuse at d = 42, 43 or elsewhere)

1. **F1.** Put k4OPUC_reg.py, schur_rig.py, schur_rig3.py, pipe.py, flp.py, k4OPUC_keycheck.py and the key files into `code_hash`, and start every final run from an empty cache.
2. **F2.** Treat a non-finite `vu` in Wup as "not proved".
3. **F3.** Assert the Lemma C input hypotheses in code: weights >= 0, 0 < rho_in < rho_out <= 1, cert sig equal to the task sig, cert d equal to d.
4. **F4, F5.** Add "unit" to Lemma C, or handle \|P(0)\| >= 2 in one line. Correct the key counts and keep a keycheck log.
5. **F6.** Fix the docstring and the "(cached %d)" counter.

With these noted, the d = 41, k = 4 result stands as **AI-proved, AI-refereed (not human-checked)**. It still depends on the earlier AI referee of the m <= 3 machinery (f8) and on python-flint/Arb.
