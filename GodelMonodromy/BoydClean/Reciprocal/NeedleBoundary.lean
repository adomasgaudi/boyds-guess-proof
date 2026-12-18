import GodelMonodromy.BoydClean.Reciprocal.NeedleLevel
import GodelMonodromy.BoydClean.Reciprocal.RobinsonLabels
import GodelMonodromy.BoydClean.Reciprocal.HalisteRegular
import GodelMonodromy.BoydClean.Reciprocal.HalisteCluster

namespace BoydClean.Reciprocal.PolarMap
open Set Metric Filter Function Real Polynomial
open scoped ComplexConjugate Topology
noncomputable section

variable {P : ℤ[X]} {f : ℂ → ℂ} (m : PolarMap (slitDomain P) f)
variable {r s t : ℝ}

theorem eventually_radius : ∀ᶠ r : ℝ in 𝓝[<] 1, r ∈ Ioo (0 : ℝ) 1 :=
  ((lt_mem_nhds zero_lt_one).filter_mono nhdsWithin_le_nhds).and self_mem_nhdsWithin

theorem along_ray (ht : Regular P t) :
    Tendsto (fun r : ℝ => (r : ℂ) * rayPoint t) (𝓝[<] 1) (𝓝[slitDomain P] (rayPoint t)) := by
  refine tendsto_nhdsWithin_iff.mpr ⟨?_, eventually_radius.mono fun _ hr => regular_ray_mem ht hr⟩
  have hc : Continuous (fun r : ℝ => (r : ℂ) * rayPoint t) := by fun_prop
  simpa using (hc.continuousWithinAt (x := 1) (s := Iio 1)).tendsto

def correction (f : ℂ → ℂ) (z : ℂ) := turnArg (dslope f 0 z)
def boundaryAngle (P : ℤ[X]) (f : ℂ → ℂ) (t : ℝ) :=
  t + limUnder (𝓝[slitDomain P] (rayPoint t)) (correction f)

include m

theorem correction_limit (ht : Regular P t) :
    Tendsto (correction f) (𝓝[slitDomain P] (rayPoint t)) (𝓝 (boundaryAngle P f t - t)) := by
  obtain ⟨d, hd, he⟩ := m.boundary_value ht
  have hi := (along_ray ht).neBot
  have hu : Tendsto (correction f) (𝓝[slitDomain P] (rayPoint t)) (𝓝 (turnArg d)) :=
    (turnArg_cont hd).tendsto.comp he
  rw [boundaryAngle, hu.limUnder_eq, add_sub_cancel_left]
  exact hu

