-- Vendored from github.com/mlgraham/lean-eval-dimitrov-submission, commit 661e66a9 (2026-08-27),
-- file dimitrov/Submission/CircleProduct.lean. Apache License 2.0 (see LICENSE in this folder).
-- Changes: import paths Submission.* -> Vendor.MlgrahamDimitrov.*; port fixes for Lean 4.36; all other comments removed (kept in a separate archive).
import Mathlib

open Set Metric Complex Finset Real
open scoped Real Topology

namespace LeanEval.CircleProduct

variable {n : ℕ} {zs : Fin n → ℂ} {p : Fin n → ℝ}

noncomputable def wprod (zs : Fin n → ℂ) (p : Fin n → ℝ) (z : ℂ) : ℝ :=
  ∏ j, ‖z - zs j‖ ^ p j

noncomputable def lift (zs : Fin n → ℂ) (p : Fin n → ℝ) (z : ℂ) : ℂ :=
  Complex.exp (∑ j, (p j : ℂ) * Complex.log (1 + z / zs j))

theorem one_add_re_pos (hzs : ∀ j, ‖zs j‖ = 1) {z : ℂ} (hz : z ∈ ball (0 : ℂ) 1) (j : Fin n) :
    0 < (1 + z / zs j).re := by
  have hz1 : ‖z‖ < 1 := by simpa [mem_ball, dist_zero_right] using hz
  have hnorm : ‖z / zs j‖ < 1 := by
    rw [norm_div, hzs j, div_one]
    exact hz1
  have habs : |(z / zs j).re| ≤ ‖z / zs j‖ := Complex.abs_re_le_norm _
  have := abs_lt.mp (habs.trans_lt hnorm)
  simp only [Complex.add_re, Complex.one_re]
  linarith [this.1]

theorem one_add_mem_slitPlane (hzs : ∀ j, ‖zs j‖ = 1) {z : ℂ} (hz : z ∈ ball (0 : ℂ) 1)
    (j : Fin n) : (1 + z / zs j) ∈ Complex.slitPlane :=
  Complex.mem_slitPlane_iff.mpr (Or.inl (one_add_re_pos hzs hz j))

theorem zs_ne_zero (hzs : ∀ j, ‖zs j‖ = 1) (j : Fin n) : zs j ≠ 0 := by
  intro h
  have := hzs j
  rw [h, norm_zero] at this
  exact zero_ne_one this

theorem differentiableOn_lift (hzs : ∀ j, ‖zs j‖ = 1) :
    DifferentiableOn ℂ (lift zs p) (ball (0 : ℂ) 1) := by
  have hsum : DifferentiableOn ℂ
      (fun z => ∑ j, (p j : ℂ) * Complex.log (1 + z / zs j)) (ball (0 : ℂ) 1) := by
    refine DifferentiableOn.fun_sum fun j _ => ?_
    have hlog : DifferentiableOn ℂ (fun z => Complex.log (1 + z / zs j)) (ball (0 : ℂ) 1) := by
      intro z hz
      refine DifferentiableAt.differentiableWithinAt ?_
      have hinner : DifferentiableAt ℂ (fun z : ℂ => 1 + z / zs j) z := by fun_prop
      exact (Complex.differentiableAt_log (one_add_mem_slitPlane hzs hz j)).comp z hinner
    exact hlog.const_mul ((p j : ℂ))
  exact hsum.cexp

@[simp] theorem lift_zero : lift zs p 0 = 1 := by
  simp [lift]

