import GodelMonodromy.BoydClean.Reciprocal.NeedleBoundary
import GodelMonodromy.BoydClean.Reciprocal.RobinsonLanding
import GodelMonodromy.BoydClean.Reciprocal.HalisteLanding

namespace BoydClean.Reciprocal.PolarMap
open Set Metric Filter Function Real Polynomial
open scoped ComplexConjugate Topology
noncomputable section

variable {P : ℤ[X]} {f : ℂ → ℂ} (m : PolarMap (slitDomain P) f)
variable {A : AngularLabels P}

private theorem regular_between {a b : ℝ} (h : a < b) :
    ∃ x ∈ Ioo a b, Regular P x := by
  obtain ⟨x, hx, hr⟩ := (regular_dense P).inter_open_nonempty (Ioo a b) isOpen_Ioo
    (nonempty_Ioo.mpr h)
  exact ⟨x, hx, hr⟩

include m

/-- All inverse rays strictly inside a jump converge in angle to the
direction of that jump. The two comparisons use regular rays on either side. -/
theorem level_limit_at_jump
    (hl : ∀ t, IsLUB (boundaryAngle P f '' {s | Regular P s ∧ s < t}) (A.left t))
    (hr : ∀ t, IsGLB (boundaryAngle P f '' {s | Regular P s ∧ t < s}) (A.right t))
    {t u : ℝ} (hu : u ∈ Ioo (A.left t) (A.right t)) :
    Tendsto (fun r => level (slitDomain P) f r u) (𝓝[<] 1) (𝓝 t) := by
  apply tendsto_order.mpr
  constructor
  · intro a ha
    obtain ⟨s, ⟨hs, hs'⟩, hreg⟩ := regular_between (P := P) ha
    have hlt : boundaryAngle P f s < u :=
      lt_of_le_of_lt ((hl t).1 ⟨s, ⟨hreg, hs'⟩, rfl⟩) hu.1
    filter_upwards [eventually_radius, (m.along_limit hreg).eventually (gt_mem_nhds hlt)] with r h h'
    exact hs.trans ((m.level_along h s) ▸ (m.level_strict h h') :
      s < level (slitDomain P) f r u)
  · intro a ha
    obtain ⟨s, ⟨hs, hs'⟩, hreg⟩ := regular_between (P := P) ha
    have hlt : u < boundaryAngle P f s :=
      lt_of_lt_of_le hu.2 ((hr t).1 ⟨s, ⟨hreg, hs⟩, rfl⟩)
    filter_upwards [eventually_radius, (m.along_limit hreg).eventually (lt_mem_nhds hlt)] with r h h'
    exact lt_trans (show level (slitDomain P) f r u < s by
      rw [← m.level_along h s]; exact m.level_strict h h') hs'

theorem lifted_landing
    (hl : ∀ t, IsLUB (boundaryAngle P f '' {s | Regular P s ∧ s < t}) (A.left t))
    (hr : ∀ t, IsGLB (boundaryAngle P f '' {s | Regular P s ∧ t < s}) (A.right t))
    {x : ℂ} (hx : ‖x‖ ≥ 1 ∨ x ∈ radialCuts P) {t : ℝ} (ht : OnRay x t)
    {V : Set ℂ} (ho : IsOpen V) (hv : ∀ u ∈ Icc (A.left t) (A.right t), rayPoint u ∈ V) :
    ∀ᶠ z in 𝓝[slitDomain P] x, f z ∈ V := by
  refine forward_landing m.diff m.bij hx ht ho hv ?_
  intro s hs hs'
  let u := fun z => s z + correction f z
  have hray : ∀ᶠ z in 𝓝[slitDomain P] x, OnRay (f z) (u z) := by
    filter_upwards [hs'] with z hz
    have he := onRay_mul hz (onRay_arg (dslope f 0 z))
    rw [m.eval_dslope] at he
    exact he
  refine ⟨u, hray, Eventually.of_forall (fun z => ?_), ?_⟩
  · unfold u correction
    rw [add_sub_cancel_left]
    exact turnArg_bound _
  intro l hle hn v hlim
  have hfront : x ∈ frontier (slitDomain P) := by
    have hne := hn.mono hle
    refine ⟨mem_closure_iff_nhdsWithin_neBot.mpr hne, ?_⟩
    intro hi
    have h := interior_subset hi
    exact hx.elim (fun h' => h'.not_gt (mem_ball_zero_iff.mp h.1)) h.2
  have hnorm := (disk_map_boundary m.isOpen m.diff m.bij hfront).mono_left hle
  have hmem : ∀ᶠ z in l, z ∈ slitDomain P := hle self_mem_nhdsWithin
  have htend : Tendsto (fun z => ‖f z‖) l (𝓝[<] 1) :=
    tendsto_nhdsWithin_iff.mpr ⟨hnorm, hmem.mono fun _ h => mem_ball_zero_iff.mp (m.bij.mapsTo h)⟩
  have he : ∀ᶠ z in l, u z = alongLevel P f ‖f z‖ (s z) := by
    filter_upwards [hmem, hray.filter_mono hle, htend.eventually eventually_radius] with z hz hz' h
    apply (m.level_strict h).injective
    rw [m.level_along h]
    have hp : point (slitDomain P) f ‖f z‖ (u z) = z := by
      change f z = (‖f z‖ : ℂ) * rayPoint (u z) at hz'
      unfold point
      rw [← hz']
      exact m.bij.injOn.leftInvOn_invFunOn hz
    rw [level, hp]
    unfold u correction
    ring
  constructor
  · apply (hl t).2
    rintro _ ⟨a, ⟨ha, hat⟩, rfl⟩
    refine le_of_tendsto_of_tendsto ((m.along_limit ha).comp htend) hlim ?_
    filter_upwards [he, htend.eventually eventually_radius,
      (hs.mono_left hle).eventually (lt_mem_nhds hat)] with z hz h h'
    rw [hz]
    apply (m.level_strict h).le_iff_le.mp
    simp only [comp_apply, m.level_along h]
    exact le_of_lt h'
  · apply (hr t).2
    rintro _ ⟨a, ⟨ha, hat⟩, rfl⟩
    refine le_of_tendsto_of_tendsto hlim ((m.along_limit ha).comp htend) ?_
    filter_upwards [he, htend.eventually eventually_radius,
      (hs.mono_left hle).eventually (gt_mem_nhds hat)] with z hz h h'
    rw [hz]
    apply (m.level_strict h).le_iff_le.mp
    simp only [comp_apply, m.level_along h]
    exact le_of_lt h'

theorem analytic_labels :
    ∃ A : AngularLabels P,
      (∀ t, A.left t < A.right t → ∃ w ∈ needleTips P, OnRay w t ∧
        A.right t - A.left t ≤ singleMeasure w) ∧
      ∀ x : ℂ, ‖x‖ ≥ 1 ∨ x ∈ radialCuts P → ∀ t, OnRay x t →
        ∀ V : Set ℂ, IsOpen V → (∀ u ∈ Icc (A.left t) (A.right t), rayPoint u ∈ V) →
          ∀ᶠ z in 𝓝[slitDomain P] x, f z ∈ V := by
  obtain ⟨A, hl, hr⟩ := complete_labels (P := P) (boundaryAngle P f)
    (fun _ _ => m.boundary_mono) (fun _ => m.boundary_cont)
    (fun _ => boundary_shift) (fun _ => m.boundary_reflect)
  refine ⟨A, ?_, fun _ hx _ ht _ ho hv => m.lifted_landing hl hr hx ht ho hv⟩
  intro t h
  have hs : ¬ Regular P t := fun ht => h.ne (A.noJump t ht)
  have hlen := A.mono (show t < t+1 by linarith)
  rw [A.shiftL] at hlen
  exact slit_turn_bound_of_level m hs h.le (by linarith) (fun _ => m.level_limit_at_jump hl hr)

end
end BoydClean.Reciprocal.PolarMap
#check BoydClean.Reciprocal.PolarMap.analytic_labels
#print axioms BoydClean.Reciprocal.PolarMap.analytic_labels