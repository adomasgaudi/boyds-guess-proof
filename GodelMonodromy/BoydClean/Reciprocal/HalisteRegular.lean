import GodelMonodromy.BoydClean.Reciprocal.NeedleExtension
import GodelMonodromy.BoydClean.Reciprocal.NeedleOrientation
import GodelMonodromy.BoydClean.Reciprocal.ConformalRegular

namespace BoydClean.Reciprocal.PolarMap
open Set Metric Filter Polynomial
open scoped Topology
noncomputable section

/-- On a gap the regularized quotient extends to a nonzero boundary
value. Its argument stays off the branch cut, since the map preserves
the upper and lower halves and is positively oriented on the real axis. -/
theorem boundary_value {P : ℤ[X]} {f : ℂ → ℂ} (m : PolarMap (slitDomain P) f)
    {t : ℝ} (ht : ∀ w ∈ needleTips P, ¬ OnRay w t) :
    ∃ d ∈ Complex.slitPlane, Tendsto (dslope f 0) (𝓝[slitDomain P] (rayPoint t)) (𝓝 d) := by
  let x := rayPoint t
  have hx : ‖x‖ = 1 := Complex.norm_exp_ofReal_mul_I _
  have hx0 : x ≠ 0 := norm_ne_zero_iff.mp (by rw [hx]; norm_num)
  obtain ⟨r, hr, hU⟩ := regular_ray_ball ht
  have hlow : ∀ w ∈ slitDomain P, ‖w‖ ≤ ‖f w‖ :=
    fun _ hz => disk_map_norm_ge m.isOpen m.bounded m.zero m.diff m.bij m.fixed m.ne hz
  obtain ⟨g, hg, he, hg1⟩ := gap_extension m.diff m.bij.mapsTo hlow hx hr hU
  have hxr := mem_ball_self (x := x) (half_pos hr)
  have hgm := hg1 x hxr hx
  have hfx : Tendsto f (𝓝[slitDomain P] x) (𝓝 (g x)) := by
    have hgx := hg x ⟨hxr, mem_closedBall_zero_iff.mpr hx.le⟩
    have hev : ∀ᶠ z in 𝓝[slitDomain P] x, z ∈ ball x (r / 2) ∩ ball 0 1 := by
      filter_upwards [self_mem_nhdsWithin, mem_nhdsWithin_of_mem_nhds
        (ball_mem_nhds x (half_pos hr))] with z hz hzx
      exact ⟨hzx, m.bounded hz⟩
    have hu : Tendsto id (𝓝[slitDomain P] x)
        (𝓝[ball x (r / 2) ∩ closedBall 0 1] x) :=
      tendsto_nhdsWithin_iff.mpr ⟨tendsto_id.mono_left nhdsWithin_le_nhds,
        hev.mono fun _ h => ⟨h.1, ball_subset_closedBall h.2⟩⟩
    exact (hgx.tendsto.comp hu).congr' (hev.mono fun _ h => he h)
  let d := g x / x
  have hd : Tendsto (dslope f 0) (𝓝[slitDomain P] x) (𝓝 d) := by
    have hix : Tendsto id (𝓝[slitDomain P] x) (𝓝 x) := tendsto_id.mono_left nhdsWithin_le_nhds
    refine (hfx.div hix hx0).congr' ?_
    filter_upwards [mem_nhdsWithin_of_mem_nhds (isOpen_ne.mem_nhds hx0)] with z hz
    simp [dslope_of_ne _ (show z ≠ 0 from hz), slope_def_field, m.fixed]
  refine ⟨d, ?_, hd⟩
  have hd0 : d ≠ 0 := div_ne_zero (norm_ne_zero_iff.mp (by rw [hgm]; norm_num)) hx0
  by_cases hi : d.im = 0
  swap
  · exact Or.inr hi
  left
  have hdr : d.re ≠ 0 := fun h => hd0 (Complex.ext h hi)
  have hp : Tendsto (fun u : ℝ => (u : ℂ) * x) (𝓝[<] 1) (𝓝[slitDomain P] x) := by
    refine tendsto_nhdsWithin_iff.mpr ⟨?_, ?_⟩
    · have hcont : Continuous (fun u : ℝ => (u : ℂ) * x) := by fun_prop
      simpa using (hcont.continuousWithinAt (x := 1) (s := Set.Iio 1)).tendsto
    · filter_upwards [self_mem_nhdsWithin, (lt_mem_nhds (show (0 : ℝ) < 1 by norm_num)).filter_mono
        nhdsWithin_le_nhds] with u hu hu'
      exact regular_ray_mem ht ⟨hu', hu⟩
  have hu : ∀ᶠ u : ℝ in 𝓝[<] 1, (u : ℂ) * x ∈ slitDomain P :=
    hp.eventually self_mem_nhdsWithin
  by_cases hxi : x.im = 0
  · apply lt_of_le_of_ne _ hdr.symm
    apply ge_of_tendsto (Complex.continuous_re.continuousAt.tendsto.comp (hd.comp hp))
    filter_upwards [hu] with u hum
    exact (m.real_positive hum (by simp [hxi])).le
  have hix : Tendsto id (𝓝[slitDomain P] x) (𝓝 x) := tendsto_id.mono_left nhdsWithin_le_nhds
  have hpos : 0 ≤ (g x).im * x.im := by
    apply ge_of_tendsto (((Complex.continuous_im.continuousAt.tendsto.comp hfx).mul
      (Complex.continuous_im.continuousAt.tendsto.comp hix)).comp hp)
    filter_upwards [hu, (lt_mem_nhds (show (0 : ℝ) < 1 by norm_num)).filter_mono
      nhdsWithin_le_nhds] with u hum hu0
    exact (m.im_preserved hum (by simp [hxi, hu0.ne'])).le
  have hde : g x = d * x := (div_mul_cancel₀ _ hx0).symm
  rw [hde, Complex.mul_im, hi, zero_mul, add_zero, mul_assoc] at hpos
  exact lt_of_le_of_ne (nonneg_of_mul_nonneg_left hpos (mul_self_pos.mpr hxi)) hdr.symm

#print axioms boundary_value
end
end BoydClean.Reciprocal.PolarMap
