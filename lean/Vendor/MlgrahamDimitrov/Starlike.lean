-- Vendored from github.com/mlgraham/lean-eval-dimitrov-submission, commit 661e66a9 (2026-08-27),
-- file dimitrov/Submission/Starlike.lean. Apache License 2.0 (see LICENSE in this folder).
-- Changes: import paths Submission.* -> Vendor.MlgrahamDimitrov.*; port fixes for Lean 4.36 are marked PORT.
import Mathlib
import Vendor.MlgrahamDimitrov.CircleProduct

/-!
# Starlikeness of the exterior map

Eremenko's map of the exterior of the disc onto the complement of a hedgehog is

  `F(z) = ∏ₖ ((z − zₖ)(z⁻¹ − z̄ₖ))^{rₖ}`,   `Σ rₖ = 1` ,

and on `|zₖ| = 1` that collapses — no branch cuts, no Laurent surgery — to

  `F(z) = z · ∏ₖ (1 − zₖ/z)^{2rₖ} = z · lift (−z̄ₖ) (2rₖ) (1/z)` ,

which is the tree's own `lift`, read at `1/z`. So the exterior map needs no new analytic object: it
is the disc lift in inverted coordinates, and `F(z)/z → 1` at `∞` — capacity `1` — is automatic.

What this file proves is the geometric input to univalence:

  `Re (z F′(z) / F(z)) > 0`  on `|z| > 1` ,

i.e. `F` is **starlike**. In disc coordinates `z F′/F = 1 − w L′(w)/L(w)`, so the statement is
`Re (w · Σⱼ pⱼ/(zⱼ + w)) < 1` for `‖w‖ < 1`, and it comes out of one elementary inequality,

  `Re (w/(z + w)) < 1/2`  ⟺  `1 < ‖z/w‖` ,

summed against `Σ pⱼ = 2`. The weight sum enters with **no slack**: the bound is exactly `Σpⱼ/2`,
so `Σ rₖ = 1` is what makes `F` starlike, and any larger total weight would not.
-/

open Set Metric Complex Finset Real

namespace LeanEval.Starlike

open LeanEval.CircleProduct

variable {n : ℕ} {zs : Fin n → ℂ} {p : Fin n → ℝ}

/-- The exponent of the lift. -/
noncomputable def logSum (zs : Fin n → ℂ) (p : Fin n → ℝ) (w : ℂ) : ℂ :=
  ∑ j, (p j : ℂ) * Complex.log (1 + w / zs j)

theorem lift_eq_exp_logSum (w : ℂ) :
    CircleProduct.lift zs p w = Complex.exp (logSum zs p w) := rfl

set_option maxHeartbeats 1600000 in -- PORT: timed out at 200000 on Lean 4.36
/-- The derivative of the exponent. -/
theorem hasDerivAt_logSum (hzs : ∀ j, ‖zs j‖ = 1) {w : ℂ} (hw : w ∈ ball (0 : ℂ) 1) :
    HasDerivAt (logSum zs p) (∑ j, (p j : ℂ) / (zs j + w)) w := by
  have hne : ∀ j, zs j ≠ 0 := fun j => zs_ne_zero hzs j
  have hsne : ∀ j, zs j + w ≠ 0 := by
    intro j hcon
    have hw1 : ‖w‖ < 1 := by simpa [mem_ball, dist_zero_right] using hw
    have : ‖w‖ = 1 := by
      have hweq : w = -zs j := by linear_combination hcon
      rw [hweq, norm_neg, hzs j]
    linarith
  have hterm : ∀ j : Fin n, HasDerivAt
      (fun z : ℂ => (p j : ℂ) * Complex.log (1 + z / zs j)) ((p j : ℂ) / (zs j + w)) w := by
    intro j
    have hinner : HasDerivAt (fun z : ℂ => 1 + z / zs j) (1 / zs j) w := by
      simpa using ((hasDerivAt_id w).div_const (zs j)).const_add 1
    have hslit : (1 + w / zs j) ∈ Complex.slitPlane :=
      Complex.mem_slitPlane_iff.mpr (Or.inl (one_add_re_pos hzs hw j))
    have hval : (1 + w / zs j)⁻¹ * (1 / zs j) = 1 / (zs j + w) := by
      have h0 := hne j
      have h1 : (1 : ℂ) + w / zs j = (zs j + w) / zs j := by field_simp
      rw [h1, inv_div]
      have h2 := hsne j
      field_simp
    have hlog : HasDerivAt (fun z : ℂ => Complex.log (1 + z / zs j)) (1 / (zs j + w)) w := by
      have h := (Complex.hasDerivAt_log hslit).comp w hinner
      rw [hval] at h
      exact h
    have hres := hlog.const_mul (p j : ℂ)
    rw [mul_one_div] at hres
    exact hres
  exact HasDerivAt.fun_sum fun j _ => hterm j

