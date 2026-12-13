import GodelMonodromy.BoydClean.Basic.Roots
import GodelMonodromy.BoydClean.Basic.Theta
import Mathlib.RingTheory.Polynomial.Cyclotomic.Roots
import Mathlib.Analysis.SpecialFunctions.Pow.Complex

namespace BoydClean

open Polynomial

noncomputable section

def FamilyMember (T : ℤ[X]) (d : ℕ) : Prop :=
  ∃ k : ℕ, ∃ s : ℤ, 3 * k = d ∧ 0 < k ∧ s ^ 2 = 1 ∧ T = X ^ (3 * k) + C s * X ^ (2 * k) - C s

theorem eq_cyclotomic_of_dvd {T : ℤ[X]} (hm : T.Monic) (hirr : Irreducible T) {M : ℕ} (hM : 0 < M)
    (h : T ∣ X ^ M - 1) : ∃ i, T = cyclotomic i ℤ := by
  rw [← prod_cyclotomic_eq_X_pow_sub_one hM ℤ] at h
  obtain ⟨i, hi, hdi⟩ := (Prime.dvd_finsetProd_iff hirr.prime _).mp h
  have hi0 : 0 < i := Nat.pos_of_mem_divisors hi
  have hirr' := cyclotomic.irreducible hi0
  have hass : Associated T (cyclotomic i ℤ) :=
    associated_of_dvd_dvd hdi (hirr.dvd_symm hirr' hdi)
  exact ⟨i, eq_of_monic_of_associated hm (cyclotomic.monic i ℤ) hass⟩

theorem not_dvd_X_pow_sub_one {P : ℤ[X]} (hP : Admissible P) {M : ℕ} (hM : 0 < M)
    (h : P ∣ X ^ M - 1) : False := by
  obtain ⟨i, hi⟩ := eq_cyclotomic_of_dvd hP.monic hP.irred hM h
  exact hP.noncyc i hi

theorem cubic_root : ∃ α : ℂ, α ^ 3 + α ^ 2 - 1 = 0 ∧ ‖α‖ ^ 2 = plastic := by
  set θ := plastic
  have hθ := plastic_cube
  have h1 := plastic_gt_one
  have h3 := plastic_lt_three
  have hD : 0 ≤ 4 * θ - θ ^ 4 := by nlinarith
  set w := Real.sqrt (4 * θ - θ ^ 4) with hw
  have hw2 : w ^ 2 = 4 * θ - θ ^ 4 := Real.sq_sqrt hD
  set α : ℂ := ⟨-θ ^ 2 / 2, w / 2⟩ with hα
  have hq : α ^ 2 + (θ : ℂ) ^ 2 * α + θ = 0 := by
    apply Complex.ext
    · simp only [hα, pow_two, Complex.add_re, Complex.mul_re, Complex.mul_im,
        Complex.ofReal_re, Complex.ofReal_im, Complex.zero_re]
      linear_combination (-1 / 4 : ℝ) * hw2
    · simp only [hα, pow_two, Complex.add_im, Complex.mul_re, Complex.mul_im,
        Complex.ofReal_re, Complex.ofReal_im, Complex.zero_im]
      ring
  have hθc : (θ : ℂ) ^ 3 = θ + 1 := by exact_mod_cast hθ
  refine ⟨α, ?_, ?_⟩
  · linear_combination (α + 1 - (θ : ℂ) ^ 2) * hq + ((θ : ℂ) * α + 1) * hθc
  · rw [← Complex.normSq_eq_norm_sq, Complex.normSq_apply]
    simp only [hα]
    nlinarith [hw2]

theorem fam_root {k : ℕ} (hk : 0 < k) {s : ℂ} (hs : s ^ 2 = 1) :
    ∃ β : ℂ, β ^ (3 * k) + s * β ^ (2 * k) - s = 0 ∧ ‖β‖ ^ (3 * k) = plastic ^ ((3 : ℝ) / 2) := by
  obtain ⟨α, hα, hn⟩ := cubic_root
  set β : ℂ := (s * α) ^ ((k : ℂ)⁻¹)
  have hβ : β ^ k = s * α := Complex.cpow_nat_inv_pow _ hk.ne'
  have hsn : ‖s‖ = 1 := by
    have : ‖s‖ ^ 2 = 1 := by rw [← norm_pow, hs, norm_one]
    nlinarith [norm_nonneg s]
  refine ⟨β, ?_, ?_⟩
  · rw [show 3 * k = k * 3 by ring, show 2 * k = k * 2 by ring, pow_mul, pow_mul, hβ]
    linear_combination s * hα + s * (α ^ 3 + α ^ 2) * hs
  · have hθ0 : (0 : ℝ) ≤ plastic := plastic_pos.le
    have e : ‖β‖ ^ (3 * k) = ‖α‖ ^ 3 := by
      rw [show 3 * k = k * 3 by ring, pow_mul, ← norm_pow, hβ, norm_mul, hsn, one_mul]
    rw [e]
    have hsq : (‖α‖ ^ 3) ^ 2 = (plastic ^ ((3 : ℝ) / 2)) ^ 2 := by
      rw [rpow_three_halves_sq hθ0, ← hn]; ring
    exact (pow_left_inj₀ (by positivity) (Real.rpow_nonneg hθ0 _) two_ne_zero).mp hsq

theorem FamilyMember.exists_root {T : ℤ[X]} {d : ℕ} (h : FamilyMember T d) (hm : T.Monic) :
    ∃ β ∈ rts T, ‖β‖ ^ d = plastic ^ ((3 : ℝ) / 2) := by
  obtain ⟨k, s, h3k, hk, hs, hTf⟩ := h
  obtain ⟨β, hβ, hβn⟩ := fam_root hk (s := (s : ℂ)) (by exact_mod_cast hs)
  refine ⟨β, mem_aroots.mpr ⟨hm.ne_zero, ?_⟩, by rw [← h3k, hβn]⟩
  rw [hTf]
  simp
  linear_combination hβ

end

end BoydClean
