import Mathlib
import GodelMonodromy.BoydAssembly
import GodelMonodromy.BoydTeam.T10.K2Glue
import GodelMonodromy.BoydTeam.T10.FRowG
import GodelMonodromy.BoydTeam.T10.Rows
import GodelMonodromy.BoydTeam.T10.RowsA
import GodelMonodromy.BoydTeam.T10.Chains
import GodelMonodromy.BoydTeam.T10.RowsS
import GodelMonodromy.BoydTeam.T10.RowsQ
import GodelMonodromy.BoydTeam.T10.RowsP
import GodelMonodromy.BoydTeam.T10.AnnStage
import GodelMonodromy.BoydTeam.T10b.AnnStageP
import GodelMonodromy.BoydTeam.T1.NoUnimodular
import GodelMonodromy.BoydTeam.T9.Kronecker
import GodelMonodromy.BoydTeam.T8.SmythProof
import GodelMonodromy.BoydTeam.T8.DPRow
import GodelMonodromy.BoydTeam.T5.Rho
import GodelMonodromy.BoydTeam.T10b.SearchLe9
import GodelMonodromy.BoydTeam.T10b.K3Stages
import GodelMonodromy.BoydTeam.T10b.K2Stage31
import GodelMonodromy.BoydTeam.T2.K2Accept
import GodelMonodromy.BoydTeam.T10b.RowsT
import GodelMonodromy.BoydTeam.T10b.Trees.All

/-!
# Boyd's guess: second assembly (Lean team, integrators T10, T10b)

AI-only (12 Dec 2026), unrefereed.  New file; it edits nothing.  It imports `BoydAssembly` and the finished
modules of the Lean team (`GodelMonodromy.BoydTeam.*`) and restates the final row theorem with the reduced
hypothesis list.  Status and per-row table: `boyd-cowork/explore/f345_code/lean-team/STATUS.md`; checker's
guide: `lean-team/VERIFY.md`.

**Nothing below proves Boyd's guess unconditionally.**  The final theorem `boyd_on_proved_rows2` reads, in plain
mathematics:

> Let `θ` be the real root of `x³ = x + 1`.  Assume the hypotheses bundled in `RowInputs2 θ`.  Then every monic
> irreducible non-cyclotomic `P ∈ ℤ[X]` with `P(0) ≠ 0` that lies in one of the rows claimed by the project
> (`ProvedRow P`: reciprocal; `|P(0)| ≥ 2`; `d ≤ 31`; `k ≥ d/3`; `k = 1, 2, 3`; `k = 4, d ≥ 44`; `k = 5, d ≥ 75`,
> where `d = deg P` and `k` = number of roots in `|z| < 1`) has a root `β` with `|β|^d ≥ θ^{3/2}`.

Version 25 (T10b, 13 Dec 10:00).  Audit C5: the split trees are FIXED to the logged ones.  `F3`, `fc4448`, `F4` now
take the trees as a parameter (`T10b.CellsKCT`, `CellsEPT`, `CellsKPT`) set to `T10b.Trees.TsK3` / `TsK4`: the trees
of the 9 adaptive stages (k3 d = 32, 33, 34; k4 d = 44..48, 49..53) from logged no-cache re-runs, whose leaves are
kernel-checked against the logged leaves (lean-team/TREES.md); `.leaf` (no split) on every other stage.

Version 24 (T10b, 13 Dec 08:41).  Kernel-checked k = 3 stages (`T10b.k3Done`): every uniform stage, d = 35..40,
41..44, 44..50, 50..60, 60..80, 80..120, 120..∞.  Only d = 32, 33, 34 (adaptive, split trees not logged) still use
the program's acceptance.

Version 23 (T10b, 13 Dec 07:44).  Kernel-checked k = 3 stages (`T10b.k3Done`): d = 35..40, 41..44, 44..50, 50..60,
60..80, 80..120.

Version 22 (T10b, 13 Dec 06:47).  Kernel-checked k = 3 stages (`T10b.k3Done`): d = 35..40, 41..44, 44..50, 50..60.

Version 21 (T10b, 13 Dec 05:55).  Row k = 2: the program's acceptance on both stages (31–41, 41–∞; 1,440 cells) is
CHECKED BY THE KERNEL (T2 `k2_doneA`), so `F2.accepted` is no longer asked anywhere; row k = 2 trusts only the
certificate bounds of stage 41–∞ (and split trees: none for k = 2).