theorem norm_lift' (hzs : ∀ j, ‖zs j‖ = 1) {z : ℂ} (hz : ∀ j, zs j + z ≠ 0) :
    ‖lift zs p z‖ = ∏ j, ‖zs j + z‖ ^ p j := by
  rw [lift, Complex.norm_exp, Complex.re_sum]
  have hterm : ∀ j : Fin n,
      ((p j : ℂ) * Complex.log (1 + z / zs j)).re = p j * Real.log ‖zs j + z‖ := by
    intro j
    have hne : zs j ≠ 0 := zs_ne_zero hzs j
    have hnorm : ‖1 + z / zs j‖ = ‖zs j + z‖ := by
      have : (1 : ℂ) + z / zs j = (zs j + z) / zs j := by field_simp
      rw [this, norm_div, hzs j, div_one]
    simp only [Complex.mul_re, Complex.ofReal_re, Complex.ofReal_im, zero_mul, sub_zero,
      Complex.log_re, hnorm]
  rw [Finset.sum_congr rfl fun j _ => hterm j, Real.exp_sum]
  refine Finset.prod_congr rfl fun j _ => ?_
  have hpos : 0 < ‖zs j + z‖ := norm_pos_iff.mpr (hz j)
  rw [Real.rpow_def_of_pos hpos]
  ring_nf

theorem norm_lift (hzs : ∀ j, ‖zs j‖ = 1) {z : ℂ} (hz : z ∈ ball (0 : ℂ) 1) :
    ‖lift zs p z‖ = ∏ j, ‖zs j + z‖ ^ p j := by
  refine norm_lift' hzs fun j hcon => ?_
  have hz1 : ‖z‖ < 1 := by simpa [mem_ball, dist_zero_right] using hz
  have : ‖z‖ = 1 := by
    have hzeq : z = -zs j := by linear_combination hcon
    rw [hzeq, norm_neg, hzs j]
  linarith

theorem wprod_neg (hzs : ∀ j, ‖zs j‖ = 1) (z : ℂ) :
    wprod (fun j => -zs j) p z = ∏ j, ‖z + zs j‖ ^ p j := by
  refine Finset.prod_congr rfl fun j _ => ?_
  congr 1
  rw [sub_neg_eq_add]

theorem continuous_wprodAdd (hp : ∀ j, 0 ≤ p j) :
    Continuous fun z : ℂ => ∏ j, ‖zs j + z‖ ^ p j := by
  refine continuous_finsetProd _ fun j _ => ?_
  exact (continuous_const.add continuous_id).norm.rpow_const fun x => Or.inr (hp j)

