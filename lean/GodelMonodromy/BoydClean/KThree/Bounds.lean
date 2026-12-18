import GodelMonodromy.BoydClean.Rows.CertRow.Region

namespace BoydClean.KThree
open Finset Real
noncomputable section

theorem certL0_val : certL0 = 0.421807 := by
  norm_num [certL0, certL0q]

theorem sinh_upper : 2 * sinh certL0 ≤ 0.869 := by
  have h : |certL0| ≤ 1 := by rw [certL0_val]; norm_num
  have h' : |-certL0| ≤ 1 := by rwa [abs_neg]
  have e := (abs_le.mp (Real.exp_bound h (n := 7) (by decide))).2
  have f := (abs_le.mp (Real.exp_bound h' (n := 7) (by decide))).1
  rw [Real.sinh_eq, certL0_val]
  norm_num [certL0_val, sum_range_succ, Nat.factorial] at e f
  linarith

theorem stretch {u : ℝ} (hu : 0 ≤ u) (ht : 91 * u ≤ 3) :
    exp (2 * certL0 * u) - 1 ≤ 0.8556 * u := by
  rw [certL0_val]
  set x : ℝ := 2 * 0.421807 * u
  have hx : 0 ≤ x := by unfold x; positivity
  have hx' : x ≤ 0.02782 := by unfold x; linarith
  have e := Real.exp_bound' hx (by linarith) (n := 3) (by decide)
  norm_num [sum_range_succ, Nat.factorial] at e
  have h2 := mul_le_mul_of_nonneg_right hx' hx
  have h3 := mul_le_mul_of_nonneg_right hx' (sq_nonneg x)
  nlinarith only [h2, h3, e, show x = 2 * 0.421807 * u from rfl, hu]

/-- Energy of the logarithmic errors at the house radius. -/
theorem error_energy {d : ℝ} (hd : 0 < d) {m : ℕ} (ht : 91 * (m : ℝ) ≤ 3 * d)
    (t : ℕ → ℝ)
    (he : ∑ i ∈ Icc 1 m, (t i)^2 / (i : ℝ) ≤ 2 * d ^ 2 * (certL0 / d)) :
    ∑ i ∈ Icc 1 m, ((exp (2 * certL0 * (i / d)) - 1) / i * t i)^2 ≤
      0.618 * (m / d) := by
  have hm : 0 ≤ (m : ℝ) := Nat.cast_nonneg _
  calc
    _ ≤ ∑ i ∈ Icc 1 m, ((0.8556 / d)^2 * m) * ((t i)^2 / (i : ℝ)) := by
      refine sum_le_sum fun i hi => ?_
      obtain ⟨hi1,him⟩ := mem_Icc.mp hi
      have hi0 : 0 < (i : ℝ) := by exact_mod_cast (show 0 < i from hi1)
      have him' : (i : ℝ) ≤ m := by exact_mod_cast him
      have hy : 0 ≤ 2 * certL0 * (i / d) := by have := certL0_pos; positivity
      have h := stretch (div_nonneg hi0.le hd.le) (by rw [← mul_div_assoc, div_le_iff₀ hd]; linarith)
      have ha : (exp (2 * certL0 * (i / d)) - 1) / i ≤ 0.8556 / d := by
        rw [div_le_iff₀ hi0]
        convert h using 1
        ring
      rw [mul_pow]
      calc
        _ ≤ (0.8556 / d)^2 * (t i)^2 := by
          exact mul_le_mul_of_nonneg_right (pow_le_pow_left₀
            (div_nonneg (sub_nonneg.mpr (Real.one_le_exp_iff.mpr hy)) hi0.le) ha 2) (sq_nonneg _)
        _ = ((0.8556 / d)^2 * i) * ((t i)^2 / (i : ℝ)) := by field_simp
        _ ≤ _ := mul_le_mul_of_nonneg_right
          (mul_le_mul_of_nonneg_left him' (sq_nonneg _)) (by positivity)
    _ = ((0.8556 / d)^2 * m) * (∑ i ∈ Icc 1 m, (t i)^2 / (i : ℝ)) := by rw [mul_sum]
    _ ≤ ((0.8556 / d)^2 * m) * (2 * d ^ 2 * (certL0 / d)) :=
      mul_le_mul_of_nonneg_left he (by positivity)
    _ ≤ _ := by rw [certL0_val]; field_simp; nlinarith

theorem impossible {u b z : ℝ} (hu : 0 ≤ u) (ht : 91 * u ≤ 3) (hz : 1 ≤ |z|)
    (hb : |b| ≤ 2 * Real.sinh certL0 / exp (certL0 * u))
    (he : (b - z)^2 ≤ 0.618 * u) : False := by
  have hf : 0.869 ≤ (0.869 - 0.361 * u) * (certL0 * u + 1) := by
    rw [certL0_val]
    nlinarith [mul_le_mul_of_nonneg_right ht hu]
  have hd : |b| ≤ 0.869 - 0.361 * u := by
    refine hb.trans ((div_le_iff₀ (exp_pos _)).mpr ?_)
    exact sinh_upper.trans (hf.trans (mul_le_mul_of_nonneg_left (Real.add_one_le_exp _)
      (by linarith)))
  have ht' := abs_sub b (b-z)
  rw [sub_sub_cancel] at ht'
  nlinarith [sq_abs (b - z), sq_nonneg (|b - z| - 0.1429)]

end
end BoydClean.KThree