/-- The logarithmic derivative of the lift. -/
theorem hasDerivAt_lift (hzs : ∀ j, ‖zs j‖ = 1) {w : ℂ} (hw : w ∈ ball (0 : ℂ) 1) :
    HasDerivAt (CircleProduct.lift zs p)
      (CircleProduct.lift zs p w * ∑ j, (p j : ℂ) / (zs j + w)) w := by
  have hexp := (hasDerivAt_logSum (p := p) hzs hw).cexp
  have hval : CircleProduct.lift zs p w = Complex.exp (logSum zs p w) := rfl
  rw [hval]
  exact hexp

/-- The elementary inequality: `Re (w/(z + w)) < 1/2` for `‖w‖ < 1 = ‖z‖`. -/
theorem re_div_lt_half {z w : ℂ} (hz : ‖z‖ = 1) (hw : ‖w‖ < 1) : (w / (z + w)).re < 1 / 2 := by
  have hzw : z + w ≠ 0 := by
    intro hcon
    have : ‖w‖ = 1 := by
      have hweq : w = -z := by linear_combination hcon
      rw [hweq, norm_neg, hz]
    linarith
  have hnormsq : (0 : ℝ) < Complex.normSq (z + w) := by
    simpa [Complex.normSq_pos] using hzw
  have hre : (w / (z + w)).re
      = (w.re * (z.re + w.re) + w.im * (z.im + w.im)) / Complex.normSq (z + w) := by
    rw [Complex.div_re]
    simp only [Complex.add_re, Complex.add_im]
    ring
  have hz2 : z.re * z.re + z.im * z.im = 1 := by
    have h : Complex.normSq z = 1 := by
      rw [Complex.normSq_eq_norm_sq, hz]; norm_num
    simpa [Complex.normSq_apply] using h
  have hw2 : w.re * w.re + w.im * w.im < 1 := by
    have h : Complex.normSq w < 1 := by
      rw [Complex.normSq_eq_norm_sq]
      nlinarith [norm_nonneg w]
    simpa [Complex.normSq_apply] using h
  have hnsq : Complex.normSq (z + w) = (z.re + w.re) * (z.re + w.re)
      + (z.im + w.im) * (z.im + w.im) := by
    simp [Complex.normSq_apply]
  rw [hre, div_lt_iff₀ hnormsq, hnsq]
  nlinarith [hz2, hw2]

/-- **Starlikeness, in disc coordinates.** -/
theorem re_logDeriv_lt_one (hzs : ∀ j, ‖zs j‖ = 1) (hp : ∀ j, 0 < p j) (hsum : ∑ j, p j = 2)
    {w : ℂ} (hw : ‖w‖ < 1) : (w * ∑ j, (p j : ℂ) / (zs j + w)).re < 1 := by
  have hzero : (0 : ℕ) < n := by
    rcases Nat.eq_zero_or_pos n with h | h
    · subst h
      simp at hsum
    · exact h
  have hexp : (w * ∑ j, (p j : ℂ) / (zs j + w)).re
      = ∑ j, p j * (w / (zs j + w)).re := by
    rw [Finset.mul_sum, Complex.re_sum]
    refine Finset.sum_congr rfl fun j _ => ?_
    rw [show (w * ((p j : ℂ) / (zs j + w))) = (p j : ℂ) * (w / (zs j + w)) by ring]
    simp [Complex.mul_re]
  rw [hexp]
  have : Nonempty (Fin n) := Fin.pos_iff_nonempty.mp hzero
  have hbound : ∀ j ∈ Finset.univ, p j * (w / (zs j + w)).re < p j * (1 / 2) := fun j _ =>
    mul_lt_mul_of_pos_left (re_div_lt_half (hzs j) hw) (hp j)
  calc ∑ j, p j * (w / (zs j + w)).re
      < ∑ j, p j * (1 / 2) := Finset.sum_lt_sum_of_nonempty Finset.univ_nonempty hbound
    _ = 1 := by rw [← Finset.sum_mul, hsum]; norm_num

/-! ### The exterior map

