import Mathlib.Analysis.Complex.Schwarz
import Mathlib.Analysis.Complex.LocallyUniformLimit
import Mathlib.Analysis.Complex.RiemannMapping

namespace BoydClean.Reciprocal

open Metric Set Filter Complex
open scoped Topology
noncomputable section

variable {U : Set ℂ}

/-- The radius of the source ball is fixed independently of n. -/
theorem disk_normal_limit (ho : IsOpen U) {F : ℕ → ℂ → ℂ}
    (hd : ∀ n, DifferentiableOn ℂ (F n) U) (hm : ∀ n, MapsTo (F n) U (ball 0 1))
    (p : Ultrafilter ℕ) :
    ∃ f : ℂ → ℂ, MapsTo f U (closedBall 0 1) ∧ TendstoLocallyUniformlyOn F f p U := by
  have hex (z : ℂ) (hz : z ∈ U) :
      ∃ w ∈ closedBall (0 : ℂ) 1, Tendsto (fun n => F n z) (p : Filter ℕ) (𝓝 w) := by
    apply (isCompact_closedBall (0 : ℂ) 1).ultrafilter_le_nhds' (p.map fun n => F n z)
    exact (show ∀ᶠ n in (p : Filter ℕ), F n z ∈ closedBall (0 : ℂ) 1 from
      Eventually.of_forall fun n => ball_subset_closedBall (hm n hz))
  choose! f hf ht using hex
  refine ⟨f, fun z hz => hf z hz, Metric.tendstoLocallyUniformlyOn_iff.mpr ?_⟩
  intro ε hε x hx
  obtain ⟨r, hr, hsub⟩ := Metric.isOpen_iff.mp ho x hx
  have hdist (y : ℂ) (hy : y ∈ ball x r) (n : ℕ) :
      dist (F n y) (F n x) ≤ 2 / r * dist y x := by
    refine dist_le_div_mul_dist_of_mapsTo_ball ((hd n).mono hsub) ?_ hy
    intro z hz
    exact mem_closedBall.mpr ((dist_triangle (F n z) 0 (F n x)).trans
      (by rw [dist_comm 0]; linarith [mem_ball.mp (hm n (hsub hz)), mem_ball.mp (hm n hx)]))
  let t := ball x r ∩ {y | 2 / r * dist y x < ε / 3}
  have ht' : t ∈ 𝓝 x := inter_mem (ball_mem_nhds x hr)
    ((isOpen_lt (by fun_prop) continuous_const).mem_nhds (by simp; positivity))
  refine ⟨t, mem_nhdsWithin_of_mem_nhds ht', ?_⟩
  filter_upwards [Metric.tendsto_nhds.mp (ht x hx) (ε / 3) (by positivity)] with n hn
  intro y hy
  have hlim : dist (f y) (f x) ≤ 2 / r * dist y x :=
    le_of_tendsto ((ht y (hsub hy.1)).dist (ht x hx)) (Eventually.of_forall (hdist y hy.1))
  have hs : 2 / r * dist y x < ε / 3 := hy.2
  have ha := dist_triangle (f y) (f x) (F n y)
  have hb := dist_triangle (f x) (F n x) (F n y)
  rw [dist_comm (f x) (F n x), dist_comm (F n x) (F n y)] at hb
  linarith [hdist y hy.1 n]

