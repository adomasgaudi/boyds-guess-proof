import GodelMonodromy.BoydClean.Reciprocal.CapacityArc
import Mathlib.RingTheory.Polynomial.Dickson
import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp

/-! Capacity after the unscaled Joukowski map. A power pullback here is
implemented by a monic Dickson polynomial, so there is no factor of 2. -/
namespace BoydClean.Reciprocal
open Polynomial
noncomputable section

theorem dickson_degree (n : ℕ) :
    (dickson 1 (1 : ℂ) n).natDegree ≤ n ∧
    (dickson 1 (1 : ℂ) (n + 1)).Monic ∧ (dickson 1 (1 : ℂ) (n + 1)).natDegree = n + 1 := by
  induction n with
  | zero =>
    simp only [dickson_zero]
    norm_num
  | succ n ih =>
    obtain ⟨hl, hm, hd⟩ := ih
    refine ⟨hd.le, ?_⟩
    rw [dickson_add_two, C_1, one_mul]
    have he := natDegree_X_mul hm.ne_zero
    have hu : (dickson 1 (1 : ℂ) n).natDegree <
        (X * dickson 1 (1 : ℂ) (n + 1)).natDegree := by omega
    exact ⟨(monic_X.mul hm).sub_of_left (degree_lt_degree hu),
      (natDegree_sub_eq_left_of_natDegree_lt hu).trans (by omega)⟩

theorem capacityLE_joukowski_pow {E : Set ℂ} {n : ℕ} {r : ℝ} (hn : 0 < n)
    (h0 : 0 ∉ E) (hr : 0 ≤ r)
    (h : CapacityLE ((fun z : ℂ => z ^ n + (z ^ n)⁻¹) '' E) (r ^ n)) :
    CapacityLE ((fun z : ℂ => z + z⁻¹) '' E) r := by
  cases n with
  | zero => omega
  | succ m =>
    obtain ⟨_, hm, hd⟩ := dickson_degree m
    refine (capacityLE_preimage_monic (by rw [hd]; exact h) hr hm (hd.symm ▸ hn)).mono ?_ le_rfl
    rintro _ ⟨z, hz, rfl⟩
    have hz0 : z ≠ 0 := fun he => h0 (he ▸ hz)
    refine ⟨z, hz, ?_⟩
    rw [dickson_one_one_eval_add_inv z _ (mul_inv_cancel₀ hz0), inv_pow]

/-- A logarithmic slit from exp(-L) to exp(L) together with the unit arc
Re z ≥ b maps into [2b,2 cosh L]. The proof allows arbitrary subcuts. -/
theorem capacityLE_joukowski_slit_arc {E : Set ℂ} {b L : ℝ}
    (hb : b ≤ 1) (hE : ∀ z ∈ E, (‖z‖ = 1 ∧ b ≤ z.re) ∨
      ∃ x : ℝ, z = (Real.exp x : ℂ) ∧ |x| ≤ L) :
    CapacityLE ((fun z : ℂ => z + z⁻¹) '' E) ((Real.cosh L - b) / 2) := by
  have hc := Real.one_le_cosh L
  apply capacityLE_real_segment (c := Real.cosh L + b) (by linarith)
  rintro _ ⟨z, hz, rfl⟩
  rcases hE z hz with ⟨hu, hl⟩ | ⟨x, rfl, hx⟩
  · exact ⟨_, joukowski_unit hu, abs_le.mpr (by
      have := (Complex.re_le_norm z).trans_eq hu
      constructor <;> linarith)⟩
  · refine ⟨2 * Real.cosh x, ?_, ?_⟩
    · rw [Real.cosh_eq, Real.exp_neg]
      push_cast
      ring
    · have hcos := Real.cosh_le_cosh.mpr (hx.trans (le_abs_self L))
      exact abs_le.mpr (by constructor <;> linarith [Real.one_le_cosh x])

/-- The factorisation of the bound for a single slit and a centred arc.
Here a² = (1-b)/2 is the squared original arc capacity. -/
theorem capacityLE_joukowski_one {E : Set ℂ} {a L : ℝ}
    (hE : ∀ z ∈ E, (‖z‖ = 1 ∧ 1 - 2 * a ^ 2 ≤ z.re) ∨
      ∃ x : ℝ, z = (Real.exp x : ℂ) ∧ |x| ≤ L) :
    CapacityLE ((fun z : ℂ => z + z⁻¹) '' E)
      (Real.sinh (L / 2) ^ 2 + a ^ 2) := by
  refine (capacityLE_joukowski_slit_arc (b := 1 - 2 * a ^ 2) (by nlinarith [sq_nonneg a]) hE).mono
    (Set.Subset.refl _) ?_
  have h := Real.cosh_two_mul (L / 2)
  rw [show 2 * (L / 2) = L by ring, Real.cosh_sq] at h
  linarith

end
end BoydClean.Reciprocal