`F(z) = z · L(1/z)`, `L` the disc lift. `F(z)/z → 1` at `∞`, so `F` is already normalised for
capacity `1`; and `z F′(z)/F(z) = 1 − w L′(w)/L(w)` at `w = 1/z`, which is the previous theorem.
-/

/-- Eremenko's exterior map, as the disc lift read at `1/z`. -/
noncomputable def ext (zs : Fin n → ℂ) (p : Fin n → ℝ) (z : ℂ) : ℂ :=
  z * CircleProduct.lift zs p z⁻¹

theorem inv_mem_ball {z : ℂ} (hz : 1 < ‖z‖) : z⁻¹ ∈ ball (0 : ℂ) 1 := by
  have hz0 : z ≠ 0 := by
    intro h
    rw [h, norm_zero] at hz
    linarith
  simp only [mem_ball, dist_zero_right, norm_inv]
  rw [inv_lt_one_iff₀]
  exact Or.inr hz

theorem lift_ne_zero (z : ℂ) : CircleProduct.lift zs p z ≠ 0 := Complex.exp_ne_zero _

theorem ext_ne_zero {z : ℂ} (hz : 1 < ‖z‖) : ext zs p z ≠ 0 := by
  have hz0 : z ≠ 0 := by
    intro h
    rw [h, norm_zero] at hz
    linarith
  rw [ext]
  exact mul_ne_zero hz0 (lift_ne_zero (zs := zs) (p := p) z⁻¹)

/-- `F(z)/z = L(1/z) → 1` as `z → ∞`: the map is normalised, so the hedgehog it produces has
capacity exactly `1`. -/
theorem lift_zero : CircleProduct.lift zs p 0 = 1 := by
  simp [CircleProduct.lift]

theorem hasDerivAt_ext (hzs : ∀ j, ‖zs j‖ = 1) {z : ℂ} (hz : 1 < ‖z‖) :
    HasDerivAt (ext zs p)
      (CircleProduct.lift zs p z⁻¹ * (1 - z⁻¹ * ∑ j, (p j : ℂ) / (zs j + z⁻¹))) z := by
  have hz0 : z ≠ 0 := by
    intro h
    rw [h, norm_zero] at hz
    linarith
  have hinv : HasDerivAt (fun x : ℂ => x⁻¹) (-(z ^ 2)⁻¹) z := hasDerivAt_inv hz0
  have hL := hasDerivAt_lift (p := p) hzs (inv_mem_ball hz)
  have hcomp : HasDerivAt (fun x : ℂ => CircleProduct.lift zs p x⁻¹)
      (CircleProduct.lift zs p z⁻¹ * (∑ j, (p j : ℂ) / (zs j + z⁻¹)) * -(z ^ 2)⁻¹) z :=
    hL.comp z hinv
  have hprod := (hasDerivAt_id z).mul hcomp
  have hzz : z * (z ^ 2)⁻¹ = z⁻¹ := by
    rw [sq, mul_inv, ← mul_assoc, mul_inv_cancel₀ hz0, one_mul]
  have hval : (1 : ℂ) * CircleProduct.lift zs p z⁻¹
      + z * (CircleProduct.lift zs p z⁻¹ * (∑ j, (p j : ℂ) / (zs j + z⁻¹)) * -(z ^ 2)⁻¹)
      = CircleProduct.lift zs p z⁻¹ * (1 - z⁻¹ * ∑ j, (p j : ℂ) / (zs j + z⁻¹)) := by
    calc (1 : ℂ) * CircleProduct.lift zs p z⁻¹
          + z * (CircleProduct.lift zs p z⁻¹ * (∑ j, (p j : ℂ) / (zs j + z⁻¹)) * -(z ^ 2)⁻¹)
        = CircleProduct.lift zs p z⁻¹
          + (-(CircleProduct.lift zs p z⁻¹ * ∑ j, (p j : ℂ) / (zs j + z⁻¹)))
            * (z * (z ^ 2)⁻¹) := by ring
      _ = CircleProduct.lift zs p z⁻¹
          + (-(CircleProduct.lift zs p z⁻¹ * ∑ j, (p j : ℂ) / (zs j + z⁻¹))) * z⁻¹ := by
            rw [hzz]
      _ = CircleProduct.lift zs p z⁻¹ * (1 - z⁻¹ * ∑ j, (p j : ℂ) / (zs j + z⁻¹)) := by ring
  rw [← hval]
  exact hprod

