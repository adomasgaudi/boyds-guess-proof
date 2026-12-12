-- Vendored from github.com/mlgraham/lean-eval-dimitrov-submission, commit 661e66a9 (2026-08-27),
-- file dimitrov/Submission/Faber.lean. Apache License 2.0 (see LICENSE in this folder).
-- Changes: import paths Submission.* -> Vendor.MlgrahamDimitrov.*; port fixes for Lean 4.36 are marked PORT.
import Mathlib
import Vendor.MlgrahamDimitrov.FaberSum

/-!
# Faber coefficients on the disc

`FaberSum` supplies the exact algebraic collapse of the Faber sum. This file puts it under a circle
integral: the coefficients are defined as Cauchy integrals on `|w| = r` inside the unit disc, and
the collapsed sum has one piece whose integrand is analytic on the closed disc — so Cauchy's theorem
kills it — leaving a single integral carrying `w^{−n−1}`.

Nothing here mentions the outer map: the whole construction lives on the disc, in terms of `g` (the
inverse Riemann map) and `G` with `g w = w · G w` and `G` zero-free. That is what makes it a matter
of `circleIntegral` and Cauchy's theorem rather than Laurent series or Lagrange inversion.
-/

open Set Metric Complex Finset
open scoped Real Topology

namespace LeanEval.Faber

/-- `g'·G^{j−1}`, written without a negative power. -/
noncomputable def fint (g G : ℂ → ℂ) (j : ℕ) : ℂ → ℂ := fun w => deriv g w / G w * G w ^ j

/-- The `j`-th Faber coefficient, read on the circle of radius `r`. -/
noncomputable def coeff (g G : ℂ → ℂ) (n j : ℕ) (r : ℝ) : ℂ :=
  (2 * Real.pi * Complex.I)⁻¹ • ∮ w in C(0, r), fint g G j w * (w ^ (n - j + 1))⁻¹

/-- The data the construction needs, all of it on the disc side. -/
structure Setup (g G : ℂ → ℂ) : Prop where
  gd : DifferentiableOn ℂ g (ball 0 1)
  Gd : DifferentiableOn ℂ G (ball 0 1)
  Gne : ∀ w ∈ ball (0 : ℂ) 1, G w ≠ 0
  gG : ∀ w, g w = w * G w

variable {g G : ℂ → ℂ} {r : ℝ}

theorem closedBall_subset (hr1 : r < 1) (hr : 0 ≤ r) :
    closedBall (0 : ℂ) r ⊆ ball (0 : ℂ) 1 := by
  intro w hw
  simp only [mem_closedBall, dist_zero_right] at hw
  simp only [mem_ball, dist_zero_right]
  linarith

theorem differentiableOn_derivG (hs : Setup g G) :
    DifferentiableOn ℂ (deriv g) (ball (0 : ℂ) 1) := hs.gd.deriv isOpen_ball

theorem differentiableOn_fint (hs : Setup g G) (j : ℕ) :
    DifferentiableOn ℂ (fint g G j) (ball (0 : ℂ) 1) :=
  ((differentiableOn_derivG hs).div hs.Gd hs.Gne).mul (hs.Gd.pow j)

/-- `g'(0) = G 0`, from `g w = w · G w`. -/
theorem deriv_zero (hs : Setup g G) : deriv g 0 = G 0 := by
  have hG0 : DifferentiableAt ℂ G 0 :=
    hs.Gd.differentiableAt (isOpen_ball.mem_nhds (mem_ball_self one_pos))
  have h : HasDerivAt (fun w : ℂ => w * G w) (1 * G 0 + 0 * deriv G 0) 0 :=
    (hasDerivAt_id (0 : ℂ)).mul hG0.hasDerivAt
  have h2 : HasDerivAt g (1 * G 0 + 0 * deriv G 0) 0 := by
    simpa only [← hs.gG] using h
  simpa using h2.deriv

