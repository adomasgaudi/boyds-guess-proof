import Boyd.Reciprocal.NeedleReflection
import Boyd.Reciprocal.HalisteSchwarz

namespace BoydClean.Reciprocal
open Set Metric Filter
open scoped ComplexConjugate Topology
noncomputable section

variable {U : Set ℂ} {f g : ℂ → ℂ}

/-- Uniqueness is the equality case of Schwarz's lemma at zero. -/
theorem disk_map_unique (ho : IsOpen U) (hc : IsPreconnected U) (hz : 0 ∈ U)
    (hf : DifferentiableOn ℂ f U) (hb : BijOn f U (ball 0 1))
    (h0 : f 0 = 0) (hd : deriv f 0 ≠ 0)
    (hg : DifferentiableOn ℂ g U) (hm : MapsTo g U (ball 0 1))
    (hg0 : g 0 = 0) (he : deriv g 0 = deriv f 0) : EqOn g f U := by
  obtain ⟨q, hq, hqm, hq0, hcomp, hdq⟩ := disk_reparametrize ho hc hz hf hb h0 hd hg hg0
    (fun _ hw => ball_subset_closedBall (hm hw))
  have hdq1 : deriv q 0 = 1 := (mul_left_inj' hd).mp (by simpa [he] using hdq)
  have hs := disk_dslope_eq hq hqm hq0 (mem_ball_self zero_lt_one)
    (by simp [hdq1] : ‖dslope q 0 0‖ = 1)
  intro z hz
  have hmul := sub_smul_dslope q 0 (f z)
  rw [hs (hb.mapsTo hz)] at hmul
  simpa [hq0, hdq1, show q (f z) = g z from hcomp hz] using hmul.symm

theorem normalize_disk_map (ho : IsOpen U) (hc : IsPreconnected U) (hz : 0 ∈ U)
    (hs : ∀ z ∈ U, conj z ∈ U)
    (hf : DifferentiableOn ℂ f U) (hb : BijOn f U (ball 0 1))
    (h0 : f 0 = 0) (hd : deriv f 0 ≠ 0) :
    ∃ g : ℂ → ℂ, DifferentiableOn ℂ g U ∧ BijOn g U (ball 0 1) ∧ g 0 = 0 ∧
      deriv g 0 ≠ 0 ∧ deriv g 0 = (‖deriv g 0‖ : ℂ) ∧ ∀ z ∈ U, g (conj z) = conj (g z) := by
  obtain ⟨g, hg, hb', hg0, hn, hr⟩ := rotate_disk_map ho hz hf hb h0 hd
  refine ⟨g, hg, hb', hg0, hn, hr, ?_⟩
  obtain ⟨h₁, h₂, h₃, h₄⟩ := reflected_disk_map ho hz hs hg hb' hg0 hr
  have he := disk_map_unique ho hc hz hg hb' hg0 hn h₁ h₂ h₃ h₄
  intro z h
  simpa [reflected] using congrArg (starRingEnd ℂ) (he h)

end
end BoydClean.Reciprocal
