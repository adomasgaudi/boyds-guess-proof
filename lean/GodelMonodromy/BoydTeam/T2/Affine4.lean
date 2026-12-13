import GodelMonodromy.BoydTeam.T2.SchurInterface
import GodelMonodromy.BoydF345.SchurAlgebra3
import GodelMonodromy.BoydF345.SchurAlgebra4

/-!
# T2: the Schur-interval formula for depths 1..4, wired into the reduction data (AI-only, unrefereed)

`affineUpTo4 : AffineUpTo 4`: depths 1, 2 proved directly here; depth 3 from
`BoydF345.SchurAlgebra3.schur_I_formula`; depth 4 from `BoydF345.SchurAlgebra4.schur_I_formula`
(centres `C_n` read from `schur_poly.py`, as in those modules).

Row theorems `boyd_F3_schur`, `boyd_F4_schur`: rows k = 3 and k = 4 of `BoydAssembly` with the hypothesis
`ReductionInput` replaced by `SchurInputK k` (the affine formula `I_m = C + Sl_m γ_m`, the slope and `O_m = -I'_m`
are now theorems).
-/

namespace BoydTeam.T2

open Polynomial BoydAssembly

noncomputable section

/-- Centre at depth 1: `C_1 = 0`. -/
def Cen1 : ℝ → ℝ → (ℕ → ℝ) → ℝ := fun _ _ _ => 0
/-- Centre at depth 2: `C_2 = -4 S K γ1²` (schur_poly.py). -/
def Cen2 : ℝ → ℝ → (ℕ → ℝ) → ℝ := fun S K g => BoydF345.SchurAlgebra4.C2 S K (g 1) 0 0 0
/-- Centre at depth 3 (schur_poly.py, via `BoydF345.SchurAlgebra3.C3`). -/
def Cen3 : ℝ → ℝ → (ℕ → ℝ) → ℝ := fun S K g => BoydF345.SchurAlgebra3.C3 S K (g 1) (g 2) 0
/-- Centre at depth 4 (schur_poly.py, via `BoydF345.SchurAlgebra4.C4`). -/
def Cen4 : ℝ → ℝ → (ℕ → ℝ) → ℝ := fun S K g => BoydF345.SchurAlgebra4.C4 S K (g 1) (g 2) (g 3) 0

theorem cenLocal1 : CenLocal 1 Cen1 := fun _ _ _ _ _ => rfl

theorem cenLocal2 : CenLocal 2 Cen2 := by
  intro S K g g' h
  simp only [Cen2]; rw [h 1 le_rfl (by norm_num)]

theorem cenLocal3 : CenLocal 3 Cen3 := by
  intro S K g g' h
  simp only [Cen3]; rw [h 1 le_rfl (by norm_num), h 2 (by norm_num) (by norm_num)]

theorem cenLocal4 : CenLocal 4 Cen4 := by
  intro S K g g' h
  simp only [Cen4]
  rw [h 1 le_rfl (by norm_num), h 2 (by norm_num) (by norm_num), h 3 (by norm_num) (by norm_num)]

theorem affine1 : AffineFormula 1 Cen1 := by
  intro D h0
  have e00 := D.hf0 0 (by norm_num)
  have e10 := D.hf0 1 (by norm_num)
  have s01 := D.hstep 0 0 (by norm_num)
  have r1 := D.hlog 0 (by norm_num)
  simp only [Finset.sum_range_one, Nat.sub_zero, zero_add, Nat.cast_zero] at s01 r1
  rw [e00, e10] at s01
  rw [e00] at r1
  have hJ : D.γ 0 * D.I 1 = D.γ 1 - D.γ 0 ^ 2 * D.γ 1 := by linear_combination -r1 + s01
  have hI : D.I 1 = (D.γ 1 - D.γ 0 ^ 2 * D.γ 1) / D.γ 0 := by
    rw [eq_div_iff h0]; linear_combination hJ
  rw [hI]
  simp only [Cen1, sS, Finset.Ico_self, Finset.prod_empty, Nat.cast_one]
  field_simp
  ring

