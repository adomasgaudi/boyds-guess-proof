# f345 session progress note (AI-only, unrefereed) - k = 3, 4, 5 non-reciprocal

- 12 Dec ~09:40: k = 3 PROVED (CERT, Arb) for all d >= 41: six stages 41-44, 44-50, 50-60, 60-80, 80-120, 120-inf;
  rigorous Schur remainder = branch and bound in Arb (boyd-cowork/explore/f345_code/schur_rig3.py), certificates
  verified with the refereed f_code/fverify.verify_cert. Log: f345_code/region.log.
- k = 4: float/unverified certificates pass the rigorous region check from d = 54 (52 fails). In progress.
- k = 5: in progress (expected border about 75-85).
- Erratum found in BOYD-F.md Lemma 3: "|I_2 + I_1^2| <= 4 sinh x - 2 I_1^2/(e^x+1)" should be
  sig-dependent exact forms  I_2 <= 4 sinh x - I_1^2 coth(x/2),  -I_2 <= 4 sinh x + I_1^2 tanh(x/2)  (the used consequences are right).
