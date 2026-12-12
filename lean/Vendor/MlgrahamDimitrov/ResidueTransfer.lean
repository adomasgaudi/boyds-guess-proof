-- Vendored from github.com/mlgraham/lean-eval-dimitrov-submission, commit 661e66a9 (2026-08-27),
-- file dimitrov/Submission/ResidueTransfer.lean. Apache License 2.0 (see LICENSE in this folder).
-- Changes: import paths Submission.* -> Vendor.MlgrahamDimitrov.*; port fixes for Lean 4.36 are marked PORT.
import Mathlib
import Vendor.MlgrahamDimitrov.FaberSum

/-!
# The residue is a conformal invariant — and that dissolves the contour blocker

Pólya's determinant entries are residues at the origin of `H(ω)·q(1/ω)/ω`, where `H` is the
generating function of the integer coefficients. Read on a small circle `|ω| = s` the residue is
correct but useless: there `1/ω` is *large*, so `q(1/ω)` is huge and the bound is lost. The bound
needs a contour **hugging** the compact set — a level curve, not a circle — and Mathlib has no
general path integral and no homotopy invariance.

**The way through is to change variables rather than to deform.** Under the inverse Riemann map
`g : ball 0 1 → U` with `g 0 = 0`, the level curve *is* the image of a circle, so the contour
integral becomes a circle integral in `w`. What has to be proved is that the substitution preserves
the residue:

  `(2πi)⁻¹ ∮_{|w|=r} H(g w) · g(w)^{−k−1} · g'(w) dw = a_k`.

This looks like Lagrange inversion, and proving it that way would be hopeless here. It is not
needed. Split `H(ω)·ω^{−k−1}` into `a_k/ω`, terms `ω^{−j}` with `j ≥ 2`, and an analytic remainder.
After composing with `g`:

* the remainder stays **analytic on the whole disc**, so Cauchy's theorem kills it;
* each `j ≥ 2` term becomes an **exact** differential `d(g^{1−j}/(1−j))` on the punctured disc, so it
  integrates to zero around the circle;
* the `a_k/ω` term becomes `a_k · g'/g = a_k·(1/w + G'/G)`, whose integral is `2πi·a_k` because `g`
  has a **simple** zero at the origin.

The one place the whole argument uses geometry is that last simple zero. Everything else is Cauchy
on a disc.
-/

open Set Metric Complex Finset
open scoped Real Topology

namespace LeanEval.ResidueTransfer

variable {g G : ℂ → ℂ} {r : ℝ}

/-- The disc-side data: `g w = w · G w` with `G` holomorphic and zero-free. -/
structure Data (g G : ℂ → ℂ) : Prop where
  gd : DifferentiableOn ℂ g (ball 0 1)
  Gd : DifferentiableOn ℂ G (ball 0 1)
  Gne : ∀ w ∈ ball (0 : ℂ) 1, G w ≠ 0
  gG : ∀ w, g w = w * G w

theorem sphere_sub (hr : 0 < r) (hr1 : r < 1) : sphere (0 : ℂ) r ⊆ ball (0 : ℂ) 1 := by
  intro w hw
  simp only [mem_sphere, dist_zero_right] at hw
  simp only [mem_ball, dist_zero_right, hw]
  exact hr1

theorem ne_zero_of_sphere (hr : 0 < r) {w : ℂ} (hw : w ∈ sphere (0 : ℂ) r) : w ≠ 0 := by
  simp only [mem_sphere, dist_zero_right] at hw
  intro h
  rw [h, norm_zero] at hw
  exact absurd hw.symm hr.ne'

theorem g_ne_zero (hd : Data g G) (hr : 0 < r) (hr1 : r < 1) {w : ℂ}
    (hw : w ∈ sphere (0 : ℂ) r) : g w ≠ 0 := by
  rw [hd.gG]
  exact mul_ne_zero (ne_zero_of_sphere hr hw) (hd.Gne w (sphere_sub hr hr1 hw))

theorem hasDerivAt_g (hd : Data g G) (hr : 0 < r) (hr1 : r < 1) {w : ℂ}
    (hw : w ∈ sphere (0 : ℂ) r) : HasDerivAt g (deriv g w) w :=
  (hd.gd.differentiableAt (isOpen_ball.mem_nhds (sphere_sub hr hr1 hw))).hasDerivAt

/-! ### The three pieces -/

