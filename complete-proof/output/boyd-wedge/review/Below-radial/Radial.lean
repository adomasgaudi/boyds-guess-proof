import NineTrace
import INTERFACES
import Exclusion
import Mathlib.Analysis.Convex.Deriv
import Mathlib.Analysis.SpecialFunctions.Log.Deriv

namespace BoydClean.BelowRadial

open Polynomial
open scoped BigOperators

set_option maxHeartbeats 1000000

noncomputable section

/-- Polynomial harmonic terms and rational weights with a common denominator. -/
structure Auxiliary (ι : Type*) where
  factors : Finset ι
  Q : ι → ℤ[X]
  numerator : ι → ℕ
  denominator : ℕ
  harmonics : Finset ℕ
  γ : ℕ → ℝ

namespace Auxiliary

variable {ι : Type*} (q : Auxiliary ι)

def harmonic (z : ℂ) : ℂ := z + ∑ j ∈ q.harmonics, (q.γ j : ℂ) * z ^ j

def V (z : ℂ) : ℝ :=
  (q.harmonic z).re + ∑ j ∈ q.factors,
    ((q.numerator j : ℝ) / q.denominator) * Real.log ‖NineTrace.evalAux (q.Q j) z‖

def product (z : ℂ) : ℂ :=
  Complex.exp ((q.denominator : ℂ) * q.harmonic z) *
    ∏ j ∈ q.factors, NineTrace.evalAux (q.Q j) z ^ q.numerator j

def Nonvanishing (z : ℂ) : Prop := ∀ j ∈ q.factors, NineTrace.evalAux (q.Q j) z ≠ 0

def CircleCap (r M : ℝ) : Prop :=
  ∀ z : ℂ, ‖z‖ = r → ‖q.product z‖ ≤ Real.exp ((q.denominator : ℝ) * M)

theorem differentiable_product : Differentiable ℂ q.product := by
  have hd : Differentiable ℂ q.harmonic := by
    unfold harmonic
    exact differentiable_id.add (Differentiable.fun_sum fun i _ =>
      (differentiable_id.pow i).const_mul (q.γ i : ℂ))
  refine (Complex.differentiable_exp.comp (hd.const_mul _)).mul ?_
  exact Differentiable.fun_finsetProd fun j _ =>
    ((q.Q j).map (algebraMap ℤ ℂ)).differentiable.pow (q.numerator j)

private theorem product_ne_zero {z : ℂ} (hz : q.Nonvanishing z) : q.product z ≠ 0 :=
  mul_ne_zero (Complex.exp_ne_zero _)
    (Finset.prod_ne_zero_iff.mpr fun j hj => pow_ne_zero _ (hz j hj))

private theorem log_product (hN : 0 < q.denominator) {z : ℂ}
    (hz : q.Nonvanishing z) : Real.log ‖q.product z‖ = q.denominator * q.V z := by
  have hN0 : (q.denominator : ℝ) ≠ 0 := by exact_mod_cast hN.ne'
  rw [product, norm_mul, Complex.norm_exp, Real.log_mul (Real.exp_ne_zero _)
    (norm_ne_zero_iff.mpr (Finset.prod_ne_zero_iff.mpr fun j hj => pow_ne_zero _ (hz j hj))),
    Real.log_exp, norm_prod, Real.log_prod (fun j hj => norm_ne_zero_iff.mpr (pow_ne_zero _ (hz j hj)))]
  simp only [← Complex.ofReal_natCast, Complex.mul_re, Complex.ofReal_re, Complex.ofReal_im,
    zero_mul, sub_zero, norm_pow, Real.log_pow, V, mul_add, Finset.mul_sum]
  congr 1
  apply Finset.sum_congr rfl
  intro j _
  field_simp

theorem norm_le_iff_value_le (hN : 0 < q.denominator) {z : ℂ}
    (hz : q.Nonvanishing z) {M : ℝ} :
    ‖q.product z‖ ≤ Real.exp ((q.denominator : ℝ) * M) ↔ q.V z ≤ M := by
  have hN' : (0 : ℝ) < q.denominator := by exact_mod_cast hN
  rw [← Real.log_le_iff_le_exp (norm_pos_iff.mpr (q.product_ne_zero hz)), q.log_product hN hz]
  exact mul_le_mul_iff_right₀ hN'

