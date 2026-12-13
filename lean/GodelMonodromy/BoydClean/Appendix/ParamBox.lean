import GodelMonodromy.BoydClean.Appendix.CentreTable
import GodelMonodromy.BoydClean.Rows.CertRow.Box
import GodelMonodromy.BoydTeam.T7.Rem3

namespace BoydClean

open Finset

noncomputable section

theorem In1_eq_trace {x γ1 : ℝ} {γ : ℕ → ℝ} (h1 : γ 1 = γ1) :
    BoydTeam.T3.In1 x γ1 = paramTrace x γ 1 := by
  rw [In1_eq_paramTrace]
  exact paramTrace_congr x fun j _ _ => by interval_cases j; simp [paramList, h1]

theorem In2_eq_trace {x γ1 γ2 : ℝ} {γ : ℕ → ℝ} (h1 : γ 1 = γ1) (h2 : γ 2 = γ2) :
    BoydTeam.T3.In2 x γ1 γ2 = paramTrace x γ 2 := by
  rw [In2_eq_paramTrace]
  exact paramTrace_congr x fun j _ _ => by interval_cases j <;> simp [paramList, h1, h2]

theorem In3_eq_trace {x γ1 γ2 γ3 : ℝ} {γ : ℕ → ℝ} (h1 : γ 1 = γ1) (h2 : γ 2 = γ2)
    (h3 : γ 3 = γ3) : BoydTeam.T3.In3 x γ1 γ2 γ3 = paramTrace x γ 3 := by
  rw [In3_eq_paramTrace]
  exact paramTrace_congr x fun j _ _ => by interval_cases j <;> simp [paramList, h1, h2, h3]

theorem In4_eq_trace {x γ1 γ2 γ3 γ4 : ℝ} {γ : ℕ → ℝ} (h1 : γ 1 = γ1) (h2 : γ 2 = γ2)
    (h3 : γ 3 = γ3) (h4 : γ 4 = γ4) : BoydTeam.T3.In4 x γ1 γ2 γ3 γ4 = paramTrace x γ 4 := by
  rw [In4_eq_paramTrace]
  exact paramTrace_congr x fun j _ _ => by interval_cases j <;> simp [paramList, h1, h2, h3, h4]

theorem In5_eq_trace {x γ1 γ2 γ3 γ4 γ5 : ℝ} {γ : ℕ → ℝ} (h1 : γ 1 = γ1) (h2 : γ 2 = γ2)
    (h3 : γ 3 = γ3) (h4 : γ 4 = γ4) (h5 : γ 5 = γ5) :
    BoydTeam.T3.In5 x γ1 γ2 γ3 γ4 γ5 = paramTrace x γ 5 := by
  rw [In5_eq_paramTrace]
  exact paramTrace_congr x fun j _ _ => by
    interval_cases j <;> simp [paramList, h1, h2, h3, h4, h5]

theorem paramRadiusCap_three (x : ℝ) (γ : ℕ → ℝ) :
    paramRadiusCap x γ 3 = 4 * Real.sinh x * (1 - γ 1 ^ 2) := by
  simp [paramRadiusCap]

theorem paramRadiusCap_four (x : ℝ) (γ : ℕ → ℝ) :
    paramRadiusCap x γ 4 = 4 * Real.sinh x * (1 - γ 1 ^ 2) * (1 - γ 2 ^ 2) := by
  simp [paramRadiusCap, prod_Ico_eq_prod_range, prod_range_succ]
  ring

theorem paramRadiusCap_five (x : ℝ) (γ : ℕ → ℝ) :
    paramRadiusCap x γ 5 = 4 * Real.sinh x * (1 - γ 1 ^ 2) * (1 - γ 2 ^ 2) * (1 - γ 3 ^ 2) := by
  simp [paramRadiusCap, prod_Ico_eq_prod_range, prod_range_succ]
  ring

theorem remBound3_iff_centres (sig : ℤ) (x1 x2 lo1 hi1 lo2 hi2 T : ℚ) :
    BoydTeam.T7.Rem3.RemBound3 sig x1 x2 lo1 hi1 lo2 hi2 T ↔
      ∀ x γ1 γ2 γ3 : ℝ, (x1 : ℝ) ≤ x → x ≤ (x2 : ℝ) → |γ1| ≤ 1 → |γ2| ≤ 1 → |γ3| ≤ 1 →
        (lo1 : ℝ) ≤ BoydTeam.T3.In1 x γ1 → BoydTeam.T3.In1 x γ1 ≤ (hi1 : ℝ) →
        (lo2 : ℝ) ≤ BoydTeam.T3.In2 x γ1 γ2 → BoydTeam.T3.In2 x γ1 γ2 ≤ (hi2 : ℝ) →
        (sig : ℝ) * BoydTeam.T3.In3 x γ1 γ2 γ3 - 2 * 3 * Real.sinh x < (T : ℝ) ∨
          4 * Real.sinh x * (1 - γ1 ^ 2) < 1 :=
  Iff.rfl