/-- **`F` is starlike**: `Re (z F′(z)/F(z)) > 0` on `|z| > 1`. -/
theorem re_starlike (hzs : ∀ j, ‖zs j‖ = 1) (hp : ∀ j, 0 < p j) (hsum : ∑ j, p j = 2)
    {z : ℂ} (hz : 1 < ‖z‖) :
    0 < (z * deriv (ext zs p) z / ext zs p z).re := by
  have hz0 : z ≠ 0 := by
    intro h
    rw [h, norm_zero] at hz
    linarith
  have hderiv := (hasDerivAt_ext (p := p) hzs hz).deriv
  have hLne : CircleProduct.lift zs p z⁻¹ ≠ 0 := lift_ne_zero (zs := zs) (p := p) z⁻¹
  have hquot : z * deriv (ext zs p) z / ext zs p z
      = 1 - z⁻¹ * ∑ j, (p j : ℂ) / (zs j + z⁻¹) := by
    rw [hderiv, ext, show z * (CircleProduct.lift zs p z⁻¹
        * (1 - z⁻¹ * ∑ j, (p j : ℂ) / (zs j + z⁻¹)))
        = (z * CircleProduct.lift zs p z⁻¹) * (1 - z⁻¹ * ∑ j, (p j : ℂ) / (zs j + z⁻¹)) from by
      ring]
    exact mul_div_cancel_left₀ _ (mul_ne_zero hz0 hLne)
  rw [hquot, Complex.sub_re, Complex.one_re]
  have hw : ‖z⁻¹‖ < 1 := by
    simpa [mem_ball, dist_zero_right] using inv_mem_ball hz
  linarith [re_logDeriv_lt_one (p := p) hzs hp hsum hw]

/-! ### The continuous argument on a circle `|z| = ρ > 1`

`F(ρe^{iθ}) = ρ e^{iθ}·L(w)`, `w = ρ⁻¹e^{−iθ}`, so a **continuous** branch of `arg F` along the
circle is available for free — no lifting argument, because `L = exp(logSum)` carries its own
logarithm:

  `A(θ) = θ + Im (logSum w(θ))` .

`A(θ + 2π) = A(θ) + 2π` because `w` is `2π`-periodic, and `A′(θ) = 1 − Re (w·Σⱼ pⱼ/(zⱼ + w)) > 0`
is `re_logDeriv_lt_one`. So `A` is a strictly increasing lift of the argument with total increase
exactly `2π` over one turn: the image curve winds once, monotonically, and meets every ray from the
origin exactly once.
-/

/-- The point of the disc that `ρe^{iθ}` inverts to. -/
noncomputable def winv (ρ : ℝ) (θ : ℝ) : ℂ := (ρ : ℂ)⁻¹ * Complex.exp (-(θ : ℂ) * Complex.I)

theorem winv_eq_inv {ρ : ℝ} (hρ : 0 < ρ) (θ : ℝ) :
    winv ρ θ = ((ρ : ℂ) * Complex.exp ((θ : ℂ) * Complex.I))⁻¹ := by
  rw [winv, mul_inv, ← Complex.exp_neg]
  congr 1
  ring

theorem norm_winv {ρ : ℝ} (hρ : 0 < ρ) (θ : ℝ) : ‖winv ρ θ‖ = ρ⁻¹ := by
  rw [winv, norm_mul, norm_inv, Complex.norm_real, Real.norm_eq_abs, abs_of_pos hρ,
    show (-(θ : ℂ) * Complex.I) = ((-θ : ℝ) : ℂ) * Complex.I by push_cast; ring,
    Complex.norm_exp_ofReal_mul_I, mul_one]

theorem winv_mem_ball {ρ : ℝ} (hρ : 1 < ρ) (θ : ℝ) : winv ρ θ ∈ ball (0 : ℂ) 1 := by
  have hρ0 : 0 < ρ := by linarith
  simp only [mem_ball, dist_zero_right, norm_winv hρ0 θ]
  rw [inv_lt_one_iff₀]
  exact Or.inr hρ

theorem hasDerivAt_winv (ρ : ℝ) (θ : ℝ) :
    HasDerivAt (winv ρ) (-Complex.I * winv ρ θ) θ := by
  have hbase : HasDerivAt (fun t : ℝ => -(t : ℂ) * Complex.I) (-Complex.I) θ := by
    simpa using ((Complex.ofRealCLM.hasDerivAt (x := θ)).neg).mul_const Complex.I
  have hexp := hbase.cexp
  have h2 := hexp.const_mul ((ρ : ℂ)⁻¹)
  have heq : (ρ : ℂ)⁻¹ * (Complex.exp (-(θ : ℂ) * Complex.I) * -Complex.I)
      = -Complex.I * winv ρ θ := by
    simp only [winv]
    ring
  rw [heq] at h2
  exact h2