Version 20 (T10b, 13 Dec 05:38).  Stage k = 2, d = 31..41: the certificate bounds on the actual outside sums are
CHECKED BY THE KERNEL (T6: the 16 certificates of `k2_d31.json`, `T6.S31.obound`; bridge `T10b.k2_31_obound`).
`F2` is a `T10b.CellsKB` whose `obound` is asked only for the stages not in `T10b.k2DoneO` (now: 41–∞).

Version 19 (T10b, 13 Dec 04:56).  Kernel-checked k = 3 stages (`T10b.k3Done`): d = 35..40 and 41..44.

Version 18 (T10b, 13 Dec 04:00).  Search PROVED in the kernel for `d ≤ 9` (T5 `searchClass_le9`); the field
`search` is asked only for `10 ≤ d ≤ 31` (`T10b.search_field_ge10c`).  Kernel-checked k = 3 stages (`T10b.k3Done`):
d = 35, 36, 37, 41..44.

Version 17 (T10b, 13 Dec 03:08).  The kernel-checked k = 3 stages are the list `T10b.k3Done` (generated file
`T10b/K3Stages.lean`): now d = 35 (T7 `K3S04`) and d = 41..44 (`K3S10`).

Version 16 (T10b, 13 Dec 01:25).  Stage k = 3, d = 41..44 is CHECKED BY THE KERNEL (T7: all 480 grid cells and
all 280 branch-and-bound tasks; bridge `T10b.stage_leafAccept3`): `F3` is a `T10b.CellsKC` whose `accepted` is
asked only for the other k = 3 stages.

Version 15 (T10b, 13 Dec 01:14).  The search row is PROVED in the kernel for `d ≤ 8` (T5's Lean enumerator,
`T10b.searchClass_le8`); the field `search` is asked only for `9 ≤ d ≤ 31`.

Version 14 (T10b, 13 Dec 00:36).  The field `dp` (Dufresnoy–Pisot) is GONE: the k = 1 row is PROVED for `d ≥ 9`
(`T8.boyd_k1_proved`; the depth-8 finiteness of the Dufresnoy–Pisot tree below 61/40, `T8.dpTree_proved`, is
checked by the kernel with `decide +kernel`; audit C9 closed).  Since `d ≤ 31` goes to the search row, the k = 1 row
is used only for `d ≥ 32`.

Version 13 (T10b, 13 Dec 00:31).  Rows k = 2, 3 are used only for `d ≥ 32` (`d ≤ 31` is the search row), so `F2`
ranges over the k = 2 stages from 31–41 on (`specsK2.drop 3`, dropping 22–24, 24–27, 27–31) and `F3` over the
k = 3 stages from 32 on (`specsK3.drop 1`, dropping 31–31); the cover of all `d ≥ 32` by the remaining stages is
kernel-checked (`cover_K2_32`, `cover_K3_32`).  Fewer program outputs are trusted.

Version 12 (T10b, 13 Dec 00:28; audit C10).  k = 4, d = 44..48: the field `fc4448` is now
`T10b.CellsEP`: the per-leaf bound is restricted to the program's candidates (the standard cell bound `cell_B`, or
for `m = 4` the bound `R(corner max)` of an annulus certificate of the stage whose exact confinement test passes at
the configuration), and its validity is PROVED (T4's confinement lemma `annulus_obound`, Lemma B's conditions as the
field `annValid`); for `m < 4` the field is the program's own acceptance test with its rationals.
`T10b.CellsEP.toE` (PROVED) turns it into T10's `CellsE`.

Version 11 (00:40).  Compared with `BoydAssembly.RowInputs`:
* every certificate row k = 2..5 is reduced to (i) the program's own acceptance test on each leaf, with its own
  rationals (`T10.LeafAccept`: skip, the closed forms for m ≤ 2, the crude remainder or the Schur box branch and
  bound `RemBound_m` for m ≥ 3), and (ii) the certificate bounds on the ACTUAL outside sums `Oout P n`
  (`T10.CellsKP`).  k = 4, d = 44..48 (annulus certificates; confinement lemma formalised by T4) is the field
  `fc4448` with a per-configuration bound (`T10.CellsE`).  The step from (i)+(ii) to the chain's modes is PROVED (`T10.leaf_mode`: T10 `mode_k2`, T3
  `datum_mode_direct`, `datum_bb3/4/5`).  The cell bounds use the standard certificates only (`cellBQstd`, audit
  C8 (i));
