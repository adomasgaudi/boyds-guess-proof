Status: REFEREE REPORT (fork 8 of the f345 session, 12 Dec 2026, AI-ONLY, model Opus 5.5). Object: the rigorous Schur remainder (schur_rig3.prove_box and its evaluation code) and the final check pipe.region. Verdict: no soundness error found in the current code; two procedural gaps (cache not keyed to the code version; region.log lines from before the fix) and three minor remarks. Nothing here was read by a human.

Files read in full: schur_rig3.py, schur_rig.py (Jet, ipow, Q), schur_rig2.py (_FULL, _SPLIT, poly_eval), sym_gen.py, pipe.py (cell_B, bound, qplus_m, _task, region, the cache), BOYD-F345.md section 2. Tests written by this referee: f8_adv.py, f8_adv_above.py, f8_adv_v2.py (new files; no existing file edited).

## 1. Mathematics (re-derived)

| Item | Verdict | Reason |
|---|---|---|
| c_in, c_out are real Schur functions with c(0) = e^(-x) | correct | c_in = e^(-x) B/B(0) and \|B(0)\| = prod\|a_i\| = e^(-x) (P(0) = +-1), sign real by conjugate symmetry. c_out = e^(-x) prod_out (1 - a_j z)/(1 - z/a_j); with b_j = 1/a_j this is e^(-x) prod (1 - z/b_j)/(1 - conj(b_j) z) (conjugate-closed set) = +- Blaschke product with zeros b_j, \|prod b_j\| = 1/M. log of the product is -sum O_n z^n/n. |
| (2.1) [z^m] c_in - [z^m] c_out = e^(-x) S_m/m | correct | c_in = c_out (1 + (S_m/m) z^m + ...), c_out(0) = e^(-x). |
| (2.2) I_n = C_n + Sl_n gamma_n, Sl_n = 2n sinh x prod_{j=1}^{n-1}(1 - gamma_j^2) | correct | Schur: [z^n] c = A_n(gamma_0..gamma_(n-1)) + gamma_n prod_{j=0}^{n-1}(1 - gamma_j^2); [z^n] c = g0 (I_n/n + poly(I_1..I_(n-1))); (1 - g0^2)/g0 = 2 sinh x. sym_gen.py asserts the slope identity exactly. Both c_in (degree k >= m) and c_out (degree d - k >= m) have gamma_1..gamma_(m-1) in (-1,1); they are common because they depend only on c_0..c_(m-1). |
| (S1) sig I_m <= F_sig = sig C_m + Sl_m; m <= F_sig + sig O_m | correct | Sl_m >= 0 and gamma_m in [-1,1]; sig S_m = \|S_m\| >= m; I_n = -O_n for n < m. |
| (S0) \|S_m\|/m = 2 sinh x prod_{j<m}(1 - gamma_j^2) \|gamma_m(c_in) - gamma_m(c_out)\| <= 4 sinh x prod_{j<=m-1}(1-gamma_j^2) | correct | (2.1) minus (2.2) for both functions (A_m equal). \|Delta gamma_m\| <= 2. Also valid for m = 1. |
| Cap rule: 4 sinh x prod_{j<=m-2}(1 - gamma_j^2) < 1 suffices | correct | The omitted factor 1 - gamma_(m-1)^2 lies in [0,1], so the (S0) bound is <= the capped quantity < 1, contradicting \|S_m\| >= m. |
| Skip of cells with 4 sinh x < 1 (pipe.region) | correct | sh = R(sinh_up(x2)) >= sinh x on the cell; (S0) with all products <= 1. |
| m = 1, 2 closed forms in region | correct | m = 1: \|I_1\| <= 2 sinh x. m = 2: I_2 <= 4 sinh x - coth(x/2) I_1^2 <= 4 sinh x; -I_2 <= 4 sinh x + tanh(x/2) I_1^2 <= 4 sinh x + (x2/2) Bmax_1^2 (tanh y <= y; Bmax >= \|I_1\| whenever the box is nonempty). |
| Crude remainder m q_m^+(Bmax) for m >= 3 | correct | Lemma 3 of BOYD-F (P-ref) gives \|I_m\| <= 2m sinh x + m\|q_m(I)\| <= 2m sinh x + m q_m^+(\|I_n\|), q_m^+ increasing in each argument, Bmax_n = max(B_n^+, B_n^-) >= \|O_n\| = \|I_n\| (if both B are negative the constraint set is empty). |
| Threshold T = m - B_m^sig - 2m sh with sub = True | correct | prove_box bounds F_sig - 2m sinh(x) at the same x; F_sig + B_m^sig < T + 2m sinh x + B_m^sig <= m because sinh x <= sh. |
| Asymmetric boxes | correct | B_n^+ >= O_n, B_n^- >= -O_n, so I_n = -O_n in [-B_n^+, B_n^-]; pipe passes Ilo = -B[(n,1)], Ihi = B[(n,-1)]. |

