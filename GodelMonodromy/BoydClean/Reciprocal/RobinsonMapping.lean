import GodelMonodromy.BoydClean.Reciprocal.RobinsonNormal
import GodelMonodromy.BoydClean.Reciprocal.AlternativeExtremal

namespace BoydClean.Reciprocal
open Metric Set Filter Complex
open scoped Topology
noncomputable section

/-- Riemann mapping for subdomains of the disk containing the origin.
Maximize the derivative norm among the embeddings fixing the origin. -/
theorem exists_disk_map {U : Set ℂ} (ho : IsOpen U) (hc : IsSimplyConnected U)
    (hz : 0 ∈ U) (hu : U ⊆ ball 0 1) :
    ∃ f : ℂ → ℂ, DifferentiableOn ℂ f U ∧ BijOn f U (ball 0 1) ∧ f 0 = 0 ∧ deriv f 0 ≠ 0 := by
  let S := {t : ℝ | ∃ f : ℂ → ℂ, DifferentiableOn ℂ f U ∧ InjOn f U ∧
    MapsTo f U (ball 0 1) ∧ f 0 = 0 ∧ ‖deriv f 0‖ = t}
  have h1 : (1 : ℝ) ∈ S := ⟨id, differentiableOn_id, injOn_id U, fun _ h => hu h, rfl, by simp⟩
  have hb : BddAbove S := by
    obtain ⟨r, hr, h⟩ := Metric.isOpen_iff.mp ho 0 hz
    refine ⟨1 / r, ?_⟩
    rintro t ⟨g, hg, -, hm, h0, rfl⟩
    apply norm_deriv_le_div_of_mapsTo_ball (hg.mono h) _ hr
    rw [h0]
    exact fun _ h' => ball_subset_closedBall (hm (h h'))
  obtain ⟨u, -, ht, hs⟩ := exists_seq_tendsto_sSup ⟨1, h1⟩ hb
  change ∀ n, ∃ f : ℂ → ℂ, DifferentiableOn ℂ f U ∧ InjOn f U ∧
    MapsTo f U (ball 0 1) ∧ f 0 = 0 ∧ ‖deriv f 0‖ = u n at hs
  choose F hd hi hm h0 he using hs
  let p := Ultrafilter.of (atTop : Filter ℕ)
  obtain ⟨f, hf, hlim⟩ := disk_normal_limit ho hd hm p
  have hdiff := hlim.differentiableOn (Eventually.of_forall hd) ho
  have hz' : f 0 = 0 := tendsto_nhds_unique (hlim.tendsto_at hz)
    (by simp only [h0]; exact tendsto_const_nhds)
  have heq : ‖deriv f 0‖ = sSup S := by
    apply tendsto_nhds_unique ((hlim.deriv (Eventually.of_forall hd) ho).tendsto_at hz).norm
    simpa only [Function.comp_apply, he] using ht.mono_left (Ultrafilter.of_le atTop)
  have hn : deriv f 0 ≠ 0 := norm_pos_iff.mp
    (zero_lt_one.trans_le ((le_csSup hb h1).trans_eq heq.symm))
  have hpc := hc.isPathConnected.isConnected.isPreconnected
  have hinj := injOn_disk_limit ho hpc hz hd hi hlim hn
  have hm' : MapsTo f U (ball 0 1) := by
    intro x hx
    by_contra h
    have hu' : 1 ≤ ‖f x‖ := by simpa [mem_ball] using h
    have hm' : IsMaxOn (norm ∘ f) U x := fun z hz => le_trans
      (by simpa [mem_closedBall] using hf hz : ‖f z‖ ≤ 1) hu'
    have h' : ‖f 0‖ = ‖f x‖ :=
      norm_eqOn_of_isPreconnected_of_isMaxOn hpc ho hdiff hx hm' hz
    rw [← h', hz', norm_zero] at hu'
    exact one_pos.not_ge hu'
  refine ⟨f, hdiff, ⟨hm', hinj, ?_⟩, hz', hn⟩
  by_contra hs'
  obtain ⟨g, hg, hgi, hgm, hg0, hgt⟩ :=
    improve_embedding ho hc hz hdiff hinj hm' hz' hn hs'
  rw [heq] at hgt
  exact hgt.not_ge (le_csSup hb (show ‖deriv g 0‖ ∈ S from ⟨g, hg, hgi, hgm, hg0, rfl⟩))

#print axioms exists_disk_map
end
end BoydClean.Reciprocal