theorem paramBoxBound_iff_remBound3 (sig : ℤ) (x1 x2 : ℚ) (lo hi : ℕ → ℚ) (T : ℚ) :
    BoydTeam.T7.Rem3.RemBound3 sig x1 x2 (lo 1) (hi 1) (lo 2) (hi 2) T ↔
      ParamBoxBound 3 sig x1 x2 (fun n => lo n) (fun n => hi n) T := by
  rw [remBound3_iff_centres]
  constructor
  · intro hR x γ hx1 hx2 hγ hI
    have e1 := In1_eq_trace (x := x) (γ := γ) rfl
    have e2 := In2_eq_trace (x := x) (γ := γ) rfl rfl
    have e3 := In3_eq_trace (x := x) (γ := γ) rfl rfl rfl
    unfold ParamVerdict
    rw [paramRadiusCap_three, ← e3]
    exact hR x (γ 1) (γ 2) (γ 3) hx1 hx2 (hγ 1 le_rfl (by norm_num)) (hγ 2 (by norm_num)
      (by norm_num)) (hγ 3 (by norm_num) le_rfl) (e1 ▸ (hI 1 le_rfl (by norm_num)).1)
      (e1 ▸ (hI 1 le_rfl (by norm_num)).2) (e2 ▸ (hI 2 (by norm_num) (by norm_num)).1)
      (e2 ▸ (hI 2 (by norm_num) (by norm_num)).2)
  · intro hL x γ1 γ2 γ3 hx1 hx2 h1 h2 h3 a1 b1 a2 b2
    have e1 := In1_eq_trace (x := x) (γ := paramList γ1 γ2 γ3 0 0) rfl
    have e2 := In2_eq_trace (x := x) (γ := paramList γ1 γ2 γ3 0 0) rfl rfl
    have e3 := In3_eq_trace (x := x) (γ := paramList γ1 γ2 γ3 0 0) rfl rfl rfl
    have h := hL x (paramList γ1 γ2 γ3 0 0) hx1 hx2 (fun j hj1 hj3 => by
      interval_cases j <;> simpa [paramList]) (fun n hn1 hn3 => by
      interval_cases n
      · rw [← e1]; exact ⟨a1, b1⟩
      · rw [← e2]; exact ⟨a2, b2⟩)
    unfold ParamVerdict at h
    rw [paramRadiusCap_three, ← e3] at h
    exact h

theorem paramBoxBound_iff_remBound4 (sig : ℤ) (x1 x2 : ℚ) (lo hi : ℕ → ℚ) (T : ℚ) :
    BoydTeam.T3.RemBound4 sig x1 x2 (lo 1) (hi 1) (lo 2) (hi 2) (lo 3) (hi 3) T ↔
      ParamBoxBound 4 sig x1 x2 (fun n => lo n) (fun n => hi n) T := by
  constructor
  · intro hR x γ hx1 hx2 hγ hI
    have e1 := In1_eq_trace (x := x) (γ := γ) rfl
    have e2 := In2_eq_trace (x := x) (γ := γ) rfl rfl
    have e3 := In3_eq_trace (x := x) (γ := γ) rfl rfl rfl
    have e4 := In4_eq_trace (x := x) (γ := γ) rfl rfl rfl rfl
    have hb := fun n (h1 : 1 ≤ n) (h4 : n < 4) => hI n h1 h4
    unfold ParamVerdict
    rw [paramRadiusCap_four, ← e4]
    exact hR x (γ 1) (γ 2) (γ 3) (γ 4) hx1 hx2 (hγ 1 le_rfl (by norm_num))
      (hγ 2 (by norm_num) (by norm_num)) (hγ 3 (by norm_num) (by norm_num))
      (hγ 4 (by norm_num) le_rfl)
      (e1 ▸ (hb 1 le_rfl (by norm_num)).1) (e1 ▸ (hb 1 le_rfl (by norm_num)).2)
      (e2 ▸ (hb 2 (by norm_num) (by norm_num)).1) (e2 ▸ (hb 2 (by norm_num) (by norm_num)).2)
      (e3 ▸ (hb 3 (by norm_num) (by norm_num)).1) (e3 ▸ (hb 3 (by norm_num) (by norm_num)).2)
  · intro hL x γ1 γ2 γ3 γ4 hx1 hx2 h1 h2 h3 h4 a1 b1 a2 b2 a3 b3
    have e1 := In1_eq_trace (x := x) (γ := paramList γ1 γ2 γ3 γ4 0) rfl
    have e2 := In2_eq_trace (x := x) (γ := paramList γ1 γ2 γ3 γ4 0) rfl rfl
    have e3 := In3_eq_trace (x := x) (γ := paramList γ1 γ2 γ3 γ4 0) rfl rfl rfl
    have e4 := In4_eq_trace (x := x) (γ := paramList γ1 γ2 γ3 γ4 0) rfl rfl rfl rfl
    have h := hL x (paramList γ1 γ2 γ3 γ4 0) hx1 hx2 (fun j hj1 hj4 => by
      interval_cases j <;> simpa [paramList]) (fun n hn1 hn4 => by
      interval_cases n
      · rw [← e1]; exact ⟨a1, b1⟩
      · rw [← e2]; exact ⟨a2, b2⟩
      · rw [← e3]; exact ⟨a3, b3⟩)
    unfold ParamVerdict at h
    rw [paramRadiusCap_four, ← e4] at h
    exact h

