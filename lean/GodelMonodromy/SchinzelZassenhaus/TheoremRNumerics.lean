import Mathlib
import Vendor.MlgrahamDimitrov.LayerCake

/-!
# Theorem R at the level `λ = 4`: the crude numerics

`explore/NEXT-TARGET.md` §1 ("the numerics at the target constant are crude enough for Lean"):
for the doubled constant one needs only `x = R^{4n} < 4`, the fixed level `λ = 4`, and

* `m(ρ) ≤ π·ρ` on `[0, 1]` (from `arcsin s ≤ (π/2)·s`),
* `m(½) ≤ π/3` (from `arcsin s ≤ (π/3)·s` on `[0, ½]`, concavity of `sin`),
* `m(ρ) ≤ π·log 2` for `ρ < 1` (`LayerCake.integral_bound_ge`),

where `m(ρ) = ∫₀^ρ (2/s)·arcsin s ds` is the function in `theorem_J`. The per-spike budget at
`λ = 4` is `2π·log(4/3) ≈ 1.8076` per unit of degree; an off-circle pair of conjugates costs at
most `π log 2 + π/3 ≈ 3.2248` per two units of degree, and a circle conjugate at most
`2·m(¼) ≤ π/2 ≈ 1.5708` per unit. Both fit: `budget_pair` and `budget_circle` below.
-/

open Real intervalIntegral

namespace GodelMonodromy.TheoremR

/-- `m(ρ) = ∫₀^ρ (2/s)·arcsin s ds`, the layer-cake cost in Theorem J. -/
noncomputable def mfun (ρ : ℝ) : ℝ := ∫ s in (0 : ℝ)..ρ, 2 / s * Real.arcsin s

/-- The integrand of `m` is integrable on `[0, M]` for `M ≤ 1`. -/
theorem intervalIntegrable_m {M : ℝ} (hM0 : 0 ≤ M) (hM1 : M ≤ 1) :
    IntervalIntegrable (fun s => 2 / s * Real.arcsin s) MeasureTheory.volume 0 M := by
  have h := (LeanEval.LayerCake.intervalIntegrable_bound hM0 hM1).neg
  convert h using 1
  funext s
  simp

/-- The integrand of `m` is nonnegative on `[0, ∞)`. -/
theorem integrand_nonneg {s : ℝ} (hs : 0 ≤ s) : 0 ≤ 2 / s * Real.arcsin s :=
  mul_nonneg (div_nonneg (by norm_num) hs) (Real.arcsin_nonneg.mpr hs)

/-- The integrand of `m` is at most `π` on `[0, 1]`. -/
theorem integrand_le_pi {s : ℝ} (hs0 : 0 ≤ s) (hs1 : s ≤ 1) : 2 / s * Real.arcsin s ≤ π := by
  rcases hs0.eq_or_lt with rfl | hs
  · simp [Real.pi_pos.le]
  · have h := LeanEval.LayerCake.arcsin_le_half_pi_mul hs0 hs1
    rw [div_mul_eq_mul_div, div_le_iff₀ hs]
    linarith

/-- `m` is monotone on `[0, 1]`. -/
theorem mfun_mono {a b : ℝ} (ha : 0 ≤ a) (hab : a ≤ b) (hb : b ≤ 1) : mfun a ≤ mfun b := by
  unfold mfun
  have hia := intervalIntegrable_m ha (hab.trans hb)
  have hib := intervalIntegrable_m (ha.trans hab) hb
  have hsub := intervalIntegral.integral_interval_sub_left hib hia
  have : 0 ≤ ∫ s in a..b, 2 / s * Real.arcsin s :=
    intervalIntegral.integral_nonneg hab fun s hs => integrand_nonneg (ha.trans hs.1)
  linarith

/-- `m(ρ) ≤ π·ρ` on `[0, 1]`. -/
theorem mfun_le_pi_mul {ρ : ℝ} (h0 : 0 ≤ ρ) (h1 : ρ ≤ 1) : mfun ρ ≤ π * ρ := by
  unfold mfun
  have := intervalIntegral.integral_mono_on h0 (intervalIntegrable_m h0 h1)
    (intervalIntegrable_const (c := π)) fun s hs => integrand_le_pi hs.1 (hs.2.trans h1)
  simpa [mul_comm] using this

