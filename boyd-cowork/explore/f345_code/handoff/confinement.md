Status: HANDOFF (confinement fork, 12 Dec 2026 about 15:45, AI-only, unrefereed). k = 4 passes the rigorous check WITH UNVERIFIED certificates at single degrees d = 46 and d = 44 using an inside-root confinement lemma. Nothing below 49 is proved yet. Arb verification of the d0 = 44 certificate set is running (8 of 24 standard certificates proved, 0 failed).

## 1. The lemmas (paper: fc_NOTE.md, written before any rigorous run)

- Lemma A (root annulus) [P]. For m = k, the inside Blaschke product c_in has degree k: parameters e^-x, gamma_1..gamma_(k-1), gamma_k = sigma = +-1. Its zeros are the zeros of the numerator p (recursion p <- g q + z p, q <- q + g z p). If the Schur-Cohn test succeeds (every |c_0/c_k| < 1 along the reduction) for p(rho_out z), and for the reversed polynomial of p(rho_in z), on a parameter box and for both sigma, then all k inside roots lie in rho_in <= |z| < rho_out. Only the "if" direction is used; it was re-derived (Rouche on |z| = 1 at each step, plus induction to exclude zeros on the circle). Implementation: fc_core.annulus_ok (Arb, with bisection of the widest parameter interval up to depth 7; the pieces cover the box).
- Lemma B (certificate lemma with an annulus) [P]. (C0') W <= a on |z| = 1; (C1) unchanged; (C2') W(rho e^{ith}) <= w0 + w1 log(1/rho) at rho = rho_out and rho = rho_in. Here w0 and w1 are free in sign. If all inside roots lie in the annulus, then sig O_n <= lam x + (L0/d) max(0, a(d - k) + k w0 + w1 x). Proof: V = W - w0 + w1 log|z| is subharmonic on the annulus and <= 0 on both circles. The outside part and the resultant step are unchanged. Implementation: fc_core.verify_conf (Arb, the same cell scheme as fverify, 4 conditions).
- Use in the B&B (fc_core.prove_box_ann): the threshold depends on the box. For a box R in (x, gamma_1..gamma_(k-2)), gamma_(k-1) ranges over the hull of J(v) (Arb, outward rounded to Fractions). The code tries the annuli best-first and takes the first one PROVED on R; otherwise it uses the standard threshold. The face reduction uses R's threshold (sound because the face majorises Obj over R). The invariant is written in fc_NOTE.md.

Tests (`python fc_core.py`): Lemma A against numpy roots, 900 cases, 0 wrong positives, and every true case was decided. Boyd's family: an annulus of +-0.1% around e^(-x/k) is proved, and the wrong side is not proved.

## 2. Float margins (fc_budget.py, fc_budget2.py; ideal per-x LP, sampled annulus)

Calibration: the unconfined ideal value is 0.9987 at d = 49 (rigorously proved by fork 7) and 1.0005 at d = 47 (fails). So the rigorous pipeline passes at about ideal <= 0.999.

| k | d | base, max over x | confined, max over x |
|---|---|---|---|
| 4 | 41 | 1.0071 | 0.9976 |
| 4 | 44 | 1.0035 | 0.9946 |
| 4 | 46 | 1.0014 | 0.9927 |
| 4 | 47 | 1.0005 | 0.9918 |
| 4 | 49 | 0.9987 | 0.9902 |
| 5 | 66 | 1.0015 | 0.9948 |
| 5 | 76 | 0.9959 | 0.9904 |

The trivial confinement u_i <= x (inner circle e^-x) gains only about 0.001. The gain comes from the outer radius (roots kept away from the circle) and from the inner radius u2 of about 0.17 instead of x. The m = k-1 condition stays below 0.989 (k = 4, d = 41), so it does not bind.

## 3. Results so far (region.log; all with UNVERIFIED certificates, i.e. probes, not proofs)