/-- Terms with a pole of order at least two are exact, so they integrate to zero. -/
theorem integral_inv_pow_mul_deriv_eq_zero (hd : Data g G) (hr : 0 < r) (hr1 : r < 1) (j : ℕ) :
    (∮ w in C((0 : ℂ), r), (g w ^ (j + 2))⁻¹ * deriv g w) = 0 := by
  refine circleIntegral.integral_eq_zero_of_hasDerivWithinAt (f :=
    fun w => -((j : ℂ) + 1)⁻¹ * (g w ^ (j + 1))⁻¹) hr.le fun w hw => ?_
  have hgw : g w ≠ 0 := g_ne_zero hd hr hr1 hw
  have hgd : HasDerivAt g (deriv g w) w := hasDerivAt_g hd hr hr1 hw
  have hpow : HasDerivAt (fun w => g w ^ (j + 1))
      ((j + 1 : ℕ) * g w ^ j * deriv g w) w := hgd.pow (j + 1)
  have hne : g w ^ (j + 1) ≠ 0 := pow_ne_zero _ hgw
  have hinv := hpow.inv hne
  have hj1 : ((j : ℂ) + 1) ≠ 0 := by
    have h : ((j + 1 : ℕ) : ℂ) ≠ 0 := Nat.cast_ne_zero.mpr (Nat.succ_ne_zero j)
    simpa using h
  refine HasDerivAt.hasDerivWithinAt ?_
  refine (hinv.const_mul (-((j : ℂ) + 1)⁻¹)).congr_deriv ?_
  push_cast
  field_simp
  ring

/-- The analytic remainder integrates to zero by Cauchy's theorem on the disc. -/
theorem integral_comp_eq_zero (hd : Data g G) (hr : 0 < r) (hr1 : r < 1)
    {U : Set ℂ} {R : ℂ → ℂ} (hRd : DifferentiableOn ℂ R U)
    (hrange : ∀ w ∈ ball (0 : ℂ) 1, g w ∈ U) (hUo : IsOpen U) :
    (∮ w in C((0 : ℂ), r), R (g w) * deriv g w) = 0 := by
  refine DiffContOnCl.circleIntegral_eq_zero hr.le ?_
  refine DifferentiableOn.diffContOnCl_ball (U := ball (0 : ℂ) 1) ?_ ?_
  · refine DifferentiableOn.mul ?_ (hd.gd.deriv isOpen_ball)
    intro w hw
    exact ((hRd.differentiableAt (hUo.mem_nhds (hrange w hw))).comp w
      (hd.gd.differentiableAt (isOpen_ball.mem_nhds hw))).differentiableWithinAt
  · intro w hw
    simp only [mem_closedBall, dist_zero_right] at hw
    simp only [mem_ball, dist_zero_right]
    linarith

