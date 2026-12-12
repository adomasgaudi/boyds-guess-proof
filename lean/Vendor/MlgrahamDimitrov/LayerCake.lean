-- Vendored from github.com/mlgraham/lean-eval-dimitrov-submission, commit 661e66a9 (2026-08-27),
-- file dimitrov/Submission/LayerCake.lean. Apache License 2.0 (see LICENSE in this folder).
-- Changes: import paths Submission.* -> Vendor.MlgrahamDimitrov.*; port fixes for Lean 4.36 are marked PORT.
import Mathlib
import Vendor.MlgrahamDimitrov.ArgBound

/-!
# The layer cake

The sharp form of fedja's observation rests on turning

  `∫ log‖1 − u(t)e^{it}‖ dt`

into an integral over **levels**. Two applications of the fundamental theorem of calculus do it:

* in `s`, because `log‖1 − 0‖ = 0`, so `log‖1 − u e^{it}‖ = ∫₀^u D(t,s) ds` with
  `D(t,s) = (s − cos t)/(1 − 2s cos t + s²)`;
* in `t`, because `∂_t arg(1 − se^{it}) = s·D(t,s)`, so the inner integral over the super-level
  interval `(a_s, b_s)` is `(1/s)·[arg(1 − se^{i b_s}) − arg(1 − se^{i a_s})]`.

Unimodality enters only through the second bullet: it is what makes the super-level set an interval,
so that the fundamental theorem applies to it at all.
-/

open Complex Real MeasureTheory intervalIntegral

namespace LeanEval.LayerCake

open LeanEval.ArgBound

/-- The `s`-derivative of `log‖1 − s e^{it}‖`. -/
noncomputable def D (t s : ℝ) : ℝ := (s - Real.cos t) / (1 - 2 * s * Real.cos t + s ^ 2)

theorem continuousOn_D_s (t : ℝ) {M : ℝ} (hM : M < 1) :
    ContinuousOn (fun s => D t s) (Set.Icc (-M) M) := by
  refine ContinuousOn.div₀ (by fun_prop) (by fun_prop) fun s hs => ?_ -- PORT: `.div` now concludes `f / g`
  have hs1 : |s| ≤ M := abs_le.mpr ⟨hs.1, hs.2⟩
  have habs : |s| < 1 := lt_of_le_of_lt hs1 hM
  have hkey : 0 < 1 - 2 * |s| * Real.cos t + |s| ^ 2 := denom_pos (abs_nonneg s) habs t
  intro hcon
  have hle : 2 * s * Real.cos t ≤ 2 * |s| * |Real.cos t| := by
    have h1 : s * Real.cos t ≤ |s * Real.cos t| := le_abs_self _
    rw [abs_mul] at h1
    linarith
  have hcos : |Real.cos t| ≤ 1 := Real.abs_cos_le_one t
  have hs2 : s ^ 2 = |s| ^ 2 := (sq_abs s).symm
  nlinarith [abs_nonneg s, mul_le_mul_of_nonneg_left hcos (by positivity : (0:ℝ) ≤ 2 * |s|)]

theorem continuous_D_t {s : ℝ} (hs0 : 0 ≤ s) (hs1 : s < 1) :
    Continuous fun t => D t s := by
  refine Continuous.div₀ (by fun_prop) (by fun_prop) fun t => ?_ -- PORT: `.div` now concludes `f / g`
  exact ne_of_gt (denom_pos hs0 hs1 t)

/-- **The `s`-direction fundamental theorem.** -/
theorem integral_D_eq_logNorm {u : ℝ} (hu0 : 0 ≤ u) (hu1 : u < 1) (t : ℝ) :
    (∫ s in (0 : ℝ)..u, D t s) = Real.log ‖(1 : ℂ) - (u : ℂ) * Complex.exp ((t : ℂ) * Complex.I)‖ := by
  have hderiv : ∀ s ∈ Set.uIcc (0 : ℝ) u,
      HasDerivAt (fun s : ℝ => Real.log ‖(1 : ℂ) - (s : ℂ) * Complex.exp ((t : ℂ) * Complex.I)‖)
        (D t s) s := by
    intro s hs
    rw [Set.uIcc_of_le hu0] at hs
    exact hasDerivAt_logNorm hs.1 (lt_of_le_of_lt hs.2 hu1) t
  have hint : IntervalIntegrable (fun s => D t s) volume 0 u := by
    refine ContinuousOn.intervalIntegrable ?_
    refine (continuousOn_D_s t hu1).mono ?_
    rw [Set.uIcc_of_le hu0]
    intro s hs
    exact ⟨by linarith [hs.1, hu0], hs.2⟩
  have := integral_eq_sub_of_hasDerivAt hderiv hint
  rw [this]
  simp

