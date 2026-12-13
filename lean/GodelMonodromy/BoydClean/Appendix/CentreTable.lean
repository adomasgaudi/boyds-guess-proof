import GodelMonodromy.BoydClean.Reduction.ParamTrace
import GodelMonodromy.BoydClean.Reduction.LowOrderCentre
import GodelMonodromy.BoydTeam.T3.RemBound45

namespace BoydClean

open PowerSeries Finset BoydF345A.SchurAlgebra5

noncomputable section

def paramList (γ1 γ2 γ3 γ4 γ5 : ℝ) : ℕ → ℝ := fun j => [0, γ1, γ2, γ3, γ4, γ5].getD j 0

theorem programCentre_three (γ : ℕ → ℝ) (h0 : γ 0 ≠ 0) :
    logDerivCentre γ 3 =
      C3 (((γ 0)⁻¹ - γ 0) / 2) (((γ 0)⁻¹ + γ 0) / 2) (γ 1) (γ 2) (γ 3) (γ 4) 0 := by
  set f1 := inverseSchurStep (γ 1) (C (γ 2)) with hf1
  set g := inverseSchurStep (γ 0) f1 with hg
  have hc : centreSeries γ 3 = g := by
    rw [centreSeries_succ, centreSeries_succ, centreSeries_one]
  obtain ⟨b1, b2, -⟩ := firstCoeffs_inverseSchurStep (γ 1) (C (γ 2))
  obtain ⟨a1, a2, a3, -⟩ := firstCoeffs_inverseSchurStep (γ 0) f1
  obtain ⟨l1, l2, l3, -⟩ := firstLogDerivCoeffs (g := g)
    (by rw [hg, coeff_zero_inverseSchurStep]; exact h0)
  rw [← hf1] at b1 b2
  rw [← hg] at a1 a2 a3
  have z1 : coeff 0 f1 = γ 1 := coeff_zero_inverseSchurStep _ _
  have z0 : coeff 0 g = γ 0 := coeff_zero_inverseSchurStep _ _
  simp only [coeff_C, one_ne_zero, ↓reduceIte] at b1 b2
  rw [logDerivCentre, hc, l3, l2, l1, a3, a2, a1, b2, b1, z1, z0]
  simp only [C3]
  field_simp
  ring

theorem programCentre_four (γ : ℕ → ℝ) (h0 : γ 0 ≠ 0) :
    logDerivCentre γ 4 =
      C4 (((γ 0)⁻¹ - γ 0) / 2) (((γ 0)⁻¹ + γ 0) / 2) (γ 1) (γ 2) (γ 3) (γ 4) 0 := by
  set f2 := inverseSchurStep (γ 2) (C (γ 3)) with hf2
  set f1 := inverseSchurStep (γ 1) f2 with hf1
  set g := inverseSchurStep (γ 0) f1 with hg
  have hc : centreSeries γ 4 = g := by
    rw [centreSeries_succ, centreSeries_succ, centreSeries_succ, centreSeries_one]
  obtain ⟨c1, c2, -⟩ := firstCoeffs_inverseSchurStep (γ 2) (C (γ 3))
  obtain ⟨b1, b2, b3, -⟩ := firstCoeffs_inverseSchurStep (γ 1) f2
  obtain ⟨a1, a2, a3, a4, -⟩ := firstCoeffs_inverseSchurStep (γ 0) f1
  obtain ⟨l1, l2, l3, l4, -⟩ := firstLogDerivCoeffs (g := g)
    (by rw [hg, coeff_zero_inverseSchurStep]; exact h0)
  rw [← hf2] at c1 c2
  rw [← hf1] at b1 b2 b3
  rw [← hg] at a1 a2 a3 a4
  have z2 : coeff 0 f2 = γ 2 := coeff_zero_inverseSchurStep _ _
  have z1 : coeff 0 f1 = γ 1 := coeff_zero_inverseSchurStep _ _
  have z0 : coeff 0 g = γ 0 := coeff_zero_inverseSchurStep _ _
  simp only [coeff_C, one_ne_zero, ↓reduceIte] at c1 c2
  simp only [z2, c1] at c2 b1 b2 b3
  simp only [c2] at b3
  ring_nf at c2 b1 b2 b3
  simp only [z1, b1] at b2 b3 a1 a2 a3 a4
  simp only [b2] at b3 a3 a4
  simp only [b3] at a4
  ring_nf at a2 a3 a4
  rw [logDerivCentre, hc, l4, l3, l2, l1, a4, a3, a2, a1, z0]
  simp only [C4]
  field_simp
  ring

