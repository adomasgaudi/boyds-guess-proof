import GodelMonodromy.BoydClean.Reciprocal.HalisteAngle
import GodelMonodromy.BoydClean.Reciprocal.HalisteSquare
import GodelMonodromy.BoydClean.Reciprocal.SlitDomain
import GodelMonodromy.BoydClean.Reciprocal.RobinsonMean
import Vendor.MlgrahamDimitrov.HoloInverse

/-!
Comparison of the length of a boundary interval of the simultaneous slit
map to the harmonic measure of a single slit. Only convergence into every
neighborhood of the slit is needed. No choice of a side of the slit or of
a limiting point along it is required.
-/
namespace BoydClean.Reciprocal
open Polynomial Filter Metric Set Real Function SlitAngle
open scoped Topology
noncomputable section

/-- A one-sided boundary limit can be composed with a family approaching
a set as a whole, when the limit is common to all its points. -/
theorem tendsto_at_set {U K : Set ℂ} {g : ℂ → ℝ} {a : ℝ}
    (h : ∀ x ∈ K, Tendsto g (𝓝[U] x) (𝓝 a)) {L : Filter ℝ} {p : ℝ → ℂ}
    (hp : ∀ᶠ t in L, p t ∈ U)
    (hk : ∀ V : Set ℂ, IsOpen V → K ⊆ V → ∀ᶠ t in L, p t ∈ V) :
    Tendsto (fun t => g (p t)) L (𝓝 a) := by
  intro W hW
  let V := {z : ℂ | z ∈ U → g z ∈ W}
  have hv : K ⊆ interior V := by
    intro x hx
    rw [mem_interior_iff_mem_nhds]
    exact eventually_nhdsWithin_iff.mp ((h x hx).eventually (show ∀ᶠ y in 𝓝 a, y ∈ W from hW))
  exact (hp.and (hk _ isOpen_interior hv)).mono fun _ ht => (interior_subset ht.2) ht.1

theorem slit_interval_bound {P : ℤ[X]} {f : ℂ → ℂ} (hf : DifferentiableOn ℂ f (slitDomain P))
    (hb : BijOn f (slitDomain P) (ball 0 1)) (h0 : f 0 = 0) (hd : deriv f 0 ≠ 0)
    {w : ℂ} (hw : w ∈ needleTips P) {a b : ℝ} (hab : a ≤ b) (hlen : b-a ≤ 2*π)
    (h : ∀ t ∈ Set.Ioo a b, ∀ V : Set ℂ, IsOpen V → radial w ⊆ V →
      ∀ᶠ r : ℝ in 𝓝[<] 1, Function.invFunOn f (slitDomain P)
        ((r : ℂ) * Complex.exp (t*Complex.I)) ∈ V) :
    (b-a)/(2*π) ≤ singleMeasure w := by
  let p := Function.invFunOn f (slitDomain P)
  have hw1 := norm_needleTip hw
  have hp : DifferentiableOn ℂ p (ball 0 1) :=
    LeanEval.HoloInverse.differentiableOn_invFunOn (isOpen_slitDomain P)
      (slitDomain_simplyConnected P).isPathConnected.isConnected.isPreconnected
      isOpen_ball hf hb (zero_mem_slitDomain P) hd
  have hp0 : p 0 = 0 := by
    simpa only [h0] using hb.injOn.leftInvOn_invFunOn (zero_mem_slitDomain P)
  have pm : ∀ z ∈ ball (0 : ℂ) 1, p z ∈ singleDomain w :=
    fun _ hz => slitDomain_subset_singleDomain hw (hb.surjOn.mapsTo_invFunOn hz)
  let s := Real.sinh (Real.log ‖w‖ / 2)
  have hs : 0 ≤ s := Real.sinh_nonneg_iff.mpr (by linarith [Real.log_pos hw1])
  have hs2 : s ^ 2 = singleCapacity w - 1 := by
    unfold s singleCapacity
    rw [Real.sinh_sq]
  have hc : Continuous (fun d : ℝ => 2 * Real.arctan d / π) := by fun_prop
  change _ ≤ 2 * Real.arctan s / π
  apply ge_of_tendsto (hc.continuousWithinAt (x := s) (s := Set.Ioi s))
  filter_upwards [self_mem_nhdsWithin] with d hd'
  change s < d at hd'
  have hd0 := hs.trans_lt hd'
  let F := fun z => angle d (square w (p z))
  have hF : DifferentiableOn ℂ F (ball 0 1) := by
    intro z hz
    exact ((angle_diff hd0 (square_slitPlane hw1 (pm z hz))).comp _ (square_diff hw1
      (pm z hz))).comp_differentiableWithinAt _ (hp z hz)
  have hbound : ∀ z ∈ ball (0 : ℂ) 1, (F z).re ∈ Set.Icc (0 : ℝ) 1 :=
    fun z hz => angle_bounds hd0 (square_slitPlane hw1 (pm z hz))
  have hlim : ∀ x ∈ radial w, Tendsto (fun z => (angle d (square w z)).re)
      (𝓝[singleDomain w] x) (𝓝 1) := by
    intro x hx
    obtain ⟨hc', y, hy, hl, hu⟩ := square_on_radial hw1 hx
    have hsq : -d^2 < y := by linarith [pow_lt_pow_left₀ hd' hs (by decide : (2 : ℕ) ≠ 0)]
    apply (angle_limit hd0 hu hsq).comp
    rw [← hy]
    exact tendsto_nhdsWithin_iff.mpr ⟨hc'.continuousWithinAt,
      eventually_of_mem self_mem_nhdsWithin fun z hz => square_slitPlane hw1 hz⟩
  have hF0 : (F 0).re = 2 * Real.arctan d / π := by unfold F; rw [hp0, square_zero, angle_one]
  rw [← hF0]
  refine disk_mean_arc_le hF hbound hab hlen ?_
  intro t ht
  apply tendsto_at_set hlim _ (h t ht)
  filter_upwards [(lt_mem_nhds (show (0 : ℝ) < 1 by norm_num)).filter_mono
    nhdsWithin_le_nhds, self_mem_nhdsWithin] with r hr hrr
  apply pm
  rw [mem_ball_zero_iff, norm_mul, Complex.norm_exp_ofReal_mul_I, mul_one, Complex.norm_real,
    Real.norm_eq_abs, abs_of_pos hr]
  exact hrr

#check slit_interval_bound
#print axioms slit_interval_bound
end
end BoydClean.Reciprocal
