import Mathlib.Analysis.SpecialFunctions.Log.Basic
import Mathlib.Analysis.SpecialFunctions.Trigonometric.Basic

namespace BoydClean.Reciprocal

open Real

noncomputable section

structure CutSystems (s c d : ℝ) (SqrtRational : Prop) where
  capDiscNeedles : ℝ
  capImage₁ : ℝ
  capImage₂ : ℝ
  gapMeasure₁ : ℝ
  gapMeasure₂ : ℝ
  gapCount₁ : ℕ
  gapCount₂ : ℕ
  needleMeasure : ℝ
  capImage₁_nonneg : 0 ≤ capImage₁
  capImage₂_nonneg : 0 ≤ capImage₂
  gapMeasure₁_nonneg : 0 ≤ gapMeasure₁
  gapMeasure₂_nonneg : 0 ≤ gapMeasure₂
  needleMeasure_nonneg : 0 ≤ needleMeasure
  one_le_gapCount₁ : 1 ≤ gapCount₁
  one_le_gapCount₂ : 1 ≤ gapCount₂
  robinson₁ : capDiscNeedles * capImage₁ ^ 2 < 1 → SqrtRational
  robinson₂ : capDiscNeedles * capImage₂ ^ 2 < 1 → SqrtRational
  haliste₁ : capImage₁ ^ gapCount₁ ≤ cos (π * gapMeasure₁ / 2)
  haliste₂ : capImage₂ ^ gapCount₂ ≤ cos (π * gapMeasure₂ / 2)
  needleCapacity : capDiscNeedles ≤ exp (5 / 2 * s * c ^ 2 / d)
  needleHarmonicMeasure : needleMeasure ≤ 3 * s * c / π
  measure_sum : gapMeasure₁ + gapMeasure₂ + needleMeasure = 1
  gap_count : ((gapCount₁ + gapCount₂ : ℕ) : ℝ) ≤ (2 - s) * d

structure CutSystem (c d : ℝ) (SqrtRational : Prop) where
  capDiscNeedles : ℝ
  capImage : ℝ
  gapMeasure : ℝ
  gapCount : ℕ
  needleMeasure : ℝ
  capImage_nonneg : 0 ≤ capImage
  gapMeasure_nonneg : 0 ≤ gapMeasure
  needleMeasure_nonneg : 0 ≤ needleMeasure
  one_le_gapCount : 1 ≤ gapCount
  robinson : capDiscNeedles * capImage ^ 2 < 1 → SqrtRational
  haliste : capImage ^ gapCount ≤ cos (π * gapMeasure / 2)
  needleCapacity : capDiscNeedles ≤ exp (5 / 2 * c ^ 2 / d)
  needleHarmonicMeasure : needleMeasure ≤ 3 * c / π
  measure_sum : gapMeasure + needleMeasure = 1
  gap_count : (gapCount : ℝ) ≤ d

theorem one_le_of_robinson {Q : Prop} {x : ℝ} (h : x < 1 → Q) (hQ : ¬ Q) : 1 ≤ x :=
  not_lt.mp fun hx => hQ (h hx)

theorem arcSystem_bound {capD capS a : ℝ} {J : ℕ} (hJ : 1 ≤ J) (hcap0 : 0 ≤ capS) (ha0 : 0 ≤ a)
    (ha1 : a ≤ 1) (hr4 : 1 ≤ capD * capS ^ 2) (hhal : capS ^ J ≤ cos (π * a / 2)) :
    1 ≤ capD ∧ 0 ≤ cos (π * a / 2) ∧ 1 ≤ capD ^ J * cos (π * a / 2) ^ 2 := by
  have hcos0 : 0 ≤ cos (π * a / 2) := by
    apply Real.cos_nonneg_of_mem_Icc
    constructor <;> nlinarith [Real.pi_pos]
  have hS1 : capS ≤ 1 := by
    by_contra h
    push Not at h
    have : 1 < capS ^ J := one_lt_pow₀ h (by omega)
    linarith [Real.cos_le_one (π * a / 2)]
  have hS2 : capS ^ 2 ≤ 1 := pow_le_one₀ hcap0 hS1
  have hD : 1 ≤ capD := by
    by_contra h
    push Not at h
    rcases le_or_gt capD 0 with h0 | h0
    · nlinarith [sq_nonneg capS]
    · nlinarith [mul_le_mul_of_nonneg_left hS2 h0.le]
  refine ⟨hD, hcos0, ?_⟩
  have h1 : 1 ≤ (capD * capS ^ 2) ^ J := one_le_pow₀ hr4
  have h2 : (capD * capS ^ 2) ^ J = capD ^ J * (capS ^ J) ^ 2 := by ring
  have h3 : (capS ^ J) ^ 2 ≤ cos (π * a / 2) ^ 2 := pow_le_pow_left₀ (pow_nonneg hcap0 _) hhal 2
  have h4 : 0 ≤ capD ^ J := pow_nonneg (by linarith) _
  nlinarith [mul_le_mul_of_nonneg_left h3 h4]