theorem affine2 : AffineFormula 2 Cen2 := by
  intro D h0
  have e00 := D.hf0 0 (by norm_num)
  have e10 := D.hf0 1 (by norm_num)
  have e20 := D.hf0 2 (by norm_num)
  have s01 := D.hstep 0 0 (by norm_num)
  have s02 := D.hstep 0 1 (by norm_num)
  have s11 := D.hstep 1 0 (by norm_num)
  have r1 := D.hlog 0 (by norm_num)
  have r2 := D.hlog 1 (by norm_num)
  simp only [Finset.sum_range_succ, Finset.sum_range_zero, zero_add, Nat.reduceAdd, Nat.reduceSub,
    Nat.sub_zero, Nat.cast_zero, Nat.cast_one] at s01 s02 s11 r1 r2
  rw [e00, e10, e20] at *
  set g0 := D.γ 0
  set g1 := D.γ 1
  set g2 := D.γ 2
  have f11 : D.f 1 1 = -g1 ^ 2 * g2 + g2 := by linear_combination s11
  have f01 : D.f 0 1 = -g0 ^ 2 * g1 + g1 := by linear_combination s01
  rw [f11, f01] at s02
  rw [f01] at r1 r2
  have f02 : D.f 0 2 = g0 ^ 3 * g1 ^ 2 + g0 ^ 2 * g1 ^ 2 * g2 - g0 ^ 2 * g2 - g0 * g1 ^ 2 - g1 ^ 2 * g2 + g2 := by
    linear_combination s02
  rw [f02] at r2
  have hJ1 : g0 * D.I 1 = -g0 ^ 2 * g1 + g1 := by linear_combination -r1
  have hJ2 : g0 ^ 2 * D.I 2 = g0 ^ 4 * g1 ^ 2 + 2 * g0 ^ 3 * g1 ^ 2 * g2 - 2 * g0 ^ 3 * g2
      - 2 * g0 * g1 ^ 2 * g2 + 2 * g0 * g2 - g1 ^ 2 := by
    linear_combination (-g0) * r2 + (-(-g0 ^ 2 * g1 + g1)) * hJ1
  have hI : D.I 2 = (g0 ^ 4 * g1 ^ 2 + 2 * g0 ^ 3 * g1 ^ 2 * g2 - 2 * g0 ^ 3 * g2
      - 2 * g0 * g1 ^ 2 * g2 + 2 * g0 * g2 - g1 ^ 2) / g0 ^ 2 := by
    rw [eq_div_iff (pow_ne_zero 2 h0)]; linear_combination hJ2
  have hp : ∏ j ∈ Finset.Ico 1 2, (1 - D.γ j ^ 2) = 1 - g1 ^ 2 := by simp [g1]
  rw [hI, hp]
  simp only [Cen2, BoydF345.SchurAlgebra4.C2, sS, sK]
  push_cast
  field_simp
  ring

theorem affine3 : AffineFormula 3 Cen3 := by
  intro D h0
  have s01 := D.hstep 0 0 (by norm_num)
  have s02 := D.hstep 0 1 (by norm_num)
  have s03 := D.hstep 0 2 (by norm_num)
  have s11 := D.hstep 1 0 (by norm_num)
  have s12 := D.hstep 1 1 (by norm_num)
  have s21 := D.hstep 2 0 (by norm_num)
  have r1 := D.hlog 0 (by norm_num)
  have r2 := D.hlog 1 (by norm_num)
  have r3 := D.hlog 2 (by norm_num)
  simp only [Finset.sum_range_succ, Finset.sum_range_zero, zero_add, Nat.reduceAdd, Nat.reduceSub,
    Nat.sub_zero, Nat.sub_self] at s01 s02 s03 s11 s12 s21 r1 r2 r3
  have h := BoydF345.SchurAlgebra3.schur_I_formula (D.γ 0) (D.γ 1) (D.γ 2) (D.γ 3) (D.I 1) (D.I 2) (D.I 3)
    (D.f 0 0) (D.f 0 1) (D.f 0 2) (D.f 0 3) (D.f 1 0) (D.f 1 1) (D.f 1 2) (D.f 2 0) (D.f 2 1) (D.f 3 0) h0
    (D.hf0 0 (by norm_num)) (D.hf0 1 (by norm_num)) (D.hf0 2 (by norm_num)) (D.hf0 3 (by norm_num))
    (by linear_combination s01) (by linear_combination s02) (by linear_combination s03)
    (by linear_combination s11) (by linear_combination s12) (by linear_combination s21)
    (by push_cast at r1; linear_combination r1) (by push_cast at r2; linear_combination r2)
    (by push_cast at r3; linear_combination r3)
  have hp : ∏ j ∈ Finset.Ico 1 3, (1 - D.γ j ^ 2) = (1 - D.γ 1 ^ 2) * (1 - D.γ 2 ^ 2) := by
    rw [Finset.prod_Ico_eq_prod_range]; simp [Finset.prod_range_succ]
  rw [h.2.2, hp]
  simp only [Cen3, BoydF345.SchurAlgebra3.C3, sS, sK]
  push_cast
  ring

