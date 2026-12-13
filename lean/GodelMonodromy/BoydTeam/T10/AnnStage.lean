import Mathlib
import GodelMonodromy.BoydTeam.T10.RowsP

/-!
# T10: stages whose per-configuration bound may be an annulus bound (k = 4, d = 44..48)

AI-only (Lean team member T10, integrator, 13 Dec 2026), unrefereed.  New file; edits nothing.

In `fc_region.py` (k = 4, d = 44..48) the bound used at a configuration is either the standard cell bound or the
bound of an annulus certificate whose confinement test passed at that configuration's Schur parameters (T4,
`ConfineMode.lean`).  So the per-leaf statement is existential in the bound:

  `CellsE`: on the leaf containing a counterexample, `∃ B', sig · O_m ≤ B' ∧ Mode m x sh B' S_m I_m sig`.

`boyd_of_CellsE` (PROVED): the row over the logged stages with such leaves.  Proof: for the fixed `P`, choose
`B'` on each leaf and apply T2's `boyd_of_astage` to the program stage with the chosen bounds (cover and `sinh`
bounds as for every program stage).

T4's `annulus_obound` (the confinement lemma, formalised) supplies `sig O_m ≤ B'` for a confirmed annulus bound;
the program claims left are the box tests (Arb), the bisection and the annulus certificate checks.
-/

namespace BoydTeam.T10

open Polynomial BoydAssembly BoydTeam.T2 BoydF345Chain

noncomputable section

/-- Per-leaf existence of a valid bound with an accepted mode, for the datum `R` of row `k`. -/
structure CellsE (θ : ℝ) (k : ℕ) (specs : List StageSpec)
    (R : ∀ P : ℤ[X], Admissible P → IsUnit (P.coeff 0) → ¬ Reciprocal P → kIn P = k → ReductionData P) where
  Ts : StageSpec → ℕ → ℕ → SplitTree
  cells : ∀ sp ∈ specs, ∀ P hP hu hr hk, ¬ BoydIneq θ P →
    ∀ c, progMem k sp.slo sp.shi sp.ns sp.nx (Ts sp) c →
      (c.s1 : ℝ) ≤ 1 / (P.natDegree : ℝ) → 1 / (P.natDegree : ℝ) ≤ c.s2 →
      (c.x1 : ℝ) ≤ xOut P → xOut P ≤ c.x2 →
      ∃ B' : ℝ, sigOf (R P hP hu hr hk) * (R P hP hu hr hk).O (R P hP hu hr hk).m ≤ B' ∧
        Mode (R P hP hu hr hk).m (xOut P) ((Rup (sinhUpQ c.x2) : ℚ) : ℝ) B'
          (((R P hP hu hr hk).S (R P hP hu hr hk).m : ℚ) : ℝ) ((R P hP hu hr hk).I (R P hP hu hr hk).m)
          (sigOf (R P hP hu hr hk))

open Classical in
/-- The chosen bound (for a fixed configuration). -/
def bSel (sh : CellQ → ℝ) (x Sm Im Om : ℝ) : CellQ → ℕ → ℝ → ℝ := fun c m sig =>
  if h : ∃ B' : ℝ, sig * Om ≤ B' ∧ Mode m x (sh c) B' Sm Im sig then Classical.choose h else 0

/-- **One logged stage with per-configuration bounds.** -/
theorem boyd_of_CellsE_at {θ : ℝ} (hθ : θ ^ 3 = θ + 1) {k : ℕ} {specs : List StageSpec}
    {R : ∀ P : ℤ[X], Admissible P → IsUnit (P.coeff 0) → ¬ Reciprocal P → kIn P = k → ReductionData P}
    (F : CellsE θ k specs R) {sp : StageSpec} (hsp : sp ∈ specs) (hwf : sp.wfB k = true)
    {P : ℤ[X]} (hP : Admissible P) (hu : IsUnit (P.coeff 0)) (hr : ¬ Reciprocal P) (hk : kIn P = k)
    (hlo : ((sp.slo : ℚ) : ℝ) ≤ 1 / (P.natDegree : ℝ)) (hhi : 1 / (P.natDegree : ℝ) ≤ ((sp.shi : ℚ) : ℝ)) :
    BoydIneq θ P := by
  obtain ⟨hns, hnx, h0, h1, hks⟩ := StageSpec.wf_props hwf
  set Rp := R P hP hu hr hk
  let st : AStage := progStage k sp.slo sp.shi sp.ns sp.nx (F.Ts sp)
    (bSel (fun c => ((Rup (sinhUpQ c.x2) : ℚ) : ℝ)) (xOut P) ((Rp.S Rp.m : ℚ) : ℝ) (Rp.I Rp.m) (Rp.O Rp.m))
  refine boyd_of_astage hθ hP hu (BoydTeam.T1.noUnimodularRoot_of_not_reciprocal hP hr) Rp st
    (progStage_covers _ _ hns hnx) (progStage_sh _ _ h0 h1 hks) hk.symm hlo hhi ?_
  intro hB c hcm a1 a2 a3 a4
  have ex := F.cells sp hsp P hP hu hr hk hB c hcm a1 a2 a3 a4
  have key : ∀ (B : ℝ), B = bSel (fun c => ((Rup (sinhUpQ c.x2) : ℚ) : ℝ)) (xOut P) ((Rp.S Rp.m : ℚ) : ℝ)
      (Rp.I Rp.m) (Rp.O Rp.m) c Rp.m (sigOf Rp) →
      sigOf Rp * Rp.O Rp.m ≤ B ∧ Mode Rp.m (xOut P) ((Rup (sinhUpQ c.x2) : ℚ) : ℝ) B ((Rp.S Rp.m : ℚ) : ℝ)
        (Rp.I Rp.m) (sigOf Rp) := by
    intro B hBdef
    rw [hBdef]
    unfold bSel
    rw [dif_pos ex]
    exact Classical.choose_spec ex
  exact key _ rfl

/-- **Row `k`, `d ≥ dmin`, over the logged stages, with per-configuration bounds.** -/
theorem boyd_of_CellsE {θ : ℝ} (hθ : θ ^ 3 = θ + 1) {k : ℕ} {specs : List StageSpec}
    {R : ∀ P : ℤ[X], Admissible P → IsUnit (P.coeff 0) → ¬ Reciprocal P → kIn P = k → ReductionData P}
    (F : CellsE θ k specs R) {dmin D : ℕ} (hwf : specs.all (StageSpec.wfB k) = true)
    (hc : coverB specs dmin D = true) {P : ℤ[X]} (hP : Admissible P) (hu : IsUnit (P.coeff 0))
    (hr : ¬ Reciprocal P) (hk : kIn P = k) (hd : dmin ≤ P.natDegree) : BoydIneq θ P := by
  obtain ⟨sp, hsp, hlo, hhi⟩ := cover_of_coverB hwf hc _ hd
  exact boyd_of_CellsE_at hθ F hsp (List.all_eq_true.mp hwf sp hsp) hP hu hr hk hlo hhi

/-- The five single-degree stages `d = 44, …, 48` of row k = 4 cover those degrees. -/
theorem k4_4448_stage (d : ℕ) (h1 : 44 ≤ d) (h2 : d ≤ 48) :
    ∃ sp ∈ specsK4.take 5, sp.wfB 4 = true ∧ ((sp.slo : ℚ) : ℝ) ≤ 1 / (d : ℝ) ∧ 1 / (d : ℝ) ≤ ((sp.shi : ℚ) : ℝ) := by
  refine ⟨progSpec d (some d), ?_, ?_, ?_, ?_⟩
  · interval_cases d <;> simp [specsK4, progSpec]
  · interval_cases d <;> decide
  · simp [StageSpec.slo, progSpec]
  · simp [StageSpec.shi, progSpec]

end

end BoydTeam.T10

#print axioms BoydTeam.T10.boyd_of_CellsE
#print axioms BoydTeam.T10.k4_4448_stage
