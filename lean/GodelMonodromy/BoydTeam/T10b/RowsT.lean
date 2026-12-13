import Mathlib
import GodelMonodromy.BoydTeam.T10b.Stage3Bridge
import GodelMonodromy.BoydTeam.T10b.AnnStageP

/-!
# T10b: row hypotheses with the split trees FIXED (audit C5)

AI-only (Lean team member T10b, integrator, 13 Dec 2026), unrefereed.  New file; edits nothing.

`CellsKC`, `T10.CellsKP` and `CellsEP` carry the split trees `Ts` as a free field.  The trees of the adaptive stages
are now logged and in Lean (`T10b.Trees.TsK3`, `TsK4`; lean-team/TREES.md: leaves kernel-checked against the
logged leaves).  The structures below are the same hypotheses with `Ts` a PARAMETER, so `RowInputs2` can fix it to
the logged trees; `toKC`, `toP`, `toEP` (definitional) recover the old structures.  The field statements are copied
verbatim (generated from the source of the old structures).
-/

namespace BoydTeam.T10b

open Polynomial BoydAssembly BoydTeam.T2 BoydTeam.T10 BoydF345Chain

noncomputable section

/-- `CellsKC` with the split trees `Ts` fixed. -/
structure CellsKCT (θ : ℝ) (k : ℕ) (specs : List StageSpec) (certs : List (List CertRaw))
    (done : List StageSpec)
    (Ts : StageSpec → ℕ → ℕ → SplitTree) where
  accepted : ∀ sp ∈ specs, sp ∉ done → ∀ c, progMem k sp.slo sp.shi sp.ns sp.nx (Ts sp) c →
    LeafAccept k (Rup (sinhUpQ c.x2)) c.x1 c.x2 (progBQ k specs certs sp c)
  obound : ∀ sp ∈ specs, ∀ P : ℤ[X], Admissible P → IsUnit (P.coeff 0) → ¬ Reciprocal P → kIn P = k →
    ¬ BoydIneq θ P → ∀ c, progMem k sp.slo sp.shi sp.ns sp.nx (tsC done Ts sp) c →
      (c.s1 : ℝ) ≤ 1 / (P.natDegree : ℝ) → 1 / (P.natDegree : ℝ) ≤ c.s2 →
      (c.x1 : ℝ) ≤ xOut P → xOut P ≤ c.x2 →
      ∀ n, 1 ≤ n → n ≤ k → ∀ sg : ℤ, (sg = 1 ∨ sg = -1) →
        (sg : ℝ) * BoydTeam.T4.Oout P n ≤ progBQ k specs certs sp c n sg

/-- Forget that the trees were fixed. -/
def CellsKCT.toKC {θ : ℝ} {k : ℕ} {specs : List StageSpec} {certs : List (List CertRaw)} {done : List StageSpec}
    {Ts : StageSpec → ℕ → ℕ → SplitTree} (F : CellsKCT θ k specs certs done Ts) : CellsKC θ k specs certs done :=
  ⟨Ts, F.accepted, F.obound⟩

/-- `T10.CellsKP` with the split trees `Ts` fixed. -/
structure CellsKPT (θ : ℝ) (k : ℕ) (specs : List StageSpec) (certs : List (List CertRaw))
    (Ts : StageSpec → ℕ → ℕ → SplitTree) where
  accepted : ∀ sp ∈ specs, ∀ c, progMem k sp.slo sp.shi sp.ns sp.nx (Ts sp) c →
    LeafAccept k (Rup (sinhUpQ c.x2)) c.x1 c.x2 (progBQ k specs certs sp c)
  obound : ∀ sp ∈ specs, ∀ P : ℤ[X], Admissible P → IsUnit (P.coeff 0) → ¬ Reciprocal P → kIn P = k →
    ¬ BoydIneq θ P → ∀ c, progMem k sp.slo sp.shi sp.ns sp.nx (Ts sp) c →
      (c.s1 : ℝ) ≤ 1 / (P.natDegree : ℝ) → 1 / (P.natDegree : ℝ) ≤ c.s2 →
      (c.x1 : ℝ) ≤ xOut P → xOut P ≤ c.x2 →
      ∀ n, 1 ≤ n → n ≤ k → ∀ sg : ℤ, (sg = 1 ∨ sg = -1) →
        (sg : ℝ) * BoydTeam.T4.Oout P n ≤ progBQ k specs certs sp c n sg

/-- Forget that the trees were fixed. -/
def CellsKPT.toP {θ : ℝ} {k : ℕ} {specs : List StageSpec} {certs : List (List CertRaw)}
    {Ts : StageSpec → ℕ → ℕ → SplitTree} (F : CellsKPT θ k specs certs Ts) : CellsKP θ k specs certs :=
  ⟨Ts, F.accepted, F.obound⟩