theorem affine4 : AffineFormula 4 Cen4 := by
  intro D h0
  have s01 := D.hstep 0 0 (by norm_num)
  have s02 := D.hstep 0 1 (by norm_num)
  have s03 := D.hstep 0 2 (by norm_num)
  have s04 := D.hstep 0 3 (by norm_num)
  have s11 := D.hstep 1 0 (by norm_num)
  have s12 := D.hstep 1 1 (by norm_num)
  have s13 := D.hstep 1 2 (by norm_num)
  have s21 := D.hstep 2 0 (by norm_num)
  have s22 := D.hstep 2 1 (by norm_num)
  have s31 := D.hstep 3 0 (by norm_num)
  have r1 := D.hlog 0 (by norm_num)
  have r2 := D.hlog 1 (by norm_num)
  have r3 := D.hlog 2 (by norm_num)
  have r4 := D.hlog 3 (by norm_num)
  simp only [Finset.sum_range_succ, Finset.sum_range_zero, zero_add, Nat.reduceAdd, Nat.reduceSub,
    Nat.sub_zero, Nat.sub_self] at s01 s02 s03 s04 s11 s12 s13 s21 s22 s31 r1 r2 r3 r4
  have h := BoydF345.SchurAlgebra4.schur_I_formula (D.γ 0) (D.γ 1) (D.γ 2) (D.γ 3) (D.γ 4)
    (D.I 1) (D.I 2) (D.I 3) (D.I 4)
    (D.f 0 0) (D.f 0 1) (D.f 0 2) (D.f 0 3) (D.f 0 4) (D.f 1 0) (D.f 1 1) (D.f 1 2) (D.f 1 3)
    (D.f 2 0) (D.f 2 1) (D.f 2 2) (D.f 3 0) (D.f 3 1) (D.f 4 0) h0
    (D.hf0 0 (by norm_num)) (D.hf0 1 (by norm_num)) (D.hf0 2 (by norm_num)) (D.hf0 3 (by norm_num))
    (D.hf0 4 (by norm_num))
    (by linear_combination s01) (by linear_combination s02) (by linear_combination s03)
    (by linear_combination s04)
    (by linear_combination s11) (by linear_combination s12) (by linear_combination s13)
    (by linear_combination s21) (by linear_combination s22) (by linear_combination s31)
    (by push_cast at r1; linear_combination r1) (by push_cast at r2; linear_combination r2)
    (by push_cast at r3; linear_combination r3) (by push_cast at r4; linear_combination r4)
  have hp : ∏ j ∈ Finset.Ico 1 4, (1 - D.γ j ^ 2) =
      (1 - D.γ 1 ^ 2) * (1 - D.γ 2 ^ 2) * (1 - D.γ 3 ^ 2) := by
    rw [Finset.prod_Ico_eq_prod_range]; simp [Finset.prod_range_succ]
  rw [h.2.2.2, hp]
  simp only [Cen4, BoydF345.SchurAlgebra4.C4, sS, sK]
  push_cast
  ring

/-- **The Schur-interval formula `I_n = C_n + 2 n sinh(x) ∏_{j<n}(1-γ_j²) γ_n` for every depth `n ≤ 4`.** -/
theorem affineUpTo4 : AffineUpTo 4 := by
  intro n h1 h4
  interval_cases n
  · exact ⟨Cen1, cenLocal1, affine1⟩
  · exact ⟨Cen2, cenLocal2, affine2⟩
  · exact ⟨Cen3, cenLocal3, affine3⟩
  · exact ⟨Cen4, cenLocal4, affine4⟩

/-- `ReductionInputK 3` and `ReductionInputK 4` from the Schur chains (affine formula proved). -/
theorem reductionInput3 (H : SchurInputK 3) : ReductionInputK 3 :=
  reductionInputK_of_schur affineUpTo4 (by norm_num) H

theorem reductionInput4 (H : SchurInputK 4) : ReductionInputK 4 :=
  reductionInputK_of_schur affineUpTo4 le_rfl H

/-- **Row k = 3, d ≥ 31.**  A monic irreducible non-cyclotomic, non-reciprocal `P ∈ ℤ[X]` with `|P(0)| = 1`,
exactly 3 roots inside the unit circle and degree `d ≥ 31` has `house(P)^d ≥ θ^{3/2}`, given: the certificate
row data `F` (stage numerics, cover, per-cell validity), the Schur chains `Hs` (`SchurInputK 3`: Lemma 1
series, Schur parameters in `[-1,1]`, sharing, index bound `m ≤ k`) and `NoUnimodularInput`.  The affine
Schur-interval formula is proved (not assumed). -/
theorem boyd_F3_schur {θ : ℝ} (hθ : θ ^ 3 = θ + 1) (F : FRowInputs θ 3 31) (Hs : SchurInputK 3)
    (Hnu : NoUnimodularInput) {P : ℤ[X]} (hP : Admissible P) (hunit : IsUnit (P.coeff 0))
    (hnr : ¬ Reciprocal P) (hk : kIn P = 3) (hd : 31 ≤ P.natDegree) : BoydIneq θ P :=
  boyd_of_FRow_schur hθ affineUpTo4 (by norm_num) F Hs Hnu hP hunit hnr hk hd

/-- **Row k = 4, d ≥ 44.**  As `boyd_F3_schur` with 4 roots inside and `d ≥ 44`. -/
theorem boyd_F4_schur {θ : ℝ} (hθ : θ ^ 3 = θ + 1) (F : FRowInputs θ 4 44) (Hs : SchurInputK 4)
    (Hnu : NoUnimodularInput) {P : ℤ[X]} (hP : Admissible P) (hunit : IsUnit (P.coeff 0))
    (hnr : ¬ Reciprocal P) (hk : kIn P = 4) (hd : 44 ≤ P.natDegree) : BoydIneq θ P :=
  boyd_of_FRow_schur hθ affineUpTo4 le_rfl F Hs Hnu hP hunit hnr hk hd

end

end BoydTeam.T2

#print axioms BoydTeam.T2.affineUpTo4
#print axioms BoydTeam.T2.boyd_F3_schur
#print axioms BoydTeam.T2.boyd_F4_schur
