Status: ITEMS 1, 2 DONE; G2 round 7 fixes 1, 2, 3, 5, 6 DONE, 4 judged infeasible (kept); ITEM 3 WAITING (T6 Stage41 not built). 13 Dec 2026 (rewriter R5d, AI-only). All targets build, no sorry, axioms [propext, Classical.choice, Quot.sound].

# R5d

## Log
- start: read PHASE2-BRIEF, TEAM-BRIEF, R5c. T6 Stage41 not built yet (no olean).
- item 1 (route a) done: Schur/LowOrderCentre gains `coeff_succ_inverseSchurStep`, `firstCoeffs_inverseSchurStep`, `logDerivCoeff_succ_eq_div`, `firstLogDerivCoeffs`, `centreSeries_succ`. Appendix/CentreTable rewritten: `programCentre_three/four/five` (log-coefficient of the centre series = the program's C_n, by unrolling the layer recursion, field_simp, ring; n = 5 takes ~18 s), `programCentre_eq`, `programTrace_eq`, `In1..In5_eq_layeredTrace`. No T2/T3/T10 lemma (SchurTrunc, affine1..5, cenLocal, cenAll5_eq) any more. `expMajorant_eq_eplus` now unfolds T3's `eplus` definition instead of using `T3.eplus_succ`. MainTheorem builds. Walk (stopping at k3_done, searchClass_le9, S31.all_valid): non-T8 working theorems left = only those leaves, `T4.CertValid` projections and `T6.Raw.qR_eq` (certificate converter).
- coordinator note received: T2 kernel-checked k = 2 acceptance (`T2.k2_doneA`, T2/K2Accept, K2Bridge); drop k = 2 from leavesAccepted after items 1-3.
- item 2 done: clean port of T8's tree soundness. New Appendix/CoefficientLists (`evalCoeffs` and the evaluation lemmas of T8's list program: addP, smulP, mulP, subP, isZ/divOK, subst, lbd, nonneg/nonpos), Appendix/FractionFreeSchur (the fraction-free Schur pair `ffNum/ffDen/ffPivot` from N = f(c − z), D = 1 − cz; `ffDen_pos`, `fracFree_agree_below`, `ffNum_affine_in_last`, `schurStep_mul_fracFree` from the clean `schurStep_mul_den`, `schurSeq_mul_ffDen` against clean `schurSeq/schurParam`), Appendix/DufresnoyPisotCheck (soundness of `iterL`, `polys`, `sq2`, `killAny`, `nodeChk`). Appendix/DufresnoyPisotTree now proves `dufresnoyPisotDepthBound` from T8's eight `decide +kernel` checks `chk1..chk8` only. The T8 ↔ clean statement check (`dufresnoyPisotDepthBound_iff_T8`) moved to CrossCheck/R4. Walk: from T8 only `chk1..chk8` remain.
- coordinator: CrossCheck/R5 broken by BoydAssembly2 v21 (F2 = CellsKB with doneA = T2.k2DoneA, doneO = k2DoneO). Fixed F2 (obound on `tsC k2DoneA trees`); built sorry-free.
- coordinator suggestion done: `groupK2.kernelChecked := T2.k2DoneA`; generic `StageGroup.KernelAccepted` and `TrustedInputs.leavesAccepted_of_kernel` (Appendix/CertRowRoute) replace `leavesAccepted_k3`; `groupK2_kernelAccepted` (from `T2.k2_doneA`) and `groupK3_kernelAccepted` (from `T10b.k3_done`). So the trusted `leavesAccepted` field no longer covers any k = 2 stage. Built.

## Build
`cd lean && LEAN_NUM_THREADS=1 lake build GodelMonodromy.BoydClean.MainTheorem GodelMonodromy.BoydClean.CrossCheck.R5 GodelMonodromy.BoydClean.CrossCheck.R4 GodelMonodromy.BoydClean.CrossCheck.R2 GodelMonodromy.BoydClean.CrossCheck.R3 GodelMonodromy.BoydClean.CrossCheck.R3Cells GodelMonodromy.BoydClean.CrossCheck.R3Confine GodelMonodromy.BoydClean.CrossCheck.R1 GodelMonodromy.BoydClean.CrossCheck.Inertia GodelMonodromy.BoydClean.Schur GodelMonodromy.BoydClean.Explore.CountedConfinement`: Build completed successfully. `#print axioms` of `mainTheorem`, `clean_inputs_give_working`, `dufresnoyPisotDepthBound`, `programCentre_five`: [propext, Classical.choice, Quot.sound].

