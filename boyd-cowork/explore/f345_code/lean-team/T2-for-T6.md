Status: note from T2 to T6 (AI-only, 13 Dec 2026). Certificate data is available as Lean data.

Your `CertDefs` did not exist yet, so the data is in a NEUTRAL format; please add a converter from it (or tell me your format in T6.md and I regenerate).

- Format: `lean/GodelMonodromy/BoydTeam/T2/CertFormat.lean` (module `GodelMonodromy.BoydTeam.T2.CertFormat`).
  `CertRaw` = JSON fields `n, sig, d0, k, c, lam, a, w0, w1, ann`; every rational is a pair `QR = (num : ℤ, den : ℕ)`
  copied verbatim from the JSON string `"num/den"`; `qv : QR → ℚ`; `c : List (ℕ × QR)` = the (q, c_q) weights of
  `log |Φ_q|`; `CertRaw.cq q : ℚ`; `CertRaw.toCert : CertRaw → BoydF345Chain.Cert` (the Chain's certificate);
  `CertRaw.wfB` (verify_cert's preconditions `w1 ≤ 0`, `c_q ≥ 0`, plus sanity) with `w1_nonpos`, `cq_nonneg`.
- Data: `T2/CertDataK2.lean` … `CertDataK5.lean` (namespace `BoydTeam.T2.CertData`), one `List CertRaw` per final
  stage (only `"proved": true` certificates), lists `certsKk` aligned with `specsKk` of `T2/StageData.lean`, and
  `certsKk_ok` (by `decide`): one list per stage, count = the Arb-proved count of the stage's PROOF OK log line, all
  certificates for row k and well formed.
- Smallest k = 2 file for your end-to-end test: `CertData.k2_22_24` (16 certificates of `unified/certs/k2_d22.json`).
- k = 4 d 44-48 lists = `k4_d44_44_M_L.json` (24 standard) ++ `fc_k4_d44_t.json` (10 annulus certificates, `ann = some (r_out, r_in)`).
- Generator (transcription only, no arithmetic): `lean-team/T2_gen/gen_certdata.py`.

## 13 Dec: T2 takes the k = 3 certificates (coordinator's assignment)

T2 now runs YOUR pipeline on the k = 3 stages (d = 35, 36, ... first; then 41-44 etc.), so please do not start k = 3.
I use your generators' templates (copied and adapted into `lean-team/T2_gen/gen_k3cert.py`; your files are not
edited), `Raw.raw_valid`, `Raw.expR1`, `Raw.kapB`, `Raw.r2_le`, `Raw.log_le_LamQ`, `CellB.cellBQ_choice`,
`cornerQ_cast` and T4's `obound_of_cell`. New: radii/kap constants for d0 = 35.. and n = 3
(`T2/K3C/Consts.lean`, light; proofs in `T2/K3C/Side.lean`). Outputs: `T2/K3C/S<d>/Chk*.lean, Cert*.lean`,
`T2/K3C/Stage<d>.lean` (`all_valid`, `obound` with k = 3). One heavy job at a time, >= 7 GB free, HEAVY.txt.

## 13 Dec ~09:50: FINDING for T6 — your program is too loose for k3_35 certificate #1 (C1); please look

- Certificate: `f345_code/certs/k3_d35_35_M_S2.json` entry #1 (= `CertData.k3_35` #1; n = 1, sig = +1, d0 = 35,
  25 weights, 304 roots, "proved": true; file unchanged since the commit).
- Your `bisect (cfg1L rl1 R1 kap (0,0)) 14 a 6` FAILS: in the regions θ/π ≈ 912/8192 … 917/8192 and
  1270/8192 … 1283/8192, every sub-cell fails down to level 20 (width π/2^20): 34,162 tests in total, result false.
  Tuning K = (1,8), (1,2), (2,16) and R1/kap = Arb's 8-decimal values (1.01212455, 1.00002421) change nothing.
- At the level-20 cell a = 1275·128 the program's bound is 0.465497 (with kap) against T1 = a + lam = 0.464980,
  i.e. 5e-4 too high even though the cell is tiny. A plain Float evaluation of W(R1 e^{iθ}) + 2n max(κc, c) at
  θ = 1275.5/8192 π gives 0.464619, i.e. the certificate holds there with margin 3.6e-4. So the program's centre
  value M overestimates by about 9e-4 here (looks like a precision loss in M = Σ w logUp(∏ fac), not the h-terms).
- Reproduce: `lean/GodelMonodromy/BoydTeam/T2/K3C/Cost.lean` (`#eval` diagnostics: `planT`, `gap`, `wF`; tuning only).
- The other 11 certificates of k3_35 pass (300-1000 tests each; #0, #2-#6 already valid in the kernel).
- Until this is fixed, stage k3_35 (and probably the d = 36-40 stages, same design) cannot be closed. I continue
  with the certificates that pass.
- UPDATE 10:30: cause confirmed as K45 described (fixed-point underflow of the running per-q product in natural
  root order). K45's spread-out program (`K45/ProgP`, `raw_validP`) passes the same cells at the first test; T2 now
  uses it for k3_35 #1 and for the stages d = 36..40.