/-- The nonconstant limit of disk embeddings remains injective. For two
possible coincident values isolate one on a small disk, then apply the
maximum principle to the reciprocal difference for the approximants. -/
theorem injOn_disk_limit (ho : IsOpen U) (hc : IsPreconnected U) (hz : 0 ∈ U)
    {F : ℕ → ℂ → ℂ} {f : ℂ → ℂ} {p : Filter ℕ} [p.NeBot]
    (hd : ∀ n, DifferentiableOn ℂ (F n) U) (hi : ∀ n, InjOn (F n) U)
    (ht : TendstoLocallyUniformlyOn F f p U) (hne : deriv f 0 ≠ 0) : InjOn f U := by
  intro x hx y hy he
  by_contra hxy
  have hf := ht.differentiableOn (Eventually.of_forall hd) ho
  have ha := hf.analyticOnNhd ho
  have hn : ∀ᶠ z in 𝓝[≠] x, f z ≠ f y := by
    rcases (ha x hx).eventually_eq_or_eventually_ne
      (analyticAt_const (v := f y)) with h | h
    · have hconst := ha.eqOn_of_preconnected_of_eventuallyEq analyticOnNhd_const hc hx h
      have hh : f =ᶠ[𝓝 (0:ℂ)] (fun _ => f y) :=
        Filter.eventually_of_mem (ho.mem_nhds hz) fun _ h => hconst h
      exact (hne (hh.deriv_eq.trans (deriv_const _ _))).elim
    · exact h
  obtain ⟨r, hr, h⟩ := nhds_basis_closedBall.eventually_iff.mp
    (((show ∀ᶠ z in 𝓝 x, z ∈ U from ho.mem_nhds hx).and
      (continuousAt_id.eventually_ne hxy)).and (eventually_nhdsWithin_iff.mp hn))
  have hs : sphere x r ⊆ U := fun _ hz => (h (sphere_subset_closedBall hz)).1.1
  obtain ⟨w, hw, hmin⟩ := (isCompact_sphere x r).exists_isMinOn
    (NormedSpace.sphere_nonempty.mpr hr.le) (show ContinuousOn (fun z => dist (f z) (f y)) (sphere x r) by
      simp only [dist_eq_norm]
      exact ((hf.continuousOn.mono hs).sub continuousOn_const).norm)
  let δ := dist (f w) (f y)
  have hδ : 0 < δ := dist_pos.mpr ((h (sphere_subset_closedBall hw)).2 (by
    intro heq
    have := mem_sphere.mp hw
    rw [show w = x from heq, dist_self] at this
    exact hr.ne this))
  have hu := (tendstoLocallyUniformlyOn_iff_forall_isCompact ho).mp ht _ hs
    (isCompact_sphere x r)
  have hlim := (ht.tendsto_at hx).dist (ht.tendsto_at hy)
  rw [he, dist_self] at hlim
  obtain ⟨n, hb, hy', hx'⟩ := ((Metric.tendstoUniformlyOn_iff.mp hu (δ/4) (by positivity)).and
    (((ht.tendsto_at hy).eventually (ball_mem_nhds _ (show 0 < δ/4 by positivity))).and
      (hlim.eventually (gt_mem_nhds (show 0 < δ/2 by positivity))))).exists
  have hnz (z : ℂ) (hz' : z ∈ closedBall x r) : F n z - F n y ≠ 0 :=
    sub_ne_zero.mpr fun hzy => (h hz').1.2 (hi n (h hz').1.1 hy hzy)
  have hi' : DifferentiableOn ℂ (fun z => (F n z - F n y)⁻¹) (closedBall x r) :=
    (((hd n).mono (fun _ h' => (h h').1.1)).sub_const _).inv hnz
  have hmax : ‖(F n x - F n y)⁻¹‖ ≤ (δ / 2)⁻¹ := by
    refine norm_le_of_forall_mem_frontier_norm_le isBounded_ball
      (hi'.mono closure_ball_subset_closedBall).diffContOnCl ?_ (subset_closure (mem_ball_self hr))
    intro z hz'
    rw [frontier_ball x hr.ne'] at hz'
    rw [norm_inv, ← dist_eq_norm]
    rw [← one_div, ← one_div]
    apply one_div_le_one_div_of_le (by positivity)
    have h₁ : δ ≤ dist (f z) (f y) := hmin hz'
    linarith [hb z hz', dist_triangle (f z) (F n z) (f y),
      dist_triangle (F n z) (F n y) (f y)]
  rw [norm_inv, ← dist_eq_norm] at hmax
  exact (not_le_of_gt (one_div_lt_one_div_of_lt
    (dist_pos.mpr (sub_ne_zero.mp (hnz x (mem_closedBall_self hr.le)))) hx'))
    (by simpa only [one_div] using hmax)

#print axioms disk_normal_limit
#print axioms injOn_disk_limit
end
end BoydClean.Reciprocal