set_option maxHeartbeats 4000000 in
theorem programCentre_five (γ : ℕ → ℝ) (h0 : γ 0 ≠ 0) :
    logDerivCentre γ 5 =
      C5 (((γ 0)⁻¹ - γ 0) / 2) (((γ 0)⁻¹ + γ 0) / 2) (γ 1) (γ 2) (γ 3) (γ 4) 0 := by
  set f3 := inverseSchurStep (γ 3) (C (γ 4)) with hf3
  set f2 := inverseSchurStep (γ 2) f3 with hf2
  set f1 := inverseSchurStep (γ 1) f2 with hf1
  set g := inverseSchurStep (γ 0) f1 with hg
  have hc : centreSeries γ 5 = g := by
    rw [centreSeries_succ, centreSeries_succ, centreSeries_succ, centreSeries_succ,
      centreSeries_one]
  obtain ⟨d1, d2, -⟩ := firstCoeffs_inverseSchurStep (γ 3) (C (γ 4))
  obtain ⟨c1, c2, c3, -⟩ := firstCoeffs_inverseSchurStep (γ 2) f3
  obtain ⟨b1, b2, b3, b4, -⟩ := firstCoeffs_inverseSchurStep (γ 1) f2
  obtain ⟨a1, a2, a3, a4, a5⟩ := firstCoeffs_inverseSchurStep (γ 0) f1
  obtain ⟨l1, l2, l3, l4, l5⟩ := firstLogDerivCoeffs (g := g)
    (by rw [hg, coeff_zero_inverseSchurStep]; exact h0)
  rw [← hf3] at d1 d2
  rw [← hf2] at c1 c2 c3
  rw [← hf1] at b1 b2 b3 b4
  rw [← hg] at a1 a2 a3 a4 a5
  have z3 : coeff 0 f3 = γ 3 := coeff_zero_inverseSchurStep _ _
  have z2 : coeff 0 f2 = γ 2 := coeff_zero_inverseSchurStep _ _
  have z1 : coeff 0 f1 = γ 1 := coeff_zero_inverseSchurStep _ _
  have z0 : coeff 0 g = γ 0 := coeff_zero_inverseSchurStep _ _
  simp only [coeff_C, one_ne_zero, ↓reduceIte] at d1 d2
  simp only [z3, d1] at d2 c1 c2 c3
  simp only [d2] at c3
  ring_nf at d2 c1 c2 c3
  simp only [z2, c1] at c2 c3 b1 b2 b3 b4
  simp only [c2] at c3 b3 b4
  simp only [c3] at b4
  ring_nf at c3 b1 b2 b3 b4
  simp only [z1, b1] at b2 b3 b4 a1 a2 a3 a4 a5
  simp only [b2] at b3 b4 a3 a4 a5
  simp only [b3] at b4 a4 a5
  simp only [b4] at a5
  ring_nf at a2 a3 a4 a5
  simp only [a1] at a2 a3 a4 a5
  simp only [a2] at a3 a4 a5
  simp only [a3] at a4 a5
  simp only [a4] at a5
  ring_nf at a2 a3 a4 a5
  rw [logDerivCentre, hc, l5, l4, l3, l2, l1, a5, a4, a3, a2, a1, z0]
  simp only [C5]
  field_simp
  ring

theorem inv_exp_neg_sub (x : ℝ) : ((Real.exp (-x))⁻¹ - Real.exp (-x)) / 2 = Real.sinh x := by
  rw [Real.sinh_eq, Real.exp_neg, inv_inv]

theorem inv_exp_neg_add (x : ℝ) : ((Real.exp (-x))⁻¹ + Real.exp (-x)) / 2 = Real.cosh x := by
  rw [Real.cosh_eq, Real.exp_neg, inv_inv]

