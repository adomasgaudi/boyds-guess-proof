import Mathlib

/-!
# T4: a continuous argument of a polynomial on the unit circle, and the IVT root count (AI-only, unrefereed)

Lean team member T4, 12 Dec 2026.  New file; edits nothing.  Mathlib only.

* `prod_lift`: for a finite multiset `R` of complex numbers off the unit circle,
  `∏_{β ∈ R} (e^{it} - β) = e^{ikt} · K · exp(h(t))` with `k = #{β ∈ R : |β| < 1}`, a constant `K` and a
  continuous `h` with `h(2π) = h(0)` (sum of principal logarithms of `1 - β e^{-it}` (inside roots) and of
  `1 - e^{it}/β` (outside roots), each continuous because its argument has positive real part).
* `arg_lift`: hence `∏ (e^{it} - β) = ρ(t) e^{i A(t)}` with `ρ` real, `A` continuous, `A(2π) = A(0) + 2πk`.
* `ivt_count`: a continuous `ψ` on `[0, 2π]` with `ψ(2π) = ψ(0) + 2πN` takes a value in `2πℤ` at `|N|` distinct
  points of `[0, 2π)`.
-/

namespace BoydTeam.T4

open Complex

noncomputable section

/-- `e^{it}`. -/
def ei (t : ℝ) : ℂ := Complex.exp (t * I)

theorem norm_ei (t : ℝ) : ‖ei t‖ = 1 := by
  rw [ei, Complex.norm_exp_ofReal_mul_I]

theorem ei_ne (t : ℝ) : ei t ≠ 0 := Complex.exp_ne_zero _

theorem ei_two_pi : ei (2 * Real.pi) = 1 := by
  rw [ei]; push_cast; exact Complex.exp_two_pi_mul_I

theorem ei_zero : ei 0 = 1 := by simp [ei]

theorem continuous_ei : Continuous ei := by
  unfold ei; fun_prop

/-- The logarithmic factor of `e^{it} - β`. -/
def gfac (β : ℂ) (t : ℝ) : ℂ :=
  if ‖β‖ < 1 then Complex.log (1 + -(β * (ei t)⁻¹)) else Complex.log (1 + -(ei t * β⁻¹))

theorem norm_in {β : ℂ} (h : ‖β‖ < 1) (t : ℝ) : ‖-(β * (ei t)⁻¹)‖ < 1 := by
  rw [norm_neg, norm_mul, norm_inv, norm_ei, inv_one, mul_one]; exact h

theorem norm_out {β : ℂ} (h1 : ‖β‖ ≠ 1) (h : ¬ ‖β‖ < 1) (t : ℝ) : ‖-(ei t * β⁻¹)‖ < 1 := by
  have hb : 1 < ‖β‖ := lt_of_le_of_ne (not_lt.mp h) (Ne.symm h1)
  rw [norm_neg, norm_mul, norm_inv, norm_ei, one_mul]
  exact inv_lt_one_of_one_lt₀ hb

theorem factor {β : ℂ} (hβ : ‖β‖ ≠ 1) (t : ℝ) :
    ei t - β = (if ‖β‖ < 1 then ei t else -β) * Complex.exp (gfac β t) := by
  unfold gfac
  split_ifs with h
  · have hne : 1 + -(β * (ei t)⁻¹) ≠ 0 := by
      intro h0
      have : ‖-(β * (ei t)⁻¹)‖ = 1 := by
        rw [show -(β * (ei t)⁻¹) = -1 by linear_combination h0]; simp
      linarith [norm_in h t]
    rw [Complex.exp_log hne]
    field_simp [ei_ne t]
    ring
  · have hb : β ≠ 0 := by
      rintro rfl; simp at h
    have hne : 1 + -(ei t * β⁻¹) ≠ 0 := by
      intro h0
      have : ‖-(ei t * β⁻¹)‖ = 1 := by
        rw [show -(ei t * β⁻¹) = -1 by linear_combination h0]; simp
      linarith [norm_out hβ h t]
    rw [Complex.exp_log hne]
    field_simp
    ring

theorem gfac_cont {β : ℂ} (hβ : ‖β‖ ≠ 1) : Continuous (gfac β) := by
  have hc : Continuous ei := continuous_ei
  unfold gfac
  split_ifs with h
  · apply Continuous.clog
    · exact continuous_const.add ((continuous_const.mul (hc.inv₀ ei_ne)).neg)
    · intro t; exact mem_slitPlane_of_norm_lt_one (norm_in h t)
  · apply Continuous.clog
    · exact continuous_const.add ((hc.mul continuous_const).neg)
    · intro t; exact mem_slitPlane_of_norm_lt_one (norm_out hβ h t)

theorem gfac_periodic (β : ℂ) : gfac β (2 * Real.pi) = gfac β 0 := by
  simp only [gfac, ei_two_pi, ei_zero]