/-- **The top coefficient is `G(0)^n`** — this is what makes the Faber polynomial monic after
dividing, and `‖G 0‖⁻¹` is the conformal radius. -/
theorem coeff_top (hs : Setup g G) (hr : 0 < r) (hr1 : r < 1) (n : ℕ) :
    coeff g G n n r = G 0 ^ n := by
  have hsub : closedBall (0 : ℂ) r ⊆ ball (0 : ℂ) 1 := closedBall_subset hr1 hr.le
  have hd : DifferentiableOn ℂ (fint g G n) (closedBall (0 : ℂ) r) :=
    (differentiableOn_fint hs n).mono hsub
  have h0 : (0 : ℂ) ∈ ball (0 : ℂ) r := mem_ball_self hr
  have hcf := hd.circleIntegral_sub_inv_smul h0
  have hcongr : (∮ w in C((0 : ℂ), r), fint g G n w * (w ^ (n - n + 1))⁻¹)
      = ∮ w in C((0 : ℂ), r), (w - 0)⁻¹ • fint g G n w := by
    refine circleIntegral.integral_congr hr.le fun w _ => ?_
    simp [smul_eq_mul, mul_comm]
  rw [coeff, hcongr, hcf]
  have hG0 : G 0 ≠ 0 := hs.Gne 0 (mem_ball_self one_pos)
  rw [smul_smul]
  have h2pi : (2 * (Real.pi : ℂ) * Complex.I) ≠ 0 := by
    simp [Complex.ext_iff, Real.pi_ne_zero]
  rw [inv_mul_cancel₀ h2pi, one_smul, fint, deriv_zero hs, div_self hG0, one_mul]

/-! ### The sum identity

Weighting the coefficients by powers of `z` and summing collapses, by `FaberSum.faber_split`, into
two integrals. The first has an integrand that is analytic on the closed disc — `z·g w ≠ 1` because
`1/z` is never in the range of `g` — so Cauchy's theorem kills it.
-/

theorem sphere_subset (hr1 : r < 1) (hr : 0 ≤ r) :
    sphere (0 : ℂ) r ⊆ ball (0 : ℂ) 1 :=
  (sphere_subset_closedBall).trans (closedBall_subset hr1 hr)

theorem ne_zero_of_mem_sphere (hr : 0 < r) {w : ℂ} (hw : w ∈ sphere (0 : ℂ) r) : w ≠ 0 := by
  simp only [mem_sphere, dist_zero_right] at hw
  intro h
  rw [h, norm_zero] at hw
  exact absurd hw.symm (ne_of_gt hr)

/-- The integrand that Cauchy's theorem kills. -/
noncomputable def killed (g G : ℂ → ℂ) (n : ℕ) (z : ℂ) : ℂ → ℂ :=
  fun w => z ^ (n + 1) * (deriv g w * G w ^ n) / (z * g w - 1)

/-- The integrand that survives. -/
noncomputable def survivor (g G : ℂ → ℂ) (n : ℕ) (z : ℂ) : ℂ → ℂ :=
  fun w => fint g G 0 w * (w ^ (n + 1))⁻¹ / (z * g w - 1)

theorem differentiableOn_killed (hs : Setup g G) (n : ℕ) {z : ℂ}
    (hz : ∀ w ∈ ball (0 : ℂ) 1, z * g w - 1 ≠ 0) :
    DifferentiableOn ℂ (killed g G n z) (ball (0 : ℂ) 1) := by
  refine DifferentiableOn.fun_div ?_ ?_ hz -- PORT: .div now concludes about c / d (Pi division); fun_div is the lambda form
  · exact ((differentiableOn_derivG hs).mul (hs.Gd.pow n)).const_mul _
  · exact (hs.gd.const_mul z).sub (differentiableOn_const _)

theorem circleIntegral_killed_eq_zero (hs : Setup g G) (hr : 0 < r) (hr1 : r < 1) (n : ℕ) {z : ℂ}
    (hz : ∀ w ∈ ball (0 : ℂ) 1, z * g w - 1 ≠ 0) :
    (∮ w in C((0 : ℂ), r), killed g G n z w) = 0 :=
  DiffContOnCl.circleIntegral_eq_zero hr.le
    ((differentiableOn_killed hs n hz).diffContOnCl_ball (closedBall_subset hr1 hr.le))