/-- **The `t`-direction fundamental theorem.** -/
theorem integral_D_eq_arg_sub {s : ℝ} (hs0 : 0 < s) (hs1 : s < 1) (a b : ℝ) :
    (∫ t in a..b, D t s)
      = (Complex.arg ((1 : ℂ) - (s : ℂ) * Complex.exp ((b : ℂ) * Complex.I))
          - Complex.arg ((1 : ℂ) - (s : ℂ) * Complex.exp ((a : ℂ) * Complex.I))) / s := by
  have hderiv : ∀ t ∈ Set.uIcc a b,
      HasDerivAt (fun t : ℝ => Complex.arg ((1 : ℂ) - (s : ℂ) * Complex.exp ((t : ℂ) * Complex.I)))
        (s * D t s) t := by
    intro t _
    have h := hasDerivAt_arg hs0.le hs1 t
    refine h.congr_deriv ?_
    rw [D, mul_div_assoc']
    congr 1
    ring
  have hint : IntervalIntegrable (fun t => s * D t s) volume a b :=
    (Continuous.intervalIntegrable (by exact (continuous_D_t hs0.le hs1).const_smul s) a b)
  have hFTC := integral_eq_sub_of_hasDerivAt hderiv hint
  rw [intervalIntegral.integral_const_mul] at hFTC
  rw [eq_div_iff (ne_of_gt hs0), mul_comm]
  exact hFTC

/-! ### Fubini

The level kernel is `D` cut off by the super-level condition. It is bounded on the rectangle — the
denominator is at least `(1 − M)²` there — so Fubini applies with no further hypotheses than
measurability of the profile.
-/

/-- The level kernel. -/
noncomputable def K (u : ℝ → ℝ) (t s : ℝ) : ℝ := if s < u t then D t s else 0

theorem denom_ge {s : ℝ} (hs0 : 0 ≤ s) (t : ℝ) :
    (1 - s) ^ 2 ≤ 1 - 2 * s * Real.cos t + s ^ 2 := by
  nlinarith [mul_le_mul_of_nonneg_left (Real.cos_le_one t) hs0]

theorem abs_D_le {s M : ℝ} (hs0 : 0 ≤ s) (hsM : s ≤ M) (hM1 : M < 1) (t : ℝ) :
    |D t s| ≤ (M + 1) / (1 - M) ^ 2 := by
  have hden : (0 : ℝ) < 1 - 2 * s * Real.cos t + s ^ 2 :=
    denom_pos hs0 (lt_of_le_of_lt hsM hM1) t
  have hlow : (1 - M) ^ 2 ≤ 1 - 2 * s * Real.cos t + s ^ 2 := by
    have h1 := denom_ge hs0 t
    nlinarith [hs0, hsM, hM1]
  have hnum : |s - Real.cos t| ≤ M + 1 := by
    have := Real.neg_one_le_cos t
    have := Real.cos_le_one t
    rw [abs_le]
    constructor <;> linarith
  have hMpos : (0 : ℝ) < (1 - M) ^ 2 := pow_pos (by linarith) 2
  rw [D, abs_div, abs_of_pos hden]
  rw [div_le_div_iff₀ hden hMpos]
  nlinarith [abs_nonneg (s - Real.cos t)]

theorem measurable_uncurry_K {u : ℝ → ℝ} (hu : Measurable u) :
    Measurable (Function.uncurry (K u)) := by
  have hD : Measurable (Function.uncurry D) := by
    unfold Function.uncurry D
    fun_prop
  have hset : MeasurableSet {p : ℝ × ℝ | p.2 < u p.1} :=
    measurableSet_lt measurable_snd (hu.comp measurable_fst)
  exact Measurable.ite hset hD measurable_const

theorem integrableOn_uncurry_K {u : ℝ → ℝ} (hu : Measurable u)
    {A B M : ℝ} (hM0 : 0 ≤ M) (hM1 : M < 1) (hu0 : ∀ t, 0 ≤ u t) :
    IntegrableOn (Function.uncurry (K u)) (Set.uIoc A B ×ˢ Set.uIoc 0 M) := by
  have hfin : (volume : Measure (ℝ × ℝ)) (Set.uIoc A B ×ˢ Set.uIoc 0 M) ≠ ⊤ := by
    refine ne_of_lt ?_
    rw [Measure.volume_eq_prod, Measure.prod_prod]
    exact ENNReal.mul_lt_top measure_Ioc_lt_top measure_Ioc_lt_top
  refine Measure.integrableOn_of_bounded (M := (M + 1) / (1 - M) ^ 2) hfin
    (measurable_uncurry_K hu).aestronglyMeasurable ?_
  have hmeas : MeasurableSet (Set.uIoc A B ×ˢ Set.uIoc 0 M) :=
    measurableSet_uIoc.prod measurableSet_uIoc
  rw [ae_restrict_iff' hmeas]
  refine Filter.Eventually.of_forall fun p hp => ?_
  have hp2 : p.2 ∈ Set.Ioc (0 : ℝ) M := by
    have := hp.2
    rwa [Set.uIoc_of_le hM0] at this
  rw [Real.norm_eq_abs, Function.uncurry, K]
  split_ifs with hlt
  · exact abs_D_le hp2.1.le hp2.2 hM1 p.1
  · have hpos : (0 : ℝ) ≤ (M + 1) / (1 - M) ^ 2 := by
      have h1 : (0 : ℝ) < (1 - M) ^ 2 := pow_pos (by linarith) 2
      have h2 : (0 : ℝ) ≤ M + 1 := by linarith
      positivity
    simpa using hpos

/-! ### The two inner integrals -/

theorem measurable_K_s {u : ℝ → ℝ} (hu : Measurable u) (t : ℝ) :
    Measurable (fun s => K u t s) :=
  (measurable_uncurry_K hu).comp (measurable_const.prodMk measurable_id)

theorem norm_K_le {u : ℝ → ℝ} {M : ℝ} (hM1 : M < 1) (t : ℝ) {x : ℝ}
    (hx : x ∈ Set.Icc (0 : ℝ) M) : ‖K u t x‖ ≤ (M + 1) / (1 - M) ^ 2 := by
  rw [Real.norm_eq_abs, K]
  split_ifs
  · exact abs_D_le hx.1 hx.2 hM1 t
  · have h1 : (0 : ℝ) < (1 - M) ^ 2 := pow_pos (by linarith) 2
    have h2 : (0 : ℝ) ≤ M + 1 := by linarith [hx.1, hx.2]
    have : (0 : ℝ) ≤ (M + 1) / (1 - M) ^ 2 := by positivity
    simpa using this

theorem integrableOn_K_Ioc {u : ℝ → ℝ} (hu : Measurable u) {M : ℝ} (hM1 : M < 1)
    {c d : ℝ} (hc0 : 0 ≤ c) (hdM : d ≤ M) (t : ℝ) :
    IntegrableOn (fun s => K u t s) (Set.Ioc c d) volume := by
  refine Measure.integrableOn_of_bounded (M := (M + 1) / (1 - M) ^ 2) measure_Ioc_lt_top.ne
    (measurable_K_s hu t).aestronglyMeasurable ?_
  rw [ae_restrict_iff' measurableSet_Ioc]
  filter_upwards with x hx
  exact norm_K_le hM1 t ⟨le_trans hc0 hx.1.le, le_trans hx.2 hdM⟩

theorem intervalIntegrable_K {u : ℝ → ℝ} (hu : Measurable u) {M : ℝ} (hM1 : M < 1)
    {c d : ℝ} (hc0 : 0 ≤ c) (hcM : c ≤ M) (hd0 : 0 ≤ d) (hdM : d ≤ M) (t : ℝ) :
    IntervalIntegrable (fun s => K u t s) volume c d :=
  ⟨integrableOn_K_Ioc hu hM1 hc0 hdM t, integrableOn_K_Ioc hu hM1 hd0 hcM t⟩

/-- The `s`-integral of the level kernel recovers the integrand. -/
theorem integral_K_s {u : ℝ → ℝ} {M : ℝ} (hM1 : M < 1) (hu0 : ∀ t, 0 ≤ u t)
    (huM : ∀ t, u t ≤ M) (t : ℝ)
    (hint1 : IntervalIntegrable (fun s => K u t s) volume 0 (u t))
    (hint2 : IntervalIntegrable (fun s => K u t s) volume (u t) M) :
    (∫ s in (0 : ℝ)..M, K u t s)
      = Real.log ‖(1 : ℂ) - (u t : ℂ) * Complex.exp ((t : ℂ) * Complex.I)‖ := by
  rw [← intervalIntegral.integral_add_adjacent_intervals hint1 hint2]
  have htail : (∫ s in (u t)..M, K u t s) = 0 := by
    rw [show (∫ s in (u t)..M, K u t s) = ∫ s in (u t)..M, (0 : ℝ) from
      intervalIntegral.integral_congr fun s hs => ?_]
    · simp
    · rw [Set.uIcc_of_le (huM t)] at hs
      simp only [K, if_neg (not_lt.mpr hs.1)]
  have hhead : (∫ s in (0 : ℝ)..(u t), K u t s) = ∫ s in (0 : ℝ)..(u t), D t s := by
    refine intervalIntegral.integral_congr_ae ?_
    have hpt : ({u t} : Set ℝ)ᶜ ∈ MeasureTheory.ae MeasureTheory.volume :=
      MeasureTheory.compl_mem_ae_iff.mpr (MeasureTheory.measure_singleton (u t))
    filter_upwards [hpt] with s hs hsI
    rw [Set.uIoc_of_le (hu0 t)] at hsI
    simp only [K, if_pos (lt_of_le_of_ne hsI.2 hs)]
  rw [htail, hhead, add_zero]
  exact integral_D_eq_logNorm (hu0 t) (lt_of_le_of_lt (huM t) hM1) t

/-- The `t`-integral of the level kernel, in closed form. -/
theorem integral_K_t_eq {u : ℝ → ℝ} {A B M : ℝ} {a b : ℝ → ℝ} (hM1 : M < 1)
    (hlevel : ∀ s ∈ Set.Ioo (0 : ℝ) M, {t | s < u t} = Set.Ioo (a s) (b s))
    (hsub : ∀ s ∈ Set.Ioo (0 : ℝ) M, A ≤ a s ∧ a s ≤ b s ∧ b s ≤ B)
    {s : ℝ} (hs : s ∈ Set.Ioo (0 : ℝ) M) (hAB : A ≤ B) :
    (∫ t in A..B, K u t s)
      = (Complex.arg ((1 : ℂ) - (s : ℂ) * Complex.exp ((b s : ℂ) * Complex.I))
          - Complex.arg ((1 : ℂ) - (s : ℂ) * Complex.exp ((a s : ℂ) * Complex.I))) / s := by
  obtain ⟨hAa, hab, hbB⟩ := hsub s hs
  have hs1 : s < 1 := lt_trans hs.2 hM1
  have hind : ∀ t : ℝ, K u t s = Set.indicator (Set.Ioo (a s) (b s)) (fun t => D t s) t := by
    intro t
    by_cases ht : s < u t
    · have hmem : t ∈ Set.Ioo (a s) (b s) := by
        rw [← hlevel s hs]; exact ht
      simp [K, ht, Set.indicator_of_mem hmem]
    · have hmem : t ∉ Set.Ioo (a s) (b s) := by
        rw [← hlevel s hs]; exact ht
      simp [K, ht, Set.indicator_of_notMem hmem]
  have hrw : (∫ t in A..B, K u t s) = ∫ t in (a s)..(b s), D t s := by
    simp only [hind]
    rw [intervalIntegral.integral_of_le hAB, intervalIntegral.integral_of_le hab,
      MeasureTheory.integral_indicator measurableSet_Ioo,
      MeasureTheory.Measure.restrict_restrict measurableSet_Ioo]
    have hsubset : Set.Ioo (a s) (b s) ⊆ Set.Ioc A B := fun x hx =>
      ⟨lt_of_le_of_lt hAa hx.1, le_trans hx.2.le hbB⟩
    rw [Set.inter_eq_self_of_subset_left hsubset]
    exact (MeasureTheory.integral_Ioc_eq_integral_Ioo).symm
  rw [hrw, integral_D_eq_arg_sub hs.1 hs1]

/-- The `t`-integral of the level kernel, bounded below by the sharp constant. -/
theorem integral_K_t_ge {u : ℝ → ℝ} {A B M : ℝ} {a b : ℝ → ℝ} (hM1 : M < 1)
    (hlevel : ∀ s ∈ Set.Ioo (0 : ℝ) M, {t | s < u t} = Set.Ioo (a s) (b s))
    (hsub : ∀ s ∈ Set.Ioo (0 : ℝ) M, A ≤ a s ∧ a s ≤ b s ∧ b s ≤ B)
    {s : ℝ} (hs : s ∈ Set.Ioo (0 : ℝ) M) (hAB : A ≤ B) :
    -(2 / s * Real.arcsin s) ≤ ∫ t in A..B, K u t s := by
  have hs1 : s < 1 := lt_trans hs.2 hM1
  rw [integral_K_t_eq hM1 hlevel hsub hs hAB]
  have hba := abs_arg_le_arcsin hs.1.le hs1 (b s)
  have haa := abs_arg_le_arcsin hs.1.le hs1 (a s)
  have hsne : s ≠ 0 := ne_of_gt hs.1
  rw [le_div_iff₀ hs.1]
  have h1 := (abs_le.mp hba).1
  have h2 := (abs_le.mp haa).2
  have hcancel : -(2 / s * Real.arcsin s) * s = -(2 * Real.arcsin s) := by
    field_simp
  rw [hcancel]
  linarith

/-! ### Assembly: the observation -/

theorem arcsin_le_half_pi_mul {s : ℝ} (hs0 : 0 ≤ s) (hs1 : s ≤ 1) :
    Real.arcsin s ≤ π / 2 * s := by
  have h1 : Real.arcsin s ≤ π / 2 := Real.arcsin_le_pi_div_two s
  have h2 : 0 ≤ Real.arcsin s := Real.arcsin_nonneg.mpr hs0
  have hj := Real.mul_le_sin h2 h1
  rw [Real.sin_arcsin (by linarith) hs1] at hj
  have hpi : 0 < π := Real.pi_pos
  rw [div_mul_eq_mul_div, div_le_iff₀ hpi] at hj
  nlinarith

theorem norm_bound_fun {s : ℝ} (hs0 : 0 ≤ s) (hs1 : s ≤ 1) :
    ‖-(2 / s * Real.arcsin s)‖ ≤ π := by
  rcases eq_or_lt_of_le hs0 with rfl | hpos
  · simp [Real.pi_nonneg]
  have hain : 0 ≤ Real.arcsin s := Real.arcsin_nonneg.mpr hs0
  rw [norm_neg, Real.norm_eq_abs, abs_of_nonneg (by positivity)]
  rw [div_mul_eq_mul_div, div_le_iff₀ hpos]
  nlinarith [arcsin_le_half_pi_mul hs0 hs1]

theorem intervalIntegrable_bound {M : ℝ} (hM0 : 0 ≤ M) (hM1 : M ≤ 1) :
    IntervalIntegrable (fun s => -(2 / s * Real.arcsin s)) volume 0 M := by
  have hmeas : Measurable fun s : ℝ => -(2 / s * Real.arcsin s) := by
    fun_prop
  constructor
  · refine Measure.integrableOn_of_bounded (M := π) measure_Ioc_lt_top.ne
      hmeas.aestronglyMeasurable ?_
    rw [ae_restrict_iff' measurableSet_Ioc]
    filter_upwards with x hx
    exact norm_bound_fun hx.1.le (le_trans hx.2 hM1)
  · simp [Set.Ioc_eq_empty_of_le hM0]

/-- **The observation.** For a unimodal profile with values in `[0, M]`, `M < 1`, the integral is at
least the value on the extremal profile. -/
theorem observation {u : ℝ → ℝ} {A B M : ℝ} {a b : ℝ → ℝ}
    (hu : Measurable u) (hAB : A ≤ B) (hM0 : 0 ≤ M) (hM1 : M < 1)
    (hu0 : ∀ t, 0 ≤ u t) (huM : ∀ t, u t ≤ M)
    (hlevel : ∀ s ∈ Set.Ioo (0 : ℝ) M, {t | s < u t} = Set.Ioo (a s) (b s))
    (hsub : ∀ s ∈ Set.Ioo (0 : ℝ) M, A ≤ a s ∧ a s ≤ b s ∧ b s ≤ B) :
    (∫ s in (0 : ℝ)..M, -(2 / s * Real.arcsin s))
      ≤ ∫ t in A..B, Real.log ‖(1 : ℂ) - (u t : ℂ) * Complex.exp ((t : ℂ) * Complex.I)‖ := by
  -- rewrite the right-hand side as a double integral
  have hrhs : (∫ t in A..B, Real.log ‖(1 : ℂ) - (u t : ℂ) * Complex.exp ((t : ℂ) * Complex.I)‖)
      = ∫ t in A..B, ∫ s in (0 : ℝ)..M, K u t s := by
    refine intervalIntegral.integral_congr fun t _ => ?_
    exact (integral_K_s hM1 hu0 huM t
      (intervalIntegrable_K hu hM1 le_rfl hM0 (hu0 t) (huM t) t)
      (intervalIntegrable_K hu hM1 (hu0 t) (huM t) hM0 le_rfl t)).symm
  have hswap : (∫ t in A..B, ∫ s in (0 : ℝ)..M, K u t s)
      = ∫ s in (0 : ℝ)..M, ∫ t in A..B, K u t s :=
    intervalIntegral_intervalIntegral_swap (integrableOn_uncurry_K hu hM0 hM1 hu0)
  rw [hrhs, hswap]
  -- integrability of the inner integral as a function of the level
  have hinner : IntervalIntegrable (fun s => ∫ t in A..B, K u t s) volume 0 M := by
    have h0 := integrableOn_uncurry_K (u := u) hu hM0 hM1 hu0 (A := A) (B := B)
    rw [IntegrableOn, Measure.volume_eq_prod, ← Measure.prod_restrict] at h0
    have h1 := h0.integral_prod_right
    have heq : (fun s => ∫ t in A..B, K u t s) = fun s => ∫ t in Set.uIoc A B, K u t s := by
      funext s
      rw [intervalIntegral.integral_of_le hAB, Set.uIoc_of_le hAB]
    rw [intervalIntegrable_iff, heq]
    exact h1
  refine intervalIntegral.integral_mono_on_of_le_Ioo hM0
    (intervalIntegrable_bound hM0 hM1.le) hinner fun s hs => ?_
  exact integral_K_t_ge hM1 hlevel hsub hs hAB

/-! ### The extremal profile pins the constant

Applying the layer cake to the **extremal** profile `min M (cos t)` on `[−π/2, π/2]` evaluates
`∫₀^M −(2/s)·arcsin s ds` exactly, because the bound `|arg| ≤ arcsin s` is attained at `cos t = s`
for every level simultaneously. Comparing with `‖1 − re^{it}‖ ≥ |sin t|` — true for every `r` — then
gives the constant `−π log 2` from the classical log-sine integral, with no improper integral and no
limit.
-/

/-- The profile's log-modulus is interval integrable — a by-product of the same rectangle
integrability that Fubini needs. -/
theorem intervalIntegrable_logNorm {u : ℝ → ℝ} {A B M : ℝ} (hu : Measurable u) (hAB : A ≤ B)
    (hM0 : 0 ≤ M) (hM1 : M < 1) (hu0 : ∀ t, 0 ≤ u t) (huM : ∀ t, u t ≤ M) :
    IntervalIntegrable
      (fun t => Real.log ‖(1 : ℂ) - (u t : ℂ) * Complex.exp ((t : ℂ) * Complex.I)‖)
      volume A B := by
  have h0 := integrableOn_uncurry_K (u := u) hu hM0 hM1 hu0 (A := A) (B := B)
  rw [IntegrableOn, Measure.volume_eq_prod, ← Measure.prod_restrict] at h0
  have h1 := h0.integral_prod_left
  have heq : ∀ t : ℝ, (∫ s in Set.uIoc (0 : ℝ) M, K u t s)
      = Real.log ‖(1 : ℂ) - (u t : ℂ) * Complex.exp ((t : ℂ) * Complex.I)‖ := by
    intro t
    rw [Set.uIoc_of_le hM0, ← intervalIntegral.integral_of_le hM0]
    exact integral_K_s hM1 hu0 huM t
      (intervalIntegrable_K hu hM1 le_rfl hM0 (hu0 t) (huM t) t)
      (intervalIntegrable_K hu hM1 (hu0 t) (huM t) hM0 le_rfl t)
  rw [intervalIntegrable_iff]
  exact h1.congr (Filter.Eventually.of_forall heq)

/-- The equality form of the layer cake. -/
theorem layer_cake_eq {u : ℝ → ℝ} {A B M : ℝ} {a b c : ℝ → ℝ}
    (hu : Measurable u) (hAB : A ≤ B) (hM0 : 0 ≤ M) (hM1 : M < 1)
    (hu0 : ∀ t, 0 ≤ u t) (huM : ∀ t, u t ≤ M)
    (hlevel : ∀ s ∈ Set.Ioo (0 : ℝ) M, {t | s < u t} = Set.Ioo (a s) (b s))
    (hsub : ∀ s ∈ Set.Ioo (0 : ℝ) M, A ≤ a s ∧ a s ≤ b s ∧ b s ≤ B)
    (hc : ∀ s ∈ Set.Ioo (0 : ℝ) M,
      (Complex.arg ((1 : ℂ) - (s : ℂ) * Complex.exp ((b s : ℂ) * Complex.I))
        - Complex.arg ((1 : ℂ) - (s : ℂ) * Complex.exp ((a s : ℂ) * Complex.I))) / s = c s) :
    (∫ t in A..B, Real.log ‖(1 : ℂ) - (u t : ℂ) * Complex.exp ((t : ℂ) * Complex.I)‖)
      = ∫ s in (0 : ℝ)..M, c s := by
  have hrhs : (∫ t in A..B, Real.log ‖(1 : ℂ) - (u t : ℂ) * Complex.exp ((t : ℂ) * Complex.I)‖)
      = ∫ t in A..B, ∫ s in (0 : ℝ)..M, K u t s := by
    refine intervalIntegral.integral_congr fun t _ => ?_
    exact (integral_K_s hM1 hu0 huM t
      (intervalIntegrable_K hu hM1 le_rfl hM0 (hu0 t) (huM t) t)
      (intervalIntegrable_K hu hM1 (hu0 t) (huM t) hM0 le_rfl t)).symm
  have hswap : (∫ t in A..B, ∫ s in (0 : ℝ)..M, K u t s)
      = ∫ s in (0 : ℝ)..M, ∫ t in A..B, K u t s :=
    intervalIntegral_intervalIntegral_swap (integrableOn_uncurry_K hu hM0 hM1 hu0)
  rw [hrhs, hswap]
  refine intervalIntegral.integral_congr_ae ?_
  have hMnull : ({M} : Set ℝ)ᶜ ∈ MeasureTheory.ae MeasureTheory.volume :=
    MeasureTheory.compl_mem_ae_iff.mpr (MeasureTheory.measure_singleton M)
  filter_upwards [hMnull] with s hsne hsI
  rw [Set.uIoc_of_le hM0] at hsI
  have hs' : s ∈ Set.Ioo (0 : ℝ) M := ⟨hsI.1, lt_of_le_of_ne hsI.2 hsne⟩
  rw [integral_K_t_eq hM1 hlevel hsub hs' hAB]
  exact hc s hs'

/-- The extremal profile: `cos` capped at `M`, supported on `[−π/2, π/2]`. -/
noncomputable def uExt (M : ℝ) (t : ℝ) : ℝ :=
  if t ∈ Set.Icc (-(π / 2)) (π / 2) then min M (Real.cos t) else 0

theorem measurable_uExt (M : ℝ) : Measurable (uExt M) := by
  unfold uExt
  refine Measurable.ite measurableSet_Icc ?_ measurable_const
  fun_prop

theorem uExt_nonneg {M : ℝ} (hM0 : 0 ≤ M) (t : ℝ) : 0 ≤ uExt M t := by
  unfold uExt
  split_ifs with ht
  · refine le_min hM0 ?_
    have h1 : -(π / 2) ≤ t := ht.1
    have h2 : t ≤ π / 2 := ht.2
    exact Real.cos_nonneg_of_mem_Icc ⟨h1, h2⟩
  · exact le_rfl

theorem uExt_le {M : ℝ} (hM0 : 0 ≤ M) (t : ℝ) : uExt M t ≤ M := by
  unfold uExt
  split_ifs
  · exact min_le_left _ _
  · exact hM0

theorem uExt_level {M : ℝ} (hM1 : M < 1) {s : ℝ} (hs : s ∈ Set.Ioo (0 : ℝ) M) :
    {t | s < uExt M t} = Set.Ioo (-Real.arccos s) (Real.arccos s) := by
  have hs0 : 0 < s := hs.1
  have hs1 : s < 1 := lt_trans hs.2 hM1
  have hac : Real.arccos s ∈ Set.Ioo (0 : ℝ) (π / 2) :=
    ⟨Real.arccos_pos.mpr hs1, Real.arccos_lt_pi_div_two.mpr hs0⟩
  ext t
  simp only [Set.mem_setOf_eq, Set.mem_Ioo]
  constructor
  · intro ht
    unfold uExt at ht
    split_ifs at ht with hmem
    · have hcos : s < Real.cos t := lt_of_lt_of_le ht (min_le_right _ _)
      have habs2 : |t| ≤ π / 2 := abs_le.mpr ⟨hmem.1, hmem.2⟩
      have h1 : |t| ∈ Set.Icc (0 : ℝ) π := ⟨abs_nonneg t, by linarith [Real.pi_pos]⟩
      have h2 : Real.arccos s ∈ Set.Icc (0 : ℝ) π :=
        ⟨Real.arccos_nonneg s, Real.arccos_le_pi s⟩
      have hcosabs : Real.cos |t| = Real.cos t := by
        rcases abs_cases t with ⟨h, _⟩ | ⟨h, _⟩ <;> rw [h] <;> simp [Real.cos_neg]
      have habs : |t| < Real.arccos s := by
        by_contra hcon
        push_neg at hcon
        have hlt : Real.cos |t| ≤ Real.cos (Real.arccos s) := by
          rcases eq_or_lt_of_le hcon with heq | hlt2
          · rw [heq]
          · exact le_of_lt (Real.strictAntiOn_cos h2 h1 hlt2)
        rw [Real.cos_arccos (by linarith) (by linarith), hcosabs] at hlt
        linarith
      exact abs_lt.mp habs
    · exact absurd ht (not_lt.mpr hs0.le)
  · rintro ⟨h1, h2⟩
    have habs : |t| < Real.arccos s := abs_lt.mpr ⟨h1, h2⟩
    have hmem : t ∈ Set.Icc (-(π / 2)) (π / 2) := by
      constructor
      · linarith [abs_lt.mp habs |>.1, hac.2]
      · linarith [abs_lt.mp habs |>.2, hac.2]
    have hcosabs : Real.cos |t| = Real.cos t := by
      rcases abs_cases t with ⟨h, _⟩ | ⟨h, _⟩ <;> rw [h] <;> simp [Real.cos_neg]
    have hcos : s < Real.cos t := by
      have h3 : Real.cos (Real.arccos s) < Real.cos |t| := by
        refine Real.strictAntiOn_cos ⟨abs_nonneg t, ?_⟩
          ⟨Real.arccos_nonneg s, Real.arccos_le_pi s⟩ habs
        linarith [Real.arccos_le_pi s]
      rwa [Real.cos_arccos (by linarith) (by linarith), hcosabs] at h3
    unfold uExt
    rw [if_pos hmem]
    exact lt_min hs.2 hcos

/-- **The constant.** `∫₀^M −(2/s)·arcsin s ds ≥ −π log 2` for every `M < 1`. -/
theorem integral_bound_ge {M : ℝ} (hM0 : 0 ≤ M) (hM1 : M < 1) :
    -(π * Real.log 2) ≤ ∫ s in (0 : ℝ)..M, -(2 / s * Real.arcsin s) := by
  have hpi := Real.pi_pos
  have hAB : -(π / 2) ≤ π / 2 := by linarith
  -- the layer cake, applied to the extremal profile, evaluates the right-hand side
  have hkey : (∫ t in (-(π / 2))..(π / 2),
        Real.log ‖(1 : ℂ) - (uExt M t : ℂ) * Complex.exp ((t : ℂ) * Complex.I)‖)
      = ∫ s in (0 : ℝ)..M, -(2 / s * Real.arcsin s) := by
    refine layer_cake_eq (measurable_uExt M) hAB hM0 hM1 (uExt_nonneg hM0) (uExt_le hM0)
      (fun s hs => uExt_level hM1 hs) (fun s hs => ?_) (fun s hs => ?_)
    · have hs1 : s < 1 := lt_trans hs.2 hM1
      have h1 : Real.arccos s ≤ π / 2 := le_of_lt (Real.arccos_lt_pi_div_two.mpr hs.1)
      exact ⟨by linarith, by linarith [Real.arccos_nonneg s], h1⟩
    · have hs1 : s < 1 := lt_trans hs.2 hM1
      rw [LeanEval.ArgBound.arg_at_arccos hs.1.le hs1,
        LeanEval.ArgBound.arg_at_neg_arccos hs.1.le hs1]
      field_simp
      ring
  rw [← hkey]
  -- compare with `log |sin t|`, which is the optimum
  have hlog : ∀ r t : ℝ, Real.sin t ≠ 0 →
      Real.log (Real.sin t)
        ≤ Real.log ‖(1 : ℂ) - (r : ℂ) * Complex.exp ((t : ℂ) * Complex.I)‖ := by
    intro r t ht
    rw [← Real.log_abs]
    refine Real.log_le_log (abs_pos.mpr ht) ?_
    exact LeanEval.ArgBound.norm_ge_abs_sin r t
  have hper : Function.Periodic (fun t : ℝ => Real.log (Real.sin t)) π := by
    intro t
    simp only
    rw [Real.sin_add_pi, ← Real.log_abs, ← Real.log_abs (Real.sin t), abs_neg]
  have hval : (∫ t in (-(π / 2))..(π / 2), Real.log (Real.sin t)) = -(π * Real.log 2) := by
    have h := hper.intervalIntegral_add_eq (-(π / 2)) 0
    rw [show -(π / 2) + π = π / 2 by ring, zero_add] at h
    rw [h, integral_log_sin_zero_pi]
    ring
  rw [← hval]
  have hprofint : IntervalIntegrable
      (fun t => Real.log ‖(1 : ℂ) - (uExt M t : ℂ) * Complex.exp ((t : ℂ) * Complex.I)‖)
      volume (-(π / 2)) (π / 2) :=
    intervalIntegrable_logNorm (measurable_uExt M) hAB hM0 hM1 (uExt_nonneg hM0) (uExt_le hM0)
  have hmain : ∀ᵐ t ∂(MeasureTheory.volume.restrict (Set.Icc (-(π / 2)) (π / 2))),
      Real.log (Real.sin t)
        ≤ Real.log ‖(1 : ℂ) - (uExt M t : ℂ) * Complex.exp ((t : ℂ) * Complex.I)‖ := by
    rw [MeasureTheory.ae_restrict_iff' measurableSet_Icc]
    have h0null : ({0} : Set ℝ)ᶜ ∈ MeasureTheory.ae MeasureTheory.volume :=
      MeasureTheory.compl_mem_ae_iff.mpr (MeasureTheory.measure_singleton 0)
    filter_upwards [h0null] with t ht htmem
    refine hlog _ t ?_
    intro hsin
    refine ht ?_
    have h1 : -π < t := by linarith [htmem.1]
    have h2 : t < π := by linarith [htmem.2]
    exact (Real.sin_eq_zero_iff_of_lt_of_lt h1 h2).mp hsin
  exact intervalIntegral.integral_mono_ae_restrict hAB intervalIntegrable_log_sin hprofint hmain

/-- **fedja's observation, with the sharp constant.**

For a unimodal profile with values in `[0, M]`, `M < 1`, supported so that its super-level sets are
intervals inside `[A, B]`,

  `∫_A^B log‖1 − u(t)e^{it}‖ dt ≥ −π log 2`,

with equality for the extremal profile `cos⁺`. This is the inequality Konyagin–Lev — and hence
Dubinin's theorem, and hence the benchmark's constant `4` — rests on. -/
theorem observation_sharp {u : ℝ → ℝ} {A B M : ℝ} {a b : ℝ → ℝ}
    (hu : Measurable u) (hAB : A ≤ B) (hM0 : 0 ≤ M) (hM1 : M < 1)
    (hu0 : ∀ t, 0 ≤ u t) (huM : ∀ t, u t ≤ M)
    (hlevel : ∀ s ∈ Set.Ioo (0 : ℝ) M, {t | s < u t} = Set.Ioo (a s) (b s))
    (hsub : ∀ s ∈ Set.Ioo (0 : ℝ) M, A ≤ a s ∧ a s ≤ b s ∧ b s ≤ B) :
    -(π * Real.log 2)
      ≤ ∫ t in A..B, Real.log ‖(1 : ℂ) - (u t : ℂ) * Complex.exp ((t : ℂ) * Complex.I)‖ :=
  le_trans (integral_bound_ge hM0 hM1) (observation hu hAB hM0 hM1 hu0 huM hlevel hsub)

end LeanEval.LayerCake
