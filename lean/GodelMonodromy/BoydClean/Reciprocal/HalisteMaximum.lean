import GodelMonodromy.BoydClean.Reciprocal.HalisteSlit

namespace BoydClean.Reciprocal
open Polynomial Filter Metric Set
open scoped Topology
noncomputable section

/-- Maximum principle with only a one-sided estimate at the boundary.
Apply the usual version inside the strict superlevel set. -/
theorem norm_le_of_boundary_eventually {U : Set ℂ} (ho : IsOpen U)
    (hu : Bornology.IsBounded U) {f : ℂ → ℂ} (hf : DifferentiableOn ℂ f U) {b : ℝ}
    (hb : ∀ x ∈ frontier U, ∀ c : ℝ, b < c → ∀ᶠ z in 𝓝[U] x, ‖f z‖ < c)
    {z : ℂ} (hz : z ∈ U) : ‖f z‖ ≤ b := by
  by_contra! h
  obtain ⟨c, hc, hcz⟩ := exists_between h
  let V := {x | x ∈ U ∧ c < ‖f x‖}
  have sub : V ⊆ U := fun _ h => h.1
  have hcU : closure V ⊆ U := by
    intro x hx
    by_contra hn
    have hfx : x ∈ frontier U := ⟨closure_mono sub hx, fun h => hn (interior_subset h)⟩
    have hsmall := (hb x hfx c hc).filter_mono (nhdsWithin_mono x sub)
    have : NeBot (𝓝[V] x) := mem_closure_iff_nhdsWithin_neBot.mp hx
    obtain ⟨y, hy, hlt⟩ := ((show ∀ᶠ y in 𝓝[V] x, y ∈ V from self_mem_nhdsWithin).and hsmall).exists
    exact hlt.not_ge hy.2.le
  apply hcz.not_ge
  refine Complex.norm_le_of_forall_mem_frontier_norm_le (hu.subset sub)
    (hf.mono hcU).diffContOnCl ?_ (subset_closure (show z ∈ V from ⟨hz, hcz⟩))
  intro x hx
  by_contra! hgt
  have hxU := hcU hx.1
  apply hx.2
  rw [mem_interior_iff_mem_nhds]
  exact inter_mem (ho.mem_nhds hxU)
    ((hf.continuousOn.continuousAt (ho.mem_nhds hxU)).norm.eventually (lt_mem_nhds hgt))

theorem barriers_product {m : Multiset ℂ} {U : Set ℂ}
    (hs : ∀ w ∈ m, U ⊆ singleDomain w) (h : ∀ w ∈ m, Nonempty (SingleBarrier w)) :
    ∃ F : ℂ → ℂ, DifferentiableOn ℂ F U ∧ ‖F 0‖ = (m.map singleCapacity).prod⁻¹ ∧
      (∀ z ∈ U, ‖F z‖ ≤ 1) ∧
      ∀ w ∈ m, ∀ x ∈ frontier (singleDomain w), ∀ b : ℝ, ‖x‖ < b →
        ∀ᶠ z in 𝓝[U] x, ‖F z‖ < b := by
  induction m using Multiset.induction_on with
  | empty => exact ⟨fun _ => 1, differentiableOn_const _, by simp, by simp, by simp⟩
  | @cons w m ih =>
    obtain ⟨a⟩ := h w (Multiset.mem_cons_self _ _)
    have sw := hs w (Multiset.mem_cons_self _ _)
    obtain ⟨F, hd, he, hb, hf⟩ := ih
      (fun z hz => hs z (Multiset.mem_cons_of_mem hz))
      (fun z hz => h z (Multiset.mem_cons_of_mem hz))
    refine ⟨fun z => a.f z * F z, (a.diff.mono sw).mul hd, ?_, ?_, ?_⟩
    · simp [norm_mul, a.scale, he, mul_inv, mul_comm]
    · intro z hz
      rw [norm_mul]
      exact (mul_le_of_le_one_left (norm_nonneg _) (a.bound z (sw hz))).trans (hb z hz)
    intro w' hw' x hx b hxb
    rcases Multiset.mem_cons.mp hw' with rfl | hw
    · filter_upwards [self_mem_nhdsWithin, (a.boundary x hx b hxb).filter_mono
        (nhdsWithin_mono x sw)] with z hz hsmall
      rw [norm_mul]
      exact (mul_le_of_le_one_right (norm_nonneg _) (hb z hz)).trans_lt hsmall
    · filter_upwards [self_mem_nhdsWithin, hf w' hw x hx b hxb] with z hz hsmall
      rw [norm_mul]
      exact (mul_le_of_le_one_left (norm_nonneg _) (a.bound z (sw hz))).trans_lt hsmall

#print axioms norm_le_of_boundary_eventually
#print axioms barriers_product
end
end BoydClean.Reciprocal
