-- Vendored from github.com/mlgraham/lean-eval-dimitrov-submission, commit 661e66a9 (2026-08-27),
-- file dimitrov/Submission/BoundaryProfile.lean. Apache License 2.0 (see LICENSE in this folder).
-- Changes: import paths Submission.* -> Vendor.MlgrahamDimitrov.*; port fixes for Lean 4.36 are marked PORT.
import Mathlib

/-!
# The boundary profile of `∏ (1 + z/zⱼ)^{pⱼ}`

fedja's argument reads the analytic function on the unit circle, where both its modulus and its
argument are elementary. The identity behind that is

  `1 + e^{iψ} = 2 cos(ψ/2) · e^{iψ/2}` ,

so on the circle each factor contributes `log (2|cos(ψ/2)|)` to the log-modulus and `ψ/2` to the
argument. Two consequences drive the proof:

* the argument is **piecewise linear in `θ` with slope `n/2`**, since the weights sum to `n` — this
  is the transplant;
* the log-modulus is a sum of terms `log (2 cos(ψ/2))`, each **concave** on `(−π, π)`, so the
  transplanted profile is log-concave and therefore unimodal — which is exactly the hypothesis
  `observation_sharp` needs.

This file establishes the identity and the concavity.
-/

open Complex Real Set

namespace LeanEval.BoundaryProfile

/-- **The half-angle identity.** -/
theorem one_add_exp (ψ : ℝ) :
    (1 : ℂ) + Complex.exp ((ψ : ℂ) * Complex.I)
      = 2 * (Real.cos (ψ / 2) : ℂ) * Complex.exp (((ψ / 2 : ℝ) : ℂ) * Complex.I) := by
  have hhalf : ((ψ : ℂ) * Complex.I) = ((ψ / 2 : ℝ) : ℂ) * Complex.I
      + ((ψ / 2 : ℝ) : ℂ) * Complex.I := by
    push_cast
    ring
  have h2cos : 2 * (Real.cos (ψ / 2) : ℂ)
      = Complex.exp (((ψ / 2 : ℝ) : ℂ) * Complex.I)
        + Complex.exp (-(((ψ / 2 : ℝ) : ℂ)) * Complex.I) := by
    rw [Complex.ofReal_cos]
    exact Complex.two_cos _
  have hmul : Complex.exp (((ψ / 2 : ℝ) : ℂ) * Complex.I)
      * Complex.exp (-(((ψ / 2 : ℝ) : ℂ)) * Complex.I) = 1 := by
    rw [← Complex.exp_add]
    convert Complex.exp_zero using 2
    ring
  rw [hhalf, Complex.exp_add, h2cos]
  linear_combination -hmul

theorem norm_one_add_exp (ψ : ℝ) :
    ‖(1 : ℂ) + Complex.exp ((ψ : ℂ) * Complex.I)‖ = 2 * |Real.cos (ψ / 2)| := by
  rw [one_add_exp, norm_mul, norm_mul, Complex.norm_exp_ofReal_mul_I, mul_one,
    Complex.norm_real, Real.norm_eq_abs]
  norm_num

/-! ### Concavity of the log-modulus -/

theorem cos_half_pos {ψ : ℝ} (h : ψ ∈ Ioo (-π) π) : 0 < Real.cos (ψ / 2) := by
  refine Real.cos_pos_of_mem_Ioo ⟨?_, ?_⟩
  · linarith [h.1]
  · linarith [h.2]

theorem hasDerivAt_logCosHalf {ψ : ℝ} (h : ψ ∈ Ioo (-π) π) :
    HasDerivAt (fun x => Real.log (2 * Real.cos (x / 2)))
      (-(Real.tan (ψ / 2)) / 2) ψ := by
  have hpos : 0 < Real.cos (ψ / 2) := cos_half_pos h
  have h1 : HasDerivAt (fun x : ℝ => x / 2) (1 / 2) ψ := by
    simpa using (hasDerivAt_id ψ).div_const 2
  have h2 : HasDerivAt (fun x : ℝ => Real.cos (x / 2)) (-Real.sin (ψ / 2) * (1 / 2)) ψ := h1.cos
  have h3 : HasDerivAt (fun x : ℝ => 2 * Real.cos (x / 2))
      (2 * (-Real.sin (ψ / 2) * (1 / 2))) ψ := h2.const_mul 2
  have h4 := h3.log (by positivity)
  refine h4.congr_deriv ?_
  rw [Real.tan_eq_sin_div_cos]
  field_simp