## Constant walk of `mainTheorem` (final)
Scratch file walks every constant reachable from `BoydClean.mainTheorem` (types and values), stopping at kernel-checked leaves, and lists theorems from BoydTeam/BoydF345*/BoydAssembly*/CrossCheck modules (excluding auto-generated `_proof_`/`eq_` lemmas). Result: `T2.k2_doneA`, `T10b.k3_done`, `T5.searchClass_le9`, `T6.S31.all_valid`, `T6.Raw.qR_eq`, the field projections of `T4.CertValid`, and `T8.DPT.chk1..chk8`. Nothing else: no T2 SchurTrunc/affine, T3 affine5/cenLocal/cenAll5_eq/eplus_succ, T10 affineAll5, T8 DPTReal/DPTPoly/DPTCheck/DPSchur soundness. No CrossCheck or BoydAssembly2 constant.

## Files (new or changed)
- Schur/LowOrderCentre.lean (coefficient and log-coefficient recursions, `centreSeries_succ`).
- Appendix/CentreTable.lean (rewritten: `programCentre_three/four/five`, `programCentre_eq`, `programTrace_eq`, `In1..In5_eq_layeredTrace`; no T2/T3/T10 imports except T3.RemBound45 for the definitions In1..In5).
- Appendix/WorkingIdentities.lean (`expMajorant_eq_eplus` by unfolding definitions).
- Appendix/CoefficientLists.lean, Appendix/FractionFreeSchur.lean, Appendix/DufresnoyPisotCheck.lean (new); Appendix/DufresnoyPisotTree.lean (rewritten).
- Appendix/TrustedInputs.lean (`groupK2.kernelChecked := T2.k2DoneA`, imports T2.K2Accept).
- Appendix/CertRowRoute.lean (`StageGroup.KernelAccepted`, `leavesAccepted_of_kernel`, `groupK2_kernelAccepted`, `groupK3_kernelAccepted`; `leavesAccepted_k3` removed).
- MainTheorem.lean (k = 2 and k = 3 via `leavesAccepted_of_kernel`).
- CrossCheck/R4.lean (gains `toReal_eq_toR`, `dufresnoyPisotDepthBound_iff_T8`), CrossCheck/R5.lean (F2 for BoydAssembly2 v21).
- explain/Assembly.md: new sections "The centre identities" and "The Dufresnoy–Pisot tree"; step 5, the "working tree still contributes" list, the `leavesAccepted` row and the "Next" list updated.

## HANDOVER (open)
1. Item 3, T6 stage 41–∞: at 06:2x `T6/Stage41.olean` does not exist (only 2 of 48 `S41/Cert*` oleans). When it is built: in Appendix/TrustedInputs add `BoydTeam.T2.CertData.k2_41_inf` to `kernelCheckedCertificates`; in Appendix/KernelCertificates add `standardCertificateHolds_k2_41_inf`, a copy of `standardCertificateHolds_k2_31_41` with `T6.S41.all_valid`, `R1_41` and that stage's `kapOf` (see T6/Stage41.lean), and one more case in `TrustedInputs.allStandardCertificates`. Then rebuild and re-walk (the walk should show `T6.S41.all_valid` as a new leaf).
2. Explain md: Schur.md could get a paragraph on the low-order recursions (LowOrderCentre); Rows.md on the depth bound now being fully clean.
3. Unchanged: lines over 100 characters in other agents' files (CrossCheck/R1, R1Affine; Explore/MassGap, Window).

## G2 round 7 fixes (coordinator)
1. Off-route working bridges moved out of Appendix/: `outsideTrace_le_programBound`, `shcUpQ_cast`, `leafAcceptLow_iff_cellAccepted` -> CrossCheck/ProgramRowInputs; Appendix/WorkingIdentities -> CrossCheck/WorkingIdentities (the `datum_*`, `*_iff_working`, `*_eq_working` identities); Appendix/ConfinementTest -> CrossCheck/ConfinementTest. The on-route identities `rhoTab_eq_working`, `expMajorant_eq_eplus`, `crudeRemainder_eq_qrem` are in the new Appendix/ProgramIdentities. ProgramCellBound no longer imports T6.CellB. Check: every theorem of an Appendix module not reached by `mainTheorem` is now a clean helper (`evalCoeffs_cons/nil`, `ffPivot_zero`, `annulusStagesK4_eq`) or a ProgramDefinitions equality lemma.
2. New Appendix/ProgramDefinitions (imported by TrustedInputs): clean copies of qv, L0q, pyTrunc, Rup, sinhUpQ, StageSpec.slo/shi/contains/wfB, coverB, s1Q/s2Q/x1Q/x2Q, SplitTree.leaves, progMem, specEqB, certsOf, annCands, each with an equality lemma (`rfl`; induction for `splitLeaves`, then `gridLeaf_eq`).
3. `T6.Raw.qR_eq` replaced by the clean `rawValue_eq_qv` (Appendix/KernelCertificates). New `standardCertificateHolds_of_T6` (any T6 `CertValid` result gives `StandardCertificateHolds`); `standardCertificateHolds_k2_31_41` is one line. Walk: `qR_eq` gone.
4. CentreTable: not changed. Heartbeats count per declaration; the n = 5 cascade plus the final `field_simp; ring` needs about 4M in one declaration, and splitting it into declarations needs the order-5 coefficient polynomials written explicitly (hundreds of terms). Kept the override; reason recorded in Assembly.md.
5. MainTheorem: `CertificateRow P` and `ProvedRow.certificateRow` (four `resolve_left`s) replace the nine-way `rcases`; `TrustedInputs.cellCertificate` takes `CertificateRow P`.
6. Assembly.md: k2 31–41 marked wired (only 41–∞ open); the kernel leaves listed with their working names and statements; `rawValue_eq_qv` described as a proved identity; ConfinementTest path updated to CrossCheck; note that working files imported for definitions contain working lemmas (e.g. corner casts) that are absent from the proof; new notes on ProgramDefinitions, the moves, `ProvedRow.certificateRow`, the heartbeat override.