/-- `m(ρ) ≤ π·log 2` for `0 ≤ ρ < 1` (the vendored `LayerCake.integral_bound_ge`). -/
theorem mfun_le_pi_log_two {ρ : ℝ} (h0 : 0 ≤ ρ) (h1 : ρ < 1) : mfun ρ ≤ π * Real.log 2 := by
  have h := LeanEval.LayerCake.integral_bound_ge h0 h1
  rw [intervalIntegral.integral_neg] at h
  unfold mfun
  linarith

/-- `sin t ≥ (3/π)·t` on `[0, π/6]`: the chord of the concave `sin` from `0` to `π/6`. -/
theorem sin_ge_chord {t : ℝ} (h0 : 0 ≤ t) (h1 : t ≤ π / 6) : 3 / π * t ≤ Real.sin t := by
  have hpi := Real.pi_pos
  set θ : ℝ := t / (π / 6) with hθ
  have hθ0 : 0 ≤ θ := div_nonneg h0 (by positivity)
  have hθ1 : θ ≤ 1 := (div_le_one (by positivity)).mpr h1
  have hc := (strictConcaveOn_sin_Icc.concaveOn).2
    (show (0 : ℝ) ∈ Set.Icc 0 π from ⟨le_rfl, hpi.le⟩)
    (show π / 6 ∈ Set.Icc 0 π from ⟨by positivity, by linarith⟩)
    (show 0 ≤ 1 - θ by linarith) hθ0 (by ring)
  simp only [smul_eq_mul, mul_zero, zero_add, Real.sin_zero, Real.sin_pi_div_six] at hc
  have ht : θ * (π / 6) = t := by rw [hθ]; field_simp
  rw [ht] at hc
  have : 3 / π * t = θ * (1 / 2) := by rw [hθ]; field_simp; ring
  linarith

/-- `arcsin s ≤ (π/3)·s` on `[0, ½]`. -/
theorem arcsin_le_third_pi_mul {s : ℝ} (h0 : 0 ≤ s) (h1 : s ≤ 1 / 2) :
    Real.arcsin s ≤ π / 3 * s := by
  have hpi := Real.pi_pos
  have ht0 : 0 ≤ Real.arcsin s := Real.arcsin_nonneg.mpr h0
  have ht1 : Real.arcsin s ≤ π / 6 := by
    have : Real.arcsin (1 / 2) = π / 6 := by
      rw [← Real.sin_pi_div_six, Real.arcsin_sin (by linarith) (by linarith)]
    rw [← this]
    exact Real.arcsin_le_arcsin h1
  have hs := sin_ge_chord ht0 ht1
  rw [Real.sin_arcsin (by linarith) (by linarith)] at hs
  have : Real.arcsin s = π / 3 * (3 / π * Real.arcsin s) := by field_simp
  rw [this]
  exact mul_le_mul_of_nonneg_left hs (by positivity)

/-- `m(½) ≤ π/3`. -/
theorem mfun_half_le : mfun (1 / 2) ≤ π / 3 := by
  have hpi := Real.pi_pos
  unfold mfun
  have h := intervalIntegral.integral_mono_on (by norm_num : (0 : ℝ) ≤ 1 / 2)
    (intervalIntegrable_m (by norm_num) (by norm_num)) (intervalIntegrable_const (c := 2 * π / 3))
    fun s hs => by
      rcases hs.1.eq_or_lt with h | h
      · rw [← h]; simp; positivity
      · have := arcsin_le_third_pi_mul hs.1 hs.2
        rw [div_mul_eq_mul_div, div_le_iff₀ h]
        linarith
  simp at h
  linarith

