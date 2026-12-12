-- Vendored from github.com/mlgraham/lean-eval-dimitrov-submission, commit 661e66a9 (2026-08-27),
-- file dimitrov/Submission/KLPotential.lean. Apache License 2.0 (see LICENSE in this folder).
-- Changes: import paths Submission.* -> Vendor.MlgrahamDimitrov.*; port fixes for Lean 4.36 are marked PORT.
import Vendor.MlgrahamDimitrov.PotBound
import Vendor.MlgrahamDimitrov.KonyaginLev

/-!
# Konyagin–Lev, in potential form

The Konyagin–Lev bound says that for weights summing to the number of points there is a point of the
circle where the weighted product is at least `2`. Rescaling to the normalisation used here — weights
summing to `2` — it says that **somewhere on the circle the potential is at least `(2/n)·log 2`**,
i.e. the product is at least `4^{1/n}`.

That is the only place the constant `4` enters, and it enters with no slack: at equally spaced points
with equal weights the bound is an equality.
-/

open Complex Real

namespace LeanEval.LogPotential

/-- **Somewhere on the circle the potential reaches `(2/n)·log 2`.** -/
theorem exists_pot_ge {n : ℕ} (hn : 0 < n) (p x : Fin n → ℝ) (hp : ∀ j, 0 < p j)
    (hsum : ∑ j, p j = 2) :
    ∃ t : ℝ, (∀ j, Real.sin ((t - x j) / 2) ≠ 0) ∧ (2 / (n : ℝ)) * Real.log 2 ≤ pot p x t := by
  classical
  have hn0 : (n : ℝ) ≠ 0 := Nat.cast_ne_zero.2 hn.ne'
  have hnpos : (0 : ℝ) < n := Nat.cast_pos.2 hn
  set zs : Fin n → ℂ := fun j => Complex.exp ((x j : ℂ) * I) with hzs
  set q : Fin n → ℝ := fun j => (n : ℝ) / 2 * p j with hq
  have hnorm : ∀ j, ‖zs j‖ = 1 := by
    intro j
    simp [hzs, Complex.norm_exp]
  have hqpos : ∀ j, 0 < q j := fun j => by
    have := hp j
    positivity
  have hqsum : ∑ j, q j = (n : ℝ) := by
    rw [hq]
    simp only []
    rw [← Finset.mul_sum, hsum]
    field_simp
  obtain ⟨z, hz1, hz2⟩ :=
    KonyaginLev.konyagin_lev_conjecture (n := n) (zs := zs) (p := q) hn hnorm
      (fun j => (hqpos j).le) hqsum
  -- the maximising point is `e^{it}`
  set t : ℝ := Complex.arg z with ht
  have hzt : z = Complex.exp ((t : ℂ) * I) := by
    have := Complex.norm_mul_exp_arg_mul_I z
    rw [hz1] at this
    simpa using this.symm
  -- every factor is nonzero, so the logarithm of the product splits
  have hne : ∀ j, ‖z - zs j‖ ^ q j ≠ 0 := by
    intro j hj
    have : ∏ i, ‖z - zs i‖ ^ q i = 0 := Finset.prod_eq_zero (Finset.mem_univ j) hj
    rw [this] at hz2
    norm_num at hz2
  have hposn : ∀ j, 0 < ‖z - zs j‖ := by
    intro j
    rcases (norm_nonneg (z - zs j)).lt_or_eq with h | h
    · exact h
    · exact absurd (by rw [← h, Real.zero_rpow (hqpos j).ne']) (hne j)
  have hlog : Real.log (∏ j, ‖z - zs j‖ ^ q j) = ∑ j, q j * Real.log ‖z - zs j‖ := by
    rw [Real.log_prod (fun j _ => hne j)]
    exact Finset.sum_congr rfl fun j _ => Real.log_rpow (hposn j) _
  have hge : Real.log 2 ≤ ∑ j, q j * Real.log ‖z - zs j‖ := by
    rw [← hlog]
    exact Real.log_le_log (by norm_num) hz2
  have hpot : ∑ j, q j * Real.log ‖z - zs j‖ = (n : ℝ) / 2 * pot p x t := by
    rw [pot_eq, Finset.mul_sum]
    refine Finset.sum_congr rfl fun j _ => ?_
    rw [hq, hzs]
    simp only []
    rw [← hzt]
    ring
  have hnondeg : ∀ j, Real.sin ((t - x j) / 2) ≠ 0 := by
    intro j hj
    have hchord : ‖z - zs j‖ = |2 * Real.sin ((t - x j) / 2)| := by
      rw [hzs, hzt]
      exact norm_exp_sub_exp _ _
    have hp0 := hposn j
    rw [hchord, hj] at hp0
    simp at hp0
  refine ⟨t, hnondeg, ?_⟩
  rw [hpot] at hge
  rw [div_mul_eq_mul_div, div_le_iff₀ hnpos]
  nlinarith [hge, hnpos]

end LeanEval.LogPotential