/-- A circle certificate in terms of V can be checked away from auxiliary
zeros. The product vanishes at those zeros if all the weights are positive. -/
theorem circleCap_of_value_cap (hN : 0 < q.denominator)
    (hn : ∀ j ∈ q.factors, 0 < q.numerator j) {r M : ℝ}
    (h : ∀ z : ℂ, ‖z‖ = r → q.Nonvanishing z → q.V z ≤ M) :
    q.CircleCap r M := by
  intro z hz
  by_cases hne : q.Nonvanishing z
  · exact (q.norm_le_iff_value_le hN hne).mpr (h z hz hne)
  · unfold Nonvanishing at hne
    push Not at hne
    obtain ⟨j, hj, hjz⟩ := hne
    have hp : (∏ k ∈ q.factors, NineTrace.evalAux (q.Q k) z ^ q.numerator k) = 0 :=
      Finset.prod_eq_zero hj (by rw [hjz, zero_pow (hn j hj).ne'])
    rw [product, hp, mul_zero, norm_zero]
    exact (Real.exp_pos _).le

/-- Hadamard interpolation between circles at arbitrary log radii. -/
theorem value_le_between_circles (hN : 0 < q.denominator)
    {x₀ x₁ F B : ℝ} (hx : x₀ < x₁)
    (hF : q.CircleCap (Real.exp x₀) F) (hB : q.CircleCap (Real.exp x₁) B)
    {z : ℂ} (hne : q.Nonvanishing z)
    (hz₀ : Real.exp x₀ ≤ ‖z‖) (hz₁ : ‖z‖ ≤ Real.exp x₁) :
    q.V z ≤ F + (B - F) / (x₁ - x₀) * (Real.log ‖z‖ - x₀) := by
  let R := Real.exp x₀
  have hR : 0 < R := Real.exp_pos _
  let f : ℂ → ℂ := fun w => q.product ((R : ℂ) * w)
  have hfd : Differentiable ℂ f := q.differentiable_product.comp
    (differentiable_id.const_mul (R : ℂ))
  have hscale (w : ℂ) : ‖(R : ℂ) * w‖ = R * ‖w‖ := by
    rw [norm_mul, Complex.norm_real, Real.norm_eq_abs, abs_of_pos hR]
  have hRexp : R * Real.exp (x₁ - x₀) = Real.exp x₁ := by
    rw [show R = Real.exp x₀ from rfl, ← Real.exp_add]
    congr 1
    ring
  let w := (R : ℂ)⁻¹ * z
  have hR0 : (R : ℂ) ≠ 0 := by exact_mod_cast hR.ne'
  have hw : (R : ℂ) * w = z := by simp [w, ← mul_assoc, hR0]
  have hzw : ‖z‖ = R * ‖w‖ := by rw [← hscale, hw]
  have hw₀ : 1 ≤ ‖w‖ := by
    rw [hzw] at hz₀
    exact (mul_le_mul_iff_right₀ hR).mp (by simpa only [mul_one] using hz₀)
  have hw₁ : ‖w‖ ≤ Real.exp (x₁ - x₀) := by
    rw [hzw, ← hRexp] at hz₁
    exact (mul_le_mul_iff_right₀ hR).mp hz₁
  have cap := NineTrace.norm_le_of_circle_caps hfd (sub_pos.mpr hx)
    (F := q.denominator * F) (B := q.denominator * B)
    (fun v hv => hF _ (by rw [hscale, hv, mul_one]))
    (fun v hv => hB _ (by rw [hscale, hv, hRexp])) hw₁
  have hlog : Real.log ‖w‖ = Real.log ‖z‖ - x₀ := by
    rw [hzw, Real.log_mul hR.ne' (one_pos.trans_le hw₀).ne',
      show R = Real.exp x₀ from rfl, Real.log_exp]
    ring
  change ‖q.product ((R : ℂ) * w)‖ ≤ _ at cap
  rw [hw, max_eq_right (Real.log_nonneg hw₀), hlog] at cap
  apply (q.norm_le_iff_value_le hN hne).mp
  convert cap using 2
  ring

theorem value_le_innermost_disk (hN : 0 < q.denominator)
    {r M : ℝ} (hr : 0 < r) (cap : q.CircleCap r M)
    {z : ℂ} (hne : q.Nonvanishing z) (hz : ‖z‖ ≤ r) : q.V z ≤ M := by
  apply (q.norm_le_iff_value_le hN hne).mp
  refine Complex.norm_le_of_forall_mem_frontier_norm_le
    (Metric.isBounded_ball (x := (0 : ℂ)) (r := r)) q.differentiable_product.diffContOnCl ?_ ?_
  · intro w hw
    rw [frontier_ball 0 hr.ne'] at hw
    exact cap w (by simpa [Metric.mem_sphere, dist_zero_right] using hw)
  · rw [closure_ball 0 hr.ne']
    simpa [Metric.mem_closedBall, dist_zero_right] using hz

/-- The two outer circles are shared with the negative log-radius cells. -/
theorem value_le_outer (hN : 0 < q.denominator)
    {T F B : ℝ} (hT : 0 < T) (hF : q.CircleCap 1 F)
    (hB : q.CircleCap (Real.exp T) B) {z : ℂ} (hne : q.Nonvanishing z)
    (hz₀ : 1 ≤ ‖z‖) (hz₁ : ‖z‖ ≤ Real.exp T) :
    q.V z ≤ F + (B - F) / T * Real.log ‖z‖ := by
  simpa using q.value_le_between_circles hN hT (by simpa using hF) hB hne
    (by simpa using hz₀) hz₁

/-- The pointwise bound (6) at the inside signed roots for a fixed u. -/
def InsideCap (u κ A b : ℝ) (cost : ℝ → ℝ) : Prop :=
  ∀ w > 0, ∀ z : ℂ, ‖z‖ = Real.exp (-(u * w)) → q.Nonvanishing z →
    q.V z - κ * cost w ≤ A + b * w

/-- Freeze the circle depths in the powered coordinate y = uw. The numerical
premises compare the chord and tail majorants against the same affine bound. -/
theorem insideCap_of_frozen_circles (hN : 0 < q.denominator)
    {u κ A b yStar capStar gammaStar : ℝ} {cost : ℝ → ℝ}
    (hu : 0 < u) (hκ : 0 ≤ κ) (hstar : q.CircleCap (Real.exp (-yStar)) capStar)
    (hcells : ∀ w > 0, u * w < yStar →
      ∃ y₀ y₁ F B : ℝ, y₀ ≤ u * w ∧ u * w ≤ y₁ ∧ y₀ < y₁ ∧
        q.CircleCap (Real.exp (-y₀)) F ∧ q.CircleCap (Real.exp (-y₁)) B ∧
        F + (B - F) / (y₁ - y₀) * (u * w - y₀) - κ * cost w ≤ A + b * w)
    (htail : ∀ w > 0, yStar ≤ u * w →
      2 * gammaStar * (u * w - Real.log 2) ≤ cost w)
    (hline : ∀ w > 0, yStar ≤ u * w →
      capStar - κ * (2 * gammaStar * (u * w - Real.log 2)) ≤ A + b * w) :
    q.InsideCap u κ A b cost := by
  intro w hw z hz hne
  by_cases hdeep : yStar ≤ u * w
  · have hcap := q.value_le_innermost_disk hN (Real.exp_pos _) hstar hne
      (by rw [hz]; exact Real.exp_le_exp.mpr (neg_le_neg hdeep))
    have hcost := mul_le_mul_of_nonneg_left (htail w hw hdeep) hκ
    linarith [hline w hw hdeep]
  · obtain ⟨y₀, y₁, F, B, h₀, h₁, hy, hF, hB, hcost⟩ := hcells w hw (lt_of_not_ge hdeep)
    have hcap := q.value_le_between_circles hN (neg_lt_neg hy) hB hF hne
      (by rw [hz]; exact Real.exp_le_exp.mpr (neg_le_neg h₁))
      (by rw [hz]; exact Real.exp_le_exp.mpr (neg_le_neg h₀))
    rw [hz, Real.log_exp] at hcap
    have heq : B + (F - B) / (-y₀ - -y₁) * (-(u * w) - -y₁) =
        F + (B - F) / (y₁ - y₀) * (u * w - y₀) := by
      rw [show -y₀ - -y₁ = y₁ - y₀ by ring]
      field_simp [sub_ne_zero.mpr hy.ne']
      <;> ring
    linarith [heq ▸ hcap]

end Auxiliary

theorem inside_cost_tail {u w wStar : ℝ} {Γ cost : ℝ → ℝ}
    (hΓ : 0 ≤ Γ wStar) (hmono : Monotone Γ) (hw : wStar ≤ w)
    (hcost : 2 * Γ w * Real.log (Real.cosh (u * w)) ≤ cost w) :
    2 * Γ wStar * (u * w - Real.log 2) ≤ cost w := by
  have hlog : u * w - Real.log 2 ≤ Real.log (Real.cosh (u * w)) := by
    rw [show u * w - Real.log 2 = Real.log (Real.exp (u * w) / 2) by
      rw [Real.log_div (Real.exp_pos _).ne' (by norm_num), Real.log_exp]]
    apply Real.log_le_log (by positivity)
    rw [Real.cosh_eq]
    linarith [Real.exp_pos (-(u * w))]
  have hnonneg : 0 ≤ Real.log (Real.cosh (u * w)) :=
    Real.log_nonneg (Real.one_le_cosh _)
  exact (mul_le_mul_of_nonneg_left hlog (by positivity)).trans
    ((mul_le_mul_of_nonneg_right (by gcongr; exact hmono hw) hnonneg).trans hcost)

/-- A differentiable convex outside cost lies above its tangent at C. -/
theorem outside_tangent {C slope : ℝ} {cost : ℝ → ℝ}
    (hC : 0 < C) (hconv : ConvexOn ℝ (Set.Ioc 0 C) cost)
    (hd : HasDerivAt cost slope C) {ξ : ℝ} (hξ : ξ ∈ Set.Ioc 0 C) :
    cost C + slope * (ξ - C) ≤ cost ξ := by
  rcases hξ.2.lt_or_eq with hlt | rfl
  · have hs := hconv.slope_le_of_hasDerivAt hξ ⟨hC, le_rfl⟩ hlt hd
    rw [slope_def_field] at hs
    have := (div_le_iff₀ (sub_pos.mpr hlt)).mp hs
    linarith
  · simp

private def jCore (t : ℝ) : ℝ := (t - 1 + Real.exp (-t)) / t ^ 2
private def jCore' (t : ℝ) : ℝ := (2 - t - (t + 2) * Real.exp (-t)) / t ^ 3
private def jNumerator (t : ℝ) : ℝ := t - 3 + (3 + 2 * t + t ^ 2 / 2) * Real.exp (-t)

private theorem jCore_deriv {t : ℝ} (ht : 0 < t) : HasDerivAt jCore (jCore' t) t := by
  have he := (hasDerivAt_id t).neg.exp
  convert (((hasDerivAt_id t).sub_const 1).add he).div
    ((hasDerivAt_id t).pow 2) (pow_ne_zero _ ht.ne') using 1
  · rfl
  · change jCore' t = ((1 + Real.exp (-t) * -1) * t ^ 2 -
      (t - 1 + Real.exp (-t)) * (2 * t ^ 1 * 1)) / (t ^ 2) ^ 2
    unfold jCore'
    field_simp [ht.ne'] <;> ring

private theorem jCore'_deriv {t : ℝ} (ht : 0 < t) :
    HasDerivAt jCore' (2 * jNumerator t / t ^ 4) t := by
  have hi := hasDerivAt_id t
  have he := hi.neg.exp
  convert ((hi.const_sub 2).sub ((hi.add_const 2).mul he)).div
    (hi.pow 3) (pow_ne_zero _ ht.ne') using 1
  · rfl
  · change 2 * jNumerator t / t ^ 4 =
      ((-1 - (1 * Real.exp (-t) + (t + 2) * (Real.exp (-t) * -1))) * t ^ 3 -
        (2 - t - (t + 2) * Real.exp (-t)) * (3 * t ^ 2 * 1)) / (t ^ 3) ^ 2
    unfold jNumerator
    field_simp [ht.ne'] <;> ring

private theorem jNumerator_nonneg {t : ℝ} (ht : 0 ≤ t) : 0 ≤ jNumerator t := by
  have hd (x : ℝ) : HasDerivAt jNumerator
      (1 - (1 + x + x ^ 2 / 2) * Real.exp (-x)) x := by
    have hi := hasDerivAt_id x
    convert (hi.sub_const 3).add
      (((hi.const_mul 2).const_add 3 |>.add ((hi.pow 2).div_const 2)).mul hi.neg.exp) using 1
    · rfl
    · change 1 - (1 + x + x ^ 2 / 2) * Real.exp (-x) =
        1 + ((2 * 1 + 2 * x ^ 1 * 1 / 2) * Real.exp (-x) +
          (3 + 2 * x + x ^ 2 / 2) * (Real.exp (-x) * -1))
      ring
  have mono : MonotoneOn jNumerator (Set.Ici 0) := by
    apply monotoneOn_of_deriv_nonneg (convex_Ici 0)
    · exact fun x _ => (hd x).continuousAt.continuousWithinAt
    · exact fun x _ => (hd x).differentiableAt.differentiableWithinAt
    · intro x hx
      rw [(hd x).deriv]
      have hx' : 0 ≤ x := interior_subset hx
      have hs := Real.sum_le_exp_of_nonneg hx' 3
      norm_num [Finset.sum_range_succ, Nat.factorial] at hs
      have hp := mul_le_mul_of_nonneg_right hs (Real.exp_pos (-x)).le
      rw [← Real.exp_add, add_neg_cancel, Real.exp_zero] at hp
      nlinarith
  have h := mono (show (0 : ℝ) ∈ Set.Ici 0 by simp) ht ht
  simpa [jNumerator] using h

private theorem jCore_convex : ConvexOn ℝ (Set.Ioi 0) jCore := by
  apply convexOn_of_hasDerivWithinAt2_nonneg (f' := jCore')
    (f'' := fun t => 2 * jNumerator t / t ^ 4) (convex_Ioi 0)
  · exact fun t ht => (jCore_deriv ht).continuousAt.continuousWithinAt
  · exact fun t ht => (jCore_deriv (interior_subset ht)).hasDerivWithinAt
  · exact fun t ht => (jCore'_deriv (interior_subset ht)).hasDerivWithinAt
  · exact fun t ht => div_nonneg (mul_nonneg (by norm_num)
      (jNumerator_nonneg (le_of_lt (interior_subset ht)))) (by positivity)

open BoydClean.Below in
private theorem j_deriv {L : ℕ} (hL : 0 < L) {X : ℝ} (hX : 0 < X) :
    HasDerivAt (J L) ((2 * (L : ℝ)) ^ 2 * jCore' (2 * (L : ℝ) * X)) X := by
  have hL' : (0 : ℝ) < L := by exact_mod_cast hL
  have hd := (jCore_deriv (show 0 < 2 * (L : ℝ) * X by positivity)).comp X
    ((hasDerivAt_id X).const_mul (2 * (L : ℝ)))
  convert hd.const_mul (2 * (L : ℝ)) using 1
  · ext t
    simp [J, jCore, Function.comp_def, mul_div_assoc]
  · ring

open BoydClean.Below in
theorem neg_deriv_J_le {L : ℕ} (hL : 0 < L) {X : ℝ} (hX : 0 < X) :
    -deriv (J L) X ≤ X⁻¹ ^ 2 := by
  have hL' : (0 : ℝ) < L := by exact_mod_cast hL
  let t := 2 * (L : ℝ) * X
  have ht : 0 < t := by dsimp [t]; positivity
  have he := Real.add_one_le_exp t
  have hp := mul_le_mul_of_nonneg_right he (Real.exp_pos (-t)).le
  rw [← Real.exp_add, add_neg_cancel, Real.exp_zero] at hp
  have hp' : (t + 2) * Real.exp (-t) ≤ 2 := by
    nlinarith [mul_nonneg ht.le (Real.exp_pos (-t)).le]
  rw [(j_deriv hL hX).deriv]
  change -((2 * (L : ℝ)) ^ 2 * jCore' t) ≤ X⁻¹ ^ 2
  have hc : -jCore' t ≤ t⁻¹ ^ 2 := by
    unfold jCore'
    rw [← neg_div, inv_pow, inv_eq_one_div, div_le_div_iff₀ (pow_pos ht _) (pow_pos ht _)]
    nlinarith [mul_nonneg (sq_nonneg t) (sub_nonneg.mpr hp')]
  calc
    _ = (2 * (L : ℝ)) ^ 2 * (-jCore' t) := by ring
    _ ≤ (2 * (L : ℝ)) ^ 2 * t⁻¹ ^ 2 := mul_le_mul_of_nonneg_left hc (sq_nonneg _)
    _ = _ := by dsimp [t]; field_simp

open BoydClean.Below in
private theorem j_tangent {L : ℕ} (hL : 0 < L) {X Y : ℝ} (hX : 0 < X) (hXY : X ≤ Y) :
    J L X + deriv (J L) X * (Y - X) ≤ J L Y := by
  have hL' : (0 : ℝ) < L := by exact_mod_cast hL
  let k := 2 * (L : ℝ)
  have hk : 0 < k := by dsimp [k]; positivity
  rcases hXY.lt_or_eq with hlt | rfl
  · have hlt' := mul_lt_mul_of_pos_left hlt hk
    have hs := jCore_convex.le_slope_of_hasDerivAt (show k * X ∈ Set.Ioi 0 from mul_pos hk hX)
      (show k * Y ∈ Set.Ioi 0 from mul_pos hk (hX.trans hlt)) hlt'
      (jCore_deriv (mul_pos hk hX))
    rw [slope_def_field] at hs
    have h := (le_div_iff₀ (sub_pos.mpr hlt')).mp hs
    have h' := mul_le_mul_of_nonneg_left h hk.le
    rw [(j_deriv hL hX).deriv, show J L X = k * jCore (k * X) by simp [J, k, jCore, mul_div_assoc],
      show J L Y = k * jCore (k * Y) by simp [J, k, jCore, mul_div_assoc]]
    change k * jCore (k * X) + k ^ 2 * jCore' (k * X) * (Y - X) ≤ k * jCore (k * Y)
    linarith only [h', show k * (jCore' (k * X) * (k * Y - k * X)) =
      k ^ 2 * jCore' (k * X) * (Y - X) by ring, mul_sub k (jCore (k * Y)) (jCore (k * X))]
  · simp

open BoydClean.Below in
private theorem log_ratio_tangent {C ξ : ℝ} (hC : 0 < C) (hξ : 0 < ξ) (hξC : ξ ≤ C) :
    (-2 / C) * (ξ - C) ≤ Real.log ((2 * C - ξ) / ξ) := by
  let g : ℝ → ℝ := fun x => Real.log ((2 * C - x) / x) + (2 / C) * (x - C)
  have hd (x : ℝ) (hx : x ∈ Set.Ioc 0 C) :
      HasDerivAt g (-1 / (2 * C - x) - 1 / x + 2 / C) x := by
    have hcx : 0 < 2 * C - x := by linarith [hx.2]
    have hi := hasDerivAt_id x
    have hh := ((((hi.const_sub (2 * C)).div hi hx.1.ne').log
      (div_pos hcx hx.1).ne').add ((hi.sub_const C).const_mul (2 / C)))
    convert hh using 1
    · rfl
    · change -1 / (2 * C - x) - 1 / x + 2 / C =
        (-1 * x - (2 * C - x) * 1) / x ^ 2 / ((2 * C - x) / x) + 2 / C * 1
      field_simp [hC.ne', hcx.ne', hx.1.ne'] <;> ring
  have ha : AntitoneOn g (Set.Ioc 0 C) := by
    apply antitoneOn_of_deriv_nonpos (convex_Ioc 0 C)
    · exact fun x hx => (hd x hx).continuousAt.continuousWithinAt
    · exact fun x hx => (hd x (interior_subset hx)).differentiableAt.differentiableWithinAt
    · intro x hx
      have hxi : x ∈ Set.Ioc 0 C := interior_subset hx
      have hcx : 0 < 2 * C - x := by linarith [hxi.2]
      rw [(hd x hxi).deriv]
      apply (mul_le_mul_iff_left₀ (mul_pos (mul_pos hC hxi.1) hcx)).mp
      rw [zero_mul]
      have he : (-1 / (2 * C - x) - 1 / x + 2 / C) * (C * x * (2 * C - x)) =
          -2 * (C - x) ^ 2 := by field_simp [hC.ne', hxi.1.ne', hcx.ne'] <;> ring
      rw [he]
      exact mul_nonpos_of_nonpos_of_nonneg (by norm_num) (sq_nonneg _)
  have hh := ha (show ξ ∈ Set.Ioc 0 C from ⟨hξ, hξC⟩)
    (show C ∈ Set.Ioc 0 C from ⟨hC, le_rfl⟩) hξC
  have hzero : g C = 0 := by
    simp [g, show 2 * C - C = C by ring, hC.ne']
  rw [hzero] at hh
  dsimp [g] at hh
  rw [neg_div, neg_mul]
  linarith only [hh]

open BoydClean.Below in
theorem fOut_deriv_at_cap {L : ℕ} {h : ℝ} (hL : 0 < L) :
    HasDerivAt (fOut L h) (-2 / C - h / 2 * deriv (J L) C) C := by
  have hC : 0 < C := by norm_num [BoydNine.C]
  have hi := hasDerivAt_id C
  have harg := hi.const_sub (2 * C)
  have he : 2 * C - C = C := by ring
  have hJ : HasDerivAt (J L) (deriv (J L) C) (2 * C - C) := by
    rw [he, (j_deriv hL hC).deriv]
    exact j_deriv hL hC
  have hd := (hJ.comp C harg).const_mul (h / 2)
  have hargC : 0 < 2 * C - C := by linarith
  have hl := (harg.div hi hC.ne').log (div_pos hargC hC).ne'
  convert hl.add hd using 1
  · rfl
  · change -2 / C - h / 2 * deriv (J L) C =
      (-1 * C - (2 * C - C) * 1) / C ^ 2 / ((2 * C - C) / C) +
        h / 2 * (deriv (J L) C * -1)
    rw [he]
    field_simp [hC.ne'] <;> ring

open BoydClean.Below in
theorem fOut_deriv_le {L : ℕ} {h : ℝ} (hs : Spectral L h) :
    deriv (fOut L h) C ≤ -2 / C + h / (2 * C ^ 2) := by
  have hC : 0 < C := by norm_num [BoydNine.C]
  have hbound := mul_le_mul_of_nonneg_left (neg_deriv_J_le hs.1 hC)
    (div_nonneg hs.2.1 (show (0 : ℝ) ≤ 2 by norm_num))
  rw [(fOut_deriv_at_cap hs.1).deriv]
  have he : h / (2 * C ^ 2) = h / 2 * (C⁻¹ ^ 2) := by
    rw [inv_pow]
    field_simp [hC.ne']
  rw [he]
  linarith only [hbound]

open BoydClean.Below in
theorem fOut_tangent {L : ℕ} {h ξ : ℝ} (hs : Spectral L h) (hξ : 0 < ξ) (hξC : ξ ≤ C) :
    fOut L h C + deriv (fOut L h) C * (ξ - C) ≤ fOut L h ξ := by
  have hC : 0 < C := by norm_num [BoydNine.C]
  have hXC : C ≤ 2 * C - ξ := by linarith
  have hh := mul_le_mul_of_nonneg_left (j_tangent hs.1 hC hXC)
    (div_nonneg hs.2.1 (show (0 : ℝ) ≤ 2 by norm_num))
  have hl := log_ratio_tangent hC hξ hξC
  rw [(fOut_deriv_at_cap hs.1).deriv]
  simp only [fOut, show 2 * C - C = C by ring, div_self hC.ne', Real.log_one, zero_add]
  have he : h / 2 * (J L C + deriv (J L) C * (2 * C - ξ - C)) +
      (-2 / C) * (ξ - C) =
      h / 2 * J L C + (-2 / C - h / 2 * deriv (J L) C) * (ξ - C) := by ring
  rw [← he]
  linarith only [hh, hl]

open BoydClean.Below in
/-- The outside cost is bounded below by the tangent with the row's
conservative derivative upper bound. -/
theorem outside_tangent_row {L : ℕ} {h ξ : ℝ} (hs : Spectral L h) (hξ : 0 < ξ)
    (hξC : ξ ≤ C) :
    fOut L h C + (-2 / C + h / (2 * C ^ 2)) * (ξ - C) ≤ fOut L h ξ :=
  (add_le_add (le_refl _) (mul_le_mul_of_nonpos_right (fOut_deriv_le hs)
    (sub_nonpos.mpr hξC))).trans (fOut_tangent hs hξ hξC)
section Interface

open BoydClean.Below Finset

private theorem C_pos : 0 < C := by norm_num [BoydNine.C]

private theorem sign_cases (P : ℤ[X]) : sign P = 1 ∨ sign P = -1 := by
  unfold sign
  split <;> simp

theorem row_nonvanishing {P : ℤ[X]} {r : Row} (hP : NonReciprocalUnit P)
    (hr : SmallHouse P) (hu : r.Admits (u P)) (cert : FactorCertificates r) :
    ∀ a ∈ rts P, r.AuxNonzero (beta P a) := by
  intro a ha q hq hzero
  obtain ⟨f, hprim, hlead, hfirr, hfzero, hcase⟩ := cert.cover q hq _ hzero
  have haI : IsIntegral ℤ a := ⟨P, hP.admissible.monic, (mem_aroots.mp ha).2⟩
  have hβ : IsIntegral ℤ (beta P a) := (isIntegral_intCast (sign P)).mul (haI.pow _)
  have hfzeroInt : aeval (beta P a) f = 0 := by
    simpa [NineTrace.evalAux, aeval_def, eval_map] using hfzero
  have hf : f.Monic := monic_of_primitive_integral_root hprim hlead hfirr hβ hfzeroInt
  have hdeg : (f.map (algebraMap ℤ ℚ)).natDegree = f.natDegree := hf.natDegree_map _
  have hfzero' : aeval (beta P a) (f.map (algebraMap ℤ ℚ)) = 0 := by
    rw [aeval_map_algebraMap, hfzeroInt]
  have hh : ExcludedFactor (f.map (algebraMap ℤ ℚ)) C r.upper r.openUpper := by
    unfold FactorExclusion at hcase
    rcases hcase with (h | ⟨ho, h⟩) | (hn | hn) | he | ⟨b, hb, h⟩ | ⟨b, hb, h⟩
    · refine Or.inl ?_
      rw [hdeg]
      exact_mod_cast h
    · refine Or.inr (Or.inl ⟨ho, ?_⟩)
      rw [hdeg]
      exact_mod_cast h
    · exact (hn hf).elim
    · have hnot : f.coeff 0 ≠ 1 ∧ f.coeff 0 ≠ -1 := by
        simpa [Int.isUnit_iff, not_or] using hn
      refine Or.inr (Or.inr (Or.inr (Or.inr (Or.inr ⟨?_, ?_⟩))))
      · simpa using hnot.1
      · intro hc
        have hc' : (f.coeff 0 : ℚ) = ((-1 : ℤ) : ℚ) := by simpa [coeff_map] using hc
        exact hnot.2 (by exact_mod_cast hc')
    · have hpi := (hP.admissible.monic.irreducible_iff_irreducible_map_fraction_map (K := ℚ)).mp
        hP.admissible.irred
      have hcu := signed_factor_coeff_zero hP.admissible.monic hpi hP.unit (hf.map _) hfirr
        (sign_cases P) (m P) ha hfzero'
      have hc : f.coeff 0 ≠ 0 := by
        intro hz
        simp [coeff_map, hz] at hcu
      have hd : 0 < f.natDegree := by
        rw [← hdeg]
        exact hfirr.natDegree_pos
      exact Or.inr (Or.inr (Or.inl (equal_traces_of_coefficients hf hd hc he)))
    · have hb' : aeval b (f.map (algebraMap ℤ ℚ)) = 0 := by
        rw [aeval_map_algebraMap]
        simpa [NineTrace.evalAux, aeval_def, eval_map] using hb
      exact Or.inr (Or.inr (Or.inr (Or.inl ⟨b, hb', h⟩)))
    · have hb' : aeval b (f.map (algebraMap ℤ ℚ)) = 0 := by
        rw [aeval_map_algebraMap]
        simpa [NineTrace.evalAux, aeval_def, eval_map] using hb
      exact Or.inr (Or.inr (Or.inr (Or.inr (Or.inl ⟨b, hb', h⟩))))
  exact signed_factor_ne_zero hP C_pos hu.1.2 hu.2 hr (sign_cases P) (hf.map _) hfirr hh a ha hfzero'

private def weightDen (r : Row) : ℕ := ∏ j : Fin r.auxiliary.length, r.auxiliary[j.1].weight.den

private def clearedAux (r : Row) : Auxiliary (Fin r.auxiliary.length) where
  factors := univ
  Q j := r.auxiliary[j.1].polynomial
  numerator j := r.auxiliary[j.1].weight.num.toNat * (weightDen r / r.auxiliary[j.1].weight.den)
  denominator := weightDen r
  harmonics := Icc 2 r.N
  γ := r.gamma

private theorem den_pos (r : Row) : 0 < (clearedAux r).denominator := by
  change 0 < ∏ j : Fin r.auxiliary.length, r.auxiliary[j.1].weight.den
  exact Finset.prod_pos fun _ _ => Rat.pos _

private theorem cleared_weight {r : Row} (hp : ∀ q ∈ r.auxiliary, 0 < q.weight)
    (i : Fin r.auxiliary.length) :
    ((clearedAux r).numerator i : ℝ) / (clearedAux r).denominator =
      (r.auxiliary[i.1].weight : ℝ) := by
  let w := r.auxiliary[i.1].weight
  have hw : 0 < w := hp _ (List.getElem_mem i.isLt)
  have hwn : 0 ≤ w.num := by
    have := Rat.num_pos.mpr hw
    omega
  have hD : (0 : ℝ) < weightDen r := by exact_mod_cast den_pos r
  have hd : (0 : ℝ) < w.den := by exact_mod_cast Rat.pos w
  have hdvd : w.den ∣ weightDen r := Finset.dvd_prod_of_mem
    (fun j : Fin r.auxiliary.length => r.auxiliary[j.1].weight.den) (mem_univ i)
  have hdiv : ((weightDen r / w.den : ℕ) : ℝ) * w.den = weightDen r := by
    exact_mod_cast Nat.div_mul_cancel hdvd
  change ((w.num.toNat * (weightDen r / w.den) : ℕ) : ℝ) / weightDen r = (w : ℝ)
  rw [Nat.cast_mul, ← Int.cast_natCast, Int.toNat_of_nonneg hwn, Rat.cast_def]
  field_simp [hD.ne', hd.ne']
  exact hdiv

private theorem cleared_num_pos {r : Row} (hp : ∀ q ∈ r.auxiliary, 0 < q.weight)
    (i : Fin r.auxiliary.length) : 0 < (clearedAux r).numerator i := by
  have hw := cleared_weight hp i
  have hi : (0 : ℝ) < (r.auxiliary[i.1].weight : ℝ) := by
    exact_mod_cast hp _ (List.getElem_mem i.isLt)
  have hD : (0 : ℝ) < (clearedAux r).denominator := by exact_mod_cast den_pos r
  have h := (div_pos_iff_of_pos_right hD).mp (hw.symm ▸ hi)
  exact_mod_cast h

private theorem cleared_nonvanishing {r : Row} {z : ℂ} :
    (clearedAux r).Nonvanishing z ↔ r.AuxNonzero z := by
  simp only [Auxiliary.Nonvanishing, clearedAux, mem_univ, true_implies, Row.AuxNonzero]
  constructor
  · intro h q hq
    obtain ⟨i, hi, rfl⟩ := List.mem_iff_getElem.mp hq
    exact h ⟨i, hi⟩
  · intro h i
    exact h _ (List.getElem_mem i.isLt)

private theorem cleared_V {r : Row} (hp : ∀ q ∈ r.auxiliary, 0 < q.weight) (z : ℂ) :
    (clearedAux r).V z = r.V z := by
  unfold Auxiliary.V Auxiliary.harmonic Row.V
  simp_rw [cleared_weight hp]
  simp only [clearedAux]
  rw [Fin.sum_univ_fun_getElem r.auxiliary
    (fun q => (q.weight : ℝ) * Real.log ‖NineTrace.evalAux q.polynomial z‖)]

private theorem cleared_circle {r : Row} (hp : ∀ q ∈ r.auxiliary, 0 < q.weight)
    {radius M : ℝ} (h : LogCircleCap r radius M) :
    (clearedAux r).CircleCap radius M :=
  (clearedAux r).circleCap_of_value_cap (den_pos r) (fun j _ => cleared_num_pos hp j)
    (fun z hz hne => (cleared_V hp z).trans_le (h z hz (cleared_nonvanishing.mp hne)))

theorem row_circle_interp {r : Row} {l U A B : ℝ} (hp : ∀ q ∈ r.auxiliary, 0 < q.weight)
    (hLU : l < U) (hA : LogCircleCap r (Real.exp l) A) (hB : LogCircleCap r (Real.exp U) B)
    (z : ℂ) (hzl : Real.exp l ≤ ‖z‖) (hzU : ‖z‖ ≤ Real.exp U) (hne : r.AuxNonzero z) :
    r.V z ≤ linearBetween l U A B (Real.log ‖z‖) := by
  rw [← cleared_V hp z]
  refine ((clearedAux r).value_le_between_circles (den_pos r) hLU
    (cleared_circle hp hA) (cleared_circle hp hB)
    (cleared_nonvanishing.mpr hne) hzl hzU).trans_eq ?_
  unfold linearBetween
  ring

theorem row_disc_cap {r : Row} {radius cap : ℝ} (hp : ∀ q ∈ r.auxiliary, 0 < q.weight)
    (hR : 0 < radius) (hcap : LogCircleCap r radius cap)
    (z : ℂ) (hz : ‖z‖ ≤ radius) (hne : r.AuxNonzero z) : r.V z ≤ cap := by
  rw [← cleared_V hp z]
  exact (clearedAux r).value_le_innermost_disk (den_pos r) hR
    (cleared_circle hp hcap) (cleared_nonvanishing.mpr hne) hz

private theorem spectralWeight_pos_on_nonneg {L : ℕ} {h t : ℝ}
    (hs : Spectral L h) : 0 < spectralWeight L h t := by
  have hL : (0 : ℝ) < L := by exact_mod_cast hs.1
  have hh : 0 ≤ h := hs.2.1
  have hmax : t * (1 - t / (L : ℝ)) ≤ L / 4 := by
    apply (mul_le_mul_iff_right₀ hL).mp
    calc
      _ = (L : ℝ) / 4 * L - (t - L / 2) ^ 2 := by field_simp [hL.ne']; ring
      _ ≤ _ := sub_le_self _ (sq_nonneg _)
      _ = _ := by ring
  have hlt : h * ((L : ℝ) / 4) < 1 := by
    have h' := (lt_div_iff₀ hL).mp hs.2.2.1
    nlinarith
  unfold spectralWeight
  by_cases ht : 0 ≤ 1 - t / (L : ℝ)
  · rw [max_eq_right ht, mul_assoc]
    exact sub_pos.mpr ((mul_le_mul_of_nonneg_left hmax hh).trans_lt hlt)
  · rw [max_eq_left (le_of_not_ge ht), mul_zero]
    norm_num

private theorem row_kappa_nonneg {r : Row} {t : ℝ}
    (hu : r.InClosed t) (cert : ScalarCertificates r) : 0 ≤ r.kappa t := by
  have ht := cert.head.left_pos.trans_le hu.1
  have hW : 0 < r.W t := spectralWeight_pos_on_nonneg cert.spectral
  have hK : 0 < K t := div_pos (mul_pos (by norm_num)
    (Real.sinh_pos_iff.mpr (mul_pos C_pos ht))) ht
  have hh : 0 < (r.head : ℝ) := (by norm_num : (0 : ℝ) < 1 / 8).trans cert.head.head_gt
  have hell := cert.ell_pos hu
  unfold Row.kappa Row.D Row.p
  positivity

theorem row_outside_cap {r : Row} {t ξ : ℝ} {z : ℂ}
    (hu : r.InClosed t) (hξ : 0 < ξ) (hξC : ξ ≤ C) (cert : RowCertificates r)
    (hz : ‖z‖ = Real.exp (t * ξ)) (hne : r.AuxNonzero z) :
    r.V z - r.kappa t * fOut r.width r.tilt ξ ≤
      r.outBase t + (r.outLogPrice t - r.kappa t * r.derivUpper) * ξ := by
  have ht := cert.scalar.head.left_pos.trans_le hu.1
  have hU := ht.trans_le hu.2
  have hT := mul_pos C_pos hU
  have hF := cert.circles.inward (0, r.F) (by simp [Row.grid])
  have hlarge : ‖z‖ ≤ Real.exp (C * (r.upper : ℝ)) := by
    rw [hz]
    exact Real.exp_le_exp.mpr ((mul_le_mul_of_nonneg_left hξC ht.le).trans
      (by rw [mul_comm t C]; exact mul_le_mul_of_nonneg_left hu.2 C_pos.le))
  have hV := row_circle_interp cert.scalar.weights_pos (l := 0) hT (by simpa using hF)
    cert.circles.outer z
    (by rw [Real.exp_zero, hz]; exact Real.one_le_exp (mul_nonneg ht.le hξ.le)) hlarge hne
  rw [hz, Real.log_exp] at hV
  have hc := mul_le_mul_of_nonneg_left (outside_tangent_row cert.scalar.spectral hξ hξC)
    (row_kappa_nonneg hu cert.scalar)
  change r.kappa t * (fOut r.width r.tilt C + r.derivUpper * (ξ - C)) ≤ _ at hc
  unfold linearBetween at hV
  rw [sub_zero, sub_zero] at hV
  have hb : ((r.B : ℝ) - r.F) * (t * ξ) / (C * r.upper) = r.outLogPrice t * ξ := by
    unfold Row.outLogPrice
    ring
  rw [hb] at hV
  unfold Row.outBase
  nlinarith only [hV, hc]

private theorem j_nonneg {L : ℕ} (hL : 0 < L) (X : ℝ) : 0 ≤ J L X := by
  have hk : (0 : ℝ) ≤ 2 * (L : ℝ) := by positivity
  have hs := Real.add_one_le_exp (-(2 * (L : ℝ) * X))
  exact div_nonneg (mul_nonneg hk (by linarith)) (sq_nonneg _)

private theorem row_tail_lower (eng : Energy) {r : Row} {t w₀ w : ℝ}
    (cert : ScalarCertificates r) (hw₀ : 0 < w₀) (hw : w₀ ≤ w) :
    2 * Gamma r.width r.tilt w₀ * (t * w - Real.log 2) ≤ fIn r.width r.tilt w t := by
  have hw' := hw₀.trans_le hw
  have hG := eng.gamma_mono cert.spectral hw₀ hw' hw
  have hG₀ := eng.gamma_one_le cert.spectral hw₀
  have hdiag : 0 ≤ diagonalIn r.width r.tilt w := by
    unfold diagonalIn
    exact add_nonneg
      (Real.log_nonneg (le_add_of_nonneg_right
        (div_nonneg (mul_nonneg (by norm_num) C_pos.le) hw'.le)))
      (mul_nonneg (div_nonneg cert.spectral.2.1 (by norm_num))
        (j_nonneg cert.spectral.1 _))
  have hcosh : t * w - Real.log 2 ≤ Real.log (Real.cosh (t * w)) := by
    rw [show t * w - Real.log 2 = Real.log (Real.exp (t * w) / 2) by
      rw [Real.log_div (Real.exp_pos _).ne' (by norm_num), Real.log_exp]]
    apply Real.log_le_log (by positivity)
    rw [Real.cosh_eq]
    linarith [Real.exp_pos (-(t * w))]
  calc
    _ ≤ 2 * Gamma r.width r.tilt w₀ * Real.log (Real.cosh (t * w)) :=
      mul_le_mul_of_nonneg_left hcosh (by positivity [hG₀])
    _ ≤ 2 * Gamma r.width r.tilt w * Real.log (Real.cosh (t * w)) :=
      mul_le_mul_of_nonneg_right (by gcongr) (Real.log_nonneg (Real.one_le_cosh _))
    _ ≤ _ := by unfold fIn; linarith

theorem row_inside_cap (eng : Energy) {r : Row} {t w : ℝ} {z : ℂ}
    (hu : r.InClosed t) (hw : 0 < w) (cert : RowCertificates r)
    (hz : ‖z‖ = Real.exp (-t * w)) (hne : r.AuxNonzero z) :
    r.V z - r.kappa t * fIn r.width r.tilt w t ≤ r.A t + (r.b : ℝ) * w := by
  classical
  let g := r.grid
  let ent (i : ℕ) := g[i]?.getD (0, r.F)
  let y := t * w
  have ht := cert.scalar.head.left_pos.trans_le hu.1
  have hy : 0 < y := mul_pos ht hw
  have hz' : ‖z‖ = Real.exp (-y) := by simpa [y, neg_mul] using hz
  have hg1 : 1 < g.length := by
    have hlen := List.length_pos_iff.mpr cert.inward.nonempty
    simp [g, Row.grid]
    omega
  let k := g.length - 1
  have hk : k < g.length := by dsimp [k]; omega
  have hk0 : 0 < k := by dsimp [k]; omega
  have hent (i : ℕ) (hi : i < g.length) : ent i = g[i] := by
    simp [ent, getElem?_pos g i hi]
  have hlast : g.getLast?.getD (0, r.F) = ent k := by
    simp [ent, k, List.getLast?_eq_getElem?]
  have hzero : (ent 0).1 = 0 := by simp [ent, g, Row.grid]
  have horder {i j : ℕ} (hi : i < g.length) (hj : j < g.length) (hij : i < j) :
      ((ent i).1 : ℝ) < ((ent j).1 : ℝ) := by
    rw [hent i hi, hent j hj]
    exact_mod_cast (List.pairwise_iff_getElem.mp cert.inward.ordered) i j hi hj hij
  have hstar : 0 < ((ent k).1 : ℝ) := by
    have hh := horder (show 0 < g.length by omega) hk hk0
    simpa [hzero] using hh
  have circle (i : ℕ) (hi : i < g.length) :
      LogCircleCap r (Real.exp (-((ent i).1 : ℝ))) (ent i).2 :=
    cert.circles.inward _ (hent i hi ▸ List.getElem_mem hi)
  by_cases hyk : ((ent k).1 : ℝ) ≤ y
  · let w₀ := ((ent k).1 : ℝ) / t
    have hw₀ : 0 < w₀ := div_pos hstar ht
    have hw₀w : w₀ ≤ w := (div_le_iff₀ ht).mpr (by simpa [y, mul_comm] using hyk)
    have hV := row_disc_cap cert.scalar.weights_pos (Real.exp_pos _) (circle k hk) z
      (by rw [hz']; exact Real.exp_le_exp.mpr (neg_le_neg hyk)) hne
    have hκ := row_kappa_nonneg hu cert.scalar
    have hcost := mul_le_mul_of_nonneg_left (row_tail_lower eng (t := t) cert.scalar hw₀ hw₀w) hκ
    have htail := cert.inward.tail hu
    dsimp only at htail
    rw [show r.grid = g from rfl, hlast] at htail
    change (ent k).2 ≤ r.A t + (r.b : ℝ) * w₀ +
      r.kappa t * (2 * Gamma r.width r.tilt w₀) * (((ent k).1 : ℝ) - Real.log 2) ∧
      0 ≤ (r.b : ℝ) + r.kappa t * (2 * Gamma r.width r.tilt w₀) * t at htail
    have hl := mul_nonneg htail.2 (sub_nonneg.mpr hw₀w)
    have he : t * w₀ = ((ent k).1 : ℝ) := by dsimp [w₀]; field_simp
    nlinarith only [hV, hcost, htail.1, hl,
      congrArg (fun x : ℝ => r.kappa t * (2 * Gamma r.width r.tilt w₀) * x) he]
  · have hex : ∃ i, i < g.length ∧ y ≤ ((ent i).1 : ℝ) := ⟨k, hk, le_of_not_ge hyk⟩
    let j := Nat.find hex
    have hj := Nat.find_spec hex
    have hj0 : 0 < j := by
      by_contra! h
      have he : j = 0 := by omega
      have hh : y ≤ ((ent j).1 : ℝ) := hj.2
      rw [he, hzero, Rat.cast_zero] at hh
      exact hy.not_ge hh
    let i := j - 1
    have hij : i + 1 = j := by dsimp [i]; omega
    have hi : i < g.length := by omega
    have hi' : i < j := by omega
    have hlo : ((ent i).1 : ℝ) ≤ y := by
      by_contra! h
      exact Nat.find_min hex hi' ⟨hi, h.le⟩
    have hhi : y ≤ ((ent (i + 1)).1 : ℝ) := by rw [hij]; exact hj.2
    have hbound : i + 1 < g.length := by omega
    have hlt := horder hi hbound (Nat.lt_succ_self i)
    have hV := row_circle_interp cert.scalar.weights_pos (neg_lt_neg hlt)
      (circle (i + 1) hbound) (circle i hi) z
      (by rw [hz']; exact Real.exp_le_exp.mpr (neg_le_neg hhi))
      (by rw [hz']; exact Real.exp_le_exp.mpr (neg_le_neg hlo)) hne
    rw [hz', Real.log_exp] at hV
    have hchord : linearBetween (-((ent (i + 1)).1 : ℝ)) (-((ent i).1 : ℝ))
        (ent (i + 1)).2 (ent i).2 (-y) =
        linearBetween (ent i).1 (ent (i + 1)).1 (ent i).2 (ent (i + 1)).2 y := by
      unfold linearBetween
      rw [show -((ent i).1 : ℝ) - -((ent (i + 1)).1 : ℝ) =
        ((ent (i + 1)).1 : ℝ) - (ent i).1 by ring]
      field_simp [sub_ne_zero.mpr hlt.ne']
      <;> ring
    rw [hchord] at hV
    have hnum := cert.inward.strips hu i hbound y hlo hhi hy
    change linearBetween (ent i).1 (ent (i + 1)).1 (ent i).2 (ent (i + 1)).2 y ≤
      r.A t + (r.b : ℝ) * (y / t) + r.kappa t * fIn r.width r.tilt (y / t) t at hnum
    rw [show y / t = w by dsimp [y]; exact mul_div_cancel_left₀ w ht.ne'] at hnum
    linarith only [hV, hnum]

/-- Every auxiliary logarithm has nonnegative root average by the integer
resultant. Reindexing by Fin preserves all list and multiset multiplicities. -/
theorem row_log_average {P : ℤ[X]} {r : Row} (hP : NonReciprocalUnit P)
    (hw : ∀ q ∈ r.auxiliary, 0 < q.weight)
    (hne : ∀ a ∈ rts P, r.AuxNonzero (beta P a)) :
    moment P 1 + (∑ j ∈ Icc 2 r.N, r.gamma j * moment P j) ≤
      rootAvg P (rts P) (fun a => r.V (beta P a)) := by
  let l := (rts P).toList
  let z (i : Fin l.length) := beta P l[i.1]
  have hz (i : Fin l.length) : l[i.1] ∈ rts P := Multiset.mem_toList.mp (List.getElem_mem i.isLt)
  have hsum (f : ℂ → ℝ) : ∑ i, f (z i) =
      ((rts P).map (fun a => f (beta P a))).sum := by
    unfold z
    rw [Fin.sum_univ_fun_getElem l (fun a => f (beta P a))]
    simp [l]
  have haux : 0 ≤ ∑ j : Fin r.auxiliary.length, ∑ i : Fin l.length,
      (r.auxiliary[j.1].weight : ℝ) * Real.log ‖NineTrace.evalAux r.auxiliary[j.1].polynomial (z i)‖ := by
    apply Finset.sum_nonneg
    intro j _
    rw [← Finset.mul_sum, hsum (fun b => Real.log ‖NineTrace.evalAux r.auxiliary[j.1].polynomial b‖)]
    exact mul_nonneg (by exact_mod_cast (hw _ (List.getElem_mem j.isLt)).le)
      (NineTrace.sum_log_signed_eval_nonneg hP.admissible.monic (sign P) (m P)
        (fun a ha => hne a ha _ (List.getElem_mem j.isLt)))
  have hd : (0 : ℝ) < d P := by exact_mod_cast hP.admissible.natDegree_pos
  have hv := hsum r.V
  have hpoint (b : ℂ) : r.V b = b.re +
      (∑ j ∈ Icc 2 r.N, r.gamma j * (b ^ j).re) +
      ∑ j : Fin r.auxiliary.length,
        (r.auxiliary[j.1].weight : ℝ) * Real.log ‖NineTrace.evalAux r.auxiliary[j.1].polynomial b‖ := by
    unfold Row.V
    rw [Fin.sum_univ_fun_getElem r.auxiliary
      (fun q => (q.weight : ℝ) * Real.log ‖NineTrace.evalAux q.polynomial b‖)]
    simp [Complex.add_re, Complex.re_sum, Complex.mul_re]
  conv_lhs at hv =>
    simp only [hpoint, sum_add_distrib]
  rw [sum_comm (t := Icc 2 r.N),
    sum_comm (s := (univ : Finset (Fin l.length))) (t := (univ : Finset (Fin r.auxiliary.length)))] at hv
  have hm₁ : ∑ i, (z i).re = (moment P 1) * d P := by
    rw [hsum (fun b => b.re)]
    simp [moment, rootAvg, hd.ne']
  have hmj (j : ℕ) : (∑ i, r.gamma j * ((z i) ^ j).re) = (r.gamma j * moment P j) * d P := by
    rw [← Finset.mul_sum, hsum (fun b => (b ^ j).re)]
    simp [moment, rootAvg, mul_assoc, hd.ne']
  rw [hm₁] at hv
  simp_rw [hmj] at hv
  change _ ≤ ((rts P).map (fun a => r.V (beta P a))).sum / d P
  refine (le_div_iff₀ hd).mpr ?_
  rw [add_mul, Finset.sum_mul, ← hv]
  linarith only [haux]

/-- The implementation of the shared L4 interface. -/
theorem radialCaps : RadialCaps :=
  ⟨row_circle_interp, row_disc_cap, row_nonvanishing, row_inside_cap,
    outside_tangent_row, row_outside_cap, row_log_average⟩

end Interface

end
end BoydClean.BelowRadial

#print axioms BoydClean.BelowRadial.Auxiliary.insideCap_of_frozen_circles
#print axioms BoydClean.BelowRadial.Auxiliary.value_le_outer
#print axioms BoydClean.BelowRadial.inside_cost_tail
#print axioms BoydClean.BelowRadial.outside_tangent
#print axioms BoydClean.BelowRadial.neg_deriv_J_le
#print axioms BoydClean.BelowRadial.fOut_deriv_le
#print axioms BoydClean.BelowRadial.fOut_tangent
#print axioms BoydClean.BelowRadial.outside_tangent_row
#print axioms BoydClean.BelowRadial.row_nonvanishing
#print axioms BoydClean.BelowRadial.row_inside_cap
#print axioms BoydClean.BelowRadial.row_outside_cap
#print axioms BoydClean.BelowRadial.row_log_average
#print axioms BoydClean.BelowRadial.radialCaps