theorem cos_mul_cos_le_cos_sq (u v : ℝ) : cos u * cos v ≤ cos ((u + v) / 2) ^ 2 := by
  rw [Real.cos_sq, show 2 * ((u + v) / 2) = u + v by ring]
  have h1 := Real.cos_add u v
  have h2 := Real.cos_sub u v
  have h3 := Real.cos_le_one (u - v)
  linarith

theorem exp_neg_div_le_of_one_le {capD x K : ℝ} {J k : ℕ} (hk : 0 < k) (hD : 1 ≤ capD)
    (hx : 0 ≤ x) (h : 1 ≤ capD ^ J * x ^ k) (hK : (J : ℝ) * Real.log capD ≤ K) :
    exp (-K / k) ≤ x := by
  have hDpos : 0 < capD := by linarith
  have hDJ : capD ^ J ≤ exp K := by
    rw [← Real.exp_log hDpos, ← Real.exp_nat_mul]
    exact Real.exp_le_exp.mpr hK
  by_contra hlt
  push Not at hlt
  have h1 : x ^ k < exp (-K / k) ^ k := pow_lt_pow_left₀ hlt hx hk.ne'
  have h2 : exp (-K / k) ^ k = exp (-K) := by
    rw [← Real.exp_nat_mul]
    congr 1
    field_simp
  rw [h2] at h1
  have h3 : capD ^ J * x ^ k < exp K * exp (-K) := by
    calc capD ^ J * x ^ k ≤ exp K * x ^ k := by gcongr
      _ < exp K * exp (-K) := by gcongr
  rw [← Real.exp_add, add_neg_cancel, Real.exp_zero] at h3
  linarith

