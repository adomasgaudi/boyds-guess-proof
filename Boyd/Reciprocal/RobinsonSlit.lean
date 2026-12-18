import Boyd.Reciprocal.RobinsonTest
import Boyd.Reciprocal.RobinsonMapping
import Boyd.Reciprocal.SlitDomain
import Boyd.Reciprocal.NeedleNormalize
import Vendor.MlgrahamDimitrov.HoloInverse

namespace BoydClean.Reciprocal

open Polynomial Set Metric Filter
open scoped ComplexConjugate Topology
noncomputable section

theorem exists_slit_map (P : ℤ[X]) :
    ∃ f : ℂ → ℂ, DifferentiableOn ℂ f (slitDomain P) ∧ BijOn f (slitDomain P) (ball 0 1) ∧
      f 0 = 0 ∧ deriv f 0 ≠ 0 ∧ deriv f 0 = (‖deriv f 0‖ : ℂ) ∧
      ∀ z ∈ slitDomain P, f (conj z) = conj (f z) := by
  have ho := isOpen_slitDomain P
  have hc := slitDomain_simplyConnected P
  have hz := zero_mem_slitDomain P
  obtain ⟨f, hf, hb, h0, hd⟩ := exists_disk_map ho hc hz (fun _ h => h.1)
  exact normalize_disk_map ho hc.isPathConnected.isConnected.isPreconnected hz
    (fun _ h => slitDomain_conj h) hf hb h0 hd

variable {P : ℤ[X]} {f : ℂ → ℂ}

#print axioms exists_slit_map

end
end BoydClean.Reciprocal
