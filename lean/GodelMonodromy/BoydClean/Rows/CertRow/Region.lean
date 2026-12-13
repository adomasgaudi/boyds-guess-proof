import GodelMonodromy.BoydClean.Rows.Smyth.Row

namespace BoydClean

open Polynomial

noncomputable section

def certL0q : ℚ := 4218070 / 10 ^ 7

def certL0 : ℝ := (certL0q : ℝ)

def plasticUpper : ℝ := 13247180 / 10 ^ 7

theorem certL0_pos : 0 < certL0 := by unfold certL0 certL0q; norm_num

theorem plasticUpper_cubic : plasticUpper + 1 < plasticUpper ^ 3 := by
  unfold plasticUpper; norm_num

theorem plastic_lt_plasticUpper : plastic < plasticUpper := by
  have hle := plastic_le_of_cubic (by unfold plasticUpper; norm_num) plasticUpper_cubic.le
  refine lt_of_le_of_ne hle fun h => ?_
  have := plasticUpper_cubic
  rw [← h, plastic_cube] at this
  exact lt_irrefl _ this

theorem plasticUpper_cube_lt_exp : plasticUpper ^ 3 < Real.exp (2 * certL0) := by
  have h := Real.sum_le_exp_of_nonneg (x := 2 * certL0) (by unfold certL0 certL0q; norm_num) 16
  refine lt_of_lt_of_le ?_ h
  unfold certL0 certL0q plasticUpper
  push_cast
  simp only [Finset.sum_range_succ, Finset.sum_range_zero, Nat.factorial, Nat.succ_eq_add_one]
  norm_num

theorem plastic_rpow_lt_exp_certL0 : plastic ^ ((3 : ℝ) / 2) < Real.exp certL0 := by
  have hsq : (plastic ^ ((3 : ℝ) / 2)) ^ 2 < Real.exp certL0 ^ 2 := by
    rw [rpow_three_halves_sq plastic_pos.le, ← Real.exp_nat_mul]
    calc plastic ^ 3 < plasticUpper ^ 3 :=
          pow_lt_pow_left₀ plastic_lt_plasticUpper plastic_pos.le (by norm_num)
      _ < Real.exp (2 * certL0) := plasticUpper_cube_lt_exp
      _ = Real.exp ((2 : ℕ) * certL0) := by norm_num
  exact lt_of_pow_lt_pow_left₀ 2 (Real.exp_pos _).le hsq

theorem degree_mul_log_house_lt {P : ℤ[X]} (hP : NonReciprocalUnit P)
    (hB : ¬ BoydIneq plastic P) : (P.natDegree : ℝ) * Real.log (house P) < certL0 := by
  rw [boydIneq_iff_house hP.admissible, not_le] at hB
  have h1 := one_le_house hP.admissible
  have hpos : 0 < house P ^ P.natDegree := pow_pos (by linarith) _
  have h := Real.log_lt_log hpos (hB.trans plastic_rpow_lt_exp_certL0)
  rwa [Real.log_pow, Real.log_exp] at h

theorem log_plastic_le_logMahler {P : ℤ[X]} (hP : NonReciprocalUnit P) :
    Real.log plastic ≤ logMahler P := by
  simpa only [Real.log_exp] using Real.log_le_log plastic_pos (smyth hP)

theorem logMahler_le_triangle_top {P : ℤ[X]} (hP : NonReciprocalUnit P)
    (hB : ¬ BoydIneq plastic P) :
    logMahler P ≤ certL0 * (1 - kIn P * (1 / (P.natDegree : ℝ))) := by
  have h1 := one_le_house hP.admissible
  have hx := logMahler_le_mul_log_house hP.admissible
  have hL := degree_mul_log_house_lt hP hB
  have hd : (0 : ℝ) < P.natDegree := by exact_mod_cast hP.admissible.natDegree_pos
  have hk : (kIn P : ℝ) ≤ P.natDegree := by exact_mod_cast kIn_le hP.admissible.monic
  have hlog : 0 ≤ Real.log (house P) := Real.log_nonneg h1
  have e : certL0 * (1 - kIn P * (1 / (P.natDegree : ℝ))) =
      ((P.natDegree : ℝ) - kIn P) * (certL0 / P.natDegree) := by
    field_simp
  have hτ : Real.log (house P) ≤ certL0 / P.natDegree := by
    rw [le_div_iff₀ hd]; linarith
  rw [e]
  exact hx.trans (mul_le_mul_of_nonneg_left hτ (by linarith))

theorem phase_triangle {P : ℤ[X]} (hP : NonReciprocalUnit P) (hB : ¬ BoydIneq plastic P) :
    Real.log plastic ≤ logMahler P ∧
      logMahler P ≤ certL0 * (1 - kIn P * (1 / (P.natDegree : ℝ))) :=
  ⟨log_plastic_le_logMahler hP, logMahler_le_triangle_top hP hB⟩

theorem log_plastic_le_triangle_top {P : ℤ[X]} (hP : NonReciprocalUnit P)
    (hB : ¬ BoydIneq plastic P) :
    Real.log plastic ≤ certL0 * (1 - kIn P * (1 / (P.natDegree : ℝ))) :=
  (phase_triangle hP hB).1.trans (phase_triangle hP hB).2

end

end BoydClean
