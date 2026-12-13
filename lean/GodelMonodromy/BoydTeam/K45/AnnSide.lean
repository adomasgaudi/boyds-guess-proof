import GodelMonodromy.BoydTeam.T6.Side
import GodelMonodromy.BoydTeam.K45.AnnLight

/-! K45 (AI-only, unrefereed): `log(1/ρ_j) ≤ Λ_j` for the annulus radii (`Real.exp_bound`, `norm_num`). -/

namespace BoydTeam.T6.Raw

theorem annLog_0 : Real.log (1 / (((annR_0).1 : ℝ) / (annR_0).2)) ≤ qR annL_0 := by
  rw [Real.log_le_iff_le_exp (by unfold annR_0; norm_num)]
  have hL : qR annL_0 = 30000003 / 1000000000 := by unfold qR annL_0; norm_num
  rw [hL]
  have h := Real.exp_bound (x := 30000003 / 1000000000) (by rw [abs_le]; constructor <;> norm_num) (n := 10) (by norm_num)
  have h' := (abs_le.mp h).1
  have hl : 1 / (((annR_0).1 : ℝ) / (annR_0).2) ≤ (∑ m ∈ Finset.range 10, (((30000003 : ℝ) / 1000000000) ^ m / m.factorial))
      - |(30000003 : ℝ) / 1000000000| ^ 10 * ((10 : ℕ).succ / ((10 : ℕ).factorial * 10)) := by
    rw [abs_of_pos (by norm_num)]
    unfold annR_0
    simp only [Finset.sum_range_succ, Finset.sum_range_zero, Nat.factorial]
    norm_num
  linarith

theorem annLog_1 : Real.log (1 / (((annR_1).1 : ℝ) / (annR_1).2)) ≤ qR annL_1 := by
  rw [Real.log_le_iff_le_exp (by unfold annR_1; norm_num)]
  have hL : qR annL_1 = 165000003 / 1000000000 := by unfold qR annL_1; norm_num
  rw [hL]
  have h := Real.exp_bound (x := 165000003 / 1000000000) (by rw [abs_le]; constructor <;> norm_num) (n := 10) (by norm_num)
  have h' := (abs_le.mp h).1
  have hl : 1 / (((annR_1).1 : ℝ) / (annR_1).2) ≤ (∑ m ∈ Finset.range 10, (((165000003 : ℝ) / 1000000000) ^ m / m.factorial))
      - |(165000003 : ℝ) / 1000000000| ^ 10 * ((10 : ℕ).succ / ((10 : ℕ).factorial * 10)) := by
    rw [abs_of_pos (by norm_num)]
    unfold annR_1
    simp only [Finset.sum_range_succ, Finset.sum_range_zero, Nat.factorial]
    norm_num
  linarith

theorem annLog_2 : Real.log (1 / (((annR_2).1 : ℝ) / (annR_2).2)) ≤ qR annL_2 := by
  rw [Real.log_le_iff_le_exp (by unfold annR_2; norm_num)]
  have hL : qR annL_2 = 22000003 / 1000000000 := by unfold qR annL_2; norm_num
  rw [hL]
  have h := Real.exp_bound (x := 22000003 / 1000000000) (by rw [abs_le]; constructor <;> norm_num) (n := 10) (by norm_num)
  have h' := (abs_le.mp h).1
  have hl : 1 / (((annR_2).1 : ℝ) / (annR_2).2) ≤ (∑ m ∈ Finset.range 10, (((22000003 : ℝ) / 1000000000) ^ m / m.factorial))
      - |(22000003 : ℝ) / 1000000000| ^ 10 * ((10 : ℕ).succ / ((10 : ℕ).factorial * 10)) := by
    rw [abs_of_pos (by norm_num)]
    unfold annR_2
    simp only [Finset.sum_range_succ, Finset.sum_range_zero, Nat.factorial]
    norm_num
  linarith

theorem annLog_3 : Real.log (1 / (((annR_3).1 : ℝ) / (annR_3).2)) ≤ qR annL_3 := by
  rw [Real.log_le_iff_le_exp (by unfold annR_3; norm_num)]
  have hL : qR annL_3 = 168000003 / 1000000000 := by unfold qR annL_3; norm_num
  rw [hL]
  have h := Real.exp_bound (x := 168000003 / 1000000000) (by rw [abs_le]; constructor <;> norm_num) (n := 10) (by norm_num)
  have h' := (abs_le.mp h).1
  have hl : 1 / (((annR_3).1 : ℝ) / (annR_3).2) ≤ (∑ m ∈ Finset.range 10, (((168000003 : ℝ) / 1000000000) ^ m / m.factorial))
      - |(168000003 : ℝ) / 1000000000| ^ 10 * ((10 : ℕ).succ / ((10 : ℕ).factorial * 10)) := by
    rw [abs_of_pos (by norm_num)]
    unfold annR_3
    simp only [Finset.sum_range_succ, Finset.sum_range_zero, Nat.factorial]
    norm_num
  linarith