/-- **Continuous logarithm of `∏ (e^{it} - β)`.** -/
theorem prod_lift (R : Multiset ℂ) (hR : ∀ β ∈ R, ‖β‖ ≠ 1) :
    ∃ (K : ℂ) (h : ℝ → ℂ), Continuous h ∧ h (2 * Real.pi) = h 0 ∧
      ∀ t, (R.map (fun β => ei t - β)).prod =
        ei t ^ Multiset.card (R.filter (fun β => ‖β‖ < 1)) * K * Complex.exp (h t) := by
  induction R using Multiset.induction_on with
  | empty => exact ⟨1, fun _ => 0, continuous_const, rfl, fun t => by simp⟩
  | cons a R ih =>
    obtain ⟨K, h, hc, hp, he⟩ := ih (fun β hβ => hR β (Multiset.mem_cons_of_mem hβ))
    have ha : ‖a‖ ≠ 1 := hR a (Multiset.mem_cons_self a R)
    by_cases hin : ‖a‖ < 1
    · refine ⟨K, fun t => h t + gfac a t, hc.add (gfac_cont ha), by show h _ + gfac a _ = h 0 + gfac a 0; rw [hp, gfac_periodic], fun t => ?_⟩
      dsimp only
      rw [Multiset.map_cons, Multiset.prod_cons, he t, factor ha t, if_pos hin,
        Multiset.filter_cons_of_pos (p := fun β : ℂ => ‖β‖ < 1) R hin, Multiset.card_cons, pow_succ, Complex.exp_add]
      ring
    · refine ⟨-a * K, fun t => h t + gfac a t, hc.add (gfac_cont ha), by show h _ + gfac a _ = h 0 + gfac a 0; rw [hp, gfac_periodic],
        fun t => ?_⟩
      dsimp only
      rw [Multiset.map_cons, Multiset.prod_cons, he t, factor ha t, if_neg hin,
        Multiset.filter_cons_of_neg (p := fun β : ℂ => ‖β‖ < 1) R hin, Complex.exp_add]
      ring

/-- **Continuous argument.** `∏ (e^{it} - β) = ρ(t) e^{i A(t)}`, `ρ` real, `A` continuous,
`A(2π) = A(0) + 2π k`, `k` = number of `β` inside the unit circle. -/
theorem arg_lift (R : Multiset ℂ) (hR : ∀ β ∈ R, ‖β‖ ≠ 1) :
    ∃ (ρ A : ℝ → ℝ), Continuous A ∧
      A (2 * Real.pi) = A 0 + 2 * Real.pi * Multiset.card (R.filter (fun β => ‖β‖ < 1)) ∧
      ∀ t, (R.map (fun β => ei t - β)).prod = (ρ t : ℂ) * Complex.exp ((A t : ℂ) * I) := by
  obtain ⟨K, h, hc, hp, he⟩ := prod_lift R hR
  set k := Multiset.card (R.filter (fun β => ‖β‖ < 1))
  refine ⟨fun t => ‖K‖ * Real.exp (h t).re, fun t => k * t + Complex.arg K + (h t).im, ?_, ?_, ?_⟩
  · exact ((continuous_const.mul continuous_id).add continuous_const).add
      (Complex.continuous_im.comp hc)
  · simp only [hp]; ring
  · intro t
    rw [he t]
    have e1 : ei t ^ k = Complex.exp ((k * t : ℝ) * I) := by
      rw [ei, ← Complex.exp_nat_mul]; push_cast; ring_nf
    have e2 : K = (‖K‖ : ℂ) * Complex.exp ((Complex.arg K : ℂ) * I) :=
      (Complex.norm_mul_exp_arg_mul_I K).symm
    have e3 : Complex.exp (h t) = (Real.exp (h t).re : ℂ) * Complex.exp (((h t).im : ℂ) * I) := by
      rw [Complex.ofReal_exp, ← Complex.exp_add]
      congr 1
      exact (Complex.re_add_im (h t)).symm
    rw [e1, e3]
    conv_lhs => rw [e2]
    push_cast
    rw [show ((k : ℂ) * (t : ℂ) + (Complex.arg K : ℂ) + ((h t).im : ℂ)) * I
        = (k * t) * I + (Complex.arg K : ℂ) * I + ((h t).im : ℂ) * I by ring,
      Complex.exp_add, Complex.exp_add]
    ring

/-! ## The IVT count -/

