# Progress, k = 3, 4, 5 (AI-only, unrefereed) - 12 Dec 2026, about 12:10

| k | status now | border d0 | was |
|---|---|---|---|
| 3 | PROVED with Arb certificates, all d >= 41 (6 stages). With the d <= 40 search this closes k = 3. | 41 | 5750 |
| 4 | Stages 54-55, 56-60, 60-66, 66-76 PROVED; 76-95, 95-130, 130-inf pass with unverified certificates, Arb verification running (about 35 min left). d = 53 fails. | 54 | 108371 |
| 5 | Certificates designed for 75..inf (9 stages). Single degrees 76 and 82 pass with unverified certificates, 74 fails. Verification not started (about 2 h). | 76 expected | 234226 |

Done:
- Schur remainder is rigorous for m = 3, 4, 5: explicit polynomials (exact sympy) + branch and bound in Arb (`f345_code/schur_rig3.py`). Tight at Boyd's family.
- New small lemma: |S_m|/m <= 4 sinh(x) * prod(1 - gamma_j^2); it removes the low-x region and speeds the proof up.

Not reached: d0 <= 41 for k = 4 and k = 5. Reason (float experiments, recorded):
- the certificate bound for O_k at d = 41 is already too large with zero remainder (k = 4: 0.781 + 0.223 > 1);
- larger cyclotomic key sets give exactly the same LP optimum; non-cyclotomic keys gain 0.6 %;
- confining the inside roots (case m = k) would gain about 5 %, enough for roughly d0 = 45 for k = 4, not 41.

Task 3 (joint bound, linear range): a clean "ratio" lemma |S_m|/m <= rho^(-m) 2 sinh(max log 1/|B_out|) was found; in the ideal limit it gives exactly d > 3k, but the cyclotomic certificates for it are far too weak (m* < 1 at d = 100..400). Dead end recorded. Numerics support "joint supremum = m = 1 value" for m = 2, 3 in the limit.

Machine log: `f345_code/region.log`. Final write-up `BOYD-F345.md` is not written yet.