theorem exists_sphere_rho_ge (hzs : ∀ j, ‖zs j‖ = 1) {M : ℝ} {z₀ : ℂ} (hz₀ : z₀ ∈ ball (0 : ℂ) 1)
    (hM : M ≤ ‖lift zs p z₀‖) {ρ : ℝ} (hρ0 : ‖z₀‖ < ρ) (hρ1 : ρ < 1) :
    ∃ z ∈ sphere (0 : ℂ) ρ, M ≤ ∏ j, ‖zs j + z‖ ^ p j := by
  have hρpos : 0 < ρ := lt_of_le_of_lt (norm_nonneg _) hρ0
  have hsub : closedBall (0 : ℂ) ρ ⊆ ball (0 : ℂ) 1 := by
    intro w hw
    simp only [mem_closedBall, dist_zero_right] at hw
    simp only [mem_ball, dist_zero_right]
    linarith
  have hdc : DiffContOnCl ℂ (lift zs p) (ball (0 : ℂ) ρ) :=
    (differentiableOn_lift hzs).diffContOnCl_ball hsub
  obtain ⟨z, hzfr, hzmax⟩ := Complex.exists_mem_frontier_isMaxOn_norm
    (isBounded_ball) ⟨0, mem_ball_self hρpos⟩ hdc
  rw [frontier_ball _ hρpos.ne'] at hzfr
  have hz0mem : z₀ ∈ closure (ball (0 : ℂ) ρ) := by
    rw [closure_ball _ hρpos.ne']
    simp only [mem_closedBall, dist_zero_right]
    exact hρ0.le
  have hle : ‖lift zs p z₀‖ ≤ ‖lift zs p z‖ := hzmax hz0mem
  refine ⟨z, hzfr, ?_⟩
  rw [← norm_lift hzs (hsub (sphere_subset_closedBall hzfr))]
  linarith

theorem exists_sphere_one_ge (hzs : ∀ j, ‖zs j‖ = 1) (hp : ∀ j, 0 ≤ p j) {M : ℝ} {z₀ : ℂ}
    (hz₀ : z₀ ∈ ball (0 : ℂ) 1) (hM : M ≤ ‖lift zs p z₀‖) :
    ∃ z ∈ sphere (0 : ℂ) 1, M ≤ ∏ j, ‖zs j + z‖ ^ p j := by
  classical
  set Φ : ℂ → ℝ := fun z => ∏ j, ‖zs j + z‖ ^ p j with hΦ
  have hΦc : Continuous Φ := continuous_wprodAdd hp
  have hz₀1 : ‖z₀‖ < 1 := by simpa [mem_ball, dist_zero_right] using hz₀
  set r₀ : ℝ := (‖z₀‖ + 1) / 2 with hr₀
  have hr₀lt : r₀ < 1 := by rw [hr₀]; linarith
  have hr₀gt : ‖z₀‖ < r₀ := by rw [hr₀]; linarith
  set ρ : ℕ → ℝ := fun k => 1 - (1 - r₀) / (k + 1) with hρdef
  have hρlt : ∀ k, ρ k < 1 := by
    intro k
    have : (0 : ℝ) < (1 - r₀) / (k + 1) := by
      have hk : (0 : ℝ) < (k : ℝ) + 1 := by positivity
      have : (0 : ℝ) < 1 - r₀ := by linarith
      positivity
    simp only [hρdef]
    linarith
  have hρgt : ∀ k, ‖z₀‖ < ρ k := by
    intro k
    have hk : (1 : ℝ) ≤ (k : ℝ) + 1 := by
      have : (0 : ℝ) ≤ (k : ℝ) := Nat.cast_nonneg k
      linarith
    have h1 : (1 - r₀) / (k + 1) ≤ 1 - r₀ := by
      rw [div_le_iff₀ (by linarith)]
      nlinarith [hr₀lt]
    simp only [hρdef]
    linarith
  choose z hzmem hzge using fun k => exists_sphere_rho_ge hzs hz₀ hM (hρgt k) (hρlt k)
  have hzclosed : ∀ k, z k ∈ closedBall (0 : ℂ) 1 := by
    intro k
    simp only [mem_sphere, dist_zero_right] at hzmem
    simp only [mem_closedBall, dist_zero_right, hzmem k]
    exact (hρlt k).le
  obtain ⟨zs', hzs'mem, φ, hφ, htend⟩ :=
    (isCompact_closedBall (0 : ℂ) 1).tendsto_subseq hzclosed
  have hρtend : Filter.Tendsto ρ Filter.atTop (nhds 1) := by
    have : Filter.Tendsto (fun k : ℕ => (1 - r₀) * (1 / ((k : ℝ) + 1))) Filter.atTop (nhds 0) := by
      simpa using tendsto_one_div_add_atTop_nhds_zero_nat.const_mul (1 - r₀)
    have h2 := (tendsto_const_nhds (x := (1 : ℝ)) (f := Filter.atTop (α := ℕ))).sub this
    simp only [sub_zero] at h2
    refine h2.congr fun k => ?_
    simp only [hρdef]
    ring
  refine ⟨zs', ?_, ?_⟩
  · have hnorm : Filter.Tendsto (fun k => ‖z (φ k)‖) Filter.atTop (nhds ‖zs'‖) :=
      (continuous_norm.tendsto _).comp htend
    have heq : ∀ k, ‖z (φ k)‖ = ρ (φ k) := by
      intro k
      simpa [mem_sphere, dist_zero_right] using hzmem (φ k)
    have hcomp : Filter.Tendsto (fun k => ρ (φ k)) Filter.atTop (nhds 1) :=
      hρtend.comp hφ.tendsto_atTop
    have := tendsto_nhds_unique (hnorm.congr heq) hcomp
    simp only [mem_sphere, dist_zero_right]
    exact this
  · refine ge_of_tendsto ((hΦc.tendsto _).comp htend) (Filter.Eventually.of_forall fun k => ?_)
    exact hzge (φ k)

theorem differentiableOn_sub_lift (hzs : ∀ j, ‖zs j‖ = 1) (a : ℂ) :
    DifferentiableOn ℂ (fun z => 2 - a * lift zs p z) (ball (0 : ℂ) 1) :=
  (differentiableOn_const _).sub ((differentiableOn_lift hzs).const_mul a)

theorem circleAverage_log_norm_eq (hzs : ∀ j, ‖zs j‖ = 1) {a : ℂ}
    (hne : ∀ z ∈ ball (0 : ℂ) 1, (2 : ℂ) - a * lift zs p z ≠ 0) {ρ : ℝ}
    (hρ0 : 0 < ρ) (hρ1 : ρ < 1) :
    circleAverage (fun z => Real.log ‖(2 : ℂ) - a * lift zs p z‖) 0 ρ
      = Real.log ‖(2 : ℂ) - a‖ := by
  have hsub : closedBall (0 : ℂ) |ρ| ⊆ ball (0 : ℂ) 1 := by
    rw [abs_of_pos hρ0]
    intro w hw
    simp only [mem_closedBall, dist_zero_right] at hw
    simp only [mem_ball, dist_zero_right]
    linarith
  have hharm : InnerProductSpace.HarmonicOnNhd
      (fun z => Real.log ‖(2 : ℂ) - a * lift zs p z‖) (closedBall (0 : ℂ) |ρ|) := by
    intro w hw
    have hwb : w ∈ ball (0 : ℂ) 1 := hsub hw
    have hana : AnalyticAt ℂ (fun z => (2 : ℂ) - a * lift zs p z) w :=
      ((differentiableOn_sub_lift hzs a).analyticOnNhd isOpen_ball) w hwb
    exact hana.harmonicAt_log_norm (hne w hwb)
  have := hharm.circleAverage_eq (c := (0 : ℂ)) (R := ρ)
  rw [this]
  simp [lift_zero]

open Classical in

noncomputable def liftC (zs : Fin n → ℂ) (p : Fin n → ℝ) (z : ℂ) : ℂ :=
  if ∃ j, zs j + z = 0 then 0 else lift zs p z

theorem prod_eq_zero_of_root (hp : ∀ j, 0 < p j) {z : ℂ} {j₀ : Fin n} (hj : zs j₀ + z = 0) :
    (∏ j, ‖zs j + z‖ ^ p j) = 0 := by
  refine Finset.prod_eq_zero (Finset.mem_univ j₀) ?_
  rw [hj, norm_zero]
  exact Real.zero_rpow (ne_of_gt (hp j₀))

theorem norm_liftC (hzs : ∀ j, ‖zs j‖ = 1) (hp : ∀ j, 0 < p j) (z : ℂ) :
    ‖liftC zs p z‖ = ∏ j, ‖zs j + z‖ ^ p j := by
  rw [liftC]
  split_ifs with h
  · obtain ⟨j₀, hj₀⟩ := h
    rw [norm_zero, prod_eq_zero_of_root hp hj₀]
  · push_neg at h
    exact norm_lift' hzs h

theorem mem_slitPlane_closed (hzs : ∀ j, ‖zs j‖ = 1) {z : ℂ} (hz : ‖z‖ ≤ 1)
    (j : Fin n) (hne : zs j + z ≠ 0) : (1 + z / zs j) ∈ Complex.slitPlane := by
  have hzj : zs j ≠ 0 := zs_ne_zero hzs j
  have hnorm : ‖z / zs j‖ ≤ 1 := by
    rw [norm_div, hzs j, div_one]
    exact hz
  refine Complex.mem_slitPlane_iff.mpr (Or.inl ?_)
  by_contra hcon
  push_neg at hcon
  have hre : (z / zs j).re ≤ -1 := by
    simp only [Complex.add_re, Complex.one_re] at hcon
    linarith
  have habs : |(z / zs j).re| ≤ ‖z / zs j‖ := Complex.abs_re_le_norm _
  have hre1 : (z / zs j).re = -1 := by
    have := abs_le.mp (habs.trans hnorm)
    linarith [this.1]
  have him : (z / zs j).im = 0 := by
    have hsq : (z / zs j).re ^ 2 + (z / zs j).im ^ 2 = ‖z / zs j‖ ^ 2 := by
      rw [← Complex.normSq_eq_norm_sq, Complex.normSq_apply]
      ring
    rw [hre1] at hsq
    nlinarith [sq_nonneg ((z / zs j).im), hnorm, norm_nonneg (z / zs j)]
  have hzz : z / zs j = -1 := by
    apply Complex.ext <;> simp [hre1, him]
  apply hne
  have : z = -zs j := by
    field_simp at hzz
    linear_combination hzz
  rw [this]
  ring

theorem continuousAt_lift (hzs : ∀ j, ‖zs j‖ = 1) {z₀ : ℂ} (hz₀ : ‖z₀‖ ≤ 1)
    (hne : ∀ j, zs j + z₀ ≠ 0) : ContinuousAt (lift zs p) z₀ := by
  refine ContinuousAt.cexp ?_
  refine tendsto_finsetSum _ fun j _ => ?_
  refine ContinuousAt.mul continuousAt_const ?_
  have hlog := (Complex.differentiableAt_log (mem_slitPlane_closed hzs hz₀ j (hne j))).continuousAt
  have hinner : ContinuousAt (fun y : ℂ => 1 + y / zs j) z₀ := by fun_prop
  have hcomp : Filter.Tendsto (fun y : ℂ => Complex.log (1 + y / zs j)) (nhds z₀)
      (nhds (Complex.log (1 + z₀ / zs j))) := Filter.Tendsto.comp hlog hinner
  exact hcomp

theorem finite_roots (zs : Fin n → ℂ) : ({z : ℂ | ∃ j, zs j + z = 0}).Finite := by
  refine Set.Finite.subset (Set.finite_range fun j => -zs j) ?_
  rintro z ⟨j, hj⟩
  exact ⟨j, by linear_combination -hj⟩

theorem continuousOn_liftC (hzs : ∀ j, ‖zs j‖ = 1) (hp : ∀ j, 0 < p j) :
    ContinuousOn (liftC zs p) (closedBall (0 : ℂ) 1) := by
  intro z₀ hz₀
  have hz₀' : ‖z₀‖ ≤ 1 := by simpa [mem_closedBall, dist_zero_right] using hz₀
  by_cases hcase : ∃ j, zs j + z₀ = 0
  · obtain ⟨j₀, hj₀⟩ := hcase
    have hval : liftC zs p z₀ = 0 := by rw [liftC, if_pos ⟨j₀, hj₀⟩]
    rw [ContinuousWithinAt, hval]
    refine (tendsto_zero_iff_norm_tendsto_zero).mpr ?_
    have hnorm : (fun z => ‖liftC zs p z‖) = fun z => ∏ j, ‖zs j + z‖ ^ p j :=
      funext fun z => norm_liftC hzs hp z
    rw [hnorm]
    have hcont : Continuous fun z : ℂ => ∏ j, ‖zs j + z‖ ^ p j :=
      continuous_wprodAdd (fun j => (hp j).le)
    have hz0 : (∏ j, ‖zs j + z₀‖ ^ p j) = 0 := prod_eq_zero_of_root hp hj₀
    exact hz0 ▸ (hcont.tendsto z₀).mono_left nhdsWithin_le_nhds
  · push_neg at hcase
    have hopen : {z : ℂ | ∃ j, zs j + z = 0}ᶜ ∈ nhds z₀ :=
      (finite_roots zs).isClosed.isOpen_compl.mem_nhds (by simpa using hcase)
    have heq : (lift zs p) =ᶠ[nhds z₀] (liftC zs p) := by
      filter_upwards [hopen] with z hz
      rw [liftC, if_neg]
      simpa using hz
    exact ((continuousAt_lift hzs hz₀' hcase).congr heq).continuousWithinAt

theorem liftC_zero (hzs : ∀ j, ‖zs j‖ = 1) : liftC zs p 0 = 1 := by
  have hno : ¬ ∃ j, zs j + (0 : ℂ) = 0 := by
    rintro ⟨j, hj⟩
    have := hzs j
    rw [add_zero] at hj
    rw [hj, norm_zero] at this
    exact zero_ne_one this
  rw [liftC, if_neg hno, lift_zero]

theorem circleAverage_boundary (hzs : ∀ j, ‖zs j‖ = 1) (hp : ∀ j, 0 < p j) {a : ℂ}
    (hne : ∀ z ∈ closedBall (0 : ℂ) 1, (2 : ℂ) - a * liftC zs p z ≠ 0) :
    Real.circleAverage (fun z => Real.log ‖(2 : ℂ) - a * liftC zs p z‖) 0 1
      = Real.log ‖(2 : ℂ) - a‖ := by
  have hsub : ball (0 : ℂ) 1 ⊆ closedBall (0 : ℂ) 1 := ball_subset_closedBall
  have hcontF : ContinuousOn (fun z => (2 : ℂ) - a * liftC zs p z) (closedBall (0 : ℂ) 1) :=
    continuousOn_const.sub (continuousOn_const.mul (continuousOn_liftC hzs hp))
  have hharm : InnerProductSpace.HarmonicOnNhd
      (fun z => Real.log ‖(2 : ℂ) - a * liftC zs p z‖) (ball (0 : ℂ) 1) := by
    intro w hw
    have heq : (fun z => (2 : ℂ) - a * liftC zs p z)
        =ᶠ[nhds w] fun z => (2 : ℂ) - a * lift zs p z := by
      have hno : ∀ j, zs j + w ≠ 0 := by
        intro j hj
        have hw1 : ‖w‖ < 1 := by simpa [mem_ball, dist_zero_right] using hw
        have : w = -zs j := by linear_combination hj
        rw [this, norm_neg, hzs j] at hw1
        linarith
      have hopen : {z : ℂ | ∃ j, zs j + z = 0}ᶜ ∈ nhds w :=
        (finite_roots zs).isClosed.isOpen_compl.mem_nhds (by simpa using hno)
      filter_upwards [hopen] with z hz
      rw [liftC, if_neg]
      simpa using hz
    have hana : AnalyticAt ℂ (fun z => (2 : ℂ) - a * liftC zs p z) w := by
      refine AnalyticAt.congr ?_ heq.symm
      exact analyticAt_const.sub (analyticAt_const.mul
        (((differentiableOn_lift hzs).analyticOnNhd isOpen_ball) w hw))
    exact hana.harmonicAt_log_norm (hne w (hsub hw))
  have hcont : ContinuousOn (fun z => Real.log ‖(2 : ℂ) - a * liftC zs p z‖)
      (closedBall (0 : ℂ) 1) := by
    refine ContinuousOn.log (hcontF.norm) fun z hz => ?_
    exact norm_ne_zero_iff.mpr (hne z hz)
  have hHC : InnerProductSpace.HarmonicContOnCl
      (fun z => Real.log ‖(2 : ℂ) - a * liftC zs p z‖) (ball (0 : ℂ) 1) :=
    InnerProductSpace.HarmonicContOnCl.mk_ball hharm hcont
  have hHC' : InnerProductSpace.HarmonicContOnCl
      (fun z => Real.log ‖(2 : ℂ) - a * liftC zs p z‖) (ball (0 : ℂ) |(1 : ℝ)|) := by
    rw [abs_one]
    exact hHC
  have hmv := hHC'.circleAverage_eq
  rw [hmv, liftC_zero hzs, mul_one]

end LeanEval.CircleProduct