theorem deriv_logCosHalf {ψ : ℝ} (h : ψ ∈ Ioo (-π) π) :
    deriv (fun x => Real.log (2 * Real.cos (x / 2))) ψ = -(Real.tan (ψ / 2)) / 2 :=
  (hasDerivAt_logCosHalf h).deriv

theorem hasDerivAt_negTanHalf {ψ : ℝ} (h : ψ ∈ Ioo (-π) π) :
    HasDerivAt (fun x => -(Real.tan (x / 2)) / 2)
      (-(1 / (4 * Real.cos (ψ / 2) ^ 2))) ψ := by
  have hpos : 0 < Real.cos (ψ / 2) := cos_half_pos h
  have h1 : HasDerivAt (fun x : ℝ => x / 2) (1 / 2) ψ := by
    simpa using (hasDerivAt_id ψ).div_const 2
  have h2' : HasDerivAt (Real.tan ∘ fun x : ℝ => x / 2)
      (1 / Real.cos (ψ / 2) ^ 2 * (1 / 2)) ψ :=
    (Real.hasDerivAt_tan (ne_of_gt hpos)).comp ψ h1
  have h2 : HasDerivAt (fun x : ℝ => Real.tan (x / 2))
      (1 / Real.cos (ψ / 2) ^ 2 * (1 / 2)) ψ := h2'
  have h3 := (h2.neg).div_const 2
  refine h3.congr_deriv ?_
  field_simp
  ring

/-- **The log-modulus of a boundary factor is concave.** This is why the transplanted profile is
log-concave, hence unimodal — the hypothesis `observation_sharp` needs. -/
theorem strictConcaveOn_logCosHalf :
    StrictConcaveOn ℝ (Ioo (-π) π) (fun ψ => Real.log (2 * Real.cos (ψ / 2))) := by
  refine strictConcaveOn_of_deriv2_neg (convex_Ioo _ _) ?_ fun ψ hψ => ?_
  · refine ContinuousOn.log (by fun_prop) fun ψ hψ => ?_
    have := cos_half_pos hψ
    positivity
  · rw [interior_Ioo] at hψ
    have hpos : 0 < Real.cos (ψ / 2) := cos_half_pos hψ
    have heq : Set.EqOn (deriv fun x => Real.log (2 * Real.cos (x / 2)))
        (fun x => -(Real.tan (x / 2)) / 2) (Ioo (-π) π) := fun x hx => deriv_logCosHalf hx
    have h2 : deriv^[2] (fun x => Real.log (2 * Real.cos (x / 2))) ψ
        = -(1 / (4 * Real.cos (ψ / 2) ^ 2)) := by
      simp only [Function.iterate_succ, Function.iterate_zero, Function.comp_apply, id_eq]
      have hev : (deriv fun x => Real.log (2 * Real.cos (x / 2)))
          =ᶠ[nhds ψ] (fun x => -(Real.tan (x / 2)) / 2) :=
        Filter.eventuallyEq_of_mem (isOpen_Ioo.mem_nhds hψ) heq
      rw [hev.deriv_eq]
      exact (hasDerivAt_negTanHalf hψ).deriv
    rw [h2]
    have hp : (0 : ℝ) < 1 / (4 * Real.cos (ψ / 2) ^ 2) := by positivity
    linarith

theorem concaveOn_logCosHalf :
    ConcaveOn ℝ (Ioo (-π) π) (fun ψ => Real.log (2 * Real.cos (ψ / 2))) :=
  strictConcaveOn_logCosHalf.concaveOn

/-! ### From log-concavity to the hypothesis of `observation_sharp`

`observation_sharp` asks for the super-level sets to be **open intervals with named endpoints**.
Log-concavity gives convexity of those sets; continuity gives openness; the support gives
boundedness. In `ℝ` that is enough.
-/