/-- `CellsEP` with the split trees `Ts` fixed. -/
structure CellsEPT (θ : ℝ) (specs : List StageSpec) (certs : List (List CertRaw))
    (Ts : StageSpec → ℕ → ℕ → SplitTree) where
  /-- every leaf passes the program's test for the indices `m < 4` (or the skip test), with the program's own
  rationals `sh = R(sinh_up(x2))` and `B = cell_B` (standard certificates) -/
  acceptedLow : ∀ sp ∈ specs, ∀ c, progMem 4 sp.slo sp.shi sp.ns sp.nx (Ts sp) c →
    LeafAcceptLow 4 (Rup (sinhUpQ c.x2)) c.x1 c.x2 (progBQ 4 specs certs sp c)
  /-- every annulus certificate of the stages satisfies the conditions of Lemma B (fc_NOTE.md) for its annulus
  (`python fc_region.py verify <file>`) -/
  annValid : ∀ sp ∈ specs, ∀ a ∈ certsOf specs certs sp, ∀ ro ri : QR, a.ann = some (ro, ri) →
    ∃ C : BoydTeam.T4.CertData, CertMatch a C ∧
      BoydTeam.T4.CertValidAnn ((L0q : ℚ) : ℝ) C ((qv ro : ℚ) : ℝ) ((qv ri : ℚ) : ℝ)
  /-- the standard cell bounds bound the actual outside sums `Oout P n` (certificate lemma / trivial bound) -/
  obound : ∀ sp ∈ specs, ∀ P : ℤ[X], Admissible P → IsUnit (P.coeff 0) → ¬ Reciprocal P → kIn P = 4 →
    ¬ BoydIneq θ P → ∀ c, progMem 4 sp.slo sp.shi sp.ns sp.nx (Ts sp) c →
      (c.s1 : ℝ) ≤ 1 / (P.natDegree : ℝ) → 1 / (P.natDegree : ℝ) ≤ c.s2 →
      (c.x1 : ℝ) ≤ xOut P → xOut P ≤ c.x2 →
      ∀ n, 1 ≤ n → n ≤ 4 → ∀ sg : ℤ, (sg = 1 ∨ sg = -1) →
        (sg : ℝ) * BoydTeam.T4.Oout P n ≤ progBQ 4 specs certs sp c n sg
  /-- top index `m = 4`, at the configuration of a counterexample in the leaf, with `sg` the sign of `S_4`:
  the program's acceptance with the standard bound, or an accepted mode with the standard bound, or an accepted
  mode with the bound `annBQ` of a candidate annulus certificate whose confinement test passes there
  (what `fc_core.prove_box_ann` establishes on the parameter box containing the configuration) -/
  top : ∀ sp ∈ specs, ∀ P (hP : Admissible P) (hu : IsUnit (P.coeff 0)) (hr : ¬ Reciprocal P) (hk : kIn P = 4),
    ¬ BoydIneq θ P → ∀ c, progMem 4 sp.slo sp.shi sp.ns sp.nx (Ts sp) c →
      (c.s1 : ℝ) ≤ 1 / (P.natDegree : ℝ) → 1 / (P.natDegree : ℝ) ≤ c.s2 →
      (c.x1 : ℝ) ≤ xOut P → xOut P ≤ c.x2 →
      (datum 4 (by norm_num) P hP hu hr hk).m = 4 → ∀ sg : ℤ, (sg = 1 ∨ sg = -1) →
      sigOf (datum 4 (by norm_num) P hP hu hr hk) = (sg : ℝ) →
      AccMS 4 sg (Rup (sinhUpQ c.x2)) c.x1 c.x2 (progBQ 4 specs certs sp c) ∨
      Mode 4 (xOut P) ((Rup (sinhUpQ c.x2) : ℚ) : ℝ) ((progBQ 4 specs certs sp c 4 sg : ℚ) : ℝ)
        (((datum 4 (by norm_num) P hP hu hr hk).S 4 : ℚ) : ℝ) ((datum 4 (by norm_num) P hP hu hr hk).I 4)
        (sg : ℝ) ∨
      ∃ a ∈ annCands (certsOf specs certs sp) 4 c sg, ∃ ro ri : QR, a.ann = some (ro, ri) ∧
        AnnConfirmed hP hu hr 4 hk.symm.le ((qv ro : ℚ) : ℝ) ((qv ri : ℚ) : ℝ) ∧
        Mode 4 (xOut P) ((Rup (sinhUpQ c.x2) : ℚ) : ℝ) ((annBQ a 4 c : ℚ) : ℝ)
          (((datum 4 (by norm_num) P hP hu hr hk).S 4 : ℚ) : ℝ) ((datum 4 (by norm_num) P hP hu hr hk).I 4)
          (sg : ℝ)

/-- Forget that the trees were fixed. -/
def CellsEPT.toEP {θ : ℝ} {specs : List StageSpec} {certs : List (List CertRaw)}
    {Ts : StageSpec → ℕ → ℕ → SplitTree} (F : CellsEPT θ specs certs Ts) : CellsEP θ specs certs :=
  ⟨Ts, F.acceptedLow, F.annValid, F.obound, F.top⟩

end

end BoydTeam.T10b
