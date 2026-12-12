-- Vendored from github.com/mlgraham/lean-eval-dimitrov-submission, commit 661e66a9 (2026-08-27),
-- file dimitrov/Submission/PotBound.lean. Apache License 2.0 (see LICENSE in this folder).
-- Changes: import paths Submission.* -> Vendor.MlgrahamDimitrov.*; port fixes for Lean 4.36 are marked PORT.
import Vendor.MlgrahamDimitrov.LogPotential

/-!
# The potential is small on a short arc

Two elementary bounds on a single factor of the weighted product:

* every chord is at most the diameter, `‖e^{it} − e^{ix}‖ ≤ 2`;
* a chord is at most the arc it subtends, `‖e^{it} − e^{ix}‖ ≤ |t − x|`.

Together they say that a point close to one of the positions has small potential: the near factor
contributes `p_i log|t − x_i| → −∞` while the rest contribute at most `(2 − p_i) log 2`. This is the
quantitative form of "an arm on a short arc is short", and it is what confines a maximiser of the
minimum arm to a compact region away from the degenerate configurations.
-/

open Real

namespace LeanEval.LogPotential

/-- A chord is at most the diameter. -/
lemma log_term_le_log_two (t x : ℝ) :
    Real.log (2 * Real.sin ((t - x) / 2)) ≤ Real.log 2 := by
  rw [← Real.log_abs]
  have hle : |2 * Real.sin ((t - x) / 2)| ≤ 2 := by
    rw [abs_mul]
    have := Real.abs_sin_le_one ((t - x) / 2)
    simp only [abs_two]
    nlinarith [abs_nonneg (Real.sin ((t - x) / 2))]
  rcases eq_or_lt_of_le (abs_nonneg (2 * Real.sin ((t - x) / 2))) with h0 | hpos
  · rw [← h0]
    simpa using Real.log_nonneg (by norm_num : (1 : ℝ) ≤ 2)
  · exact Real.log_le_log hpos hle

/-- A chord is at most the arc it subtends. -/
lemma abs_two_sin_half_le (u : ℝ) : |2 * Real.sin (u / 2)| ≤ |u| := by
  rw [abs_mul, abs_two]
  have h1 : |Real.sin (u / 2)| ≤ |u / 2| := Real.abs_sin_le_abs
  have h2 : |u / 2| = |u| / 2 := by
    rw [abs_div]
    norm_num
  linarith [h2 ▸ h1]

/-- A chord is at most the arc it subtends. -/
lemma log_term_le_log_dist (t x : ℝ) :
    Real.log (2 * Real.sin ((t - x) / 2)) ≤ Real.log |t - x| := by
  rw [← Real.log_abs]
  have hle : |2 * Real.sin ((t - x) / 2)| ≤ |t - x| := by
    rw [abs_mul, abs_two]
    have h1 : |Real.sin ((t - x) / 2)| ≤ |(t - x) / 2| := Real.abs_sin_le_abs
    have h2 : |(t - x) / 2| = |t - x| / 2 := by
      rw [abs_div]
      norm_num
    linarith [h1, h2 ▸ h1]
  rcases eq_or_lt_of_le (abs_nonneg (2 * Real.sin ((t - x) / 2))) with h0 | hpos
  · -- the two points coincide on the circle: the difference is a multiple of `2π`
    rw [← h0]
    simp only [Real.log_zero]
    have hs : Real.sin ((t - x) / 2) = 0 := by
      have h1 := abs_eq_zero.mp h0.symm
      simpa using h1
    obtain ⟨k, hk⟩ := Real.sin_eq_zero_iff.mp hs
    rcases eq_or_ne k 0 with rfl | hk0
    · have hx : t = x := by
        push_cast at hk
        linarith
      simp [hx]
    · have hk1 : (1 : ℝ) ≤ |(k : ℝ)| := by
        have : (1 : ℤ) ≤ |k| := Int.one_le_abs (by simpa using hk0)
        have h2 : ((|k| : ℤ) : ℝ) = |(k : ℝ)| := by push_cast; ring
        exact_mod_cast h2 ▸ (by exact_mod_cast this : ((1 : ℤ) : ℝ) ≤ ((|k| : ℤ) : ℝ))
      have hd : t - x = 2 * ((k : ℝ) * π) := by linarith
      have : (1 : ℝ) ≤ |t - x| := by
        rw [hd, abs_mul, abs_mul, abs_of_nonneg (le_of_lt Real.pi_pos)]
        have := Real.pi_gt_three
        have h3 : |(2 : ℝ)| = 2 := by norm_num
        rw [h3]
        nlinarith [abs_nonneg ((k : ℝ))]
      exact Real.log_nonneg this
  · exact Real.log_le_log hpos hle