theorem CutSystems.inequality {s c d : ℝ} {Q : Prop} (hd : 0 < d) (D : CutSystems s c d Q)
    (hQ : ¬ Q) :
    π ≤ 3 * s * c ∨ exp (-(5 / 8) * s * (2 - s) * c ^ 2) ≤ cos ((π - 3 * s * c) / 4) := by
  by_cases hpc : π ≤ 3 * s * c
  · exact Or.inl hpc
  right
  push Not at hpc
  have hpi := Real.pi_pos
  have ha₁1 : D.gapMeasure₁ ≤ 1 := by
    linarith [D.gapMeasure₂_nonneg, D.needleMeasure_nonneg, D.measure_sum]
  have ha₂1 : D.gapMeasure₂ ≤ 1 := by
    linarith [D.gapMeasure₁_nonneg, D.needleMeasure_nonneg, D.measure_sum]
  obtain ⟨hD, hc₁, h₁⟩ := arcSystem_bound D.one_le_gapCount₁ D.capImage₁_nonneg
    D.gapMeasure₁_nonneg ha₁1 (one_le_of_robinson D.robinson₁ hQ) D.haliste₁
  obtain ⟨-, hc₂, h₂⟩ := arcSystem_bound D.one_le_gapCount₂ D.capImage₂_nonneg
    D.gapMeasure₂_nonneg ha₂1 (one_le_of_robinson D.robinson₂ hQ) D.haliste₂
  set u₁ := π * D.gapMeasure₁ / 2
  set u₂ := π * D.gapMeasure₂ / 2
  set ub := (u₁ + u₂) / 2 with hub
  have hprod : cos u₁ * cos u₂ ≤ cos ub ^ 2 := cos_mul_cos_le_cos_sq u₁ u₂
  have hprod0 : 0 ≤ cos u₁ * cos u₂ := mul_nonneg hc₁ hc₂
  have hub_eq : ub = π * (1 - D.needleMeasure) / 4 := by
    rw [hub]
    have := D.measure_sum
    simp only [u₁, u₂]
    rw [← this]
    ring
  have hubpi : ub ≤ π := by rw [hub_eq]; nlinarith [D.needleMeasure_nonneg]
  have hcub0 : 0 ≤ cos ub :=
    Real.cos_nonneg_of_mem_Icc ⟨by rw [hub_eq]; nlinarith [D.gapMeasure₁_nonneg,
      D.gapMeasure₂_nonneg, D.measure_sum], by rw [hub_eq]; nlinarith [D.needleMeasure_nonneg]⟩
  have hall : 1 ≤ D.capDiscNeedles ^ (D.gapCount₁ + D.gapCount₂) * cos ub ^ 4 := by
    have h12 : 1 ≤ (D.capDiscNeedles ^ D.gapCount₁ * cos u₁ ^ 2) *
        (D.capDiscNeedles ^ D.gapCount₂ * cos u₂ ^ 2) := by nlinarith
    have e : (D.capDiscNeedles ^ D.gapCount₁ * cos u₁ ^ 2) *
        (D.capDiscNeedles ^ D.gapCount₂ * cos u₂ ^ 2)
        = D.capDiscNeedles ^ (D.gapCount₁ + D.gapCount₂) * (cos u₁ * cos u₂) ^ 2 := by ring
    have hsq : (cos u₁ * cos u₂) ^ 2 ≤ cos ub ^ 4 := by
      rw [show cos ub ^ 4 = (cos ub ^ 2) ^ 2 by ring]
      exact pow_le_pow_left₀ hprod0 hprod 2
    have hDJ : 0 ≤ D.capDiscNeedles ^ (D.gapCount₁ + D.gapCount₂) := pow_nonneg (by linarith) _
    nlinarith [mul_le_mul_of_nonneg_left hsq hDJ]
  have hlog0 : 0 ≤ Real.log D.capDiscNeedles := Real.log_nonneg hD
  have hlogb : Real.log D.capDiscNeedles ≤ 5 / 2 * s * c ^ 2 / d := by
    have := Real.log_le_log (by linarith) D.needleCapacity
    rwa [Real.log_exp] at this
  have hK : ((D.gapCount₁ + D.gapCount₂ : ℕ) : ℝ) * Real.log D.capDiscNeedles ≤
      5 / 2 * s * (2 - s) * c ^ 2 := by
    calc ((D.gapCount₁ + D.gapCount₂ : ℕ) : ℝ) * Real.log D.capDiscNeedles
        ≤ ((2 - s) * d) * Real.log D.capDiscNeedles :=
          mul_le_mul_of_nonneg_right D.gap_count hlog0
      _ ≤ ((2 - s) * d) * (5 / 2 * s * c ^ 2 / d) := by
          apply mul_le_mul_of_nonneg_left hlogb
          have : (0 : ℝ) ≤ ((D.gapCount₁ + D.gapCount₂ : ℕ) : ℝ) := Nat.cast_nonneg _
          linarith [D.gap_count]
      _ = 5 / 2 * s * (2 - s) * c ^ 2 := by field_simp
  have hroot := exp_neg_div_le_of_one_le (k := 4) (by norm_num) hD hcub0 hall hK
  have hA : cos ub ≤ cos ((π - 3 * s * c) / 4) := by
    apply Real.cos_le_cos_of_nonneg_of_le_pi (by linarith) hubpi
    rw [hub_eq]
    have h3 : π * D.needleMeasure ≤ 3 * s * c := by
      have := mul_le_mul_of_nonneg_left D.needleHarmonicMeasure hpi.le
      rwa [mul_div_cancel₀ _ hpi.ne'] at this
    nlinarith
  calc exp (-(5 / 8) * s * (2 - s) * c ^ 2)
      = exp (-(5 / 2 * s * (2 - s) * c ^ 2) / (4 : ℕ)) := by congr 1; push_cast; ring
    _ ≤ cos ub := hroot
    _ ≤ _ := hA

theorem CutSystem.inequality {c d : ℝ} {Q : Prop} (hd : 0 < d) (D : CutSystem c d Q)
    (hQ : ¬ Q) : π ≤ 3 * c ∨ exp (-(5 / 4) * c ^ 2) ≤ cos ((π - 3 * c) / 2) := by
  by_cases hpc : π ≤ 3 * c
  · exact Or.inl hpc
  right
  push Not at hpc
  have hpi := Real.pi_pos
  have ha1 : D.gapMeasure ≤ 1 := by linarith [D.needleMeasure_nonneg, D.measure_sum]
  obtain ⟨hD, hc, h⟩ := arcSystem_bound D.one_le_gapCount D.capImage_nonneg D.gapMeasure_nonneg
    ha1 (one_le_of_robinson D.robinson hQ) D.haliste
  have hlog0 : 0 ≤ Real.log D.capDiscNeedles := Real.log_nonneg hD
  have hlogb : Real.log D.capDiscNeedles ≤ 5 / 2 * c ^ 2 / d := by
    have := Real.log_le_log (by linarith) D.needleCapacity
    rwa [Real.log_exp] at this
  have hK : (D.gapCount : ℝ) * Real.log D.capDiscNeedles ≤ 5 / 2 * c ^ 2 := by
    calc (D.gapCount : ℝ) * Real.log D.capDiscNeedles ≤ d * Real.log D.capDiscNeedles :=
          mul_le_mul_of_nonneg_right D.gap_count hlog0
      _ ≤ d * (5 / 2 * c ^ 2 / d) := mul_le_mul_of_nonneg_left hlogb hd.le
      _ = 5 / 2 * c ^ 2 := by field_simp
  have hroot := exp_neg_div_le_of_one_le (k := 2) (by norm_num) hD hc h hK
  have hA : cos (π * D.gapMeasure / 2) ≤ cos ((π - 3 * c) / 2) := by
    apply Real.cos_le_cos_of_nonneg_of_le_pi (by linarith) (by nlinarith)
    have h3 : π * D.needleMeasure ≤ 3 * c := by
      have := mul_le_mul_of_nonneg_left D.needleHarmonicMeasure hpi.le
      rwa [mul_div_cancel₀ _ hpi.ne'] at this
    have : D.gapMeasure = 1 - D.needleMeasure := by linarith [D.measure_sum]
    rw [this]
    nlinarith
  calc exp (-(5 / 4) * c ^ 2) = exp (-(5 / 2 * c ^ 2) / (2 : ℕ)) := by congr 1; push_cast; ring
    _ ≤ cos (π * D.gapMeasure / 2) := hroot
    _ ≤ _ := hA

end

end BoydClean.Reciprocal