* the cell bounds are FIXED to the programs' own bounds `cell_B` (`T10.progB` = T7's `cellBQ` on T2's transcribed
  certificate lists `certsK2 .. certsK5`), so the per-cell hypotheses concern explicit rationals (audit §18);
* the stage lists of rows k = 2..5 are the LOGGED ones (`T2.specsK2 .. specsK5`, from the "PROOF OK (Arb-proved
  only)" lines), with well-formedness and the cover of all degrees checked by the kernel (`T2.wf_K*`,
  `T2.cover_K*`); what remains of each row is the split trees, the cell bounds and the per-cell facts
  (`T10.CellsK`, `T10.CellsK2`);
* `thmA` is gone: the row `d ≤ 3k` is PROVED, Smyth's theorem included (`T8.thmA_proved`);
* the reduction data of every certificate row are BUILT FROM `P` with no hypothesis (`T10.datum k`, from T4's
  explicit Schur chains `T4.schurChains`): the integer series `εP/P*`, its log coefficients `S_n`, the first index
  `m`, the index bound `m ≤ min(k, d − k)`, `S_n = I_n + O_n`, the Schur chains of the inside/outside Blaschke
  products with parameters in `[-1, 1]` (Schur's theorem), sharing, the affine formula for `m ≤ 5`.  The datum's
  `I n`, `O n` are the actual inside/outside sums of `P` for every `n` (`T10.datum_I`, `T10.datum_O`), so the
  per-cell hypotheses below are statements about `P` itself (audit B1; `T10.k2_obound_iff`);
* `thmT` is replaced by Theorem T's inequality itself (`T9.TheoremT`); the row argument, including Kronecker's
  theorem, is PROVED (`T9.thmT_input'`);
* `search` is replaced by the search certificates: for each `d ≤ 31`, a list of candidate polynomials with tags
  that Lean checks (`T5.CertOK`, by evaluation) and the completeness of the list (`T5.SearchComplete`, the program's
  output); Newton's identities, the scaling, the reductions, the start-up check on `ρ` and the classification of
  survivors are PROVED (`T5.search_field_of_certs`);
* `nounim` is gone: PROVED by T1 (`BoydTeam.T1.noUnimodularInput`);
* `red` is gone (see above); the affine formula, slope,
  centre for every `m ≤ 5` are PROVED (T2 `affine1..4`, T3 `affine5`, wired by `T10.chooserRD5`);
* the index bound `m ≤ k` and, for k = 2, the Schur closed forms are PROVED from the chains (`chooserRD5_index`,
  `chooserRD5_k2schur`);
* `k1` is gone (v14): the k = 1 row is PROVED (`T8.boyd_k1_proved`, d ≥ 9; earlier versions used the cited
  Dufresnoy–Pisot list `T9.DufresnoyPisot`);
* rows k = 2..5 use the programs' own stages (`T2.progStage`: uniform grid refined by split trees, bounds per
  `(m, sig)`, `sh = R(sinh_up(x2))`): the cover of the region, `L0`, `p2`, `θ < p2`, `exp(2 L0) > p2³` and every
  `sinh(x2) ≤ sh` are PROVED (T2 `progStage_covers`, `progStage_sh`, `Numerics`); for k = 2 the step from the
  program's acceptance test to the modes of the chain is PROVED (`T10.mode_k2`, `T10.K2ARest.toAF`).
-/

namespace BoydAssembly2

open Polynomial BoydAssembly BoydTeam.T2 BoydTeam.T10

noncomputable section

/-- All remaining hypotheses of the claimed rows, each named.  In plain terms:
* `thmT`: Theorem T's inequality for reciprocal `P` (BOYD-RECIP3.md, cites Haliste 1989; `T9.TheoremT`);
* `search`: for each `10 ≤ d ≤ 31` (`d ≤ 9` is proved in the kernel), a tag certificate checked by Lean and the completeness of its candidate list
  (program `rigor_search.js`, `T5.SearchComplete`);
* `F2 .. F5`: per logged stage, the split trees `Ts` (program data; no split = `.leaf`); per leaf, the program's
  acceptance `LeafAccept` with its own rationals (`accepted`); and the certificate bounds `sg · Oout P n ≤ B(n, sg)`
  for the actual `P` (`obound`). -/
