import GodelMonodromy.BoydClean.Schur.RootCount
import GodelMonodromy.BoydClean.Schur.SchurCohnRecursion

namespace BoydClean

open Polynomial Real Metric Set

noncomputable section

theorem norm_aeval_reverse_of_norm_eq_one (u : ℝ[X]) {z : ℂ} (hz : ‖z‖ = 1) :
    ‖aeval z u.reverse‖ = ‖aeval z u‖ := by
  rw [aeval_reverse_of_norm_eq_one u hz, norm_mul, norm_pow, hz, one_pow, one_mul,
    Complex.norm_conj]

theorem exists_annulus_dominated {u : ℝ[X]} (hc : NoRootOnCircle u) {g : ℝ} (hg : |g| < 1) :
    ∃ r₁ r₂ : ℝ, 0 < r₁ ∧ r₁ < 1 ∧ 1 < r₂ ∧
      ∀ z : ℂ, r₁ ≤ ‖z‖ → ‖z‖ ≤ r₂ → |g| * ‖aeval z u.reverse‖ < ‖aeval z u‖ := by
  have hopen : IsOpen {z : ℂ | |g| * ‖aeval z u.reverse‖ < ‖aeval z u‖} :=
    isOpen_lt (continuous_const.mul (Polynomial.continuous_aeval _).norm)
      (Polynomial.continuous_aeval _).norm
  have hsub : sphere (0 : ℂ) 1 ⊆ {z : ℂ | |g| * ‖aeval z u.reverse‖ < ‖aeval z u‖} := by
    intro z hz
    have hz1 : ‖z‖ = 1 := by simpa using hz
    have hne : 0 < ‖aeval z u‖ := norm_pos_iff.mpr fun h => hc z h hz1
    show |g| * ‖aeval z u.reverse‖ < ‖aeval z u‖
    rw [norm_aeval_reverse_of_norm_eq_one u hz1]
    nlinarith [abs_nonneg g]
  obtain ⟨δ, hδ, hthick⟩ := (isCompact_sphere (0 : ℂ) 1).exists_thickening_subset_open hopen hsub
  have hε0 : 0 < min (δ / 2) (1 / 2) := lt_min (by linarith) (by norm_num)
  have hεδ : min (δ / 2) (1 / 2) < δ := lt_of_le_of_lt (min_le_left _ _) (by linarith)
  have hε1 : min (δ / 2) (1 / 2) ≤ 1 / 2 := min_le_right _ _
  refine ⟨1 - min (δ / 2) (1 / 2), 1 + min (δ / 2) (1 / 2), by linarith, by linarith,
    by linarith, fun z h1 h2 => hthick ?_⟩
  have hz0 : 0 < ‖z‖ := by linarith
  rw [mem_thickening_iff]
  refine ⟨((‖z‖⁻¹ : ℝ) : ℂ) * z, ?_, ?_⟩
  · rw [mem_sphere_zero_iff_norm, norm_mul, Complex.norm_real, Real.norm_eq_abs,
      abs_of_pos (inv_pos.mpr hz0), inv_mul_cancel₀ hz0.ne']
  · have e : z - ((‖z‖⁻¹ : ℝ) : ℂ) * z = ((1 - ‖z‖⁻¹ : ℝ) : ℂ) * z := by push_cast; ring
    have e2 : (1 - ‖z‖⁻¹) * ‖z‖ = ‖z‖ - 1 := by field_simp
    rw [dist_eq_norm, e, norm_mul, Complex.norm_real, Real.norm_eq_abs]
    calc |1 - ‖z‖⁻¹| * ‖z‖ = |(1 - ‖z‖⁻¹) * ‖z‖| := by rw [abs_mul, abs_of_pos hz0]
      _ = |‖z‖ - 1| := by rw [e2]
      _ < δ := by rw [abs_lt]; constructor <;> linarith

def schurHomotopy (u : ℝ[X]) (t : ℝ) : ℂ[X] :=
  u.map (algebraMap ℝ ℂ) - C ((t * schurCohnParam u : ℝ) : ℂ) * u.reverse.map (algebraMap ℝ ℂ)

theorem eval_schurHomotopy (u : ℝ[X]) (t : ℝ) (z : ℂ) :
    eval z (schurHomotopy u t) =
      aeval z u - ((t * schurCohnParam u : ℝ) : ℂ) * aeval z u.reverse := by
  rw [schurHomotopy, eval_sub, eval_mul, eval_C, eval_map_algebraMap, eval_map_algebraMap]

theorem eval_schurHomotopy_ne_zero {u : ℝ[X]} {t : ℝ} (ht : t ∈ Icc (0 : ℝ) 1) {z : ℂ}
    (hz : |schurCohnParam u| * ‖aeval z u.reverse‖ < ‖aeval z u‖) :
    eval z (schurHomotopy u t) ≠ 0 := by
  rw [eval_schurHomotopy, sub_ne_zero]
  intro h
  have ht' : t * |schurCohnParam u| ≤ |schurCohnParam u| :=
    mul_le_of_le_one_left (abs_nonneg _) ht.2
  have h2 : ‖aeval z u‖ ≤ |schurCohnParam u| * ‖aeval z u.reverse‖ := by
    rw [h, norm_mul, Complex.norm_real, Real.norm_eq_abs, abs_mul, abs_of_nonneg ht.1]
    exact mul_le_mul_of_nonneg_right ht' (norm_nonneg _)
  linarith

theorem continuous_logMahlerMeasure_onRadius_schurHomotopy {u : ℝ[X]} {r : ℝ}
    (hne : ∀ t ∈ Icc (0 : ℝ) 1, ∀ z : ℂ, ‖z‖ = r → eval z (schurHomotopy u t) ≠ 0) (hr : 0 < r) :
    Continuous fun t : Icc (0 : ℝ) 1 => (onRadius (schurHomotopy u t) r).logMahlerMeasure := by
  have e : (fun t : Icc (0 : ℝ) 1 => (onRadius (schurHomotopy u t) r).logMahlerMeasure) =
      fun t : Icc (0 : ℝ) 1 => (2 * π)⁻¹ * ∫ θ in (0 : ℝ)..2 * π,
        log ‖aeval ((r : ℂ) * circleMap 0 1 θ) u - ((t * schurCohnParam u : ℝ) : ℂ) *
          aeval ((r : ℂ) * circleMap 0 1 θ) u.reverse‖ := by
    funext t
    rw [logMahlerMeasure_def, circleAverage_def, smul_eq_mul]
    congr 1
    apply intervalIntegral.integral_congr
    intro θ _
    simp only [onRadius, eval_comp, eval_mul, eval_C, eval_X, eval_schurHomotopy]
  rw [e]
  refine continuous_const.mul
    (intervalIntegral.continuous_parametric_intervalIntegral_of_continuous' ?_ 0 (2 * π))
  have hA : Continuous fun z : ℂ => aeval z u := Polynomial.continuous_aeval u
  have hB : Continuous fun z : ℂ => aeval z u.reverse := Polynomial.continuous_aeval _
  refine Continuous.log (by fun_prop) ?_
  rintro ⟨t, θ⟩
  dsimp only
  rw [norm_ne_zero_iff, ← eval_schurHomotopy]
  refine hne t t.2 _ ?_
  rw [norm_mul, Complex.norm_real, norm_circleMap_zero, Real.norm_eq_abs, abs_of_pos hr,
    abs_one, mul_one]

theorem countInDisc_schurHomotopy_zero_eq_one {u : ℝ[X]} {r₁ r₂ : ℝ} (h₁ : 0 < r₁)
    (h₁₂ : r₁ < r₂)
    (hdom : ∀ z : ℂ, r₁ ≤ ‖z‖ → ‖z‖ ≤ r₂ →
      |schurCohnParam u| * ‖aeval z u.reverse‖ < ‖aeval z u‖) :
    countInDisc (schurHomotopy u 0) r₁ = countInDisc (schurHomotopy u 1) r₁ := by
  have hne : ∀ t ∈ Icc (0 : ℝ) 1, ∀ z : ℂ, r₁ ≤ ‖z‖ → ‖z‖ ≤ r₂ →
      eval z (schurHomotopy u t) ≠ 0 :=
    fun t ht z h1 h2 => eval_schurHomotopy_ne_zero ht (hdom z h1 h2)
  have hr₁ : ‖(r₁ : ℂ)‖ = r₁ := by rw [Complex.norm_real, Real.norm_eq_abs, abs_of_pos h₁]
  have hp : ∀ t ∈ Icc (0 : ℝ) 1, schurHomotopy u t ≠ 0 := fun t ht h =>
    hne t ht (r₁ : ℂ) hr₁.ge (by rw [hr₁]; exact h₁₂.le) (by rw [h, eval_zero])
  have hroots : ∀ t ∈ Icc (0 : ℝ) 1, ∀ a ∈ (schurHomotopy u t).roots, ‖a‖ < r₁ ∨ r₂ < ‖a‖ := by
    intro t ht a ha
    by_contra h
    push Not at h
    exact hne t ht a h.1 h.2 ((mem_roots (hp t ht)).mp ha)
  have hcont : ∀ r, r₁ ≤ r → r ≤ r₂ →
      Continuous fun t : Icc (0 : ℝ) 1 => (onRadius (schurHomotopy u t) r).logMahlerMeasure :=
    fun r h1 h2 => continuous_logMahlerMeasure_onRadius_schurHomotopy
      (fun t ht z hz => hne t ht z (by rw [hz]; exact h1) (by rw [hz]; exact h2)) (by linarith)
  have hlog : 0 < log (r₂ / r₁) := log_pos ((one_lt_div h₁).mpr h₁₂)
  let k : Icc (0 : ℝ) 1 → ℕ := fun t => countInDisc (schurHomotopy u t) r₁
  have hk : Continuous k := by
    rw [Nat.isClosedEmbedding_coe_real.isEmbedding.continuous_iff]
    have e : ((↑) ∘ k : Icc (0 : ℝ) 1 → ℝ) = fun t : Icc (0 : ℝ) 1 =>
        ((onRadius (schurHomotopy u t) r₂).logMahlerMeasure -
          (onRadius (schurHomotopy u t) r₁).logMahlerMeasure) / log (r₂ / r₁) := by
      funext t
      simp only [Function.comp_apply, k]
      rw [logMahlerMeasure_onRadius_eq (hp t t.2) h₁ h₁₂ (hroots t t.2), add_sub_cancel_left,
        mul_div_assoc, div_self hlog.ne', mul_one]
    rw [e]
    exact ((hcont r₂ h₁₂.le le_rfl).sub (hcont r₁ le_rfl h₁₂.le)).div_const _
  have : PreconnectedSpace (Icc (0 : ℝ) 1) := Subtype.preconnectedSpace isPreconnected_Icc
  exact hk.isConst_of_preconnectedSpace ⟨0, by norm_num⟩ ⟨1, by norm_num⟩

theorem noRootOnCircle_schurCohnStep {u : ℝ[X]} (hu : u ≠ 0) (hc : NoRootOnCircle u)
    (hγ : |schurCohnParam u| < 1) : NoRootOnCircle (schurCohnStep u) := by
  intro z hz hz1
  have hX := congrArg (aeval z) (X_mul_schurCohnStep u hu)
  rw [map_mul, hz, mul_zero, map_sub, map_mul, aeval_C, aeval_reverse_of_norm_eq_one u hz1] at hX
  have e : aeval z u = (algebraMap ℝ ℂ (schurCohnParam u)) *
      (z ^ u.natDegree * (starRingEnd ℂ) (aeval z u)) := by
    linear_combination -hX
  have hg : ‖(algebraMap ℝ ℂ) (schurCohnParam u)‖ = |schurCohnParam u| := by simp
  have hnorm : ‖aeval z u‖ = |schurCohnParam u| * ‖aeval z u‖ := by
    conv_lhs => rw [e]
    rw [norm_mul, norm_mul, norm_pow, hz1, one_pow, one_mul, Complex.norm_conj, hg]
  have h0 : ‖aeval z u‖ = 0 := by
    nlinarith [norm_nonneg (aeval z u), abs_nonneg (schurCohnParam u)]
  exact hc z (norm_eq_zero.mp h0) hz1

theorem insideCount_schurCohnStep_add_one_of_sq_lt_one {u : ℝ[X]} (hu : u ≠ 0)
    (hn : 1 ≤ u.natDegree) (hc : NoRootOnCircle u) (hlt : schurCohnParam u ^ 2 < 1) :
    insideCount (schurCohnStep u) + 1 = insideCount u := by
  have hγ : |schurCohnParam u| < 1 := (sq_lt_one_iff_abs_lt_one _).mp hlt
  obtain ⟨r₁, r₂, h₁, h₁1, h₂1, hdom⟩ := exists_annulus_dominated hc hγ
  have hconst := countInDisc_schurHomotopy_zero_eq_one h₁ (by linarith) hdom
  have hz : ∀ t ∈ Icc (0 : ℝ) 1, ∀ z : ℂ, eval z (schurHomotopy u t) = 0 →
      ‖z‖ < r₁ ∨ r₂ < ‖z‖ := by
    intro t ht z hz
    by_contra h
    push Not at h
    exact eval_schurHomotopy_ne_zero ht (hdom z h.1 h.2) hz
  have e0 : schurHomotopy u 0 = u.map (algebraMap ℝ ℂ) := by
    simp [schurHomotopy]
  have e1 : schurHomotopy u 1 = (X * schurCohnStep u).map (algebraMap ℝ ℂ) := by
    rw [X_mul_schurCohnStep u hu, schurHomotopy, one_mul, Polynomial.map_sub, Polynomial.map_mul,
      Polynomial.map_C, Complex.coe_algebraMap]
  have hz0 : ∀ z : ℂ, aeval z u = 0 → ‖z‖ < r₁ ∨ r₂ < ‖z‖ := fun z h =>
    hz 0 ⟨le_rfl, zero_le_one⟩ z (by rw [e0, eval_map_algebraMap]; exact h)
  have hz1 : ∀ z : ℂ, aeval z (X * schurCohnStep u) = 0 → ‖z‖ < r₁ ∨ r₂ < ‖z‖ := fun z h =>
    hz 1 ⟨zero_le_one, le_rfl⟩ z (by rw [e1, eval_map_algebraMap]; exact h)
  rw [e0, e1, countInDisc_map_eq_insideCount h₁1 h₂1 hz0,
    countInDisc_map_eq_insideCount h₁1 h₂1 hz1,
    insideCount_mul X_ne_zero (schurCohnStep_ne_zero hu hγ hn), insideCount_X] at hconst
  omega

theorem counts_schurCohnStep_of_sq_lt_one {u : ℝ[X]} (hu : u ≠ 0) (hn : 1 ≤ u.natDegree)
    (hc : NoRootOnCircle u) (hlt : schurCohnParam u ^ 2 < 1) :
    schurCohnStep u ≠ 0 ∧ NoRootOnCircle (schurCohnStep u) ∧
      insideCount (schurCohnStep u) + 1 = insideCount u ∧
        outsideCount (schurCohnStep u) = outsideCount u := by
  have hγ : |schurCohnParam u| < 1 := (sq_lt_one_iff_abs_lt_one _).mp hlt
  have hv0 := schurCohnStep_ne_zero hu hγ hn
  have hvc := noRootOnCircle_schurCohnStep hu hc hγ
  have hin := insideCount_schurCohnStep_add_one_of_sq_lt_one hu hn hc hlt
  have hdeg := natDegree_schurCohnStep_of_abs_lt hu hγ
  have hs1 := insideCount_add_outsideCount hc
  have hs2 := insideCount_add_outsideCount hvc
  exact ⟨hv0, hvc, hin, by omega⟩

end

end BoydClean
