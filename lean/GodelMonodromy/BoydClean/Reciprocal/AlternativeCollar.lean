import GodelMonodromy.BoydClean.Reciprocal.AlternativeMixed
import Mathlib.Analysis.Normed.Module.Connected

namespace BoydClean.Reciprocal
open Set Metric Filter
open scoped Topology

/-- Truncate the disk away from a compact set of cuts, leaving room for
inversion along every part of the outer boundary outside the prescribed
neighborhood. An interior cut ensures a nonempty controlled boundary. -/
theorem mixed_collar {E V : Set ℂ} (hc : IsCompact E) (h0 : 0 ∉ E)
    (hi : ∀ z ∈ E, z⁻¹ ∈ E) (he : (E ∩ ball 0 1).Nonempty)
    (ho : IsOpen V) (hs : E ⊆ V) :
    ∃ U : Set ℂ, IsOpen U ∧ 0 ∈ U ∧ U ⊆ ball 0 1 ∧ closure U ⊆ Eᶜ ∧
      (frontier U ∩ V).Nonempty ∧ ∀ x ∈ frontier U, x ∉ V → ‖x‖ = 1 ∧
        ∀ᶠ z in 𝓝 x, (1 < ‖z‖ → z⁻¹ ∈ U) ∧ (‖z‖ < 1 → z ∈ U) := by
  let T := {z : ℂ | z ≠ 0 ∧ z ∈ V ∧ z⁻¹ ∈ V}
  have ht : IsOpen T := by
    rw [isOpen_iff_mem_nhds]
    intro z hz
    exact inter_mem (show {w : ℂ | w ≠ 0} ∈ 𝓝 z from continuousAt_id.eventually_ne hz.1)
      (inter_mem (ho.mem_nhds hz.2.1) ((continuousAt_id.inv₀ hz.1) (ho.mem_nhds hz.2.2)))
  have het : E ⊆ T := fun z hz => ⟨fun h => h0 (h ▸ hz), hs hz, hs (hi z hz)⟩
  obtain ⟨N, hn, hen, hnt⟩ := normal_exists_closure_subset hc.isClosed ht het
  let W := (closure N)ᶜ
  let U := W ∩ ball 0 1
  have hw : IsOpen W := isClosed_closure.isOpen_compl
  have hu : IsOpen U := hw.inter isOpen_ball
  have hzu : (0 : ℂ) ∈ U :=
    ⟨fun h => (hnt h).1 rfl, mem_ball_self zero_lt_one⟩
  have hsub : U ⊆ ball 0 1 := inter_subset_right
  have hd : closure U ⊆ Eᶜ := by
    have h : closure U ⊆ Nᶜ := closure_minimal
      (fun z hz hzn => hz.1 (subset_closure hzn)) hn.isClosed_compl
    exact h.trans (compl_subset_compl.mpr hen)
  have houter (x : ℂ) (hx : x ∈ frontier U) (hv : x ∉ V) :
      ‖x‖ = 1 ∧ ∀ᶠ z in 𝓝 x, (1 < ‖z‖ → z⁻¹ ∈ U) ∧ (‖z‖ < 1 → z ∈ U) := by
    have h1 : x ∈ W := fun h => hv (hnt h).2.1
    have h2 : x⁻¹ ∈ W := by
      intro h
      exact hv (by simpa using (hnt h).2.2)
    have hnorm : ‖x‖ = 1 := by
      have hh := closure_minimal (hsub.trans ball_subset_closedBall) isClosed_closedBall hx.1
      refine le_antisymm (by simpa using hh) (not_lt.mp ?_)
      intro h
      exact hx.2 (by rw [hu.interior_eq]; exact ⟨h1, by simpa using h⟩)
    have hx0 : x ≠ 0 := norm_ne_zero_iff.mp (by rw [hnorm]; exact one_ne_zero)
    refine ⟨hnorm, ?_⟩
    filter_upwards [hw.mem_nhds h1, (continuousAt_id.inv₀ hx0) (hw.mem_nhds h2)] with z hz hi
    constructor
    · intro h
      exact ⟨hi, by simpa [mem_ball, norm_inv] using inv_lt_one_of_one_lt₀ h⟩
    · intro h
      exact ⟨hz, by simpa using h⟩
  refine ⟨U, hu, hzu, hsub, hd, ?_, houter⟩
  by_contra hn
  obtain ⟨z, hze, hzb⟩ := he
  have hb : ball (0 : ℂ) 1 ⊆ U := by
    refine isPreconnected_ball.subset_of_closure_inter_subset hu ⟨0, hsub hzu, hzu⟩ ?_
    rintro x ⟨hx, hxb⟩
    by_contra h
    have hfx : x ∈ frontier U := ⟨hx, fun a => h (interior_subset a)⟩
    have hv : x ∉ V := fun a => hn ⟨x, hfx, a⟩
    exact (show ‖x‖ < 1 by simpa using hxb).ne (houter x hfx hv).1
  exact hd (subset_closure (hb hzb)) hze

end BoydClean.Reciprocal

#print axioms BoydClean.Reciprocal.mixed_collar