structure RowInputs2 (θ : ℝ) where
  thmT : BoydTeam.T9.TheoremT
  /-- Search output for `10 ≤ d ≤ 31` (`d ≤ 9` is PROVED in the kernel, T5). -/
  search : ∀ d : ℕ, 10 ≤ d → d ≤ 31 → ∃ cert : List (List ℤ × BoydTeam.T5.Tag),
    BoydTeam.T5.CertOK d cert = true ∧ BoydTeam.T5.SearchComplete d (BoydTeam.T5.rhoTab d) (cert.map Prod.fst)
  /-- Row k = 2, `d ≥ 32` (`d ≤ 31` is the search row): the stages 31–41 and 41–∞; the program's acceptance is NOT
  asked on the stages in `T2.k2DoneA` (both; kernel-checked, `T2.k2_doneA`), and the certificate bounds are NOT asked
  on the stages in `T10b.k2DoneO` (31–41; kernel-checked certificates, `T10b.k2_doneO`). -/
  F2 : BoydTeam.T10b.CellsKB θ 2 (BoydTeam.T2.specsK2.drop 3) (BoydTeam.T2.CertData.certsK2.drop 3)
    BoydTeam.T2.k2DoneA BoydTeam.T10b.k2DoneO
  /-- Row k = 3, `d ≥ 32`: the stages from 32 on; the program's acceptance is NOT asked for the stages in
  `T10b.k3Done`, which are kernel-checked (`T10b.k3_done`); split trees fixed to the logged ones (`Trees.TsK3`). -/
  F3 : BoydTeam.T10b.CellsKCT θ 3 (BoydTeam.T2.specsK3.drop 1) (BoydTeam.T2.CertData.certsK3.drop 1)
    BoydTeam.T10b.k3Done BoydTeam.T10b.Trees.TsK3
  /-- Row k = 4, `d = 44 .. 48` (the five stages of `f345_code/fc_region.py`), with the bound restricted to the
  program's candidates (audit C10; `T10b.CellsEP`): split trees; the program's acceptance for `m < 4` with its own
  rationals; Lemma B's conditions for each annulus certificate (`annValid`); the standard certificate bounds on the
  actual `Oout P n` (`obound`); and for `m = 4`, at the configuration, the program's acceptance with the standard
  bound, or an accepted mode with the standard bound or with the bound of an annulus certificate whose exact
  confinement test passes there (`top`).  The validity of the annulus bound is PROVED (T4's confinement lemma,
  `T4.annulus_obound`). -/
  fc4448 : BoydTeam.T10b.CellsEPT θ (BoydTeam.T2.specsK4.take 5) (BoydTeam.T2.CertData.certsK4.take 5)
    BoydTeam.T10b.Trees.TsK4
  /-- Row k = 4, `d ≥ 49` (stages from 49 on); split trees fixed to the logged ones (`Trees.TsK4`: the tree of
  49–53, no split on 54–∞ as logged). -/
  F4 : BoydTeam.T10b.CellsKPT θ 4 (BoydTeam.T2.specsK4.drop 5) (BoydTeam.T2.CertData.certsK4.drop 5)
    BoydTeam.T10b.Trees.TsK4
  /-- Row k = 5, `d ≥ 75`. -/
  F5 : CellsKP θ 5 BoydTeam.T2.specsK5 BoydTeam.T2.CertData.certsK5

theorem wf_K2_32 : (BoydTeam.T2.specsK2.drop 3).all (BoydTeam.T2.StageSpec.wfB 2) = true := by decide
theorem cover_K2_32 : BoydTeam.T2.coverB (BoydTeam.T2.specsK2.drop 3) 32 41 = true := by decide
theorem wf_K3_32 : (BoydTeam.T2.specsK3.drop 1).all (BoydTeam.T2.StageSpec.wfB 3) = true := by decide
theorem cover_K3_32 : BoydTeam.T2.coverB (BoydTeam.T2.specsK3.drop 1) 32 120 = true := by decide
theorem wf_K4_49 : (BoydTeam.T2.specsK4.drop 5).all (BoydTeam.T2.StageSpec.wfB 4) = true := by decide
theorem cover_K4_49 : BoydTeam.T2.coverB (BoydTeam.T2.specsK4.drop 5) 49 130 = true := by decide