- `k4_d46_46_M.json + fc_k4_d46.json | k 4 degrees 46..46 ... (ALL, incl. unproved) [fc confinement, code d7b1fe9d0c61, ...] : PROOF OK 118s`
- `k4_d44_44_M.json + fc_k4_d44.json | k 4 degrees 44..44 ... (ALL, incl. unproved) ... : PROOF OK 275s`
- Stage 44..48 with the subsets k4_d44_44_M_L.json (24) + fc_k4_d44_t.json (10, design x0 = top only), ns = 3: timed out at 570 s without a verdict (no cache in fc_region; nothing written to region.log).
- d = 41, 42, 43: not tried.

## 4. Running now

- PID 3928: `python pipe.py verify certs/k4_d44_44_M_L.json 1 520` (cwd f345_code). It stops itself after about 520 s. It is resumable: rerun the same command until "proved 24 ... of 24". Progress is stored in the JSON ("proved" flags). Last check: 8 of 24 proved, 0 failed.

## 5. How to finish (estimated 60 to 80 min on one worker)

1. Repeat `timeout 580 python pipe.py verify certs/k4_d44_44_M_L.json 1 520` until all 24 are proved.
2. `timeout 580 python fc_region.py verify certs/fc_k4_d44_t.json 520`, repeated until all 10 are proved (n = 4, 4 circles, about 1.5 to 2 min each).
3. Rigorous checks, one integer degree at a time; the certificates (d0 = 44) are valid for every d >= 44, and single-degree stages cover the integers:
   `timeout 580 python fc_region.py certs/k4_d44_44_M_L.json certs/fc_k4_d44_t.json 4 D D` for D = 44, 45, 46, 47, 48 (no 'all'). Each takes about 4 to 6 min. If one times out, there is no cache: rerun it with a larger timeout in the background, or split the x-range.
   With fork 7's 49..53 and the 54+ stages this would give k = 4 for all d >= 44.
4. Then try d = 43, 42, 41: `python fc_region.py design 4 D`, `python pipe.py design 4 D D mid`, then probe with 'all'. The float margin at 41 is thin (0.9976 against the about 0.999 calibration), so 41 to 43 may pass or fail; per-box annuli did better than the global sampled annulus at 44 and 46.
5. k = 5: the same machinery works for m = k = 5 (schur_poly has C_5; Lemma A is general). The confined float values are 0.9948 at d = 66, so a border near 66 to 70 for k = 5 is plausible. It needs fc_region design 5 D (ANN ladder tuned for k = 5: u in about [0.01, 0.15]) and the m = 4 condition, which confinement does not help (float g_4 = 0.988 at d = 66, fine).

## 6. Problems and what I would do differently

- The first annulus test failed on every box: the gamma_(k-1) interval (the hull of J(v), width about 0.5) is never subdivided by the B&B, and the Schur-Cohn recursion blows up in interval arithmetic. Fixed by bisecting the parameter box inside annulus_ok. I should have tested annulus_ok on a realistic B&B box before the first region probe.
- A first bisection attempt built arb balls from arb mid/rad and gave supersets that did not shrink. Fixed by keeping Fraction intervals.
- fc_region has no resume cache, so a long multi-s-cell stage dies at the 9.5-min tool limit. Single-degree runs avoid this. A hash-keyed cache (code_hash() is already computed and logged) would be the right fix.
- The app restart killed the probe runs once; everything is in files, so nothing was lost but time.
- Margin calibration: comparing ideal float values with a rigorously proved and a failing degree (49 and 47) is a much better predictor than the fixed "0.006 loss" estimate of fork 9. Do this first.

Files (all new): fc_NOTE.md, fc_core.py, fc_region.py, fc_budget.py, fc_budget2.py, fc_rouche_test.py, certs/fc_k4_d44.json, fc_k4_d44_t.json, fc_k4_d46.json, fc_k4_d46_t.json, certs/k4_d44_44_M.json (+_L), certs/k4_d46_46_M.json (+_L), this handoff.