/-- A continuous branch of `arg F` along the circle `|z| = ρ`. -/
noncomputable def argF (zs : Fin n → ℂ) (p : Fin n → ℝ) (ρ : ℝ) (θ : ℝ) : ℝ :=
  θ + (logSum zs p (winv ρ θ)).im

theorem argF_add_two_pi (zs : Fin n → ℂ) (p : Fin n → ℝ) (ρ θ : ℝ) :
    argF zs p ρ (θ + 2 * π) = argF zs p ρ θ + 2 * π := by
  have hw : winv ρ (θ + 2 * π) = winv ρ θ := by
    rw [winv, winv]
    congr 1
    rw [show (-((θ + 2 * π : ℝ) : ℂ) * Complex.I)
        = (-(θ : ℂ) * Complex.I) + (-(2 * π : ℝ) : ℂ) * Complex.I by push_cast; ring,
      Complex.exp_add]
    rw [show ((-(2 * π : ℝ) : ℂ) * Complex.I) = -(2 * π * Complex.I) by push_cast; ring,
      Complex.exp_neg, Complex.exp_two_pi_mul_I]
    simp
  rw [argF, argF, hw]
  ring

/-- **The argument increases.** -/
theorem hasDerivAt_argF (hzs : ∀ j, ‖zs j‖ = 1) {ρ : ℝ} (hρ : 1 < ρ) (θ : ℝ) :
    HasDerivAt (argF zs p ρ)
      (1 - (winv ρ θ * ∑ j, (p j : ℂ) / (zs j + winv ρ θ)).re) θ := by
  have hscomp := (hasDerivAt_logSum (p := p) hzs (winv_mem_ball hρ θ)).scomp θ
    (hasDerivAt_winv ρ θ)
  have hcomp : HasDerivAt (fun t : ℝ => logSum zs p (winv ρ t))
      ((-Complex.I * winv ρ θ) • (∑ j, (p j : ℂ) / (zs j + winv ρ θ))) θ := hscomp
  have hcomp' : HasDerivAt (fun t : ℝ => logSum zs p (winv ρ t))
      ((-Complex.I * winv ρ θ) * (∑ j, (p j : ℂ) / (zs j + winv ρ θ))) θ := by
    simpa [smul_eq_mul] using hcomp
  have him : HasDerivAt (fun t : ℝ => (logSum zs p (winv ρ t)).im)
      (((-Complex.I * winv ρ θ) * (∑ j, (p j : ℂ) / (zs j + winv ρ θ))).im) θ :=
    Complex.imCLM.hasFDerivAt.comp_hasDerivAt θ hcomp'
  have hval : ((-Complex.I * winv ρ θ) * (∑ j, (p j : ℂ) / (zs j + winv ρ θ))).im
      = -(winv ρ θ * ∑ j, (p j : ℂ) / (zs j + winv ρ θ)).re := by
    simp [Complex.mul_im, Complex.mul_re]
    ring
  rw [hval] at him
  have hgoal : HasDerivAt (argF zs p ρ)
      (1 + -(winv ρ θ * ∑ j, (p j : ℂ) / (zs j + winv ρ θ)).re) θ := (hasDerivAt_id θ).add him
  rw [sub_eq_add_neg]
  exact hgoal

theorem strictMono_argF (hzs : ∀ j, ‖zs j‖ = 1) (hp : ∀ j, 0 < p j) (hsum : ∑ j, p j = 2)
    {ρ : ℝ} (hρ : 1 < ρ) : StrictMono (argF zs p ρ) := by
  have hderiv : ∀ θ : ℝ, HasDerivAt (argF zs p ρ)
      (1 - (winv ρ θ * ∑ j, (p j : ℂ) / (zs j + winv ρ θ)).re) θ := fun θ =>
    hasDerivAt_argF hzs hρ θ
  refine strictMono_of_hasDerivAt_pos hderiv fun θ => ?_
  have hw : ‖winv ρ θ‖ < 1 := by
    simpa [mem_ball, dist_zero_right] using winv_mem_ball hρ θ
  linarith [re_logDeriv_lt_one (p := p) hzs hp hsum hw]