/-- The simple pole contributes `2πi`, because `g` has a **simple** zero at the origin. -/
theorem integral_deriv_div_eq (hd : Data g G) (hr : 0 < r) (hr1 : r < 1) :
    (∮ w in C((0 : ℂ), r), (g w)⁻¹ * deriv g w) = 2 * Real.pi * Complex.I := by
  have hsplit : ∀ w ∈ sphere (0 : ℂ) r,
      (g w)⁻¹ * deriv g w = (w - 0)⁻¹ + (G w)⁻¹ * deriv G w := by
    intro w hw
    have hw0 : w ≠ 0 := ne_zero_of_sphere hr hw
    have hGw : G w ≠ 0 := hd.Gne w (sphere_sub hr hr1 hw)
    have hGd : HasDerivAt G (deriv G w) w :=
      (hd.Gd.differentiableAt (isOpen_ball.mem_nhds (sphere_sub hr hr1 hw))).hasDerivAt
    have hfun : g = fun w : ℂ => w * G w := funext hd.gG
    have hgd : HasDerivAt g (G w + w * deriv G w) w := by
      rw [hfun]
      have h := (hasDerivAt_id w).mul hGd
      simp only [id_eq, one_mul] at h
      exact h
    rw [hgd.deriv, hd.gG]
    field_simp
    ring
  rw [circleIntegral.integral_congr hr.le hsplit]
  have hint1 : CircleIntegrable (fun w : ℂ => (w - 0)⁻¹) 0 r := by
    rw [circleIntegrable_sub_inv_iff]
    refine Or.inr ?_
    simp only [mem_sphere, dist_self, abs_of_pos hr]
    exact hr.ne
  have hint2 : CircleIntegrable (fun w : ℂ => (G w)⁻¹ * deriv G w) 0 r := by
    refine ContinuousOn.circleIntegrable hr.le ?_
    refine ContinuousOn.mul ?_ ((hd.Gd.deriv isOpen_ball).continuousOn.mono (sphere_sub hr hr1))
    exact ContinuousOn.inv₀ (hd.Gd.continuousOn.mono (sphere_sub hr hr1))
      fun w hw => hd.Gne w (sphere_sub hr hr1 hw)
  rw [circleIntegral.integral_add hint1 hint2, circleIntegral.integral_sub_center_inv 0 hr.ne']
  have hzero : (∮ w in C((0 : ℂ), r), (G w)⁻¹ * deriv G w) = 0 := by
    refine DiffContOnCl.circleIntegral_eq_zero hr.le ?_
    refine DifferentiableOn.diffContOnCl_ball (U := ball (0 : ℂ) 1) ?_ ?_
    · exact (hd.Gd.inv hd.Gne).mul (hd.Gd.deriv isOpen_ball)
    · intro w hw
      simp only [mem_closedBall, dist_zero_right] at hw
      simp only [mem_ball, dist_zero_right]
      linarith
  rw [hzero, add_zero]

/-! ### The transfer

Assembling the three pieces: the substitution `ω = g(w)` preserves the residue at the origin.
-/

/-- **The residue transfer.** If `H` agrees on `U` with its degree-`k` Taylor polynomial plus
`ω^{k+1}` times something holomorphic on `U`, then the `k`-th coefficient can be read on **any**
circle `|w| = r` in the disc, after substituting the inverse map. -/
theorem residue_transfer (hd : Data g G) (hr : 0 < r) (hr1 : r < 1)
    {U : Set ℂ} (hUo : IsOpen U) (hrange : ∀ w ∈ ball (0 : ℂ) 1, g w ∈ U)
    {H R : ℂ → ℂ} {a : ℕ → ℂ} {k : ℕ}
    (hRd : DifferentiableOn ℂ R U)
    (hHR : ∀ ω ∈ U, H ω = (∑ m ∈ range (k + 1), a m * ω ^ m) + ω ^ (k + 1) * R ω) :
    (2 * Real.pi * Complex.I : ℂ)⁻¹ •
        (∮ w in C((0 : ℂ), r), H (g w) * (g w ^ (k + 1))⁻¹ * deriv g w) = a k := by
  have hsph := sphere_sub hr hr1
  have hderiv : ContinuousOn (deriv g) (sphere (0 : ℂ) r) :=
    (hd.gd.deriv isOpen_ball).continuousOn.mono hsph
  have hgcont : ContinuousOn g (sphere (0 : ℂ) r) := hd.gd.continuousOn.mono hsph
  have hgne : ∀ w ∈ sphere (0 : ℂ) r, g w ≠ 0 := fun w hw => g_ne_zero hd hr hr1 hw
  -- the integrand, split
  have hcongr : ∀ w ∈ sphere (0 : ℂ) r,
      H (g w) * (g w ^ (k + 1))⁻¹ * deriv g w
        = (∑ m ∈ range (k + 1), a m * ((g w ^ (k - m + 1))⁻¹ * deriv g w))
          + R (g w) * deriv g w := by
    intro w hw
    have hgw : g w ≠ 0 := hgne w hw
    rw [hHR (g w) (hrange w (hsph hw)), add_mul, add_mul, Finset.sum_mul, Finset.sum_mul]
    congr 1
    · refine Finset.sum_congr rfl fun m hm => ?_
      have hmk : m ≤ k := Nat.lt_succ_iff.mp (mem_range.mp hm)
      have hp := LeanEval.FaberSum.pow_mul_inv_pow (g w) hgw (n := k) (j := m) hmk
      calc a m * g w ^ m * (g w ^ (k + 1))⁻¹ * deriv g w
          = a m * (g w ^ m * (g w ^ (k + 1))⁻¹) * deriv g w := by ring
        _ = a m * ((g w ^ (k - m + 1))⁻¹ * deriv g w) := by rw [hp]; ring
    · have hcancel : g w ^ (k + 1) * (g w ^ (k + 1))⁻¹ = 1 :=
        mul_inv_cancel₀ (pow_ne_zero _ hgw)
      calc g w ^ (k + 1) * R (g w) * (g w ^ (k + 1))⁻¹ * deriv g w
          = R (g w) * (g w ^ (k + 1) * (g w ^ (k + 1))⁻¹) * deriv g w := by ring
        _ = R (g w) * deriv g w := by rw [hcancel, mul_one]
  rw [circleIntegral.integral_congr hr.le hcongr]
  -- integrability of every piece
  have hintm : ∀ m ∈ range (k + 1),
      CircleIntegrable (fun w => a m * ((g w ^ (k - m + 1))⁻¹ * deriv g w)) 0 r := by
    intro m _
    refine ContinuousOn.circleIntegrable hr.le (continuousOn_const.mul ?_)
    exact (ContinuousOn.inv₀ (hgcont.pow _) fun w hw => pow_ne_zero _ (hgne w hw)).mul hderiv
  have hintsum : CircleIntegrable
      (fun w => ∑ m ∈ range (k + 1), a m * ((g w ^ (k - m + 1))⁻¹ * deriv g w)) 0 r := by
    refine ContinuousOn.circleIntegrable hr.le (continuousOn_finsetSum _ fun m hm => ?_) -- PORT: finset_sum/prod -> finsetSum/Prod (Mathlib rename)
    refine continuousOn_const.mul ?_
    exact (ContinuousOn.inv₀ (hgcont.pow _) fun w hw => pow_ne_zero _ (hgne w hw)).mul hderiv
  have hintR : CircleIntegrable (fun w => R (g w) * deriv g w) 0 r := by
    refine ContinuousOn.circleIntegrable hr.le (ContinuousOn.mul ?_ hderiv)
    exact (hRd.continuousOn.comp hgcont fun w hw => hrange w (hsph hw))
  rw [circleIntegral.integral_add hintsum hintR,
    integral_comp_eq_zero hd hr hr1 hRd hrange hUo, add_zero,
    circleIntegral.integral_fun_sum hintm]
  -- every term but `m = k` is exact; that one contributes `2πi`
  have hterm : ∀ m ∈ range (k + 1),
      (∮ w in C((0 : ℂ), r), a m * ((g w ^ (k - m + 1))⁻¹ * deriv g w))
        = if m = k then a k * (2 * Real.pi * Complex.I) else 0 := by
    intro m hm
    have hmk : m ≤ k := Nat.lt_succ_iff.mp (mem_range.mp hm)
    rw [circleIntegral.integral_const_mul]
    rcases eq_or_lt_of_le hmk with rfl | hlt
    · rw [if_pos rfl]
      have h1 : m - m + 1 = 1 := by omega
      rw [h1]
      simp only [pow_one]
      rw [integral_deriv_div_eq hd hr hr1]
    · rw [if_neg (Nat.ne_of_lt hlt)]
      have hshape : k - m + 1 = (k - m - 1) + 2 := by omega
      rw [hshape, integral_inv_pow_mul_deriv_eq_zero hd hr hr1, mul_zero]
  rw [Finset.sum_congr rfl hterm, Finset.sum_ite_eq' (range (k + 1)) k
    (fun _ => a k * (2 * Real.pi * Complex.I))]
  have hk : k ∈ range (k + 1) := mem_range.mpr (Nat.lt_succ_self k)
  have h2pi : (2 * (Real.pi : ℂ) * Complex.I) ≠ 0 := by
    simp [Complex.ext_iff, Real.pi_ne_zero]
  rw [if_pos hk, smul_eq_mul]
  field_simp

/-! ### The Pólya pairing, and its bound on a level curve

`L(q) = ∑ q_k a_k` is what Pólya's determinant entries are built from. Transferred to the disc it
becomes a single circle integral whose integrand carries `q` evaluated at `1/g(w)` — that is, on the
**level curve**, where a polynomial small on the compact set is still small. This is the whole point
of the transfer: the bound is taken where `q` is small, not where the residue is easy.
-/

/-- `L(q)` as a circle integral on the disc. -/
theorem lfun_eq (hd : Data g G) (hr : 0 < r) (hr1 : r < 1) {H : ℂ → ℂ} {a : ℕ → ℂ} {N : ℕ}
    (hcoef : ∀ k ∈ range (N + 1), (2 * Real.pi * Complex.I : ℂ)⁻¹ •
        (∮ w in C((0 : ℂ), r), H (g w) * (g w ^ (k + 1))⁻¹ * deriv g w) = a k)
    (hHc : ContinuousOn (fun w => H (g w)) (sphere (0 : ℂ) r))
    (q : Polynomial ℂ) (hdeg : q.natDegree < N + 1) :
    ∑ k ∈ range (N + 1), q.coeff k * a k
      = (2 * Real.pi * Complex.I : ℂ)⁻¹ •
          ∮ w in C((0 : ℂ), r), H (g w) * (g w)⁻¹ * q.eval (g w)⁻¹ * deriv g w := by
  have hsph := sphere_sub hr hr1
  have hgne : ∀ w ∈ sphere (0 : ℂ) r, g w ≠ 0 := fun w hw => g_ne_zero hd hr hr1 hw
  have hderiv : ContinuousOn (deriv g) (sphere (0 : ℂ) r) :=
    (hd.gd.deriv isOpen_ball).continuousOn.mono hsph
  have hgcont : ContinuousOn g (sphere (0 : ℂ) r) := hd.gd.continuousOn.mono hsph
  -- rewrite each coefficient and pull the constants inside
  have hstep : ∀ k ∈ range (N + 1), q.coeff k * a k
      = (2 * Real.pi * Complex.I : ℂ)⁻¹ •
        (∮ w in C((0 : ℂ), r), q.coeff k * (H (g w) * (g w ^ (k + 1))⁻¹ * deriv g w)) := by
    intro k hk
    rw [circleIntegral.integral_const_mul, ← hcoef k hk, smul_eq_mul, smul_eq_mul]
    ring
  rw [Finset.sum_congr rfl hstep, ← Finset.smul_sum]
  congr 1
  rw [← circleIntegral.integral_fun_sum]
  · refine circleIntegral.integral_congr hr.le fun w hw => ?_
    have hgw : g w ≠ 0 := hgne w hw
    rw [Polynomial.eval_eq_sum_range' hdeg, Finset.mul_sum, Finset.sum_mul]
    refine Finset.sum_congr rfl fun k _ => ?_
    have hpow : (g w ^ (k + 1))⁻¹ = (g w)⁻¹ * ((g w)⁻¹) ^ k := by
      rw [← inv_pow, ← pow_succ']
    rw [hpow]
    ring
  · intro k _
    refine ContinuousOn.circleIntegrable hr.le (continuousOn_const.mul ?_)
    refine ContinuousOn.mul (ContinuousOn.mul hHc ?_) hderiv
    exact ContinuousOn.inv₀ (hgcont.pow _) fun w hw => pow_ne_zero _ (hgne w hw)

/-- **The Pólya pairing is bounded by the sup of `q` on the level curve.** -/
theorem norm_lfun_le (hd : Data g G) (hr : 0 < r) (hr1 : r < 1) {H : ℂ → ℂ} {a : ℕ → ℂ} {N : ℕ}
    (hcoef : ∀ k ∈ range (N + 1), (2 * Real.pi * Complex.I : ℂ)⁻¹ •
        (∮ w in C((0 : ℂ), r), H (g w) * (g w ^ (k + 1))⁻¹ * deriv g w) = a k)
    (hHc : ContinuousOn (fun w => H (g w)) (sphere (0 : ℂ) r))
    (q : Polynomial ℂ) (hdeg : q.natDegree < N + 1) {M S : ℝ}
    (hM : ∀ w ∈ sphere (0 : ℂ) r, ‖H (g w) * (g w)⁻¹ * deriv g w‖ ≤ M)
    (hS : ∀ w ∈ sphere (0 : ℂ) r, ‖q.eval (g w)⁻¹‖ ≤ S) (hS0 : 0 ≤ S) :
    ‖∑ k ∈ range (N + 1), q.coeff k * a k‖ ≤ r * (M * S) := by
  rw [lfun_eq hd hr hr1 hcoef hHc q hdeg]
  refine circleIntegral.norm_two_pi_i_inv_smul_integral_le_of_norm_le_const hr.le fun w hw => ?_
  have h1 : H (g w) * (g w)⁻¹ * q.eval (g w)⁻¹ * deriv g w
      = (H (g w) * (g w)⁻¹ * deriv g w) * q.eval (g w)⁻¹ := by ring
  rw [h1, norm_mul]
  exact mul_le_mul (hM w hw) (hS w hw) (norm_nonneg _)
    (le_trans (norm_nonneg _) (hM w hw))

end LeanEval.ResidueTransfer
