-- Vendored from github.com/mlgraham/lean-eval-dimitrov-submission, commit 661e66a9 (2026-08-27),
-- file dimitrov/Submission/Univalent.lean. Apache License 2.0 (see LICENSE in this folder).
-- Changes: import paths Submission.* -> Vendor.MlgrahamDimitrov.*; port fixes for Lean 4.36 are marked PORT.
import Mathlib
import Vendor.MlgrahamDimitrov.Starlike

/-!
# Univalence of the exterior map, without the argument principle

The classical proof that a starlike map is univalent runs through the argument principle. It does
not have to. Passing to the **logarithmic coordinate** turns the statement into
Noshiro–Warschawski, which is a one-line integral:

* `z = e^w` maps the convex half-plane `{Re w > 0}` onto `{|z| > 1}`, and `F(e^w) = exp (Ξ w)` for
  the explicit `Ξ w = w + logSum (e^{−w})`;
* `Ξ′(w) = 1 − u·Σⱼ pⱼ/(zⱼ + u)` at `u = e^{−w}`, so `Re Ξ′ > 0` — this is exactly `re_starlike`;
* a holomorphic function with `Re f′ > 0` on a **convex** set is injective, because
  `f(b) − f(a) = (b − a)·∫₀¹ f′(a + t(b−a)) dt` and the integral has positive real part;
* finally `Ξ(w + 2πik) = Ξ(w) + 2πik`, so `F(z₁) = F(z₂)` forces `Ξ(w₁) = Ξ(w₂ + 2πik)`, and
  injectivity of `Ξ` gives `w₁ = w₂ + 2πik`, i.e. `z₁ = z₂`.

The `2πi`-periodicity is the step that would otherwise be a winding-number computation: the
half-plane is invariant under `w ↦ w + 2πi`, so the ambiguity of the logarithm is absorbed into the
*domain* rather than into a branch.
-/

open Set Metric Complex Real MeasureTheory

namespace LeanEval.Univalent

open LeanEval.CircleProduct LeanEval.Starlike

/-- **Noshiro–Warschawski.** A holomorphic function whose derivative has positive real part on a
convex open set is injective there. -/
theorem injOn_of_re_deriv_pos {s : Set ℂ} (hs : IsOpen s) (hconv : Convex ℝ s)
    {f : ℂ → ℂ} (hf : DifferentiableOn ℂ f s) (hpos : ∀ z ∈ s, 0 < (deriv f z).re) :
    Set.InjOn f s := by
  intro a ha b hb hfab
  by_contra hne
  have hba : b - a ≠ 0 := sub_ne_zero.mpr (Ne.symm hne)
  -- the segment lies in `s`
  have hseg : ∀ t : ℝ, t ∈ Icc (0 : ℝ) 1 → a + (t : ℂ) * (b - a) ∈ s := by
    intro t ht
    have := hconv ha hb (by linarith [ht.1, ht.2] : (0:ℝ) ≤ 1 - t) ht.1 (by ring)
    have heq : (1 - t) • a + t • b = a + (t : ℂ) * (b - a) := by
      simp only [Complex.real_smul]
      push_cast
      ring
    rwa [heq] at this
  -- the path and its derivative
  have hpath : ∀ t : ℝ, t ∈ uIcc (0 : ℝ) 1 →
      HasDerivAt (fun r : ℝ => f (a + (r : ℂ) * (b - a)))
        ((b - a) * deriv f (a + (t : ℂ) * (b - a))) t := by
    intro t ht
    rw [uIcc_of_le (by norm_num : (0:ℝ) ≤ 1)] at ht
    have hmem := hseg t ht
    have hinner : HasDerivAt (fun r : ℝ => a + (r : ℂ) * (b - a)) (b - a) t := by
      have h1 : HasDerivAt (fun r : ℝ => (r : ℂ)) 1 t := Complex.ofRealCLM.hasDerivAt
      simpa using ((h1.mul_const (b - a)).const_add a)
    have houter : HasDerivAt f (deriv f (a + (t : ℂ) * (b - a))) (a + (t : ℂ) * (b - a)) :=
      (hf.differentiableAt (hs.mem_nhds hmem)).hasDerivAt
    exact houter.scomp t hinner
  -- continuity of the integrand
  have hderivc : ContinuousOn (deriv f) s := ((hf.analyticOnNhd hs).deriv).continuousOn
  have hcont : ContinuousOn (fun t : ℝ => deriv f (a + (t : ℂ) * (b - a))) (Icc (0 : ℝ) 1) := by
    refine hderivc.comp ?_ ?_
    · fun_prop
    · intro t ht
      exact hseg t ht
  have hsub : uIcc (0 : ℝ) 1 ⊆ Icc (0 : ℝ) 1 := by
    rw [uIcc_of_le (by norm_num : (0:ℝ) ≤ 1)]
  have hint : IntervalIntegrable (fun t : ℝ => deriv f (a + (t : ℂ) * (b - a))) volume 0 1 :=
    (hcont.mono hsub).intervalIntegrable
  have hint' : IntervalIntegrable
      (fun t : ℝ => (b - a) * deriv f (a + (t : ℂ) * (b - a))) volume 0 1 := hint.const_mul _
  -- the fundamental theorem of calculus along the segment
  have hftc := intervalIntegral.integral_eq_sub_of_hasDerivAt hpath hint'
  have hzero : (b - a) * (∫ t in (0:ℝ)..1, deriv f (a + (t : ℂ) * (b - a))) = 0 := by
    rw [← intervalIntegral.integral_const_mul, hftc]
    simp only [Complex.ofReal_one, one_mul, Complex.ofReal_zero, zero_mul, add_zero]
    rw [show a + (b - a) = b from by ring, hfab]
    ring
  have hIzero : (∫ t in (0:ℝ)..1, deriv f (a + (t : ℂ) * (b - a))) = 0 := by
    rcases mul_eq_zero.mp hzero with h | h
    · exact absurd h hba
    · exact h
  -- but the real part of the integral is positive
  have hre : ((∫ t in (0:ℝ)..1, deriv f (a + (t : ℂ) * (b - a))) : ℂ).re
      = ∫ t in (0:ℝ)..1, (deriv f (a + (t : ℂ) * (b - a))).re := by
    have h := Complex.reCLM.intervalIntegral_comp_comm hint
    simpa using h.symm
  have hposint : 0 < ∫ t in (0:ℝ)..1, (deriv f (a + (t : ℂ) * (b - a))).re := by
    refine intervalIntegral.intervalIntegral_pos_of_pos_on ?_ ?_ (by norm_num)
    · exact ((Complex.continuous_re.comp_continuousOn hcont).mono hsub).intervalIntegrable
    · intro t ht
      exact hpos _ (hseg t ⟨le_of_lt ht.1, le_of_lt ht.2⟩)
  rw [hIzero] at hre
  simp at hre
  linarith [hre ▸ hposint]