/-- **`argF` really is an argument of `F`**: the polar decomposition along the circle `|z| = ρ`. -/
theorem ext_polar {ρ : ℝ} (hρ : 0 < ρ) (θ : ℝ) :
    ext zs p ((ρ : ℂ) * Complex.exp ((θ : ℂ) * Complex.I))
      = ((ρ * Real.exp (logSum zs p (winv ρ θ)).re : ℝ) : ℂ)
        * Complex.exp ((argF zs p ρ θ : ℂ) * Complex.I) := by
  have hsplit : ∀ z : ℂ, Complex.exp z
      = (Real.exp z.re : ℂ) * Complex.exp ((z.im : ℂ) * Complex.I) := by
    intro z
    conv_lhs => rw [← Complex.re_add_im z]
    rw [Complex.exp_add, ← Complex.ofReal_exp]
  have hρ0 : ((ρ : ℂ) * Complex.exp ((θ : ℂ) * Complex.I)) ≠ 0 := by
    refine mul_ne_zero ?_ (Complex.exp_ne_zero _)
    exact_mod_cast ne_of_gt hρ
  have hwv : ((ρ : ℂ) * Complex.exp ((θ : ℂ) * Complex.I))⁻¹ = winv ρ θ :=
    (winv_eq_inv hρ θ).symm
  rw [ext, hwv, lift_eq_exp_logSum, hsplit (logSum zs p (winv ρ θ)), argF]
  push_cast
  rw [add_mul, Complex.exp_add]
  ring

/-- **The image of each circle `|z| = ρ > 1` is a simple closed curve.** The argument is strictly
increasing and gains exactly `2π` over a turn, so two distinct points of one turn cannot share a
value. -/
theorem injOn_ext_circle (hzs : ∀ j, ‖zs j‖ = 1) (hp : ∀ j, 0 < p j) (hsum : ∑ j, p j = 2)
    {ρ : ℝ} (hρ : 1 < ρ) {θ₁ θ₂ : ℝ} (h1 : θ₁ ∈ Ico 0 (2 * π)) (h2 : θ₂ ∈ Ico 0 (2 * π))
    (heq : ext zs p ((ρ : ℂ) * Complex.exp ((θ₁ : ℂ) * Complex.I))
      = ext zs p ((ρ : ℂ) * Complex.exp ((θ₂ : ℂ) * Complex.I))) : θ₁ = θ₂ := by
  have hρ0 : 0 < ρ := by linarith
  have hmono := strictMono_argF (p := p) hzs hp hsum hρ
  -- the arguments cannot differ by a multiple of `2π` unless the points coincide
  have key : ∀ s t : ℝ, s ∈ Ico 0 (2 * π) → t ∈ Ico 0 (2 * π) → s < t →
      ext zs p ((ρ : ℂ) * Complex.exp ((s : ℂ) * Complex.I))
        ≠ ext zs p ((ρ : ℂ) * Complex.exp ((t : ℂ) * Complex.I)) := by
    intro s t hs ht hst hcon
    rw [ext_polar hρ0 s, ext_polar hρ0 t] at hcon
    have hr₁pos : 0 < ρ * Real.exp (logSum zs p (winv ρ s)).re := by positivity
    have hr₂pos : 0 < ρ * Real.exp (logSum zs p (winv ρ t)).re := by positivity
    have hnorm : ρ * Real.exp (logSum zs p (winv ρ s)).re
        = ρ * Real.exp (logSum zs p (winv ρ t)).re := by
      have h := congrArg (‖·‖) hcon
      simpa [Complex.norm_exp_ofReal_mul_I, abs_of_pos hr₁pos, abs_of_pos hr₂pos] using h
    rw [hnorm] at hcon
    have hne : ((ρ * Real.exp (logSum zs p (winv ρ t)).re : ℝ) : ℂ) ≠ 0 := by
      exact_mod_cast ne_of_gt hr₂pos
    have hexp : Complex.exp ((argF zs p ρ s : ℂ) * Complex.I)
        = Complex.exp ((argF zs p ρ t : ℂ) * Complex.I) := mul_left_cancel₀ hne hcon
    rw [Complex.exp_eq_exp_iff_exists_int] at hexp
    obtain ⟨k, hk⟩ := hexp
    have hkr : argF zs p ρ s = argF zs p ρ t + (k : ℝ) * (2 * π) := by
      have him := congrArg Complex.im hk
      simp [Complex.add_im, Complex.mul_im] at him
      linarith [him]
    have hlt : argF zs p ρ s < argF zs p ρ t := hmono hst
    have hlt2 : argF zs p ρ t < argF zs p ρ s + 2 * π := by
      have hts : t < s + 2 * π := by
        have h1 := hs.1
        have h2 := ht.2
        linarith
      have hmm := hmono hts
      rwa [argF_add_two_pi] at hmm
    have hpi : (0 : ℝ) < 2 * π := by linarith [Real.pi_pos]
    have hk1 : (k : ℝ) * (2 * π) < 0 := by linarith
    have hk2 : -(2 * π) < (k : ℝ) * (2 * π) := by linarith
    have hkneg : (k : ℝ) < 0 := by nlinarith
    have hkgt : (-1 : ℝ) < (k : ℝ) := by nlinarith
    have hk0 : k = 0 := by
      have h1 : (-1 : ℤ) < k := by exact_mod_cast hkgt
      have h2 : k < 0 := by exact_mod_cast hkneg
      omega
    rw [hk0] at hkr
    simp at hkr
    linarith
  rcases lt_trichotomy θ₁ θ₂ with h | h | h
  · exact absurd heq (key θ₁ θ₂ h1 h2 h)
  · exact h
  · exact absurd heq.symm (key θ₂ θ₁ h2 h1 h)

