import INTERFACES
import GodelMonodromy.BoydClean.Basic.UnitCircle
import GodelMonodromy.BoydClean.Reduction.SchurParams
import Mathlib.Analysis.Complex.Schwarz
import Mathlib.Analysis.Complex.Trigonometric
import Mathlib.Analysis.Calculus.DSlope
import Mathlib.Analysis.SpecialFunctions.Log.Basic
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity

namespace Boyd.Proximity

open Complex Filter Metric Set
open scoped Topology ComplexConjugate

noncomputable section

private def defect (z : ℂ) : ℝ := 1 - ‖z‖ ^ 2

private theorem defect_nonneg {z : ℂ} (hz : ‖z‖ ≤ 1) : 0 ≤ defect z := by
  exact sub_nonneg.mpr (pow_le_one₀ (norm_nonneg _) hz)

private theorem defect_pos {z : ℂ} (hz : ‖z‖ < 1) : 0 < defect z := by
  exact sub_pos.mpr (pow_lt_one₀ (norm_nonneg _) hz (by decide : (2 : ℕ) ≠ 0))

private def diskDen (a z : ℂ) : ℂ := 1 - conj a * z

private def mob (a z : ℂ) : ℂ := (z - a) / diskDen a z

private theorem diskDen_ne {a z : ℂ} (ha : ‖a‖ < 1) (hz : ‖z‖ ≤ 1) :
    diskDen a z ≠ 0 := by
  intro he
  have hn := congrArg norm (sub_eq_zero.mp he)
  rw [norm_one, norm_mul, norm_conj] at hn
  exact ha.not_ge (hn.trans_le ((mul_le_mul_of_nonneg_left hz (norm_nonneg a)).trans_eq (mul_one _)))

private theorem norm_diskDen_sub (a z : ℂ) :
    ‖diskDen a z‖ ^ 2 - ‖z - a‖ ^ 2 = defect a * defect z := by
  unfold diskDen defect
  simp only [Complex.sq_norm, Complex.normSq_apply, Complex.sub_re, Complex.sub_im,
    Complex.mul_re, Complex.mul_im, Complex.conj_re, Complex.conj_im,
    Complex.one_re, Complex.one_im]
  ring

private theorem defect_mob {a z : ℂ} (ha : ‖a‖ < 1) (hz : ‖z‖ ≤ 1) :
    defect (mob a z) = defect a * defect z / ‖diskDen a z‖ ^ 2 := by
  have hn : ‖diskDen a z‖ ≠ 0 := norm_ne_zero_iff.mpr (diskDen_ne ha hz)
  have he := norm_diskDen_sub a z
  unfold mob defect
  rw [norm_div, div_pow]
  exact (eq_div_iff (pow_ne_zero _ hn)).mpr (by
    rw [sub_mul, one_mul, div_mul_cancel₀ _ (pow_ne_zero _ hn)]
    exact he)

private theorem mob_le_one {a z : ℂ} (ha : ‖a‖ < 1) (hz : ‖z‖ ≤ 1) :
    ‖mob a z‖ ≤ 1 := by
  have h : 0 ≤ defect (mob a z) := by
    rw [defect_mob ha hz]
    exact div_nonneg (mul_nonneg (defect_nonneg ha.le) (defect_nonneg hz)) (sq_nonneg _)
  exact (sq_le_sq₀ (norm_nonneg (mob a z)) zero_le_one).mp (by simpa [defect] using h)

private theorem mob_sub {a x y : ℂ}
    (hx : diskDen a x ≠ 0) (hy : diskDen a y ≠ 0) :
    mob a x - mob a y =
      ((1 - conj a * a) * (x - y)) / (diskDen a x * diskDen a y) := by
  unfold mob
  field_simp [hx, hy]
  unfold diskDen
  ring

private theorem mob_sub_norm {a x y : ℂ}
    (ha : ‖a‖ < 1) (hx : ‖x‖ ≤ 1) (hy : ‖y‖ ≤ 1) :
    ‖mob a x - mob a y‖ = defect a * ‖x - y‖ / (‖diskDen a x‖ * ‖diskDen a y‖) := by
  have hn : ‖1 - conj a * a‖ = defect a := by
    rw [mul_comm (conj a), Complex.mul_conj', ← Complex.ofReal_pow,
      ← Complex.ofReal_one, ← Complex.ofReal_sub, Complex.norm_real, Real.norm_eq_abs]
    exact abs_of_nonneg (defect_nonneg ha.le)
  rw [mob_sub (diskDen_ne ha hx) (diskDen_ne ha hy), norm_div, norm_mul, norm_mul, hn]

/-- The squared form of the pseudohyperbolic diameter bound at parameter `t`.
It also makes sense for two points on the unit circle. -/
private def diameterBound (t : ℝ) (x y : ℂ) : Prop :=
  ((1 - t ^ 2) * ‖x - y‖) ^ 2 ≤ (2 * t) ^ 2 * (defect x * defect y)