/-- Increasing case: `N` distinct points of `[0, 2π)` where `ψ ∈ 2πℤ`. -/
theorem ivt_count_nat (ψ : ℝ → ℝ) (hψ : Continuous ψ) (N : ℕ)
    (hN : ψ (2 * Real.pi) = ψ 0 + 2 * Real.pi * N) :
    ∃ T : Finset ℝ, T.card = N ∧ ∀ t ∈ T, 0 ≤ t ∧ t < 2 * Real.pi ∧ ∃ n : ℤ, ψ t = 2 * Real.pi * n := by
  have hpi : 0 < 2 * Real.pi := by positivity
  set n0 : ℤ := ⌈ψ 0 / (2 * Real.pi)⌉
  have hn0a : ψ 0 ≤ 2 * Real.pi * n0 := by
    have := Int.le_ceil (ψ 0 / (2 * Real.pi))
    rw [div_le_iff₀ hpi] at this; linarith
  have hn0b : 2 * Real.pi * n0 < ψ 0 + 2 * Real.pi := by
    have := Int.ceil_lt_add_one (ψ 0 / (2 * Real.pi))
    rw [← sub_lt_iff_lt_add, sub_lt_iff_lt_add', ] at this
    have h2 : (n0 : ℝ) < ψ 0 / (2 * Real.pi) + 1 := by linarith
    have := mul_lt_mul_of_pos_left h2 hpi
    rw [mul_add, mul_div_cancel₀ _ hpi.ne'] at this; linarith
  -- target values y j = 2π (n0 + j), j < N
  have hex : ∀ j : ℕ, j < N → ∃ t, (0 ≤ t ∧ t < 2 * Real.pi) ∧ ψ t = 2 * Real.pi * (n0 + j) := by
    intro j hj
    have hj' : (j : ℝ) + 1 ≤ N := by exact_mod_cast hj
    have hlo : ψ 0 ≤ 2 * Real.pi * (n0 + j) := by
      have : (0 : ℝ) ≤ 2 * Real.pi * j := by positivity
      nlinarith
    have hhi : 2 * Real.pi * (n0 + j) < ψ (2 * Real.pi) := by
      rw [hN]; nlinarith
    obtain ⟨t, ht, hte⟩ := intermediate_value_Icc hpi.le hψ.continuousOn ⟨hlo, hhi.le⟩
    refine ⟨t, ⟨ht.1, lt_of_le_of_ne ht.2 ?_⟩, hte⟩
    rintro rfl; rw [hte] at hhi; exact lt_irrefl _ hhi
  choose! tf htf using hex
  refine ⟨(Finset.range N).image tf, ?_, ?_⟩
  · rw [Finset.card_image_of_injOn, Finset.card_range]
    intro i hi j hj hij
    simp only [Finset.coe_range, Set.mem_Iio] at hi hj
    have h1 := (htf i hi).2
    have h2 := (htf j hj).2
    rw [hij, h2] at h1
    have : ((n0 : ℝ) + j) = n0 + i := mul_left_cancel₀ hpi.ne' h1
    exact_mod_cast (by linarith : (j : ℝ) = i).symm
  · intro t ht
    obtain ⟨j, hj, rfl⟩ := Finset.mem_image.mp ht
    rw [Finset.mem_range] at hj
    exact ⟨(htf j hj).1.1, (htf j hj).1.2, n0 + j, by rw [(htf j hj).2]; push_cast; ring⟩

/-- **IVT count.** `ψ(2π) = ψ(0) + 2πN`, `N ∈ ℤ` ⟹ `|N|` distinct points of `[0, 2π)` with `ψ ∈ 2πℤ`. -/
theorem ivt_count (ψ : ℝ → ℝ) (hψ : Continuous ψ) (N : ℤ)
    (hN : ψ (2 * Real.pi) = ψ 0 + 2 * Real.pi * N) :
    ∃ T : Finset ℝ, T.card = N.natAbs ∧
      ∀ t ∈ T, 0 ≤ t ∧ t < 2 * Real.pi ∧ ∃ n : ℤ, ψ t = 2 * Real.pi * n := by
  rcases le_or_gt 0 N with h | h
  · apply ivt_count_nat ψ hψ N.natAbs
    rw [hN]; congr 2; rw [← Int.cast_natCast, Int.natAbs_of_nonneg h]
  · obtain ⟨T, hT, hT2⟩ := ivt_count_nat (fun t => -ψ t) hψ.neg N.natAbs (by
      show -ψ _ = -ψ 0 + _
      rw [hN]
      have : ((N.natAbs : ℕ) : ℝ) = -(N : ℝ) := by
        rw [← Int.cast_natCast, Int.ofNat_natAbs_of_nonpos h.le, Int.cast_neg]
      rw [this]; ring)
    refine ⟨T, hT, fun t ht => ?_⟩
    obtain ⟨a, b, n, hn⟩ := hT2 t ht
    exact ⟨a, b, -n, by push_cast; linarith⟩

/-- `t ↦ e^{it}` is injective on `[0, 2π)`. -/
theorem ei_injOn : Set.InjOn ei (Set.Ico 0 (2 * Real.pi)) := by
  intro s hs t ht hst
  obtain ⟨n, hn⟩ := Complex.exp_eq_exp_iff_exists_int.mp hst
  have hre : s = t + n * (2 * Real.pi) := by
    have := congrArg Complex.im hn
    simpa [Complex.mul_im] using this
  have h1 : (n : ℝ) * (2 * Real.pi) < 2 * Real.pi := by linarith [hs.2, ht.1]
  have h2 : -(2 * Real.pi) < (n : ℝ) * (2 * Real.pi) := by linarith [hs.1, ht.2]
  have hpi : 0 < 2 * Real.pi := by positivity
  have h3 : (n : ℝ) < 1 := by nlinarith
  have h4 : (-1 : ℝ) < n := by nlinarith
  have : n = 0 := by
    have a : n < 1 := by exact_mod_cast h3
    have b : -1 < n := by exact_mod_cast h4
    omega
  rw [hre, this]; simp

end

end BoydTeam.T4