/-- **The Faber sum identity.** -/
theorem sum_coeff_mul_pow (hs : Setup g G) (hr : 0 < r) (hr1 : r < 1) (n : ℕ) {z : ℂ}
    (hz : ∀ w ∈ ball (0 : ℂ) 1, z * g w - 1 ≠ 0) :
    ∑ j ∈ range (n + 1), coeff g G n j r * z ^ j
      = -((2 * Real.pi * Complex.I)⁻¹ • ∮ w in C((0 : ℂ), r), survivor g G n z w) := by
  have hsph := sphere_subset hr1 hr.le
  have hcontFint : ∀ j : ℕ, ContinuousOn (fun w => fint g G j w * (w ^ (n - j + 1))⁻¹)
      (sphere (0 : ℂ) r) := by
    intro j
    refine ((differentiableOn_fint hs j).continuousOn.mono hsph).mul ?_
    refine ContinuousOn.inv₀ (continuousOn_pow _) fun w hw => ?_
    exact pow_ne_zero _ (ne_zero_of_mem_sphere hr hw)
  have hintj : ∀ j ∈ range (n + 1),
      CircleIntegrable (fun w => fint g G j w * (w ^ (n - j + 1))⁻¹ * z ^ j) (0 : ℂ) r :=
    fun j _ => ((hcontFint j).mul continuousOn_const).circleIntegrable hr.le
  -- pull the powers of `z` inside a single integral
  have hstep1 : ∑ j ∈ range (n + 1), coeff g G n j r * z ^ j
      = (2 * Real.pi * Complex.I)⁻¹ •
        ∮ w in C((0 : ℂ), r), ∑ j ∈ range (n + 1), fint g G j w * (w ^ (n - j + 1))⁻¹ * z ^ j := by
    rw [circleIntegral.integral_fun_sum hintj, Finset.smul_sum]
    refine Finset.sum_congr rfl fun j _ => ?_
    have hcomm : (∮ w in C((0 : ℂ), r), fint g G j w * (w ^ (n - j + 1))⁻¹ * z ^ j)
        = z ^ j * ∮ w in C((0 : ℂ), r), fint g G j w * (w ^ (n - j + 1))⁻¹ := by
      rw [← circleIntegral.integral_const_mul]
      exact circleIntegral.integral_congr hr.le fun w _ => by ring
    rw [hcomm, coeff, smul_eq_mul, smul_eq_mul]
    ring
  -- collapse the sum pointwise on the circle
  have hstep2 : (∮ w in C((0 : ℂ), r), ∑ j ∈ range (n + 1),
        fint g G j w * (w ^ (n - j + 1))⁻¹ * z ^ j)
      = ∮ w in C((0 : ℂ), r), (killed g G n z w - survivor g G n z w) := by
    refine circleIntegral.integral_congr hr.le fun w hw => ?_
    have hw0 : w ≠ 0 := ne_zero_of_mem_sphere hr hw
    have hGw : G w ≠ 0 := hs.Gne w (hsph hw)
    have hv : z * (w * G w) ≠ 1 := by
      have := hz w (hsph hw)
      rw [← hs.gG w]
      exact fun hcon => this (by rw [hcon]; ring)
    have hcongr : ∀ j ∈ range (n + 1),
        fint g G j w * (w ^ (n - j + 1))⁻¹ * z ^ j
          = deriv g w / G w * (z * G w) ^ j * (w ^ (n - j + 1))⁻¹ := by
      intro j _
      simp only [fint, mul_pow]
      ring
    rw [Finset.sum_congr rfl hcongr, LeanEval.FaberSum.faber_split n hw0 hGw hv]
    simp only [killed, survivor, fint, pow_zero, mul_one, hs.gG w]
  rw [hstep1, hstep2]
  have hintK : CircleIntegrable (killed g G n z) (0 : ℂ) r :=
    ((differentiableOn_killed hs n hz).continuousOn.mono hsph).circleIntegrable hr.le
  have hintS : CircleIntegrable (survivor g G n z) (0 : ℂ) r := by
    refine ContinuousOn.circleIntegrable hr.le ?_
    refine ContinuousOn.div₀ ?_ ?_ (fun w hw => hz w (hsph hw)) -- PORT: .div now concludes about f / g (Pi division); div₀ is the lambda form
    · refine ((differentiableOn_fint hs 0).continuousOn.mono hsph).mul ?_
      refine ContinuousOn.inv₀ (continuousOn_pow _) fun w hw => ?_
      exact pow_ne_zero _ (ne_zero_of_mem_sphere hr hw)
    · exact (continuousOn_const.mul (hs.gd.continuousOn.mono hsph)).sub continuousOn_const
  rw [circleIntegral.integral_sub hintK hintS, circleIntegral_killed_eq_zero hs hr hr1 n hz,
    zero_sub, smul_neg]