theorem boundary_cont (ht : Regular P t) :
    ContinuousWithinAt (boundaryAngle P f) {s | Regular P s} t := by
  have hc : ContinuousWithinAt (fun s => boundaryAngle P f s - s) {s | Regular P s} t := by
    refine Metric.continuousWithinAt_iff.mpr ?_
    intro ε hε
    obtain ⟨δ, hd, hδ⟩ := Metric.mem_nhdsWithin_iff.mp
      ((m.correction_limit ht) (ball_mem_nhds _ (half_pos hε)))
    obtain ⟨η, hp, hη⟩ := Metric.continuousAt_iff.mp (rayPoint_cont.continuousAt (x := t)) δ hd
    refine ⟨η, hp, ?_⟩
    intro s hs hst
    have hh := (along_ray (show Regular P s from hs)).neBot
    have hcl := (m.correction_limit hs).dist (tendsto_const_nhds (x := boundaryAngle P f t - t))
    refine lt_of_le_of_lt (le_of_tendsto hcl ?_) (half_lt_self hε)
    filter_upwards [self_mem_nhdsWithin,
      mem_nhdsWithin_of_mem_nhds (isOpen_ball.mem_nhds (mem_ball.mpr (hη hst)))] with z hz hz'
    exact (mem_ball.mp (hδ ⟨hz', hz⟩)).le
  have he : (fun s => boundaryAngle P f s - s) + id = boundaryAngle P f := by
    funext s
    simp
  rw [← he]
  exact hc.add continuousWithinAt_id

omit m in
theorem boundary_shift (_ht : Regular P t) : boundaryAngle P f (t + 1) = boundaryAngle P f t + 1 := by
  unfold boundaryAngle
  rw [rayPoint_shift]
  ring

theorem boundary_reflect (ht : Regular P t) : boundaryAngle P f (-t) = -boundaryAngle P f t := by
  have h := (m.correction_limit ht).comp (along_ray ht)
  have h' := (m.correction_limit (regular_neg ht)).comp (along_ray (regular_neg ht))
  have he : boundaryAngle P f (-t) - -t = -(boundaryAngle P f t - t) := by
    apply tendsto_nhds_unique h'
    apply h.neg.congr'
    filter_upwards [eventually_radius] with r hr
    have hm := regular_ray_mem ht hr
    have ha := Complex.slitPlane_arg_ne_pi (m.dslope_slitPlane hm)
    simp only [comp_apply, correction, rayPoint_neg, turnArg]
    rw [show (r : ℂ) * conj (rayPoint t) = conj ((r : ℂ) * rayPoint t) by simp,
      m.dslope_conj hm, Complex.arg_conj, ite_eq_right ha, neg_div]
  linarith

/-- At each target radius r, the unique lifted angle whose inverse has
source direction t. -/
def alongLevel (P : ℤ[X]) (f : ℂ → ℂ) (r t : ℝ) :=
  invFun (level (slitDomain P) f r) t

theorem level_along (hr : r ∈ Ioo (0 : ℝ) 1) (t : ℝ) :
    level (slitDomain P) f r (alongLevel P f r t) = t :=
  invFun_eq (m.level_surj hr t)

theorem along_limit (ht : Regular P t) :
    Tendsto (fun r => alongLevel P f r t) (𝓝[<] 1) (𝓝 (boundaryAngle P f t)) := by
  let z := fun r => point (slitDomain P) f r (alongLevel P f r t)
  have hm : ∀ᶠ r in 𝓝[<] 1, z r ∈ slitDomain P :=
    eventually_radius.mono fun _ hr => m.point_mem hr _
  have hn : Tendsto (fun r => ‖f (z r)‖) (𝓝[<] 1) (𝓝 1) :=
    (tendsto_id.mono_left nhdsWithin_le_nhds).congr'
      (eventually_radius.mono fun _ hr => (m.point_norm hr _).symm)
  have hp : Tendsto z (𝓝[<] 1) (𝓝 (rayPoint t)) := by
    apply slit_cluster_tendsto m.diff m.bij hm hn
    intro x hx l hl hne hh
    have hx' : OnRay x t := by
      have hh' := (Complex.continuous_ofReal.continuousAt.tendsto.comp hh.norm).mul
        (tendsto_const_nhds (x := rayPoint t))
      apply tendsto_nhds_unique_of_eventuallyEq hh hh'
      filter_upwards [eventually_radius.filter_mono hl] with r hr
      have he := m.point_ray hr (alongLevel P f r t)
      rw [m.level_along hr] at he
      exact he
    obtain ⟨_, hu, h0⟩ := slit_frontier hx
    change x = (‖x‖ : ℂ) * rayPoint t at hx'
    rcases hu with hu | hu
    · simpa [hu] using hx'
    · exact False.elim (regular_ray_not_cut ht (norm_pos_iff.mpr h0) (by rw [← hx']; exact hu))
  have hu := (m.correction_limit ht).comp (tendsto_nhdsWithin_iff.mpr ⟨hp, hm⟩)
  have hh := hu.const_add t
  rw [show t + (boundaryAngle P f t - t) = boundaryAngle P f t by ring] at hh
  apply hh.congr'
  filter_upwards [eventually_radius] with r hr
  have he := m.level_along hr t
  unfold level at he
  exact (eq_add_of_sub_eq he).symm

theorem boundary_mono (hs : Regular P s) (ht : Regular P t) (hst : s < t) :
    boundaryAngle P f s ≤ boundaryAngle P f t := by
  apply le_of_tendsto_of_tendsto (m.along_limit hs) (m.along_limit ht)
  filter_upwards [eventually_radius] with r hr
  exact (m.level_strict hr).le_iff_le.mp (by rw [m.level_along hr, m.level_along hr]; exact hst.le)

end
end BoydClean.Reciprocal.PolarMap
#print axioms BoydClean.Reciprocal.PolarMap.boundary_mono
#print axioms BoydClean.Reciprocal.PolarMap.boundary_cont
#print axioms BoydClean.Reciprocal.PolarMap.boundary_reflect