theorem eq_Ioo_of_isOpen_convex_bounded {S : Set ℝ} (hopen : IsOpen S) (hconv : Convex ℝ S)
    (hbdd : Bornology.IsBounded S) : ∃ a b : ℝ, S = Ioo a b ∧ (S.Nonempty → a = sInf S ∧ b = sSup S) := by
  rcases S.eq_empty_or_nonempty with rfl | hne
  · exact ⟨0, 0, by simp, fun h => absurd h (by simp)⟩
  have hbb : BddBelow S := hbdd.bddBelow
  have hba : BddAbove S := hbdd.bddAbove
  set a := sInf S with ha
  set b := sSup S with hb
  refine ⟨a, b, ?_, fun _ => ⟨rfl, rfl⟩⟩
  have hord : S.OrdConnected := hconv.ordConnected
  ext x
  simp only [Set.mem_Ioo]
  constructor
  · intro hx
    refine ⟨?_, ?_⟩
    · rcases eq_or_lt_of_le (csInf_le hbb hx) with heq | hlt
      · exfalso
        obtain ⟨ε, hε, hball⟩ := Metric.isOpen_iff.mp hopen x hx
        have hmem : x - ε / 2 ∈ S := by
          refine hball ?_
          simp only [Metric.mem_ball, Real.dist_eq]
          rw [abs_of_nonpos (by linarith)]
          linarith
        have := csInf_le hbb hmem
        rw [← heq] at this
        linarith
      · exact hlt
    · rcases eq_or_lt_of_le (le_csSup hba hx) with heq | hlt
      · exfalso
        obtain ⟨ε, hε, hball⟩ := Metric.isOpen_iff.mp hopen x hx
        have hmem : x + ε / 2 ∈ S := by
          refine hball ?_
          simp only [Metric.mem_ball, Real.dist_eq]
          rw [abs_of_nonneg (by linarith)]
          linarith
        have := le_csSup hba hmem
        rw [heq] at this
        linarith
      · exact hlt
  · rintro ⟨h1, h2⟩
    have hex1 : ∃ p ∈ S, p < x := by
      by_contra hcon
      push_neg at hcon
      have hle : x ≤ a := le_csInf hne fun y hy => hcon y hy
      linarith
    have hex2 : ∃ q ∈ S, x < q := by
      by_contra hcon
      push_neg at hcon
      have hle : b ≤ x := csSup_le hne fun y hy => hcon y hy
      linarith
    obtain ⟨p, hpS, hpx⟩ := hex1
    obtain ⟨q, hqS, hxq⟩ := hex2
    exact hord.out hpS hqS ⟨hpx.le, hxq.le⟩

/-- The hypothesis `observation_sharp` wants, from continuity, support, and quasi-concavity. -/
theorem level_set_Ioo {u : ℝ → ℝ} {A B : ℝ} (hAB : A ≤ B) (hcont : Continuous u)
    (hsupp : ∀ t, t ∉ Icc A B → u t = 0)
    (hquasi : ∀ s : ℝ, Convex ℝ {t | s < u t})
    {s : ℝ} (hs : 0 < s) :
    ∃ a b : ℝ, {t | s < u t} = Ioo a b ∧ A ≤ a ∧ a ≤ b ∧ b ≤ B := by
  set S := {t | s < u t} with hS
  have hsub : S ⊆ Icc A B := by
    intro t ht
    by_contra hcon
    rw [hS, Set.mem_setOf_eq, hsupp t hcon] at ht
    linarith
  have hopen : IsOpen S := isOpen_lt continuous_const hcont
  have hbdd : Bornology.IsBounded S := (Metric.isBounded_Icc A B).subset hsub
  obtain ⟨a, b, hab, hend⟩ := eq_Ioo_of_isOpen_convex_bounded hopen (hquasi s) hbdd
  rcases S.eq_empty_or_nonempty with hempty | hne
  · refine ⟨A, A, ?_, le_rfl, le_rfl, hAB⟩
    rw [hempty, Set.Ioo_self]
  · obtain ⟨hA, hB⟩ := hend hne
    obtain ⟨x, hx⟩ := id hne
    refine ⟨a, b, hab, ?_, ?_, ?_⟩
    · rw [hA]
      exact le_csInf hne fun y hy => (hsub hy).1
    · rw [hA, hB]
      exact le_trans (csInf_le hbdd.bddBelow hx) (le_csSup hbdd.bddAbove hx)
    · rw [hB]
      exact csSup_le hne fun y hy => (hsub hy).2

end LeanEval.BoundaryProfile