/-! ### The bound, and the monic polynomial

What survives is a single integral with `w^{−n−1}` in it, so on `|w| = r` the integrand is
`O(r^{−n−1})` and the circle bound contributes one factor of `r`. Dividing by the top coefficient
`G(0)^n` turns the sum into a **monic** polynomial of degree `n` whose sup norm on `K` is at most a
constant times `(‖G 0‖⁻¹ / r)^n` — and `‖G 0‖⁻¹` is the conformal radius.
-/

theorem norm_sum_coeff_le (hs : Setup g G) (hr : 0 < r) (hr1 : r < 1) (n : ℕ) {z : ℂ} {A B : ℝ}
    (hz : ∀ w ∈ ball (0 : ℂ) 1, z * g w - 1 ≠ 0)
    (hA : ∀ w ∈ sphere (0 : ℂ) r, ‖fint g G 0 w‖ ≤ A)
    (hB : ∀ w ∈ sphere (0 : ℂ) r, B ≤ ‖z * g w - 1‖) (hB0 : 0 < B) :
    ‖∑ j ∈ range (n + 1), coeff g G n j r * z ^ j‖ ≤ A / B * (r ^ n)⁻¹ := by
  have hbd : ∀ w ∈ sphere (0 : ℂ) r, ‖survivor g G n z w‖ ≤ A / B * (r ^ (n + 1))⁻¹ := by
    intro w hw
    have hwn : ‖w‖ = r := by simpa using hw
    have hA0 : 0 ≤ A := le_trans (norm_nonneg _) (hA w hw)
    rw [survivor, norm_div, norm_mul, norm_inv, norm_pow, hwn]
    have hnum : ‖fint g G 0 w‖ * (r ^ (n + 1))⁻¹ ≤ A * (r ^ (n + 1))⁻¹ :=
      mul_le_mul_of_nonneg_right (hA w hw) (by positivity)
    calc ‖fint g G 0 w‖ * (r ^ (n + 1))⁻¹ / ‖z * g w - 1‖
        ≤ A * (r ^ (n + 1))⁻¹ / B := by
          have h2 := hB w hw
          have hpos : (0 : ℝ) < ‖z * g w - 1‖ := lt_of_lt_of_le hB0 h2
          rw [div_le_div_iff₀ hpos hB0]
          have h1 := hA w hw
          have h3 : (0 : ℝ) ≤ (r ^ (n + 1))⁻¹ := by positivity
          have hA0 : (0 : ℝ) ≤ A := le_trans (norm_nonneg _) h1
          calc ‖fint g G 0 w‖ * (r ^ (n + 1))⁻¹ * B
              ≤ A * (r ^ (n + 1))⁻¹ * B :=
                mul_le_mul_of_nonneg_right (mul_le_mul_of_nonneg_right h1 h3) hB0.le
            _ ≤ A * (r ^ (n + 1))⁻¹ * ‖z * g w - 1‖ :=
                mul_le_mul_of_nonneg_left h2 (by positivity)
      _ = A / B * (r ^ (n + 1))⁻¹ := by ring
  rw [sum_coeff_mul_pow hs hr hr1 n hz, norm_neg]
  refine le_trans (circleIntegral.norm_two_pi_i_inv_smul_integral_le_of_norm_le_const hr.le hbd) ?_
  rw [pow_succ]
  field_simp
  exact le_rfl

/-- The monic Faber polynomial of degree `n`. -/
noncomputable def faberPoly (g G : ℂ → ℂ) (n : ℕ) (r : ℝ) : Polynomial ℂ :=
  Polynomial.X ^ n +
    ∑ j ∈ range n, Polynomial.C (coeff g G n j r / coeff g G n n r) * Polynomial.X ^ j