/-! ### The exterior map is univalent

`Ξ w = w + logSum (e^{−w})` on the right half-plane, which is convex and invariant under
`w ↦ w + 2πi`.
-/

variable {n : ℕ} {zs : Fin n → ℂ} {p : Fin n → ℝ}

/-- The right half-plane, the logarithmic picture of `{|z| > 1}`. -/
noncomputable def RHP : Set ℂ := {w : ℂ | 0 < w.re} -- PORT: marked noncomputable pre-emptively (Hedgehog.hedgehog needed it on 4.36)

theorem isOpen_RHP : IsOpen RHP := isOpen_lt continuous_const Complex.continuous_re

theorem convex_RHP : Convex ℝ RHP := by
  intro x hx y hy a b ha hb hab
  have hx' : 0 < x.re := hx
  have hy' : 0 < y.re := hy
  show 0 < (a • x + b • y).re
  simp only [Complex.add_re, Complex.real_smul, Complex.mul_re, Complex.ofReal_re,
    Complex.ofReal_im, zero_mul, sub_zero]
  rcases eq_or_lt_of_le ha with h | h
  · have hb1 : b = 1 := by linarith
    rw [← h, hb1, zero_mul, one_mul, zero_add]
    exact hy'
  · linarith [mul_pos h hx', mul_nonneg hb hy'.le]

theorem norm_exp_neg_lt_one {w : ℂ} (hw : w ∈ RHP) : ‖Complex.exp (-w)‖ < 1 := by
  rw [Complex.norm_exp, Complex.neg_re]
  have hre : 0 < w.re := hw
  calc Real.exp (-w.re) < Real.exp 0 := Real.exp_lt_exp.mpr (by linarith)
    _ = 1 := Real.exp_zero

theorem exp_neg_mem_ball {w : ℂ} (hw : w ∈ RHP) : Complex.exp (-w) ∈ ball (0 : ℂ) 1 := by
  simpa [mem_ball, dist_zero_right] using norm_exp_neg_lt_one hw

/-- The exterior map in logarithmic coordinates. -/
noncomputable def Xi (zs : Fin n → ℂ) (p : Fin n → ℝ) (w : ℂ) : ℂ :=
  w + logSum zs p (Complex.exp (-w))

theorem hasDerivAt_Xi (hzs : ∀ j, ‖zs j‖ = 1) {w : ℂ} (hw : w ∈ RHP) :
    HasDerivAt (Xi zs p)
      (1 - Complex.exp (-w) * ∑ j, (p j : ℂ) / (zs j + Complex.exp (-w))) w := by
  have hexpneg : HasDerivAt (fun v : ℂ => Complex.exp (-v)) (-Complex.exp (-w)) w := by
    have h := ((hasDerivAt_id w).neg).cexp
    simpa using h
  have hcomp := (hasDerivAt_logSum (p := p) hzs (exp_neg_mem_ball hw)).comp w hexpneg
  have hsum := (hasDerivAt_id w).add hcomp
  have hval : (1 : ℂ) + (∑ j, (p j : ℂ) / (zs j + Complex.exp (-w))) * (-Complex.exp (-w))
      = 1 - Complex.exp (-w) * ∑ j, (p j : ℂ) / (zs j + Complex.exp (-w)) := by ring
  rw [← hval]
  exact hsum