theorem annLog_4 : Real.log (1 / (((annR_4).1 : ℝ) / (annR_4).2)) ≤ qR annL_4 := by
  rw [Real.log_le_iff_le_exp (by unfold annR_4; norm_num)]
  have hL : qR annL_4 = 15000002 / 1000000000 := by unfold qR annL_4; norm_num
  rw [hL]
  have h := Real.exp_bound (x := 15000002 / 1000000000) (by rw [abs_le]; constructor <;> norm_num) (n := 10) (by norm_num)
  have h' := (abs_le.mp h).1
  have hl : 1 / (((annR_4).1 : ℝ) / (annR_4).2) ≤ (∑ m ∈ Finset.range 10, (((15000002 : ℝ) / 1000000000) ^ m / m.factorial))
      - |(15000002 : ℝ) / 1000000000| ^ 10 * ((10 : ℕ).succ / ((10 : ℕ).factorial * 10)) := by
    rw [abs_of_pos (by norm_num)]
    unfold annR_4
    simp only [Finset.sum_range_succ, Finset.sum_range_zero, Nat.factorial]
    norm_num
  linarith

theorem annLog_5 : Real.log (1 / (((annR_5).1 : ℝ) / (annR_5).2)) ≤ qR annL_5 := by
  rw [Real.log_le_iff_le_exp (by unfold annR_5; norm_num)]
  have hL : qR annL_5 = 172000003 / 1000000000 := by unfold qR annL_5; norm_num
  rw [hL]
  have h := Real.exp_bound (x := 172000003 / 1000000000) (by rw [abs_le]; constructor <;> norm_num) (n := 10) (by norm_num)
  have h' := (abs_le.mp h).1
  have hl : 1 / (((annR_5).1 : ℝ) / (annR_5).2) ≤ (∑ m ∈ Finset.range 10, (((172000003 : ℝ) / 1000000000) ^ m / m.factorial))
      - |(172000003 : ℝ) / 1000000000| ^ 10 * ((10 : ℕ).succ / ((10 : ℕ).factorial * 10)) := by
    rw [abs_of_pos (by norm_num)]
    unfold annR_5
    simp only [Finset.sum_range_succ, Finset.sum_range_zero, Nat.factorial]
    norm_num
  linarith

theorem annLog_6 : Real.log (1 / (((annR_6).1 : ℝ) / (annR_6).2)) ≤ qR annL_6 := by
  rw [Real.log_le_iff_le_exp (by unfold annR_6; norm_num)]
  have hL : qR annL_6 = 8000002 / 1000000000 := by unfold qR annL_6; norm_num
  rw [hL]
  have h := Real.exp_bound (x := 8000002 / 1000000000) (by rw [abs_le]; constructor <;> norm_num) (n := 10) (by norm_num)
  have h' := (abs_le.mp h).1
  have hl : 1 / (((annR_6).1 : ℝ) / (annR_6).2) ≤ (∑ m ∈ Finset.range 10, (((8000002 : ℝ) / 1000000000) ^ m / m.factorial))
      - |(8000002 : ℝ) / 1000000000| ^ 10 * ((10 : ℕ).succ / ((10 : ℕ).factorial * 10)) := by
    rw [abs_of_pos (by norm_num)]
    unfold annR_6
    simp only [Finset.sum_range_succ, Finset.sum_range_zero, Nat.factorial]
    norm_num
  linarith

theorem annLog_7 : Real.log (1 / (((annR_7).1 : ℝ) / (annR_7).2)) ≤ qR annL_7 := by
  rw [Real.log_le_iff_le_exp (by unfold annR_7; norm_num)]
  have hL : qR annL_7 = 175000003 / 1000000000 := by unfold qR annL_7; norm_num
  rw [hL]
  have h := Real.exp_bound (x := 175000003 / 1000000000) (by rw [abs_le]; constructor <;> norm_num) (n := 10) (by norm_num)
  have h' := (abs_le.mp h).1
  have hl : 1 / (((annR_7).1 : ℝ) / (annR_7).2) ≤ (∑ m ∈ Finset.range 10, (((175000003 : ℝ) / 1000000000) ^ m / m.factorial))
      - |(175000003 : ℝ) / 1000000000| ^ 10 * ((10 : ℕ).succ / ((10 : ℕ).factorial * 10)) := by
    rw [abs_of_pos (by norm_num)]
    unfold annR_7
    simp only [Finset.sum_range_succ, Finset.sum_range_zero, Nat.factorial]
    norm_num
  linarith

theorem annLog_8 : Real.log (1 / (((annR_8).1 : ℝ) / (annR_8).2)) ≤ qR annL_8 := by
  unfold annR_8 annL_8 qR; norm_num

theorem annLog_9 : Real.log (1 / (((annR_9).1 : ℝ) / (annR_9).2)) ≤ qR annL_9 := by
  rw [Real.log_le_iff_le_exp (by unfold annR_9; norm_num)]
  have hL : qR annL_9 = 180000003 / 1000000000 := by unfold qR annL_9; norm_num
  rw [hL]
  have h := Real.exp_bound (x := 180000003 / 1000000000) (by rw [abs_le]; constructor <;> norm_num) (n := 10) (by norm_num)
  have h' := (abs_le.mp h).1
  have hl : 1 / (((annR_9).1 : ℝ) / (annR_9).2) ≤ (∑ m ∈ Finset.range 10, (((180000003 : ℝ) / 1000000000) ^ m / m.factorial))
      - |(180000003 : ℝ) / 1000000000| ^ 10 * ((10 : ℕ).succ / ((10 : ℕ).factorial * 10)) := by
    rw [abs_of_pos (by norm_num)]
    unfold annR_9
    simp only [Finset.sum_range_succ, Finset.sum_range_zero, Nat.factorial]
    norm_num
  linarith

end BoydTeam.T6.Raw