/-- `log(4/3) > 0.2675`, via `log(4/3) = 2·log(2/√3)` and `log y ≥ 1 − 1/y`. -/
theorem log_four_thirds_gt : (2675 : ℝ) / 10000 < Real.log (4 / 3) := by
  have h3 : Real.sqrt 3 < 17321 / 10000 := by
    rw [Real.sqrt_lt' (by norm_num)]; norm_num
  have h3pos : 0 < Real.sqrt 3 := Real.sqrt_pos.mpr (by norm_num)
  have hy : 0 < 2 / Real.sqrt 3 := by positivity
  have hlog := Real.one_sub_inv_le_log_of_pos hy
  have hsq : (2 / Real.sqrt 3) ^ 2 = 4 / 3 := by
    rw [div_pow, Real.sq_sqrt (by norm_num)]; norm_num
  have heq : Real.log (4 / 3) = 2 * Real.log (2 / Real.sqrt 3) := by
    rw [← hsq, Real.log_pow]; push_cast; ring
  rw [heq]
  have hinv : (2 / Real.sqrt 3)⁻¹ = Real.sqrt 3 / 2 := by rw [inv_div]
  rw [hinv] at hlog
  linarith

/-- **Budget of an off-circle pair** at `λ = 4`: `π log 2 + π/3 < 4π·log(4/3)`
(`3.2248 < 3.6152`). -/
theorem budget_pair : π * Real.log 2 + π / 3 < 2 * (2 * π * Real.log (4 / 3)) := by
  have hpi := Real.pi_pos
  have h2 := Real.log_two_lt_d9
  have h43 := log_four_thirds_gt
  nlinarith

/-- **Budget of a circle conjugate** at `λ = 4`: `2·(π/4) < 2π·log(4/3)` (`1.5708 < 1.8076`). -/
theorem budget_circle : 2 * (π * (1 / 4)) < 2 * π * Real.log (4 / 3) := by
  have hpi := Real.pi_pos
  have h43 := log_four_thirds_gt
  nlinarith

/-- `m(ρ) ≤ π/3 + π·(ρ − ½)` for `½ ≤ ρ ≤ 1` (`m(½) ≤ π/3`, integrand `≤ π`). -/
theorem mfun_le_of_half_le {ρ : ℝ} (h0 : 1 / 2 ≤ ρ) (h1 : ρ ≤ 1) :
    mfun ρ ≤ π / 3 + π * (ρ - 1 / 2) := by
  have hia := intervalIntegrable_m (by norm_num : (0 : ℝ) ≤ 1 / 2) (by norm_num)
  have hib := intervalIntegrable_m (by linarith : (0 : ℝ) ≤ ρ) h1
  have hsub := intervalIntegral.integral_interval_sub_left hib hia
  have hmid : ∫ s in (1 / 2 : ℝ)..ρ, 2 / s * Real.arcsin s ≤ π * (ρ - 1 / 2) := by
    have hi : IntervalIntegrable (fun s => 2 / s * Real.arcsin s) MeasureTheory.volume (1 / 2) ρ :=
      (hia.symm.trans hib)
    have := intervalIntegral.integral_mono_on h0 hi (intervalIntegrable_const (c := π))
      fun s hs => integrand_le_pi (by linarith [hs.1]) (hs.2.trans h1)
    simpa [mul_comm] using this
  have hh := mfun_half_le
  unfold mfun at hh ⊢
  linarith

/-- **Pair budget at scale `s ≥ 0.95`**: `π log 2 + (π/3 + 0.0264·π) < 4π·log(4/3)`
(`3.308 < 3.615`). -/
theorem budget_pair_95 :
    π * Real.log 2 + (π / 3 + π * (264 / 10000)) < 2 * (2 * π * Real.log (4 / 3)) := by
  have hpi := Real.pi_pos
  have h2 := Real.log_two_lt_d9
  have h43 := log_four_thirds_gt
  nlinarith

/-- **Circle budget at scale `s ≥ 0.95`**: `2·π·(1/(4·0.95)) < 2π·log(4/3)` (`1.654 < 1.808`). -/
theorem budget_circle_95 : 2 * (π * (1 / (4 * (95 / 100)))) < 2 * π * Real.log (4 / 3) := by
  have hpi := Real.pi_pos
  have h43 := log_four_thirds_gt
  nlinarith

end GodelMonodromy.TheoremR
