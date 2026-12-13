# HANDOFF: T6 (Smyth-type certificates checked in the Lean kernel). AI-only, unrefereed. Stopped on the owner's order, 13 Dec 2026.

## Done (all built; no sorry; axioms only propext, Classical.choice, Quot.sound)
- Kernel-checked certificate program and its soundness proof (lean/GodelMonodromy/BoydTeam/T6/):
  - FixedPoint.lean: interval arithmetic on pairs of Nat, scale 2^50.
  - Trig.lean: cos/sin of pi*a/b.
  - LogBound.lean: upper bound for log.
  - CellReal.lean: per-factor expansions.
  - CellCheck.lean: the program.
  - CellSound.lean: `full_sound`.
  - Cyclo.lean: |Phi_q|^2 as a product of factors.
  - CertGlue.lean: `circle_bound` for all real theta.
  - GenericCert.lean: `valid_of_checks`.
  - CertRawConv.lean: `raw_valid`, from T2's `CertRaw` to T4's `CertValid`.
  - RawLight.lean: light copy of the data and the constants R1/kap.
  - Side.lean: `side_22_n`, `side_31_n`, `side_41_n` (n = 1, 2).
  - CellB.lean: `cellBQ_choice`, `cornerQ_cast`.
  - RootTabLit.lean + RootTabOK.lean: literal root tables, checked by `rootTab_eq`.
- One certificate end to end (k2_d22 #1): CertK2D22Data/C0/C1/C2/CertK2D22/CertK2D22Final.lean. It gives `final_valid` and `final_certBound` (via T4).
- STAGE k2 31-41 CLOSED: `BoydTeam.T6.S31.all_valid` (all 16 certificates of unified/certs/k2_d31.json valid) and `BoydTeam.T6.S31.obound` (sg*O_n(P) <= cellBQstd k2_31_41 on every cell). Files: S31/Chk0..15, S31/Cert0..15, Stage31.lean.
- Stage 22-24 (no longer needed): S22 certificates #0 and #1 valid (S22/Cert0, Cert1); the rest is generated but not built.

## Running when stopped
- Stage 41-inf (48 certificates of unified/certs/k2_d41.json): S41/Chk0..13 and S41/Cert0..13 are BUILT, so certificates 0-13 are valid. S41/Chk14 had started and was stopped. Chk14..47, Cert14..47 and Stage41.lean remain.
- Cost: Chk about 13-25 min per certificate (peak up to 6.3 GB); Cert about 40-120 s. About 34 certificates remain, so roughly 10 hours.

## Resume (from repo root; one heavy job at a time; respects HEAVY.txt and the 4 GB free-memory rule)
```
powershell -File boyd-cowork/explore/f345_code/lean-team/T6_capbuild.ps1 -Mods @(14..47 | % { "GodelMonodromy.BoydTeam.T6.S41.Chk$_"; "GodelMonodromy.BoydTeam.T6.S41.Cert$_" }) + "GodelMonodromy.BoydTeam.T6.Stage41"
```
(or: `cd lean && LEAN_NUM_THREADS=1 lake build GodelMonodromy.BoydTeam.T6.S41.Chk14`, then the next modules one by one.)
- Generators (text transcription only):
  - Certificate files: `python lean-team/T6_gen_stage.py <outdir> <json> <T2 list> <tag> <R1> <kap_prefix> <side_prefix> only [fine indices]`. For S41: `... S41 R1_41 kap_41_ side_41_ only 2,3,6,7,11,14`.
  - Stage file: `python lean-team/T6_gen_stagethm.py <out.lean> <tag> <T2 list> <ncerts> <d0> <json>`.
- Verify: `lake build GodelMonodromy.BoydTeam.T6.Stage31` (built) and `...Stage41` (after resuming); each prints `#print axioms`.

## Files made or changed (all new; nothing outside my folders edited)
- lean/GodelMonodromy/BoydTeam/T6/*.lean and the folders S22/, S31/, S41/ (generated files; all S41 files are present).
- boyd-cowork/explore/f345_code/lean-team/:
  - T6.md (report)
  - T6_gen_stage.py
  - T6_gen_stagethm.py
  - T6_gentab.lean
  - T6_capbuild.ps1
  - HEAVY.txt entries

## Open problems
- Finish S41 (34 certificates) and build Stage41.lean. If a certificate exceeds memory, regenerate it with a finer grid (the fine-index list), or switch to K45's `ProgP` / `raw_validP`. That avoids the loss of precision when a q's running product falls to 1e-15..1e-33.
- Wire `S31.obound` and `S41.obound` into T10's `CellsK2Q.obound` (T10).
- The k = 4, d = 44-48 annulus certificates need the two-circle (Lemma B) glue (the K45 agent has started AnnGlue).
- Lessons: set `Elab.async false` in files with many heavy `decide +kernel`; keep heavy checks in light-import files; use one declaration per cell; kernel Int arithmetic is about 100x slower than Nat.