/-- **The potential near a position is small.** -/
theorem pot_le_of_near {n : ℕ} (p x : Fin n → ℝ) (hp : ∀ j, 0 ≤ p j) (hsum : ∑ j, p j = 2)
    (i : Fin n) (t : ℝ) :
    pot p x t ≤ p i * Real.log |t - x i| + (2 - p i) * Real.log 2 := by
  classical
  have hsplit : pot p x t
      = p i * Real.log (2 * Real.sin ((t - x i) / 2))
        + ∑ j ∈ Finset.univ.erase i, p j * Real.log (2 * Real.sin ((t - x j) / 2)) := by
    rw [pot, ← Finset.add_sum_erase _ _ (Finset.mem_univ i)]
  rw [hsplit]
  have h1 : p i * Real.log (2 * Real.sin ((t - x i) / 2)) ≤ p i * Real.log |t - x i| :=
    mul_le_mul_of_nonneg_left (log_term_le_log_dist t (x i)) (hp i)
  have h2 : ∑ j ∈ Finset.univ.erase i, p j * Real.log (2 * Real.sin ((t - x j) / 2))
      ≤ ∑ j ∈ Finset.univ.erase i, p j * Real.log 2 := by
    refine Finset.sum_le_sum fun j _ => ?_
    exact mul_le_mul_of_nonneg_left (log_term_le_log_two t (x j)) (hp j)
  have h3 : ∑ j ∈ Finset.univ.erase i, p j * Real.log 2 = (2 - p i) * Real.log 2 := by
    rw [← Finset.sum_mul]
    congr 1
    have := Finset.add_sum_erase (Finset.univ : Finset (Fin n)) p (Finset.mem_univ i)
    linarith [hsum, this]
  linarith [h1, h2, h3]

/-- **The potential is small wherever one chord is small.** -/
theorem pot_le_of_chord_le {n : ℕ} (p x : Fin n → ℝ) (hp : ∀ j, 0 ≤ p j) (hsum : ∑ j, p j = 2)
    (i : Fin n) (t : ℝ) {ε : ℝ} (hε : 0 < ε)
    (hne : Real.sin ((t - x i) / 2) ≠ 0)
    (hchord : |2 * Real.sin ((t - x i) / 2)| ≤ ε) :
    pot p x t ≤ p i * Real.log ε + (2 - p i) * Real.log 2 := by
  classical
  have hsplit : pot p x t
      = p i * Real.log (2 * Real.sin ((t - x i) / 2))
        + ∑ j ∈ Finset.univ.erase i, p j * Real.log (2 * Real.sin ((t - x j) / 2)) := by
    rw [pot, ← Finset.add_sum_erase _ _ (Finset.mem_univ i)]
  rw [hsplit]
  have h1 : p i * Real.log (2 * Real.sin ((t - x i) / 2)) ≤ p i * Real.log ε := by
    refine mul_le_mul_of_nonneg_left ?_ (hp i)
    rw [← Real.log_abs]
    have hpos : 0 < |2 * Real.sin ((t - x i) / 2)| := by
      rw [abs_pos]
      simpa using hne
    exact Real.log_le_log hpos hchord
  have h2 : ∑ j ∈ Finset.univ.erase i, p j * Real.log (2 * Real.sin ((t - x j) / 2))
      ≤ ∑ j ∈ Finset.univ.erase i, p j * Real.log 2 :=
    Finset.sum_le_sum fun j _ => mul_le_mul_of_nonneg_left (log_term_le_log_two t (x j)) (hp j)
  have h3 : ∑ j ∈ Finset.univ.erase i, p j * Real.log 2 = (2 - p i) * Real.log 2 := by
    rw [← Finset.sum_mul]
    congr 1
    have := Finset.add_sum_erase (Finset.univ : Finset (Fin n)) p (Finset.mem_univ i)
    linarith [hsum, this]
  linarith [h1, h2, h3]