theorem re_deriv_Xi_pos (hzs : ∀ j, ‖zs j‖ = 1) (hp : ∀ j, 0 < p j) (hsum : ∑ j, p j = 2)
    {w : ℂ} (hw : w ∈ RHP) : 0 < (deriv (Xi zs p) w).re := by
  rw [(hasDerivAt_Xi (p := p) hzs hw).deriv, Complex.sub_re, Complex.one_re]
  have := re_logDeriv_lt_one (p := p) hzs hp hsum (norm_exp_neg_lt_one hw)
  linarith

/-- **`Ξ` is injective on the right half-plane** — Noshiro–Warschawski. -/
theorem injOn_Xi (hzs : ∀ j, ‖zs j‖ = 1) (hp : ∀ j, 0 < p j) (hsum : ∑ j, p j = 2) :
    Set.InjOn (Xi zs p) RHP := by
  refine injOn_of_re_deriv_pos isOpen_RHP convex_RHP ?_ ?_
  · exact fun w hw => (hasDerivAt_Xi (p := p) hzs hw).differentiableAt.differentiableWithinAt
  · exact fun w hw => re_deriv_Xi_pos hzs hp hsum hw

/-- `Ξ` shifts by `2πi` when its argument does — the half-plane absorbs the branch ambiguity. -/
theorem Xi_add_int_two_pi_I (zs : Fin n → ℂ) (p : Fin n → ℝ) (w : ℂ) (k : ℤ) :
    Xi zs p (w + (k : ℂ) * (2 * π * Complex.I))
      = Xi zs p w + (k : ℂ) * (2 * π * Complex.I) := by
  have hk1 : Complex.exp ((k : ℂ) * (2 * π * Complex.I)) = 1 :=
    Complex.exp_int_mul_two_pi_mul_I k
  have hexp : Complex.exp (-(w + (k : ℂ) * (2 * π * Complex.I))) = Complex.exp (-w) := by
    rw [neg_add, Complex.exp_add,
      show Complex.exp (-((k : ℂ) * (2 * π * Complex.I))) = 1 from by
        rw [Complex.exp_neg, hk1, inv_one], mul_one]
  rw [Xi, Xi, hexp]
  ring

/-- **The exterior map, in logarithmic coordinates.** -/
theorem ext_exp (w : ℂ) : Starlike.ext zs p (Complex.exp w) = Complex.exp (Xi zs p w) := by
  rw [Starlike.ext, Xi, Complex.exp_add, ← Complex.exp_neg, lift_eq_exp_logSum]

/-- **The exterior map is univalent.** -/
theorem injOn_ext (hzs : ∀ j, ‖zs j‖ = 1) (hp : ∀ j, 0 < p j) (hsum : ∑ j, p j = 2) :
    Set.InjOn (Starlike.ext zs p) {z : ℂ | 1 < ‖z‖} := by
  intro z₁ h₁ z₂ h₂ heq
  have hz₁ : (1 : ℝ) < ‖z₁‖ := h₁
  have hz₂ : (1 : ℝ) < ‖z₂‖ := h₂
  have hne₁ : z₁ ≠ 0 := by
    intro h
    rw [h, norm_zero] at hz₁
    linarith
  have hne₂ : z₂ ≠ 0 := by
    intro h
    rw [h, norm_zero] at hz₂
    linarith
  set w₁ := Complex.log z₁ with hw₁
  set w₂ := Complex.log z₂ with hw₂
  have he₁ : Complex.exp w₁ = z₁ := Complex.exp_log hne₁
  have he₂ : Complex.exp w₂ = z₂ := Complex.exp_log hne₂
  have hr₁ : w₁ ∈ RHP := by
    show 0 < w₁.re
    rw [hw₁, Complex.log_re]
    exact Real.log_pos hz₁
  have hr₂ : w₂ ∈ RHP := by
    show 0 < w₂.re
    rw [hw₂, Complex.log_re]
    exact Real.log_pos hz₂
  -- equal values means the logarithms differ by a multiple of `2πi`
  rw [← he₁, ← he₂, ext_exp, ext_exp] at heq
  obtain ⟨k, hk⟩ := Complex.exp_eq_exp_iff_exists_int.mp heq
  have hshift : Xi zs p w₁ = Xi zs p (w₂ + (k : ℂ) * (2 * π * Complex.I)) := by
    rw [Xi_add_int_two_pi_I]
    exact hk
  have hmem : w₂ + (k : ℂ) * (2 * π * Complex.I) ∈ RHP := by
    show 0 < (w₂ + (k : ℂ) * (2 * π * Complex.I)).re
    have : ((k : ℂ) * (2 * π * Complex.I)).re = 0 := by
      simp [Complex.mul_re]
    rw [Complex.add_re, this, add_zero]
    exact hr₂
  have hweq := injOn_Xi (p := p) hzs hp hsum hr₁ hmem hshift
  rw [← he₁, ← he₂, hweq, Complex.exp_add, Complex.exp_int_mul_two_pi_mul_I, mul_one]

end LeanEval.Univalent