private theorem diameterBound_iff {t : ℝ} {x y : ℂ}
    (ht : 0 ≤ t) (ht' : t ≤ 1) (hx : ‖x‖ ≤ 1) (hy : ‖y‖ ≤ 1) :
    diameterBound t x y ↔
      (1 - t ^ 2) * ‖x - y‖ ≤ 2 * t * √(defect x * defect y) := by
  have hfac : 0 ≤ 1 - t ^ 2 := sub_nonneg.mpr (pow_le_one₀ ht ht')
  have hsq := Real.sq_sqrt (mul_nonneg (defect_nonneg hx) (defect_nonneg hy))
  have he : (2 * t * √(defect x * defect y)) ^ 2 =
      (2 * t) ^ 2 * (defect x * defect y) := by rw [mul_pow, hsq]
  rw [diameterBound, ← he]
  exact sq_le_sq₀ (mul_nonneg hfac (norm_nonneg (x - y)))
    (mul_nonneg (mul_nonneg (by norm_num) ht) (Real.sqrt_nonneg _))

private theorem diameterBound_mob_iff {t : ℝ} {a x y : ℂ}
    (ha : ‖a‖ < 1) (hx : ‖x‖ ≤ 1) (hy : ‖y‖ ≤ 1) :
    diameterBound t (mob a x) (mob a y) ↔ diameterBound t x y := by
  have hx₀ : 0 < ‖diskDen a x‖ := norm_pos_iff.mpr (diskDen_ne ha hx)
  have hy₀ : 0 < ‖diskDen a y‖ := norm_pos_iff.mpr (diskDen_ne ha hy)
  unfold diameterBound
  rw [mob_sub_norm ha hx hy, defect_mob ha hx, defect_mob ha hy]
  have he₁ : ((1 - t ^ 2) * (defect a * ‖x - y‖ /
      (‖diskDen a x‖ * ‖diskDen a y‖))) ^ 2 =
      (defect a ^ 2 / (‖diskDen a x‖ * ‖diskDen a y‖) ^ 2) *
        ((1 - t ^ 2) * ‖x - y‖) ^ 2 := by ring
  have he₂ : (2 * t) ^ 2 *
      (defect a * defect x / ‖diskDen a x‖ ^ 2 *
        (defect a * defect y / ‖diskDen a y‖ ^ 2)) =
      (defect a ^ 2 / (‖diskDen a x‖ * ‖diskDen a y‖) ^ 2) *
        ((2 * t) ^ 2 * (defect x * defect y)) := by
    field_simp [hx₀.ne', hy₀.ne']
  rw [he₁, he₂]
  exact mul_le_mul_iff_right₀ (div_pos (pow_pos (defect_pos ha) 2) (by positivity))

private theorem norm_mul_le_one {b x : ℂ} (hb : ‖b‖ ≤ 1) (hx : ‖x‖ ≤ 1) :
    ‖b * x‖ ≤ 1 := by
  rw [norm_mul]
  simpa only [one_mul] using mul_le_mul hb hx (norm_nonneg x) zero_le_one

private theorem diameterBound_dilate {t : ℝ} {b x y : ℂ}
    (ht : 0 < t) (ht' : t ≤ 1) (hb : ‖b‖ ≤ 1)
    (hx : ‖x‖ ≤ 1) (hy : ‖y‖ ≤ 1) (h : diameterBound t x y) :
    diameterBound (‖b‖ * t) (b * x) (b * y) := by
  let r := ‖b‖
  let d := ‖x - y‖
  let u := √(defect x)
  let v := √(defect y)
  have hr : 0 ≤ r := norm_nonneg _
  have hs : 0 ≤ 1 - r ^ 2 := sub_nonneg.mpr (pow_le_one₀ hr hb)
  have hu : 0 ≤ u := Real.sqrt_nonneg _
  have hv : 0 ≤ v := Real.sqrt_nonneg _
  have hu₂ : u ^ 2 = defect x := Real.sq_sqrt (defect_nonneg hx)
  have hv₂ : v ^ 2 = defect y := Real.sq_sqrt (defect_nonneg hy)
  have huv : √(defect x * defect y) = u * v := Real.sqrt_mul (defect_nonneg hx) _
  have hj := (diameterBound_iff ht.le ht' hx hy).mp h
  rw [huv] at hj
  have hsum : d ^ 2 / 4 + u * v ≤ 1 := by
    have hd : d ≤ ‖x‖ + ‖y‖ := norm_sub_le _ _
    have hdsq := (sq_le_sq₀ (norm_nonneg (x - y)) (by positivity)).mpr hd
    unfold defect at hu₂ hv₂
    nlinarith only [hdsq, hu₂, hv₂, sq_nonneg (‖x‖ - ‖y‖), sq_nonneg (u - v)]
  have hfac : 0 ≤ 1 - t ^ 2 := sub_nonneg.mpr (pow_le_one₀ ht.le ht')
  have hdist : d ≤ 2 * t := by
    by_contra! hlt
    have ha := mul_le_mul_of_nonneg_left hlt.le hfac
    have hab : 2 * t * (1 - t ^ 2) ≤ 2 * t * (u * v) :=
      (mul_comm (2 * t) (1 - t ^ 2)).le.trans (ha.trans hj)
    have hc : 1 - t ^ 2 ≤ u * v := le_of_mul_le_mul_left
      hab (by positivity)
    have hd := (sq_lt_sq₀ (by positivity) (norm_nonneg (x - y))).mpr hlt
    nlinarith only [hsum, hc, hd]
  have hscaled (z : ℂ) : defect (b * z) = (1 - r ^ 2) + r ^ 2 * defect z := by
    unfold defect r
    rw [norm_mul]
    ring
  have hprod : 1 - r ^ 2 + r ^ 2 * (u * v) ≤ √(defect (b * x) * defect (b * y)) := by
    have hleft : 0 ≤ 1 - r ^ 2 + r ^ 2 * (u * v) :=
      add_nonneg hs (mul_nonneg (sq_nonneg r) (mul_nonneg hu hv))
    have hright := mul_nonneg (defect_nonneg (norm_mul_le_one hb hx))
      (defect_nonneg (norm_mul_le_one hb hy))
    apply (sq_le_sq₀ hleft (Real.sqrt_nonneg _)).mp
    rw [Real.sq_sqrt hright, hscaled, hscaled, ← hu₂, ← hv₂]
    have hsq := mul_nonneg (mul_nonneg hs (sq_nonneg r)) (sq_nonneg (u - v))
    nlinarith only [hsq]
  have hrt : r * t ≤ 1 := by
    simpa only [one_mul] using mul_le_mul hb ht' ht.le zero_le_one
  apply (diameterBound_iff (mul_nonneg hr ht.le) hrt
    (norm_mul_le_one hb hx) (norm_mul_le_one hb hy)).mpr
  rw [← mul_sub, norm_mul]
  change (1 - (r * t) ^ 2) * (r * d) ≤
    2 * (r * t) * √(defect (b * x) * defect (b * y))
  have hlin : (1 - (r * t) ^ 2) * d ≤ 2 * t * (1 - r ^ 2 + r ^ 2 * (u * v)) := by
    have h₁ := mul_le_mul_of_nonneg_left hdist hs
    have h₂ := mul_le_mul_of_nonneg_left hj (sq_nonneg r)
    nlinarith only [h₁, h₂]
  calc
    _ = r * ((1 - (r * t) ^ 2) * d) := by ring
    _ ≤ r * (2 * t * (1 - r ^ 2 + r ^ 2 * (u * v))) :=
      mul_le_mul_of_nonneg_left hlin hr
    _ = 2 * (r * t) * (1 - r ^ 2 + r ^ 2 * (u * v)) := by ring
    _ ≤ _ := mul_le_mul_of_nonneg_left hprod (by positivity)

/-- A holomorphic function bounded in norm by one on the open unit disc. -/
def IsSchur (f : ℂ → ℂ) : Prop :=
  (∀ z, ‖z‖ < 1 → AnalyticAt ℂ f z) ∧ (∀ z, ‖z‖ < 1 → ‖f z‖ ≤ 1)

/-- Local analytic divisibility of the difference by `z^m`. -/
def SharedJet (m : ℕ) (f g : ℂ → ℂ) : Prop :=
  ∃ k : ℂ → ℂ, AnalyticAt ℂ k 0 ∧
    (fun z => f z - g z) =ᶠ[𝓝 0] fun z => z ^ m * k z

private theorem norm_zero_lt_one : ‖(0 : ℂ)‖ < 1 := by simp

private theorem IsSchur.differentiableOn {f : ℂ → ℂ} (hf : IsSchur f) :
    DifferentiableOn ℂ f (ball 0 1) :=
  fun _ hz => (hf.1 _ (mem_ball_zero_iff.mp hz)).differentiableAt.differentiableWithinAt

private theorem IsSchur.eq_at_of_norm_eq_one {f : ℂ → ℂ} (hf : IsSchur f)
    (h₀ : ‖f 0‖ = 1) {z : ℂ} (hz : ‖z‖ < 1) : f z = f 0 := by
  have hm : IsMaxOn (norm ∘ f) (ball 0 1) 0 := by
    apply isMaxOn_iff.mpr
    intro w hw
    change ‖f w‖ ≤ ‖f 0‖
    rw [h₀]
    exact hf.2 w (mem_ball_zero_iff.mp hw)
  exact Complex.eq_const_of_exists_max hf.differentiableOn
    (mem_ball_zero_iff.mpr norm_zero_lt_one) hm (mem_ball_zero_iff.mpr hz)

private theorem analyticAt_diskDen {f : ℂ → ℂ} {a z : ℂ} (hf : AnalyticAt ℂ f z) :
    AnalyticAt ℂ (fun w => diskDen a (f w)) z :=
  analyticAt_const.sub (analyticAt_const.mul hf)

private def schurStep (f : ℂ → ℂ) : ℂ → ℂ := dslope (fun z => mob (f 0) (f z)) 0

private theorem mul_schurStep (f : ℂ → ℂ) (z : ℂ) :
    z * schurStep f z = mob (f 0) (f z) := by
  simpa [schurStep, mob, smul_eq_mul] using
    sub_smul_dslope (fun w => mob (f 0) (f w)) 0 z

private theorem IsSchur.step {f : ℂ → ℂ} (hf : IsSchur f) (ha : ‖f 0‖ < 1) :
    IsSchur (schurStep f) := by
  have hmob : IsSchur (fun z => mob (f 0) (f z)) := by
    refine ⟨fun z hz => ?_, fun z hz => mob_le_one ha (hf.2 z hz)⟩
    exact ((hf.1 z hz).sub analyticAt_const).div (analyticAt_diskDen (hf.1 z hz))
      (diskDen_ne ha (hf.2 z hz))
  refine ⟨fun z hz => (hmob.1 z hz).dslope 0, fun z hz => ?_⟩
  have hmaps : MapsTo (fun w => mob (f 0) (f w)) (ball 0 1)
      (closedBall (mob (f 0) (f 0)) 1) := by
    intro w hw
    simpa [mob, mem_closedBall, dist_eq_norm] using hmob.2 w (mem_ball_zero_iff.mp hw)
  simpa [schurStep] using Complex.norm_dslope_le_div_of_mapsTo_ball
    hmob.differentiableOn hmaps (mem_ball_zero_iff.mpr hz)

private theorem SharedJet.eq_zero {m : ℕ} {f g : ℂ → ℂ} (h : SharedJet (m + 1) f g) :
    f 0 = g 0 := by
  obtain ⟨k, _, hk⟩ := h
  have hz := hk.eq_of_nhds
  simpa [pow_succ, sub_eq_zero] using hz

private theorem SharedJet.step {m : ℕ} {f g : ℂ → ℂ}
    (hf : IsSchur f) (hg : IsSchur g) (h : SharedJet (m + 1) f g) (ha : ‖f 0‖ < 1) :
    SharedJet m (schurStep f) (schurStep g) := by
  have he := h.eq_zero
  have ha' : ‖g 0‖ < 1 := he ▸ ha
  let a := f 0
  obtain ⟨k, hk, hfg⟩ := h
  let q := fun z => ((1 - conj a * a) * k z) / (diskDen a (f z) * diskDen a (g z))
  have hq : AnalyticAt ℂ q 0 := by
    exact (analyticAt_const.mul hk).div
      ((analyticAt_diskDen (hf.1 0 norm_zero_lt_one)).mul
        (analyticAt_diskDen (hg.1 0 norm_zero_lt_one)))
      (mul_ne_zero (diskDen_ne ha (hf.2 0 norm_zero_lt_one))
        (diskDen_ne ha (hg.2 0 norm_zero_lt_one)))
  refine ⟨q, hq, ?_⟩
  have hc := (((hf.step ha).1 0 norm_zero_lt_one).sub
    ((hg.step ha').1 0 norm_zero_lt_one)).continuousAt
  have hqc := ((analyticAt_id.pow m).mul hq).continuousAt
  apply (hc.eventuallyEq_nhds_iff_eventuallyEq_nhdsNE hqc).mp
  have hdisk : ∀ᶠ z : ℂ in 𝓝 (0 : ℂ), ‖z‖ < 1 := by
    have hmem : ∀ᶠ z in 𝓝 (0 : ℂ), z ∈ ball (0 : ℂ) 1 :=
      ball_mem_nhds _ zero_lt_one
    exact hmem.mono fun _ hz => mem_ball_zero_iff.mp hz
  filter_upwards [hfg.filter_mono nhdsWithin_le_nhds,
    hdisk.filter_mono nhdsWithin_le_nhds, eventually_mem_nhdsWithin] with z hz hzd hne
  have hz₀ : z ≠ 0 := mem_compl_singleton_iff.mp hne
  change f z - g z = z ^ (m + 1) * k z at hz
  change schurStep f z - schurStep g z = z ^ m * q z
  apply mul_left_cancel₀ hz₀
  rw [mul_sub, mul_schurStep, mul_schurStep, ← he,
    mob_sub (diskDen_ne ha (hf.2 z hzd)) (diskDen_ne ha (hg.2 z hzd)), hz, pow_succ]
  unfold q a
  ring

private theorem sharedJet_diameter {m : ℕ} {f g : ℂ → ℂ} {b : ℂ}
    (hf : IsSchur f) (hg : IsSchur g) (h : SharedJet m f g)
    (hb : ‖b‖ < 1) (hb₀ : 0 < ‖b‖) : diameterBound (‖b‖ ^ m) (f b) (g b) := by
  induction m generalizing f g with
  | zero =>
    simpa [diameterBound] using mul_nonneg (sq_nonneg (2 : ℝ))
      (mul_nonneg (defect_nonneg (hf.2 b hb)) (defect_nonneg (hg.2 b hb)))
  | succ m ih =>
    have he := h.eq_zero
    by_cases ha : ‖f 0‖ < 1
    · have ha' : ‖g 0‖ < 1 := he ▸ ha
      have hnext := ih (hf.step ha) (hg.step ha') (h.step hf hg ha)
      have hscale := diameterBound_dilate (pow_pos hb₀ m) (pow_le_one₀ hb₀.le hb.le)
        hb.le ((hf.step ha).2 b hb) ((hg.step ha').2 b hb) hnext
      rw [mul_schurStep, mul_schurStep, ← he, ← pow_succ'] at hscale
      exact (diameterBound_mob_iff ha (hf.2 b hb) (hg.2 b hb)).mp hscale
    · have ha₁ : ‖f 0‖ = 1 := le_antisymm (hf.2 0 norm_zero_lt_one) (le_of_not_gt ha)
      have ha₂ : ‖g 0‖ = 1 := he ▸ ha₁
      have hb_eq : f b = g b :=
        (hf.eq_at_of_norm_eq_one ha₁ hb).trans (he.trans (hg.eq_at_of_norm_eq_one ha₂ hb).symm)
      simpa [diameterBound, hb_eq] using mul_nonneg (sq_nonneg (2 * ‖b‖ ^ (m + 1)))
        (mul_nonneg (defect_nonneg (hg.2 b hb)) (defect_nonneg (hg.2 b hb)))

theorem pointwise_proximity {A H : ℂ → ℂ} {m : ℕ} {b : ℂ}
    (hA : IsSchur A) (hH : IsSchur H) (hjet : SharedJet m A H)
    (hb : ‖b‖ < 1) (hb₀ : 0 < ‖b‖) (hAb : A b = 0) :
    ‖H b‖ ≤ 2 * ‖b‖ ^ m / (1 + ‖b‖ ^ (2 * m)) := by
  have h := sharedJet_diameter hA hH hjet hb hb₀
  let t := ‖b‖ ^ m
  have ht : 0 ≤ t := (pow_pos hb₀ _).le
  change diameterBound t (A b) (H b) at h
  simp [diameterBound, hAb, defect] at h
  have hs : ((1 + t ^ 2) * ‖H b‖) ^ 2 ≤ (2 * t) ^ 2 := by nlinarith only [h]
  have hc := (sq_le_sq₀ (by positivity : 0 ≤ (1 + t ^ 2) * ‖H b‖)
    (by positivity : 0 ≤ 2 * t)).mp hs
  rw [mul_comm] at hc
  rw [mul_comm 2 m, pow_mul]
  exact (le_div_iff₀ (by positivity : 0 < 1 + t ^ 2)).mpr hc

theorem log_cosh_le_neg_log {r x : ℝ} {m : ℕ}
    (hr : 0 < r) (hx : 0 < x) (h : x ≤ 2 * r ^ m / (1 + r ^ (2 * m))) :
    Real.log (Real.cosh ((m : ℝ) * -Real.log r)) ≤ -Real.log x := by
  let t := r ^ m
  have ht : 0 < t := pow_pos hr _
  have he : (m : ℝ) * -Real.log r = -Real.log t := by
    change (m : ℝ) * -Real.log r = -Real.log (r ^ m)
    rw [Real.log_pow, mul_neg]
  have hc : Real.cosh ((m : ℝ) * -Real.log r) = (1 + t ^ 2) / (2 * t) := by
    rw [he, Real.cosh_eq, Real.exp_neg, neg_neg, Real.exp_log ht]
    field_simp [ht.ne']
  have hh : x ≤ 2 * t / (1 + t ^ 2) := by simpa [t, pow_mul, mul_comm 2 m] using h
  have hi : Real.cosh ((m : ℝ) * -Real.log r) ≤ x⁻¹ := by
    rw [hc, ← one_div, div_le_div_iff₀ (by positivity) hx, one_mul]
    simpa only [mul_comm x] using (le_div_iff₀ (by positivity : 0 < 1 + t ^ 2)).mp hh
  rw [← Real.log_inv x]
  exact Real.log_le_log (Real.cosh_pos _) hi

theorem pointwise_proximity_log {A H : ℂ → ℂ} {m : ℕ} {b : ℂ}
    (hA : IsSchur A) (hH : IsSchur H) (hjet : SharedJet m A H)
    (hb : ‖b‖ < 1) (hb₀ : 0 < ‖b‖) (hAb : A b = 0) (hHb : H b ≠ 0) :
    -Real.log ‖H b‖ ≥ Real.log (Real.cosh ((m : ℝ) * -Real.log ‖b‖)) :=
  log_cosh_le_neg_log hb₀ (norm_pos_iff.mpr hHb)
    (pointwise_proximity hA hH hjet hb hb₀ hAb)

#print axioms pointwise_proximity
#print axioms pointwise_proximity_log

end

end Boyd.Proximity

namespace BoydClean.Below

open Complex Filter Metric Set Polynomial
open scoped ComplexConjugate Topology PowerSeries

noncomputable section

private theorem blaschkeFactors_analytic (s : Multiset ℂ)
    (hs : ∀ a ∈ s, ‖a‖ < 1) {z : ℂ} (hz : ‖z‖ ≤ 1) :
    AnalyticAt ℂ (fun w => (s.map (fun a => Boyd.Proximity.mob a w)).prod) z := by
  induction s using Multiset.induction_on with
  | empty => simpa using (analyticAt_const (v := (1 : ℂ)))
  | cons a s ih =>
    have ha := hs a (Multiset.mem_cons_self _ _)
    have hi : AnalyticAt ℂ (fun w : ℂ => w) z := analyticAt_id
    have hfactor : AnalyticAt ℂ (Boyd.Proximity.mob a) z := by
      change AnalyticAt ℂ (fun w : ℂ => (w - a) / Boyd.Proximity.diskDen a w) z
      exact (hi.sub analyticAt_const).div (Boyd.Proximity.analyticAt_diskDen (a := a) hi)
        (Boyd.Proximity.diskDen_ne ha hz)
    simp only [Multiset.map_cons, Multiset.prod_cons]
    exact hfactor.mul (ih fun b hb => hs b (Multiset.mem_cons_of_mem hb))

private theorem finiteBlaschke_isSchur {F : ℂ → ℂ} (hF : IsFiniteBlaschke F) :
    Boyd.Proximity.IsSchur F := by
  obtain ⟨s, phase, hphase, hs, hF⟩ := hF
  refine ⟨fun z hz => ?_, fun z hz => ?_⟩
  · have hn := ball_mem_nhds z (sub_pos.mpr hz)
    have hloc : blaschkeValue s phase =ᶠ[𝓝 z] F := by
      filter_upwards [hn] with w hw
      have hw' : ‖w - z‖ < 1 - ‖z‖ := by simpa [mem_ball, dist_eq_norm] using hw
      have hw'' : ‖w‖ ≤ ‖w - z‖ + ‖z‖ := by
        simpa using norm_add_le (w - z) z
      exact (hF w (by linarith)).symm
    exact (analyticAt_const.mul (blaschkeFactors_analytic s hs hz.le)).congr hloc
  · rw [hF z hz.le, blaschkeValue, norm_mul, hphase, one_mul, Multiset.norm_prod,
      Multiset.map_map]
    exact (Multiset.prod_map_le_prod_map₀ _ _ (fun _ _ => norm_nonneg _)
      (fun a ha => Boyd.Proximity.mob_le_one (hs a ha) hz.le) :
        (s.map (fun a => ‖Boyd.Proximity.mob a z‖)).prod ≤ (s.map (fun _ => (1 : ℝ))).prod)
      |>.trans_eq (by simp)

theorem proximity_zero_bound {A H : ℂ → ℂ} {m : ℕ} (hA : IsFiniteBlaschke A)
    (hH : IsFiniteBlaschke H) (h0 : A 0 = H 0) (hjet : SharedJet A H m)
    {b : ℂ} (hb : ‖b‖ < 1) (hAb : A b = 0) :
    ‖H b‖ ≤ 2 * ‖b‖ ^ m / (1 + ‖b‖ ^ (2 * m)) := by
  rcases eq_or_ne b 0 with rfl | hb₀
  · rw [← h0, hAb, norm_zero]
    positivity
  · exact Boyd.Proximity.pointwise_proximity (finiteBlaschke_isSchur hA)
      (finiteBlaschke_isSchur hH) hjet hb (norm_pos_iff.mpr hb₀) hAb

theorem proximity_log {A H : ℂ → ℂ} {m : ℕ} (hA : IsFiniteBlaschke A)
    (hH : IsFiniteBlaschke H) (hjet : SharedJet A H m)
    {b : ℂ} (hb : ‖b‖ < 1) (hb₀ : 0 < ‖b‖) (hAb : A b = 0) (hHb : H b ≠ 0) :
    -Real.log ‖H b‖ ≥ Real.log (Real.cosh ((m : ℝ) * -Real.log ‖b‖)) :=
  Boyd.Proximity.pointwise_proximity_log (finiteBlaschke_isSchur hA)
    (finiteBlaschke_isSchur hH) hjet hb hb₀ hAb hHb

private theorem blaschkeValue_eq_ratio {s : Multiset ℂ} (hs : s.map (starRingEnd ℂ) = s)
    (phase z : ℂ) :
    blaschkeValue s phase z =
      phase * (aeval z (realRootPoly s) / aeval z (realRootPoly s).reverse) := by
  have hden : (s.map (fun a => 1 - conj a * z)).prod = (s.map (fun a => 1 - a * z)).prod := by
    simpa [Multiset.map_map, Function.comp_def] using
      congrArg (fun r : Multiset ℂ => (r.map (fun a => 1 - a * z)).prod) hs
  rw [blaschkeValue, Multiset.prod_map_div, hden]
  simp only [aeval_def, ← eval_map]
  rw [← reverse_map_of_injective _ (algebraMap ℝ ℂ).injective, map_realRootPoly hs]
  rw [rootPoly, reverse_prod_X_sub_C]
  simp only [eval_multiset_prod, Multiset.map_map, Function.comp_apply, eval_sub, eval_X,
    eval_C, eval_one, eval_mul]

private theorem signedRatio_zero {s : Multiset ℂ} (hs : s.map (starRingEnd ℂ) = s)
    (h₀ : (realRootPoly s).coeff 0 ≠ 0) :
    blaschkeValue s (Real.sign ((realRootPoly s).coeff 0)) 0 =
      (|(realRootPoly s).coeff 0| : ℝ) := by
  rw [blaschkeValue_eq_ratio hs, aeval_def, aeval_def, eval₂_at_zero, eval₂_at_zero,
    coeff_zero_reverse, (realRootPoly_monic hs).leadingCoeff, map_one, div_one]
  rw [Complex.coe_algebraMap, ← Complex.ofReal_mul, sign_mul_self_of_ne_zero h₀]

private theorem signedRatio_finite {s : Multiset ℂ} (hs : ∀ a ∈ s, ‖a‖ < 1)
    (h₀ : (realRootPoly s).coeff 0 ≠ 0) :
    IsFiniteBlaschke (blaschkeValue s (Real.sign ((realRootPoly s).coeff 0))) := by
  refine ⟨s, _, ?_, hs, fun _ _ => rfl⟩
  rcases sign_eq_one_or_neg_one h₀ with h | h <;> simp [h]

private theorem signedBlaschke_mul_reverse {p : ℝ[X]} (hp : p.Monic) :
    signedBlaschke p * (p.reverse : ℝ⟦X⟧) =
      ((Polynomial.C (Real.sign (p.coeff 0)) * p : ℝ[X]) : ℝ⟦X⟧) := by
  rw [signedBlaschke, mul_assoc, blaschke_mul_reverse hp.ne_zero, coe_mul, coe_C]

private theorem numerator_dvd {P : ℤ[X]} (hP : CircleFreeUnit P) :
    X ^ firstIndex P ∣
      Polynomial.C (Real.sign ((insidePoly P).coeff 0)) * insidePoly P * (reflectedOutsidePoly P).reverse -
        Polynomial.C (Real.sign ((reflectedOutsidePoly P).coeff 0)) * reflectedOutsidePoly P *
          (insidePoly P).reverse := by
  rw [X_pow_dvd_iff]
  intro j hj
  let den : ℝ⟦X⟧ := (((insidePoly P).reverse : ℝ[X]) : ℝ⟦X⟧) *
    (((reflectedOutsidePoly P).reverse : ℝ[X]) : ℝ⟦X⟧)
  have hh := congrArg (fun f : ℝ⟦X⟧ => f * den) (blaschkeIn_sub_blaschkeOut hP)
  change (blaschkeIn P - blaschkeOut P) * den =
    (PowerSeries.X ^ firstIndex P * echoSeries P) * den at hh
  rw [sub_mul, blaschkeIn, blaschkeOut] at hh
  unfold den at hh
  rw [← mul_assoc, signedBlaschke_mul_reverse (insidePoly_monic P)] at hh
  rw [mul_comm ((((insidePoly P).reverse) : ℝ[X]) : ℝ⟦X⟧),
    ← mul_assoc, signedBlaschke_mul_reverse (reflectedOutsidePoly_monic P),
    mul_assoc (PowerSeries.X ^ firstIndex P), ← coe_mul, ← coe_mul, ← coe_sub] at hh
  rw [← coeff_coe, hh, PowerSeries.coeff_X_pow_mul']
  simp [show ¬ firstIndex P ≤ j by omega]

private theorem rootProducts_jet {P : ℤ[X]} (hP : CircleFreeUnit P) :
    SharedJet (blaschkeValue (insideRoots P) (Real.sign ((insidePoly P).coeff 0)))
      (blaschkeValue (reflectedOutsideRoots P) (Real.sign ((reflectedOutsidePoly P).coeff 0)))
      (firstIndex P) := by
  obtain ⟨Q, hQ⟩ := numerator_dvd hP
  let den := (insidePoly P).reverse * (reflectedOutsidePoly P).reverse
  have hden₀ : aeval (0 : ℂ) den ≠ 0 := by
    unfold den
    rw [map_mul]
    simp [aeval_def, eval₂_at_zero, coeff_zero_reverse,
      (insidePoly_monic P).leadingCoeff, (reflectedOutsidePoly_monic P).leadingCoeff]
  have hd : AnalyticAt ℂ (fun z : ℂ => aeval z den) 0 :=
    den.differentiable_aeval.analyticAt _
  refine ⟨fun z => aeval z Q / aeval z den, (Q.differentiable_aeval.analyticAt _).div hd hden₀, ?_⟩
  filter_upwards [hd.continuousAt.eventually_ne hden₀] with z hz
  have hz' : aeval z (insidePoly P).reverse * aeval z (reflectedOutsidePoly P).reverse ≠ 0 := by
    simpa [den] using hz
  have hi := left_ne_zero_of_mul hz'
  have ho := right_ne_zero_of_mul hz'
  have hval := congrArg (aeval z) hQ
  simp only [map_sub, map_mul, map_pow, aeval_X, aeval_C, Complex.coe_algebraMap] at hval
  change blaschkeValue _ _ z - blaschkeValue _ _ z = z ^ firstIndex P * (aeval z Q / aeval z den)
  rw [blaschkeValue_eq_ratio (insideRoots_conj P), blaschkeValue_eq_ratio (reflectedOutsideRoots_conj P)]
  change _ * (_ / aeval z (insidePoly P).reverse) -
    _ * (_ / aeval z (reflectedOutsidePoly P).reverse) = _
  rw [← mul_div_assoc, ← mul_div_assoc, div_sub_div _ _ hi ho]
  unfold den
  rw [map_mul, ← mul_div_assoc]
  congr 1
  rw [mul_comm (aeval z (insidePoly P).reverse)]
  exact hval

private theorem outside_factor_ne {P : ℤ[X]} (hP : NonReciprocalUnit P)
    {a b : ℂ} (ha : a ∈ outsideRoots P) (hb : b ∈ insideRoots P) :
    Boyd.Proximity.mob a⁻¹ b ≠ 0 := by
  have haa := (Multiset.mem_filter.mp ha).2
  have hbb := (Multiset.mem_filter.mp hb).2
  have ha₀ : a ≠ 0 := root_ne_zero hP.unit.ne_zero (Multiset.mem_of_mem_filter ha)
  have hba : b ≠ a⁻¹ := by
    intro he
    have hp := (mem_aroots.mp (Multiset.mem_of_mem_filter hb)).2
    have hq : aeval b P.reverse = 0 := by
      rw [he, aeval_reverse_eq_pow_mul_aeval_inv P (inv_ne_zero ha₀), inv_inv,
        (mem_aroots.mp (Multiset.mem_of_mem_filter ha)).2, mul_zero]
    exact hP.notReciprocal (reciprocal_of_common_root hP.admissible hp hq)
  have hinside : ‖a⁻¹‖ < 1 := by rw [norm_inv]; exact inv_lt_one_of_one_lt₀ haa
  exact div_ne_zero (sub_ne_zero.mpr hba) (Boyd.Proximity.diskDen_ne hinside hbb.le)

private theorem neg_log_outside_factor {P : ℤ[X]} (hP : NonReciprocalUnit P)
    {a b : ℂ} (ha : a ∈ outsideRoots P) (hb : b ∈ insideRoots P) :
    -Real.log ‖Boyd.Proximity.mob a⁻¹ b‖ = reflectedGreen (conj a) b := by
  have hn := outside_factor_ne hP ha hb
  have ha₀ := root_ne_zero hP.unit.ne_zero (Multiset.mem_of_mem_filter ha)
  have hnum : b - a⁻¹ = -(a⁻¹ * (1 - a * b)) := by
    field_simp [ha₀]
    ring
  have hden : Boyd.Proximity.diskDen a⁻¹ b = 1 - b / conj a := by
    simp [Boyd.Proximity.diskDen, div_eq_mul_inv, mul_comm]
  have hnum₀ : ‖1 - a * b‖ ≠ 0 := by
    intro he
    unfold Boyd.Proximity.mob at hn
    rw [hnum, norm_eq_zero.mp he, mul_zero, neg_zero, zero_div] at hn
    exact hn rfl
  have hden₀ : ‖1 - b / conj a‖ ≠ 0 := by
    have hinside : ‖a⁻¹‖ < 1 := by
      rw [norm_inv]
      exact inv_lt_one_of_one_lt₀ (Multiset.mem_filter.mp ha).2
    rw [← hden]
    exact norm_ne_zero_iff.mpr (Boyd.Proximity.diskDen_ne hinside (Multiset.mem_filter.mp hb).2.le)
  rw [Boyd.Proximity.mob, hnum, hden, norm_div, norm_neg, norm_mul, norm_inv,
    Real.log_div (mul_ne_zero (inv_ne_zero (norm_ne_zero_iff.mpr ha₀)) hnum₀) hden₀,
    Real.log_mul (inv_ne_zero (norm_ne_zero_iff.mpr ha₀)) hnum₀, Real.log_inv,
    reflectedGreen, starRingEnd_self_apply, Complex.norm_conj, Real.log_div hden₀ hnum₀]
  ring

theorem proximity_root_products {P : ℤ[X]} (hP : NonReciprocalUnit P) :
    ∃ (A H : ℂ → ℂ), IsFiniteBlaschke A ∧ IsFiniteBlaschke H ∧
      A 0 = Real.exp (-logMahler P) ∧ H 0 = A 0 ∧ SharedJet A H (m P) ∧
      ∀ b ∈ insideRoots P, A b = 0 ∧ H b ≠ 0 ∧
        -Real.log ‖H b‖ = ((outsideRoots P).map (fun a => reflectedGreen a b)).sum := by
  let A := blaschkeValue (insideRoots P) (Real.sign ((insidePoly P).coeff 0))
  let H := blaschkeValue (reflectedOutsideRoots P) (Real.sign ((reflectedOutsidePoly P).coeff 0))
  have hC := hP.toCircleFreeUnit
  have hAi : IsFiniteBlaschke A := signedRatio_finite
    (fun _ ha => (Multiset.mem_filter.mp ha).2) (coeff_zero_insidePoly_ne_zero hC)
  have hHi : IsFiniteBlaschke H := signedRatio_finite (by
    intro a ha
    obtain ⟨c, hc, rfl⟩ := Multiset.mem_map.mp ha
    rw [norm_inv]
    exact inv_lt_one_of_one_lt₀ (Multiset.mem_filter.mp hc).2)
    (coeff_zero_reflectedOutsidePoly_ne_zero P)
  have hA₀ : A 0 = (Real.exp (-logMahler P) : ℝ) :=
    (signedRatio_zero (insideRoots_conj P) (coeff_zero_insidePoly_ne_zero hC)).trans
      (congrArg Complex.ofReal (abs_coeff_zero_insidePoly hC))
  have hH₀ : H 0 = (Real.exp (-logMahler P) : ℝ) :=
    (signedRatio_zero (reflectedOutsideRoots_conj P) (coeff_zero_reflectedOutsidePoly_ne_zero P)).trans
      (congrArg Complex.ofReal (abs_coeff_zero_reflectedOutsidePoly P))
  refine ⟨A, H, hAi, hHi, hA₀, hH₀.trans hA₀.symm, rootProducts_jet hC, ?_⟩
  intro b hb
  have hAb : A b = 0 := by
    have hmem : (0 : ℂ) ∈ (insideRoots P).map (fun a => Boyd.Proximity.mob a b) :=
      Multiset.mem_map.mpr ⟨b, hb, by simp [Boyd.Proximity.mob]⟩
    change (↑(Real.sign ((insidePoly P).coeff 0)) : ℂ) *
      ((insideRoots P).map (fun a => Boyd.Proximity.mob a b)).prod = 0
    rw [Multiset.prod_eq_zero hmem, mul_zero]
  have hphase : ‖((Real.sign ((reflectedOutsidePoly P).coeff 0) : ℝ) : ℂ)‖ = 1 := by
    rcases sign_eq_one_or_neg_one (coeff_zero_reflectedOutsidePoly_ne_zero P) with he | he <;>
      simp [he]
  have hp : ∀ a ∈ outsideRoots P, 0 < ‖Boyd.Proximity.mob a⁻¹ b‖ :=
    fun _ ha => norm_pos_iff.mpr (outside_factor_ne hP ha hb)
  have hnorm : ‖H b‖ =
      ((outsideRoots P).map (fun a => ‖Boyd.Proximity.mob a⁻¹ b‖)).prod := by
    simp only [H, blaschkeValue, norm_mul, hphase, one_mul, Multiset.norm_prod, Multiset.map_map]
    rfl
  have hprod : 0 < ((outsideRoots P).map (fun a => ‖Boyd.Proximity.mob a⁻¹ b‖)).prod := by
    apply Multiset.prod_pos
    intro v hv
    obtain ⟨a, ha, rfl⟩ := Multiset.mem_map.mp hv
    exact hp a ha
  have hlogs : ∀ v ∈ (outsideRoots P).map (fun a => ‖Boyd.Proximity.mob a⁻¹ b‖), v ≠ 0 := by
    intro v hv
    obtain ⟨a, ha, rfl⟩ := Multiset.mem_map.mp hv
    exact (hp a ha).ne'
  refine ⟨hAb, norm_pos_iff.mp (by rwa [hnorm]), ?_⟩
  rw [hnorm, Real.log_multiset_prod hlogs, ← Multiset.sum_map_neg, Multiset.map_map]
  have hconj : (outsideRoots P).map (starRingEnd ℂ) = outsideRoots P :=
    filter_norm_conj P (1 < ·)
  conv_rhs => rw [← hconj, Multiset.map_map]
  exact congrArg Multiset.sum (Multiset.map_congr rfl fun a ha =>
    neg_log_outside_factor hP ha hb)

theorem proximity_root_potential {P : ℤ[X]} (hP : NonReciprocalUnit P) (b : ℂ)
    (hb : b ∈ insideRoots P) :
    Real.log (Real.cosh (u P * depth P b)) ≤
      ((outsideRoots P).map (fun a => reflectedGreen a b)).sum := by
  obtain ⟨A, H, hA, hH, _, _, hjet, hroots⟩ := proximity_root_products hP
  obtain ⟨hAb, hHb, hsum⟩ := hroots b hb
  have hb₀ := norm_pos_iff.mpr (root_ne_zero hP.unit.ne_zero (Multiset.mem_of_mem_filter hb))
  have hd : d P ≠ 0 := Nat.cast_ne_zero.mpr hP.admissible.natDegree_pos.ne'
  have hdepth : u P * depth P b = (m P : ℝ) * -Real.log ‖b‖ := by
    unfold u depth
    field_simp [hd]
  rw [hdepth, ← hsum]
  exact proximity_log hA hH hjet (Multiset.mem_filter.mp hb).2 hb₀ hAb hHb

theorem proximity : Proximity :=
  ⟨proximity_zero_bound, proximity_root_products, proximity_root_potential⟩

#print axioms proximity_zero_bound
#print axioms proximity_log
#print axioms proximity_root_products
#print axioms proximity_root_potential
#print axioms proximity

end

end BoydClean.Below