theorem programCentre_eq {n : ℕ} (h1 : 1 ≤ n) (h5 : n ≤ 5) (x : ℝ) (γ : ℕ → ℝ) :
    logDerivCentre (Function.update γ 0 (Real.exp (-x))) n =
      [0, C1, C2, C3, C4, C5].getD n 0 (Real.sinh x) (Real.cosh x) (γ 1) (γ 2) (γ 3) (γ 4) 0 := by
  set g := Function.update γ 0 (Real.exp (-x))
  have h0 : g 0 ≠ 0 := by simp [g, (Real.exp_pos _).ne']
  have hs : ((g 0)⁻¹ - g 0) / 2 = Real.sinh x := by simp [g, inv_exp_neg_sub]
  have hk : ((g 0)⁻¹ + g 0) / 2 = Real.cosh x := by simp [g, inv_exp_neg_add]
  have hj : ∀ j, j ≠ 0 → g j = γ j := fun j hj => Function.update_of_ne hj _ _
  obtain rfl | rfl | rfl | rfl | rfl : n = 1 ∨ n = 2 ∨ n = 3 ∨ n = 4 ∨ n = 5 := by omega
  · simp [logDerivCentre_one, C1]
  · rw [logDerivCentre_two g h0, ← hs, ← hk, hj 1 one_ne_zero]
    simp only [List.getD_cons_succ, List.getD_cons_zero, C2]
    field_simp
    ring
  · rw [programCentre_three g h0, hs, hk, hj 1 (by norm_num), hj 2 (by norm_num),
      hj 3 (by norm_num), hj 4 (by norm_num)]
    rfl
  · rw [programCentre_four g h0, hs, hk, hj 1 (by norm_num), hj 2 (by norm_num),
      hj 3 (by norm_num), hj 4 (by norm_num)]
    rfl
  · rw [programCentre_five g h0, hs, hk, hj 1 (by norm_num), hj 2 (by norm_num),
      hj 3 (by norm_num), hj 4 (by norm_num)]
    rfl

theorem programTrace_eq {n : ℕ} (h1 : 1 ≤ n) (h5 : n ≤ 5) (x : ℝ) (γ : ℕ → ℝ) :
    paramTrace x γ n =
      [0, C1, C2, C3, C4, C5].getD n 0 (Real.sinh x) (Real.cosh x) (γ 1) (γ 2) (γ 3) (γ 4) 0 +
        2 * n * Real.sinh x * (∏ j ∈ Ico 1 n, (1 - γ j ^ 2)) * γ n := by
  rw [paramTrace_eq x γ h1, programCentre_eq h1 h5]

theorem In1_eq_paramTrace (x γ1 : ℝ) :
    BoydTeam.T3.In1 x γ1 = paramTrace x (paramList γ1 0 0 0 0) 1 := by
  rw [programTrace_eq le_rfl (by norm_num)]
  simp [BoydTeam.T3.In1, paramList]

theorem In2_eq_paramTrace (x γ1 γ2 : ℝ) :
    BoydTeam.T3.In2 x γ1 γ2 = paramTrace x (paramList γ1 γ2 0 0 0) 2 := by
  rw [programTrace_eq (by norm_num) (by norm_num)]
  simp [BoydTeam.T3.In2, paramList, C2]

theorem In3_eq_paramTrace (x γ1 γ2 γ3 : ℝ) :
    BoydTeam.T3.In3 x γ1 γ2 γ3 = paramTrace x (paramList γ1 γ2 γ3 0 0) 3 := by
  rw [programTrace_eq (by norm_num) (by norm_num)]
  simp only [BoydTeam.T3.In3, paramList, prod_Ico_eq_prod_range, prod_range_succ, prod_range_zero,
    List.getD_cons_succ, List.getD_cons_zero, Nat.reduceAdd, C3]
  push_cast
  ring

theorem In4_eq_paramTrace (x γ1 γ2 γ3 γ4 : ℝ) :
    BoydTeam.T3.In4 x γ1 γ2 γ3 γ4 = paramTrace x (paramList γ1 γ2 γ3 γ4 0) 4 := by
  rw [programTrace_eq (by norm_num) (by norm_num)]
  simp only [BoydTeam.T3.In4, paramList, prod_Ico_eq_prod_range, prod_range_succ, prod_range_zero,
    List.getD_cons_succ, List.getD_cons_zero, Nat.reduceAdd, C4]
  push_cast
  ring

theorem In5_eq_paramTrace (x γ1 γ2 γ3 γ4 γ5 : ℝ) :
    BoydTeam.T3.In5 x γ1 γ2 γ3 γ4 γ5 = paramTrace x (paramList γ1 γ2 γ3 γ4 γ5) 5 := by
  rw [programTrace_eq (by norm_num) (by norm_num)]
  simp only [BoydTeam.T3.In5, paramList, prod_Ico_eq_prod_range, prod_range_succ, prod_range_zero,
    List.getD_cons_succ, List.getD_cons_zero, Nat.reduceAdd, C5]
  push_cast
  ring

end

end BoydClean