## 2. cell_B and rounding (pipe.py)

| Item | Verdict | Reason |
|---|---|---|
| bound(c, s, x, k) = lam x + L0 max(0, a(1 - ks) + s(k w0 + w1 x)) | correct | = the refereed Lemma 5' with L0/d = L0 s. |
| max over the cell at the four corners | correct | lam x and lam x + L0 f(s,x) are bilinear in (s,x); the max of two bilinear functions on a rectangle is attained at a corner. (The docstring's "convex separately" is also true.) |
| certificate used only if s2 d0 <= 1 | correct | all degrees in the cell are >= d0. |
| trivial bound 2n shc_up(n L0 s2) x2 | correct | sinh(y)/y increasing; tau <= L0 s <= L0 s2. |
| R(v) = Fr(int(v 10^7) + 1, 10^7) | correct | int() truncates toward 0; for v < 0 that is a ceiling, +1 keeps it above v. |
| sinh_up, shc_up | correct | for 0 <= x < 1 the tail is below twice the first omitted term (as in fverify, refereed). |
| x range (0, L0(1 - k s1)] per s-cell | correct | x <= L(1 - k/d) < L0(1 - k s) <= L0(1 - k s1). s = 0 corner allowed (limit of a continuous bound). |

## 3. prove_box and enclose (schur_rig3.py)

| Item | Verdict | Reason |
|---|---|---|
| Polynomials C_n (schur_poly.py) | correct | generated exactly; slope identity and Laurent -> (S,K) conversion asserted; load would fail if any C_n contained gamma_j, j >= n. Degree <= 2 in gamma_(m-1) asserted in schur_rig2. |
| Jet arithmetic (forward AD over balls) | correct | product, quotient (q = f/g ball, (f' - q g')/g), sinh, cosh, integer powers: each gives an enclosure of value and gradient over the whole box. ipow repairs Arb's nan on balls containing 0 and uses v^2 >= 0. |
| fr_up / fr_lo | correct | returns a Fraction q with arb(q) > upper(t) (resp. < lower) PROVED by Arb; loop terminates. Would raise (not mislead) on a non-finite ball. |
| contract | correct | for feasible v, gamma_n = (I_n - C_n)/Sl_n with I_n in [lo_n, hi_n]; with Sl > 0 on the ball, (I - C)/Sl <= upper((Ihi - C(ball))/Sl(ball)), similarly below. Sequential use of already contracted gammas keeps a superset. 1 - gamma^2 enclosure clipped at 0 legitimately (box inside [-1,1]). |
| capped | correct | 4 sinh(hi_x) times, for each j, the max of 1 - gamma_j^2 on [lo_j, hi_j] (1 if the interval contains 0). |
| J(v) end-point candidates | correct | upper end of J is min(gH, 1): candidates {gH} if gH < 1 on the box, {1} if gH > 1, both otherwise; same below. Evaluating at a candidate outside J only enlarges the bound. |
| "J empty on the whole box" returns None | correct | gH < -1, gL > 1 or gH < gL (as balls) imply J(v) empty for every v; then no feasible gamma_(m-1) in [-1,1]. |
| case D < 0: outside / inside / undecided | correct | outside (vertex above every upper candidate or below every lower one): the parabola is monotone on J, max at an end, and pieces = both ends contains it; inside: max = vertex; undecided: ends + vertex, the vertex value being the global max of a concave parabola. |
| case D >= 0 | correct | convex: maximum at an end point. |
| case sign of D undecided | correct | for g in [-1,1]: A + Bg + Dg^2 <= A + \|B\| + max(D, 0) (Dg^2 <= max(D,0) as g^2 <= 1); unioned with the end pieces. exact = False. |
| Sl not certainly > 0 | correct | relaxation g in [-1,1] (drops the I_(m-1) constraint: superset). |
| mean value form per piece | correct | each piece is one smooth formula on the box (Sl > 0 checked; D < 0 checked for the vertex; midpoint value of the vertex used only if D0 < 0). |
| 'exact' flag | correct | True only if one upper and one lower candidate and lower < upper proved (J nonempty on all of R); then Obj = max of the listed pieces on all of R (also in the 'outside' D < 0 sub-case: the upper end dominates the lower end there, so the max of both is still Obj). |
| monotonicity on faces | correct | needs only: Obj = max(pieces) on all of R (exact) and each piece monotone in v_i with a common sign on R (gradient enclosures over R). Then sup_R Obj = sup_F Obj. F is bounded by enclose(F) with no contraction and no discarding; up2 is a valid bound of Obj on F whether or not F is exact; iteration on F uses F's own exactness and signs. Bisection is applied to R. The defect of versions 1-2 (pruning F with the constraints) is not present. |
| termination / failure | correct | maxboxes and width 10^-8 return False ("not proved"); no path returns True without every box closed. |
| x as a branch variable, sub mode | correct | -2m sinh x is inside A with the same x ball. |

## 4. Grouping and cache (pipe.py)

| Item | Verdict | Reason |
|---|---|---|
| groups: x range = [min x1, max x2], boxes = componentwise max of B^+ and B^-, threshold = min T | correct | the group problem contains each cell's problem and asks for a smaller threshold. Non-contiguous cells only enlarge the x range (superset). |
| T <= 0 treated as "not proved" | correct (conservative) | |
| region returns True only if every chunk key is in the proved set and no chunk failed or timed out | correct | |
| hash cache | GAP (procedural) | the key is sha1(repr(task data)) and does not contain any version of prove_box. A True cached by a buggy earlier version is reused silently. This is how stale results could have survived the fix; the parent moved the old caches to stale_caches/ at about 11:10. Recommendation: include a hash of schur_rig3.py, schur_rig2.py, schur_rig.py, schur_poly.py and pipe.py in the key (or in the cache file name). Until then, every final run must start from an empty cache. |
| region.log | GAP (procedural) | all lines above the separator line of about 11:10 were produced with the invalid face-pruning versions and are not proofs (the parent already marked this). k = 3 and k = 4 must be re-run with the current code before BOYD-F345.md can cite them. |

## 5. Adversarial tests (f8_adv.py) [N, float sampling]

Method: random m in {2..5}, sig, sub, cap; x intervals of width 0.001-0.05 in [0.21, 0.42]; random asymmetric I-boxes of scales 0.1 to 5 (large boxes reach \|gamma\| close to 1), 30 % with one thin off-centre constraint (the situation that broke versions 1-2). The feasible set is sampled in the gamma chart (30 % of points within 10^-6..10^-1 of \|gamma\| = 1); F at gamma_m = sig; cap-excluded points dropped when cap = True. prove_box (maxboxes 4000) is asked to prove "< sampled sup - 10^-3" and "< sampled sup - 10^-5"; any True is a soundness violation.
- Run 1 (seed 8, 427 s): 237 trials, 474 calls, **0 violations** for schur_rig3.prove_box.
- Power check (f8_adv_above.py, seed 9): the same generator with threshold sampled sup + 0.01 m: proved in 58 of 83 trials, so the test is not vacuous.
- Sensitivity check (f8_adv_v2.py: the same test against the superseded schur_rig2.prove_box, m in {3, 4}, cap off): 200 trials, 0 violations found (seed 8, 181 s). So the random test did NOT detect the known defect of version 2 (pruning a monotonicity face with the constraints): that defect needs the supremum to be attained at an infeasible face point next to a feasible interior, which random boxes rarely produce. The soundness of version 3 on that point therefore rests on the argument in section 3 (row "monotonicity on faces"), not on the tests; the tests only rule out gross errors (wrong polynomials, wrong case analysis, wrong rounding direction).

## 6. Minor remarks (no effect on soundness)

1. pipe.region docstring "convex in s and in x separately": true, but the corner argument used is bilinearity; fine.
2. capped() could also use the x lower end nowhere; it uses hi[0] (correct direction).
3. ctx.prec = 64 is set globally by schur_rig on import; harmless for rigour (Arb tracks errors), but a process that imports fverify afterwards keeps 80 only if fverify is imported last. Not a soundness issue.

## 7. Summary

Correct: Lemma S0, (S1), the cap rule, the 4 sinh x < 1 skip, the m = 1, 2 closed forms, the crude remainder, cell_B and rounding, contraction, all case analysis in enclose, the 'exact' flag and the monotonicity-on-faces step of the current schur_rig3.prove_box, grouping. Gaps: the cache is not keyed to the code version; region.log lines before the fix are not proofs; both are procedural and already being handled by the parent (stale caches moved, re-runs needed). No wrong step found.