/-! ### The modulus increases along every ray

The same quantity `1 − Re(w·Σⱼ pⱼ/(zⱼ + w))` that makes the argument increase along circles makes
the modulus increase along rays — the two are Cauchy–Riemann partners. Writing
`log‖F(ρe^{iθ})‖ = log ρ + Re logSum(w(ρ))`, differentiating in `ρ` produces `ρ⁻¹·(1 − Re(w·Σ))`.
-/

/-- `θ ↦ (ρe^{iθ})⁻¹`, now as a function of the radius. -/
theorem hasDerivAt_winv_radius {ρ : ℝ} (hρ : 0 < ρ) (θ : ℝ) :
    HasDerivAt (fun r : ℝ => winv r θ) (-(winv ρ θ) / ρ) ρ := by
  have hne : ((ρ : ℂ)) ≠ 0 := by exact_mod_cast ne_of_gt hρ
  have hbase : HasDerivAt (fun r : ℝ => ((r : ℂ))⁻¹) (-1 / (ρ : ℂ) ^ 2) ρ :=
    (Complex.ofRealCLM.hasDerivAt (x := ρ)).inv hne
  have hmul := hbase.mul_const (Complex.exp (-(θ : ℂ) * Complex.I))
  have hval : -1 / (ρ : ℂ) ^ 2 * Complex.exp (-(θ : ℂ) * Complex.I) = -(winv ρ θ) / ρ := by
    simp only [winv]
    field_simp
  rw [← hval]
  exact hmul

/-- `log‖F‖` along the ray of angle `θ`. -/
noncomputable def logModF (zs : Fin n → ℂ) (p : Fin n → ℝ) (θ : ℝ) (ρ : ℝ) : ℝ :=
  Real.log ρ + (logSum zs p (winv ρ θ)).re

theorem norm_ext_eq (hzs : ∀ j, ‖zs j‖ = 1) {ρ : ℝ} (hρ : 0 < ρ) (θ : ℝ) :
    ‖ext zs p ((ρ : ℂ) * Complex.exp ((θ : ℂ) * Complex.I))‖ = Real.exp (logModF zs p θ ρ) := by
  rw [ext, norm_mul, norm_mul, Complex.norm_real, Real.norm_eq_abs, abs_of_pos hρ,
    Complex.norm_exp_ofReal_mul_I, mul_one, (winv_eq_inv hρ θ).symm, lift_eq_exp_logSum,
    Complex.norm_exp, logModF, Real.exp_add, Real.exp_log hρ]

