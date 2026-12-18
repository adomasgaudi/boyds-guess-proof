import GodelMonodromy.BoydClean.Reciprocal.HalisteLimit
import GodelMonodromy.BoydClean.Reciprocal.HalisteSlit

namespace BoydClean.Reciprocal
open Polynomial Filter Metric Set
open scoped Topology
noncomputable section

/-- Preimages of points going to the circle have cluster points on the
boundary of the slit domain. No choice of a prime end is needed. -/
theorem slit_cluster {P : ℤ[X]} {f : ℂ → ℂ} (hf : DifferentiableOn ℂ f (slitDomain P))
    (hb : BijOn f (slitDomain P) (ball 0 1)) {ι : Type} {l : Filter ι} [l.NeBot]
    {z : ι → ℂ} (hz : ∀ᶠ i in l, z i ∈ slitDomain P)
    (ht : Tendsto (fun i => ‖f (z i)‖) l (𝓝 1)) :
    ∃ x ∈ frontier (slitDomain P), ∃ l' : Filter ι, l' ≤ l ∧ l'.NeBot ∧ Tendsto z l' (𝓝 x) := by
  have hsub : slitDomain P ⊆ ball (0 : ℂ) 1 := fun _ h => h.1
  have hc := (isBounded_ball.subset hsub).isCompact_closure
  have hl : Filter.map z l ≤ 𝓟 (closure (slitDomain P)) :=
    le_principal_iff.mpr (hz.mono fun _ h => subset_closure h)
  obtain ⟨x, hx, hx'⟩ := hc hl
  let l' := l ⊓ Filter.comap z (𝓝 x)
  have hn : l'.NeBot := by
    unfold l'
    rw [neBot_inf_comap_iff_map, inf_comm]
    exact hx'.neBot
  have hle : l' ≤ l := inf_le_left
  have htz : Tendsto z l' (𝓝 x) := tendsto_iff_comap.mpr inf_le_right
  refine ⟨x, ⟨hx, ?_⟩, l', hle, hn, htz⟩
  intro hi
  have hxu := interior_subset hi
  have hcont := hf.continuousOn.continuousAt ((isOpen_slitDomain P).mem_nhds hxu)
  have he : ‖f x‖ = 1 := tendsto_nhds_unique (hcont.norm.tendsto.comp htz) (ht.mono_left hle)
  exact (mem_ball_zero_iff.mp (hb.mapsTo hxu)).ne he


theorem slit_cluster_eventually {P : ℤ[X]} {f : ℂ → ℂ}
    (hf : DifferentiableOn ℂ f (slitDomain P)) (hb : BijOn f (slitDomain P) (ball 0 1))
    {ι : Type} {l : Filter ι} {z : ι → ℂ} (hz : ∀ᶠ i in l, z i ∈ slitDomain P)
    (ht : Tendsto (fun i => ‖f (z i)‖) l (𝓝 1)) {V : Set ℂ} (ho : IsOpen V)
    (hall : ∀ x ∈ frontier (slitDomain P), ∀ l' : Filter ι, l' ≤ l → l'.NeBot →
      Tendsto z l' (𝓝 x) → x ∈ V) : ∀ᶠ i in l, z i ∈ V := by
  by_contra hn
  have hh : ∃ᶠ i in l, z i ∉ V := not_eventually.mp hn
  let L := l ⊓ 𝓟 {i | z i ∉ V}
  have : L.NeBot := frequently_iff_neBot.mp hh
  have hL : L ≤ l := inf_le_left
  obtain ⟨x, hx, l', hl', hn', hx'⟩ :=
    slit_cluster hf hb (hz.filter_mono hL) (ht.mono_left hL)
  have he := hx'.eventually (ho.eventually_mem (hall x hx l' (hl'.trans hL) hn' hx'))
  have hnot : ∀ᶠ i in l', z i ∉ V := le_principal_iff.mp (hl'.trans inf_le_right)
  obtain ⟨_, h1, h2⟩ := (he.and hnot).exists
  exact h2 h1

theorem slit_cluster_tendsto {P : ℤ[X]} {f : ℂ → ℂ}
    (hf : DifferentiableOn ℂ f (slitDomain P)) (hb : BijOn f (slitDomain P) (ball 0 1))
    {ι : Type} {l : Filter ι} {z : ι → ℂ} (hz : ∀ᶠ i in l, z i ∈ slitDomain P)
    (ht : Tendsto (fun i => ‖f (z i)‖) l (𝓝 1)) {w : ℂ}
    (hall : ∀ x ∈ frontier (slitDomain P), ∀ l' : Filter ι, l' ≤ l → l'.NeBot →
      Tendsto z l' (𝓝 x) → x = w) : Tendsto z l (𝓝 w) := by
  intro V hV
  obtain ⟨W, hw, ho, hm⟩ := _root_.mem_nhds_iff.mp hV
  exact (slit_cluster_eventually hf hb hz ht ho (fun x hx L hL hn ht' =>
    (hall x hx L hL hn ht').symm ▸ hm)).mono fun _ h => hw h

#print axioms slit_cluster_eventually
#print axioms slit_cluster_tendsto

end
end BoydClean.Reciprocal
