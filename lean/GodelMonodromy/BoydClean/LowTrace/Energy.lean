import GodelMonodromy.BoydClean.ScaledEnergy

namespace BoydClean.LowTrace

open scoped Polynomial

/-- A rational upper radius, using the cubic equation for the plastic number. -/
theorem rational_radius {P : ℤ[X]} {p q d : ℕ} (_hP : NonReciprocalUnit P)
    (hbad : ¬ BoydIneq plastic P) (hd : P.natDegree = d)
    (hq : 0 < q) (hp : q < p) (hpow : 23248 * q ^ (2*d) ≤ 10000 * p ^ (2*d)) :
    1 < (p : ℝ) / q ∧ ∀ a ∈ rts P, ‖a‖ < (p : ℝ) / q := by
  have hq' : 0 < (q : ℝ) := by exact_mod_cast hq
  have hR : 1 < (p : ℝ) / q := (one_lt_div hq').mpr (by exact_mod_cast hp)
  refine ⟨hR, ?_⟩
  intro a ha
  by_contra! h
  have hr : (23248 : ℝ) / 10000 ≤ ((p : ℝ) / q) ^ (2*d) := by
    rw [div_pow, div_le_div_iff₀ (by norm_num) (by positivity), mul_comm _ (10000 : ℝ)]
    exact_mod_cast hpow
  have ht : (plastic ^ ((3 : ℝ) / 2)) ^ 2 ≤ (‖a‖ ^ P.natDegree) ^ 2 := by
    rw [rpow_three_halves_sq plastic_pos.le, plastic_cube, hd, ← pow_mul']
    exact le_trans (by linarith [plastic_lt] : plastic + 1 ≤ (23248 : ℝ) / 10000)
      (hr.trans (pow_le_pow_left₀ (by positivity) h _))
  apply hbad
  exact ⟨a, ha, le_of_sq_le_sq ht (by positivity)⟩

private theorem floor_bound {x : ℤ} {u q : ℕ} (hq : 0 < q)
    (h : (x : ℝ) ≤ (u : ℝ) / q) : x ≤ ((u / q : ℕ) : ℤ) := by
  rw [Int.natCast_ediv, Int.le_ediv_iff_mul_le (by exact_mod_cast hq : (0 : ℤ) < q)]
  exact_mod_cast (le_div_iff₀ (by positivity : (0 : ℝ) < q)).mp h

/-- Round each trace weight down, then round the total budget down using
integrality. Only the budget uses the estimate `log R ≤ R - 1`. -/
theorem integer_energy {P : ℤ[X]} {p q d : ℕ} (hP : NonReciprocalUnit P)
    (hbad : ¬ BoydIneq plastic P) (hd : P.natDegree = d)
    (hq : 0 < q) (hp : q < p) (hpow : 23248 * q ^ (2*d) ≤ 10000 * p ^ (2*d))
    {s : ℕ → ℤ} (hs : ∀ n : ℕ, (s n : ℝ) = ((rts P).map (fun a => a ^ n)).sum.re)
    (j : ℕ) :
    ∑ n ∈ Finset.Icc 1 j, (↑(10^8 * q^(4*n) / (n * p^(4*n)) : ℕ) : ℤ) * s n ^ 2 ≤
      ↑(2*d^2*10^8*(p-q)/q : ℕ) := by
  obtain ⟨hR, ha⟩ := rational_radius hP hbad hd hq hp hpow
  have he := scaled_energy hP hR ha j
  rw [hd] at he
  apply floor_bound hq
  simp only [Int.cast_sum, Int.cast_mul, Int.cast_natCast, Int.cast_pow]
  refine le_trans ?_ ((mul_le_mul_of_nonneg_left he (by norm_num : (0 : ℝ) ≤ 10^8)).trans ?_)
  · rw [Finset.mul_sum]
    refine Finset.sum_le_sum fun n hn => ?_
    rw [← hs n]
    refine le_trans (mul_le_mul_of_nonneg_right Nat.cast_div_le (sq_nonneg _)) ?_
    push_cast
    rw [pow_mul' (q : ℝ), pow_mul' (p : ℝ)]
    simp only [div_pow]
    simp only [div_eq_mul_inv, mul_inv_rev, inv_inv]
    exact le_of_eq (by ring)
  · have hl := Real.log_le_sub_one_of_pos (show 0 < (p : ℝ) / q by linarith)
    refine le_trans (mul_le_mul_of_nonneg_left
      (mul_le_mul_of_nonneg_left hl (by positivity : 0 ≤ 2 * (d : ℝ)^2)) (by positivity)) ?_
    rw [Nat.cast_mul, Nat.cast_sub hp.le]
    push_cast
    exact le_of_eq (by field_simp; ring)

end BoydClean.LowTrace
