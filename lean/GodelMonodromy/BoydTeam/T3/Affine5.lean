import GodelMonodromy.BoydTeam.T2.SchurInterface
import GodelMonodromy.BoydTeam.T3.SchurAlgebra5

/-!
# T3: the Schur-interval formula at depth 5, in T2's interface (AI-only, unrefereed, 12 Dec 2026)

`affine5 : AffineFormula 5 Cen5` and `cenLocal5 : CenLocal 5 Cen5`, with `Cen5` the centre `C_5` of
`schur_poly.py` (as copied in `BoydF345A.Sch5Defs`).  Proof: `BoydTeam.T3.schur_I_formula` (m ≤ 5).
`affineUpTo5_of : AffineUpTo 4 → AffineUpTo 5` via T2's `affineUpTo_succ`.
-/

namespace BoydTeam.T3

open BoydTeam.T2

noncomputable section

/-- Centre at depth 5: the polynomial `C_5(S, K, γ1, .., γ4)` of `schur_poly.py`
(`BoydF345A.SchurAlgebra5.C5`; its last argument `γ5` is unused). -/
def Cen5 : ℝ → ℝ → (ℕ → ℝ) → ℝ := fun S K g => BoydF345A.SchurAlgebra5.C5 S K (g 1) (g 2) (g 3) (g 4) 0

/-- `C5` does not depend on its last argument. -/
theorem C5_irrel (S K a b c d e : ℝ) :
    BoydF345A.SchurAlgebra5.C5 S K a b c d e = BoydF345A.SchurAlgebra5.C5 S K a b c d 0 := rfl

/-- The depth-5 centre depends only on `γ1 .. γ4`. -/
theorem cenLocal5 : CenLocal 5 Cen5 := by
  intro S K g g' h
  simp only [Cen5]
  rw [h 1 le_rfl (by norm_num), h 2 (by norm_num) (by norm_num), h 3 (by norm_num) (by norm_num),
    h 4 (by norm_num) (by norm_num)]

/-- **Schur-interval formula at depth 5.**  Every depth-5 truncated Schur chain with `γ0 ≠ 0` has
`I_5 = C_5(S, K, γ1..γ4) + 10 S (1-γ1²)(1-γ2²)(1-γ3²)(1-γ4²) γ5`, `S = (1/γ0 - γ0)/2`, `K = (1/γ0 + γ0)/2`. -/
theorem affine5 : AffineFormula 5 Cen5 := by
  intro D h0
  have s01 := D.hstep 0 0 (by norm_num)
  have s02 := D.hstep 0 1 (by norm_num)
  have s03 := D.hstep 0 2 (by norm_num)
  have s04 := D.hstep 0 3 (by norm_num)
  have s05 := D.hstep 0 4 (by norm_num)
  have s11 := D.hstep 1 0 (by norm_num)
  have s12 := D.hstep 1 1 (by norm_num)
  have s13 := D.hstep 1 2 (by norm_num)
  have s14 := D.hstep 1 3 (by norm_num)
  have s21 := D.hstep 2 0 (by norm_num)
  have s22 := D.hstep 2 1 (by norm_num)
  have s23 := D.hstep 2 2 (by norm_num)
  have s31 := D.hstep 3 0 (by norm_num)
  have s32 := D.hstep 3 1 (by norm_num)
  have s41 := D.hstep 4 0 (by norm_num)
  have r1 := D.hlog 0 (by norm_num)
  have r2 := D.hlog 1 (by norm_num)
  have r3 := D.hlog 2 (by norm_num)
  have r4 := D.hlog 3 (by norm_num)
  have r5 := D.hlog 4 (by norm_num)
  simp only [Finset.sum_range_succ, Finset.sum_range_zero, zero_add, Nat.reduceAdd, Nat.reduceSub,
    Nat.sub_zero, Nat.sub_self] at s01 s02 s03 s04 s05 s11 s12 s13 s14 s21 s22 s23 s31 s32 s41 r1 r2 r3 r4 r5
  have h := schur_I_formula (D.γ 0) (D.γ 1) (D.γ 2) (D.γ 3) (D.γ 4) (D.γ 5)
    (D.I 1) (D.I 2) (D.I 3) (D.I 4) (D.I 5)
    (D.f 0 0) (D.f 0 1) (D.f 0 2) (D.f 0 3) (D.f 0 4) (D.f 0 5)
    (D.f 1 0) (D.f 1 1) (D.f 1 2) (D.f 1 3) (D.f 1 4)
    (D.f 2 0) (D.f 2 1) (D.f 2 2) (D.f 2 3) (D.f 3 0) (D.f 3 1) (D.f 3 2) (D.f 4 0) (D.f 4 1) (D.f 5 0) h0
    (D.hf0 0 (by norm_num)) (D.hf0 1 (by norm_num)) (D.hf0 2 (by norm_num)) (D.hf0 3 (by norm_num))
    (D.hf0 4 (by norm_num)) (D.hf0 5 (by norm_num))
    (by linear_combination s01) (by linear_combination s02) (by linear_combination s03)
    (by linear_combination s04) (by linear_combination s05)
    (by linear_combination s11) (by linear_combination s12) (by linear_combination s13)
    (by linear_combination s14)
    (by linear_combination s21) (by linear_combination s22) (by linear_combination s23)
    (by linear_combination s31) (by linear_combination s32) (by linear_combination s41)
    (by push_cast at r1; linear_combination r1) (by push_cast at r2; linear_combination r2)
    (by push_cast at r3; linear_combination r3) (by push_cast at r4; linear_combination r4)
    (by push_cast at r5; linear_combination r5)
  have hp : ∏ j ∈ Finset.Ico 1 5, (1 - D.γ j ^ 2) =
      (1 - D.γ 1 ^ 2) * (1 - D.γ 2 ^ 2) * (1 - D.γ 3 ^ 2) * (1 - D.γ 4 ^ 2) := by
    rw [Finset.prod_Ico_eq_prod_range]; simp [Finset.prod_range_succ]
  rw [h.2.2.2.2, hp, C5_irrel]
  simp only [Cen5, sS, sK]
  push_cast
  ring

/-- `AffineUpTo 4` (T2's `affineUpTo4`) extends to depth 5. -/
theorem affineUpTo5_of (h4 : AffineUpTo 4) : AffineUpTo 5 :=
  affineUpTo_succ h4 cenLocal5 affine5

end

end BoydTeam.T3

#print axioms BoydTeam.T3.affine5
#print axioms BoydTeam.T3.cenLocal5
