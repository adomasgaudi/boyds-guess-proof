import Mathlib.Analysis.Complex.Polynomial.Basic

namespace BoydClean

open Polynomial Complex

theorem norm_radial_sub_le {ζ : ℂ} (hζ : ‖ζ‖ = 1) (θ : ℝ) {r r' : ℝ} (hr : 1 ≤ r) (hrr : r ≤ r') :
    ‖(r : ℂ) * exp (θ * I) - ζ‖ ≤ ‖(r' : ℂ) * exp (θ * I) - ζ‖ := by
  set e := exp (θ * I)
  have he : ‖e‖ = 1 := Complex.norm_exp_ofReal_mul_I θ
  have he0 : e ≠ 0 := Complex.exp_ne_zero _
  set ξ := ζ * e⁻¹
  have hξ : ‖ξ‖ = 1 := by rw [norm_mul, norm_inv, he, hζ]; simp
  have key : ∀ s : ℝ, ‖(s : ℂ) * e - ζ‖ = ‖(s : ℂ) - ξ‖ := by
    intro s
    have : (s : ℂ) * e - ζ = ((s : ℂ) - ξ) * e := by simp only [ξ]; field_simp
    rw [this, norm_mul, he, mul_one]
  rw [key, key]
  have hsq : ∀ s : ℝ, ‖(s : ℂ) - ξ‖ ^ 2 = s ^ 2 - 2 * s * ξ.re + 1 := by
    intro s
    have h1 : ξ.re ^ 2 + ξ.im ^ 2 = 1 := by
      have := congrArg (· ^ 2) hξ
      simp only [one_pow] at this
      rw [Complex.sq_norm, Complex.normSq_apply] at this
      nlinarith
    rw [Complex.sq_norm, Complex.normSq_apply]
    simp only [Complex.sub_re, Complex.sub_im, Complex.ofReal_re, Complex.ofReal_im]
    nlinarith
  have hre : ξ.re ≤ 1 := by
    have := Complex.re_le_norm ξ; rw [hξ] at this; exact this
  apply le_of_sq_le_sq _ (norm_nonneg _)
  rw [hsq, hsq]
  nlinarith

theorem norm_eval_radial_mono {F : ℂ[X]} (hroots : ∀ z ∈ F.roots, ‖z‖ = 1) (θ : ℝ) {r r' : ℝ}
    (hr : 1 ≤ r) (hrr : r ≤ r') :
    ‖F.eval ((r : ℂ) * exp (θ * I))‖ ≤ ‖F.eval ((r' : ℂ) * exp (θ * I))‖ := by
  have hs : F.Splits := IsAlgClosed.splits _
  have hF := C_leadingCoeff_mul_prod_multiset_X_sub_C hs.natDegree_eq_card_roots.symm
  rw [← hF, eval_mul, eval_mul, eval_C, eval_C, eval_multiset_prod, eval_multiset_prod, norm_mul,
    norm_mul, Multiset.map_map, Multiset.map_map]
  apply mul_le_mul_of_nonneg_left _ (norm_nonneg _)
  have gen : ∀ s : Multiset ℂ, (∀ z ∈ s, ‖z‖ = 1) →
      ‖(s.map (fun ζ => ((r : ℂ) * exp (θ * I)) - ζ)).prod‖ ≤
        ‖(s.map (fun ζ => ((r' : ℂ) * exp (θ * I)) - ζ)).prod‖ := by
    intro s
    induction s using Multiset.induction_on with
    | empty => intro _; simp
    | cons a s ih =>
      intro hs
      simp only [Multiset.map_cons, Multiset.prod_cons, norm_mul]
      exact mul_le_mul (norm_radial_sub_le (hs a (Multiset.mem_cons_self a s)) θ hr hrr)
        (ih fun z hz => hs z (Multiset.mem_cons_of_mem hz)) (norm_nonneg _) (norm_nonneg _)
  have := gen F.roots hroots
  simpa [Function.comp] using this

end BoydClean
