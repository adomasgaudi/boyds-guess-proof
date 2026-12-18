import GodelMonodromy.BoydClean.Reciprocal.ConformalReflection

namespace BoydClean.Reciprocal
open Polynomial Complex Metric Set Filter
open scoped Topology ComplexConjugate

theorem reflected_gap {P : ℤ[X]} {f : ℂ → ℂ} (hf : DifferentiableOn ℂ f (slitDomain P))
    (hb : MapsTo f (slitDomain P) (ball 0 1)) (hlo : ∀ z ∈ slitDomain P, ‖z‖ ≤ ‖f z‖)
    (hc : ∀ z ∈ slitDomain P, f (conj z) = conj (f z)) {x : ℂ} (hx : ‖x‖ = 1)
    (hne : x ∉ radialCuts P) :
    ∃ H : ℂ → ℂ, AnalyticAt ℂ H x ∧
      (∀ᶠ z in 𝓝 x, (‖z‖ < 1 → H z = f z + (f z)⁻¹) ∧
        (1 < ‖z‖ → H z = f z⁻¹ + (f z⁻¹)⁻¹)) := by
  obtain ⟨r, hr, hsub⟩ := Metric.isOpen_iff.mp
    (radialCuts_compact P).isClosed.isOpen_compl x hne
  have hu : ball x r ∩ ball 0 1 ⊆ slitDomain P := fun _ h => ⟨h.2, hsub h.1⟩
  obtain ⟨H, ha, he, hs⟩ := joukowski_reflection hf hb hlo hx hr hu
  have ht : Tendsto (fun z : ℂ => (conj z)⁻¹) (𝓝 x) (𝓝 x) := by
    have hx0 := norm_ne_zero_iff.mp (hx.trans_ne one_ne_zero)
    have h : ContinuousAt (fun z : ℂ => (conj z)⁻¹) x :=
      continuous_conj.continuousAt.inv₀ (by simpa using hx0)
    simpa only [← inv_eq_conj hx, inv_inv] using h.tendsto
  refine ⟨H, ha, ?_⟩
  filter_upwards [he, hs, ht.eventually he, ht (ball_mem_nhds x hr)] with z hz hs' h' hball
  refine ⟨hz, ?_⟩
  intro hn
  have hu' : ‖(conj z)⁻¹‖ < 1 := by rw [norm_inv, norm_conj]; exact inv_lt_one_of_one_lt₀ hn
  have hmem := hu (show (conj z)⁻¹ ∈ ball x r ∩ ball 0 1 from ⟨hball, by simpa using hu'⟩)
  rw [hs', h' hu', map_add, map_inv₀, ← hc _ hmem, map_inv₀, conj_conj]

end BoydClean.Reciprocal

#print axioms BoydClean.Reciprocal.reflected_gap