theorem hasDerivAt_logModF (hzs : ∀ j, ‖zs j‖ = 1) {ρ : ℝ} (hρ : 1 < ρ) (θ : ℝ) :
    HasDerivAt (logModF zs p θ)
      (ρ⁻¹ * (1 - (winv ρ θ * ∑ j, (p j : ℂ) / (zs j + winv ρ θ)).re)) ρ := by
  have hρ0 : 0 < ρ := by linarith
  have hscomp := (hasDerivAt_logSum (p := p) hzs (winv_mem_ball hρ θ)).scomp ρ
    (hasDerivAt_winv_radius hρ0 θ)
  have hcomp : HasDerivAt (fun r : ℝ => logSum zs p (winv r θ))
      ((-(winv ρ θ) / ρ) • (∑ j, (p j : ℂ) / (zs j + winv ρ θ))) ρ := hscomp
  have hcomp' : HasDerivAt (fun r : ℝ => logSum zs p (winv r θ))
      ((-(winv ρ θ) / ρ) * (∑ j, (p j : ℂ) / (zs j + winv ρ θ))) ρ := by
    simpa [smul_eq_mul] using hcomp
  have hre : HasDerivAt (fun r : ℝ => (logSum zs p (winv r θ)).re)
      (((-(winv ρ θ) / ρ) * (∑ j, (p j : ℂ) / (zs j + winv ρ θ))).re) ρ :=
    Complex.reCLM.hasFDerivAt.comp_hasDerivAt ρ hcomp'
  have hval : ((-(winv ρ θ) / ρ) * (∑ j, (p j : ℂ) / (zs j + winv ρ θ))).re
      = -(ρ⁻¹ * (winv ρ θ * ∑ j, (p j : ℂ) / (zs j + winv ρ θ)).re) := by
    rw [show (-(winv ρ θ) / ρ) * (∑ j, (p j : ℂ) / (zs j + winv ρ θ))
        = -(((ρ : ℝ)⁻¹ : ℂ) * (winv ρ θ * ∑ j, (p j : ℂ) / (zs j + winv ρ θ))) from by
      push_cast
      field_simp]
    simp [Complex.mul_re]
  rw [hval] at hre
  have hlog : HasDerivAt Real.log ρ⁻¹ ρ := Real.hasDerivAt_log (ne_of_gt hρ0)
  have hsum := hlog.add hre
  have hgoal : HasDerivAt (logModF zs p θ)
      (ρ⁻¹ + -(ρ⁻¹ * (winv ρ θ * ∑ j, (p j : ℂ) / (zs j + winv ρ θ)).re)) ρ := hsum
  have : ρ⁻¹ + -(ρ⁻¹ * (winv ρ θ * ∑ j, (p j : ℂ) / (zs j + winv ρ θ)).re)
      = ρ⁻¹ * (1 - (winv ρ θ * ∑ j, (p j : ℂ) / (zs j + winv ρ θ)).re) := by ring
  rwa [this] at hgoal

/-- **The modulus increases strictly along every ray.** -/
theorem strictMonoOn_logModF (hzs : ∀ j, ‖zs j‖ = 1) (hp : ∀ j, 0 < p j) (hsum : ∑ j, p j = 2)
    (θ : ℝ) : StrictMonoOn (logModF zs p θ) (Ioi 1) := by
  refine strictMonoOn_of_deriv_pos (convex_Ioi 1) ?_ ?_
  · intro x hx
    exact (hasDerivAt_logModF (p := p) hzs hx θ).continuousAt.continuousWithinAt
  · intro x hx
    rw [interior_Ioi] at hx
    rw [(hasDerivAt_logModF (p := p) hzs hx θ).deriv]
    have hx0 : (0 : ℝ) < x := by
      have : (1 : ℝ) < x := hx
      linarith
    have hw : ‖winv x θ‖ < 1 := by
      simpa [mem_ball, dist_zero_right] using winv_mem_ball hx θ
    have hlt := re_logDeriv_lt_one (p := p) hzs hp hsum hw
    have hinv : 0 < x⁻¹ := by positivity
    nlinarith [hlt, hinv]

/-- **`‖F‖` increases strictly along every ray.** -/
theorem strictMonoOn_norm_ext (hzs : ∀ j, ‖zs j‖ = 1) (hp : ∀ j, 0 < p j) (hsum : ∑ j, p j = 2)
    (θ : ℝ) : StrictMonoOn
      (fun ρ : ℝ => ‖ext zs p ((ρ : ℂ) * Complex.exp ((θ : ℂ) * Complex.I))‖) (Ioi 1) := by
  intro a ha b hb hab
  have ha0 : (0 : ℝ) < a := by
    have : (1 : ℝ) < a := ha
    linarith
  have hb0 : (0 : ℝ) < b := by
    have : (1 : ℝ) < b := hb
    linarith
  simp only [norm_ext_eq (p := p) hzs ha0 θ, norm_ext_eq (p := p) hzs hb0 θ]
  exact Real.exp_lt_exp.mpr (strictMonoOn_logModF (p := p) hzs hp hsum θ ha hb hab)

end LeanEval.Starlike