/-- Chords are unchanged by a full turn. -/
lemma sin_half_sub_two_pi (u : ℝ) : |2 * Real.sin ((u - 2 * π) / 2)| = |2 * Real.sin (u / 2)| := by
  have : (u - 2 * π) / 2 = u / 2 - π := by ring
  rw [this, Real.sin_sub_pi]
  simp [abs_mul]

/-- **The potential has period `2π` in the evaluation point.** -/
theorem pot_period {n : ℕ} (p x : Fin n → ℝ) (t : ℝ) :
    pot p x (t + 2 * π) = pot p x t := by
  refine Finset.sum_congr rfl fun j _ => ?_
  congr 1
  have h : (t + 2 * π - x j) / 2 = (t - x j) / 2 + π := by ring
  rw [h, Real.sin_add_pi]
  rw [show 2 * -Real.sin ((t - x j) / 2) = -(2 * Real.sin ((t - x j) / 2)) by ring,
    Real.log_neg_eq_log]

/-- **Exponentiating the potential gives the weighted product of chords.** -/
theorem exp_pot_eq_prod {n : ℕ} (p x : Fin n → ℝ) (t : ℝ)
    (h : ∀ j, Real.sin ((t - x j) / 2) ≠ 0) :
    Real.exp (pot p x t) = ∏ j, (2 * |Real.sin ((t - x j) / 2)|) ^ (p j) := by
  rw [pot, Real.exp_sum]
  refine Finset.prod_congr rfl fun j _ => ?_
  have hpos : 0 < 2 * |Real.sin ((t - x j) / 2)| := by
    have : 0 < |Real.sin ((t - x j) / 2)| := abs_pos.2 (h j)
    linarith
  rw [Real.rpow_def_of_pos hpos, mul_comm]
  congr 2
  rw [← Real.log_abs (2 * Real.sin ((t - x j) / 2)), abs_mul, abs_two]

/-- **The potential has period `2π`**, in the form needed to normalise an angle. -/
theorem pot_add_int_two_pi {n : ℕ} (p x : Fin n → ℝ) (t : ℝ) (m : ℤ) :
    pot p x (t + m * (2 * π)) = pot p x t := by
  refine Finset.sum_congr rfl fun j _ => ?_
  congr 1
  have h : (t + m * (2 * π) - x j) / 2 = (t - x j) / 2 + m * π := by ring
  rw [h, Real.sin_add_int_mul_pi]
  rw [← Real.log_abs, ← Real.log_abs (2 * Real.sin ((t - x j) / 2))]
  congr 1
  rw [abs_mul, abs_mul, abs_mul]
  have : |((-1 : ℝ)) ^ m| = 1 := by
    rcases Int.even_or_odd m with he | ho
    · rw [he.neg_one_zpow]; norm_num
    · rw [ho.neg_one_zpow]; norm_num
  rw [this]
  ring

/-- **The potential is invariant under rotating positions and evaluation point together.** -/
theorem pot_rotate {n : ℕ} (p x : Fin n → ℝ) (t c : ℝ) :
    pot p (fun j => x j + c) (t + c) = pot p x t := by
  refine Finset.sum_congr rfl fun j _ => ?_
  simp only []
  rw [show t + c - (x j + c) = t - x j from by ring]

end LeanEval.LogPotential