Final walk (leaves): `T2.k2_doneA`, `T10b.k3_done`, `T5.searchClass_le9`, `T6.S31.all_valid` (+ `T4.CertValid` projections), `T8.DPT.chk1..chk8`. Nothing else from the working tree.

Item 3 (unchanged): when `T6/Stage41.olean` exists, add `BoydTeam.T2.CertData.k2_41_inf` to `kernelCheckedCertificates` and in `allStandardCertificates` one more case `standardCertificateHolds_of_T6 (BoydTeam.T6.S41.all_valid c hc)` (check that T6.S41's `all_valid` has the shape `∀ c ∈ k2_41_inf, CertValid L0R (toCD c R1_41 (kapOf c.n))`).

## Note from BEAUTY (13 Dec ~07:55)
BEAUTY (whole-tree polish) will touch these Appendix files, signature-level only, no change of logic or of TrustedInputs:
- Appendix/CertRowRoute, AnnulusRoute, ProgramCellBound: callers of the certificate lemma (the root of maximal modulus β₀/hmax is replaced by `house P`: `cert_lemma` and `outsideTrace_le_cell_bound` now take `hL : d * log (house P) < L0`); `one_le_firstIndex'` becomes `hP.one_le_firstIndex`.
- No edit to TrustedInputs, KernelCertificates, StageCover, CentreTable or the Dufresnoy–Pisot files. Item 3 (k2 41–∞) stays yours; BEAUTY will not touch it.
If you restart, re-read the files above before editing them; BEAUTY logs every change in phase2/BEAUTY.md.
- BEAUTY addendum (~08:25): `TrustedInputs.searchClass` and `TrustedInputs.cellCertificate` move from MainTheorem.lean to a new Appendix/RowInputs.lean (unchanged proofs), and `CertificateRow` moves to Rows/CertRow/Row.lean, so MainTheorem.lean holds only the case split. Item 3 (k2 41–∞) is unaffected: it only touches TrustedInputs/KernelCertificates.
- BEAUTY, G1 round 10 (~10:00): the coordinator allowed edits to TrustedInputs and KernelCertificates. Changes that touch your item 3:
  - `CertRaw` has clean accessors (Appendix/ProgramDefinitions): `c.sign`, `c.minDegree`, `c.annulusRadii`, `c.budget : BudgetCoeffs`; `RealisesCertificate c C` is now `C.n = c.n ∧ C.sign = c.sign ∧ C.minDegree = c.minDegree ∧ C.toBudgetCoeffs = c.budget` (`budget_eq_iff` unpacks it). `standardCertificateHolds_of_T6` was adapted and is still the one-line route.
  - `programL0`/`regionL0` are now one constant `certL0 : ℝ` (Rows/CertRow/Region), with the rational `certL0q` and `certL0_eq_cast`; `programL0_eq_T6` is `certL0_eq_T6`.
  - Your 41–∞ addition still fits as planned: add `BoydTeam.T2.CertData.k2_41_inf` to `kernelCheckedCertificates`, and in `TrustedInputs.allStandardCertificates` one more case `standardCertificateHolds_of_T6 (BoydTeam.T6.S41.all_valid c hc)` (the hypothesis there now reads `c.annulusRadii = none`).
  - `mainTheorem` now takes `∃ trees, TrustedInputs trees`; the old one is `mainTheorem_of_trustedInputs`. `StageSpec → ℕ → ℕ → SplitTree` is spelled `SplitTrees`.