theorem paramBoxBound_iff_remBound5 (sig : ℤ) (x1 x2 : ℚ) (lo hi : ℕ → ℚ) (T : ℚ) :
    BoydTeam.T3.RemBound5 sig x1 x2 (lo 1) (hi 1) (lo 2) (hi 2) (lo 3) (hi 3) (lo 4) (hi 4) T ↔
      ParamBoxBound 5 sig x1 x2 (fun n => lo n) (fun n => hi n) T := by
  constructor
  · intro hR x γ hx1 hx2 hγ hI
    have e1 := In1_eq_trace (x := x) (γ := γ) rfl
    have e2 := In2_eq_trace (x := x) (γ := γ) rfl rfl
    have e3 := In3_eq_trace (x := x) (γ := γ) rfl rfl rfl
    have e4 := In4_eq_trace (x := x) (γ := γ) rfl rfl rfl rfl
    have e5 := In5_eq_trace (x := x) (γ := γ) rfl rfl rfl rfl rfl
    have hb := fun n (h1 : 1 ≤ n) (h5 : n < 5) => hI n h1 h5
    unfold ParamVerdict
    rw [paramRadiusCap_five, ← e5]
    exact hR x (γ 1) (γ 2) (γ 3) (γ 4) (γ 5) hx1 hx2 (hγ 1 le_rfl (by norm_num))
      (hγ 2 (by norm_num) (by norm_num)) (hγ 3 (by norm_num) (by norm_num))
      (hγ 4 (by norm_num) (by norm_num)) (hγ 5 (by norm_num) le_rfl)
      (e1 ▸ (hb 1 le_rfl (by norm_num)).1) (e1 ▸ (hb 1 le_rfl (by norm_num)).2)
      (e2 ▸ (hb 2 (by norm_num) (by norm_num)).1) (e2 ▸ (hb 2 (by norm_num) (by norm_num)).2)
      (e3 ▸ (hb 3 (by norm_num) (by norm_num)).1) (e3 ▸ (hb 3 (by norm_num) (by norm_num)).2)
      (e4 ▸ (hb 4 (by norm_num) (by norm_num)).1) (e4 ▸ (hb 4 (by norm_num) (by norm_num)).2)
  · intro hL x γ1 γ2 γ3 γ4 γ5 hx1 hx2 h1 h2 h3 h4 h5 a1 b1 a2 b2 a3 b3 a4 b4
    have e1 := In1_eq_trace (x := x) (γ := paramList γ1 γ2 γ3 γ4 γ5) rfl
    have e2 := In2_eq_trace (x := x) (γ := paramList γ1 γ2 γ3 γ4 γ5) rfl rfl
    have e3 := In3_eq_trace (x := x) (γ := paramList γ1 γ2 γ3 γ4 γ5) rfl rfl rfl
    have e4 := In4_eq_trace (x := x) (γ := paramList γ1 γ2 γ3 γ4 γ5) rfl rfl rfl rfl
    have e5 := In5_eq_trace (x := x) (γ := paramList γ1 γ2 γ3 γ4 γ5) rfl rfl rfl rfl rfl
    have h := hL x (paramList γ1 γ2 γ3 γ4 γ5) hx1 hx2 (fun j hj1 hj5 => by
      interval_cases j <;> simpa [paramList]) (fun n hn1 hn5 => by
      interval_cases n
      · rw [← e1]; exact ⟨a1, b1⟩
      · rw [← e2]; exact ⟨a2, b2⟩
      · rw [← e3]; exact ⟨a3, b3⟩
      · rw [← e4]; exact ⟨a4, b4⟩)
    unfold ParamVerdict at h
    rw [paramRadiusCap_five, ← e5] at h
    exact h

end

end BoydClean