theorem degree_tail_lt (g G : ℂ → ℂ) (n : ℕ) (r : ℝ) :
    (∑ j ∈ range n, Polynomial.C (coeff g G n j r / coeff g G n n r) * Polynomial.X ^ j).degree
      < (Polynomial.X ^ n : Polynomial ℂ).degree := by
  rw [Polynomial.degree_X_pow]
  refine lt_of_le_of_lt (Polynomial.degree_sum_le _ _) ?_
  refine (Finset.sup_lt_iff (by exact WithBot.bot_lt_coe n)).mpr fun j hj => ?_
  refine lt_of_le_of_lt (Polynomial.degree_C_mul_X_pow_le _ _) ?_
  exact_mod_cast Finset.mem_range.mp hj

theorem faberPoly_monic (g G : ℂ → ℂ) (n : ℕ) (r : ℝ) : (faberPoly g G n r).Monic :=
  (Polynomial.monic_X_pow n).add_of_left (degree_tail_lt g G n r)

theorem faberPoly_natDegree (g G : ℂ → ℂ) (n : ℕ) (r : ℝ) :
    (faberPoly g G n r).natDegree = n := by
  have hdeg : (faberPoly g G n r).degree = (n : WithBot ℕ) := by
    rw [faberPoly, Polynomial.degree_add_eq_left_of_degree_lt (degree_tail_lt g G n r),
      Polynomial.degree_X_pow]
  exact Polynomial.natDegree_eq_of_degree_eq_some hdeg

theorem faberPoly_eval (hs : Setup g G) (hr : 0 < r) (hr1 : r < 1) (n : ℕ) (z : ℂ) :
    (faberPoly g G n r).eval z
      = (coeff g G n n r)⁻¹ * ∑ j ∈ range (n + 1), coeff g G n j r * z ^ j := by
  have hG0 : G 0 ≠ 0 := hs.Gne 0 (mem_ball_self one_pos)
  have hcn : coeff g G n n r ≠ 0 := by
    rw [coeff_top hs hr hr1 n]; exact pow_ne_zero _ hG0
  rw [faberPoly]
  simp only [Polynomial.eval_add, Polynomial.eval_pow, Polynomial.eval_X,
    Polynomial.eval_finsetSum, Polynomial.eval_mul, Polynomial.eval_C] -- PORT: finset_sum/prod -> finsetSum/Prod (Mathlib rename)
  rw [Finset.sum_range_succ, mul_add, Finset.mul_sum]
  have hterm : ∀ j ∈ range n, coeff g G n j r / coeff g G n n r * z ^ j
      = (coeff g G n n r)⁻¹ * (coeff g G n j r * z ^ j) := by
    intro j _
    field_simp
  rw [Finset.sum_congr rfl hterm, ← Finset.mul_sum, inv_mul_cancel_left₀ hcn]
  exact add_comm _ _

/-- **The Faber estimate.** A monic polynomial of degree `n` whose sup norm on the relevant set is
at most a constant times `(‖G 0‖⁻¹ / r)^n`. -/
theorem norm_faberPoly_eval_le (hs : Setup g G) (hr : 0 < r) (hr1 : r < 1) (n : ℕ) {z : ℂ}
    {A B : ℝ} (hz : ∀ w ∈ ball (0 : ℂ) 1, z * g w - 1 ≠ 0)
    (hA : ∀ w ∈ sphere (0 : ℂ) r, ‖fint g G 0 w‖ ≤ A)
    (hB : ∀ w ∈ sphere (0 : ℂ) r, B ≤ ‖z * g w - 1‖) (hB0 : 0 < B) :
    ‖(faberPoly g G n r).eval z‖ ≤ A / B * (‖G 0‖⁻¹ / r) ^ n := by
  have hG0 : G 0 ≠ 0 := hs.Gne 0 (mem_ball_self one_pos)
  rw [faberPoly_eval hs hr hr1 n z, norm_mul, norm_inv, coeff_top hs hr hr1 n, norm_pow]
  have hbound := norm_sum_coeff_le hs hr hr1 n hz hA hB hB0
  have hpos : (0 : ℝ) < ‖G 0‖ ^ n := by positivity
  calc (‖G 0‖ ^ n)⁻¹ * ‖∑ j ∈ range (n + 1), coeff g G n j r * z ^ j‖
      ≤ (‖G 0‖ ^ n)⁻¹ * (A / B * (r ^ n)⁻¹) :=
        mul_le_mul_of_nonneg_left hbound (by positivity)
    _ = A / B * (‖G 0‖⁻¹ / r) ^ n := by
        rw [div_pow, inv_pow]
        ring

end LeanEval.Faber