/-- **All proved rows (assembly 2).** -/
theorem boyd_on_proved_rows2 {θ : ℝ} (hθ : θ ^ 3 = θ + 1) (H : RowInputs2 θ) {P : ℤ[X]}
    (hP : Admissible P) (hrow : ProvedRow P) : BoydIneq θ P := by
  have Hnu := BoydTeam.T1.noUnimodularInput
  by_cases hrec : Reciprocal P
  · exact BoydTeam.T9.thmT_input' hθ H.thmT P hP hrec
  by_cases hu : IsUnit (P.coeff 0)
  swap
  · exact boyd_of_not_unit hθ hP hu
  by_cases hd31 : P.natDegree ≤ 31
  · obtain ⟨ρ, hρ, hy1, hyc, hs⟩ :=
      BoydTeam.T10b.search_field_ge10c hθ H.search P.natDegree (natDegree_pos hP) hd31
    exact boyd_of_search hθ hP ρ hρ hy1 hyc hs
  push Not at hd31
  rcases hrow with h | h | h | h | h | h | h | h | h
  · exact absurd h hrec
  · exact absurd hu h
  · omega
  · exact BoydTeam.T8.thmA_proved hθ P hP hrec hu h
  · exact BoydTeam.T8.boyd_k1_proved hθ hP hu hrec h
      (BoydTeam.T1.noUnimodularRoot_of_not_reciprocal hP hrec) (by omega)
  · exact boyd_of_AFRow hθ (((H.F2.toP BoydTeam.T2.k2_doneA (BoydTeam.T10b.k2_doneO hθ)).toQ (by norm_num) le_rfl).toK.toRest wf_K2_32 cover_K2_32 32
      le_rfl).toAF Hnu hP hu hrec h (by omega)
  · exact boyd_of_AFRow hθ (((H.F3.toKC.toP BoydTeam.T10b.k3_done).toQ (by norm_num) (by norm_num)).toK.toRest wf_K3_32 cover_K3_32 32
      le_rfl).toAF Hnu hP hu hrec h (by omega)
  · by_cases h48 : P.natDegree ≤ 48
    · exact BoydTeam.T10b.boyd_k4_4448 hθ H.fc4448.toEP hP hu hrec h.1 h.2 h48
    · exact boyd_of_AFRow hθ ((H.F4.toP.toQ (by norm_num) (by norm_num)).toK.toRest wf_K4_49 cover_K4_49 49
        le_rfl).toAF Hnu hP hu hrec h.1 (by omega)
  · exact boyd_of_AFRow hθ ((H.F5.toQ (by norm_num) (by norm_num)).toK.toRest BoydTeam.T2.wf_K5
      BoydTeam.T2.cover_K5 75 le_rfl).toAF Hnu hP hu
      hrec h.1 h.2

end

end BoydAssembly2

#print axioms BoydAssembly2.boyd_on_proved_rows2
#print axioms BoydTeam.T1.noUnimodularInput
#print axioms BoydTeam.T8.thmA_proved
#print axioms BoydTeam.T8.dpTree_proved
#print axioms BoydTeam.T8.boyd_k1_proved
#print axioms BoydTeam.T9.thmT_input'
#print axioms BoydTeam.T5.search_field_of_certs
#print axioms BoydTeam.T5.searchClass_le9
#print axioms BoydTeam.T10b.search_field_ge10c
#print axioms BoydTeam.T10b.k3_done
#print axioms BoydTeam.T10b.k2_doneO
#print axioms BoydTeam.T2.k2_doneA
#print axioms BoydTeam.T10b.CellsKB.toP
#print axioms BoydTeam.T10b.CellsKC.toP
#print axioms BoydTeam.T4.schurChains
#print axioms BoydTeam.T10.datum_O
#print axioms BoydTeam.T10.k2_obound_iff
#print axioms BoydTeam.T10.mode_k2
#print axioms BoydTeam.T10.leaf_mode
#print axioms BoydTeam.T10.boyd_of_CellsE_at
#print axioms BoydTeam.T10b.CellsEP.toE
#print axioms BoydTeam.T10b.boyd_k4_4448
#print axioms BoydTeam.T3.datum_mode_direct
#print axioms BoydTeam.T3.datum_bb3
#print axioms BoydTeam.T10.boyd_of_K2Row
#print axioms BoydTeam.T2.boyd_of_AFRow
#print axioms BoydTeam.T2.progStage_covers
#print axioms BoydTeam.T2.progStage_sh
#print axioms BoydTeam.T2.cover_of_coverB
#print axioms BoydTeam.T10.K2ARest.toAF
#print axioms BoydTeam.T10.affineAll5
#print axioms BoydTeam.T10.chooserRD5_k2schur
#print axioms BoydTeam.T3.affine5
#print axioms BoydTeam.T2.affineUpTo4
