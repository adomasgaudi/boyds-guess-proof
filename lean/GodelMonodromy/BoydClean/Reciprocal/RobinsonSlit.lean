import GodelMonodromy.BoydClean.Reciprocal.RobinsonTest
import GodelMonodromy.BoydClean.Reciprocal.RobinsonMapping
import GodelMonodromy.BoydClean.Reciprocal.SlitDomain
import GodelMonodromy.BoydClean.Reciprocal.NeedleNormalize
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
  have hu : slitDomain P ⊆ ball 0 1 := fun _ h => h.1
  obtain ⟨f, hf, hb, h0, hd⟩ := exists_disk_map ho hc hz hu
  exact normalize_disk_map ho hc.isPathConnected.isConnected.isPreconnected hz hu
    (fun _ h => slitDomain_conj h) hf hb h0 hd

variable {P : ℤ[X]} {f : ℂ → ℂ}

theorem slit_deriv_ne_zero (hf : DifferentiableOn ℂ f (slitDomain P))
    (hb : BijOn f (slitDomain P) (ball 0 1)) (hd : deriv f 0 ≠ 0)
    {z : ℂ} (hz : z ∈ slitDomain P) : deriv f z ≠ 0 :=
  LeanEval.HoloInverse.deriv_ne_zero (isOpen_slitDomain P)
    (slitDomain_simplyConnected P).isPathConnected.isConnected.isPreconnected
    isOpen_ball hf hb (zero_mem_slitDomain P) hd hz

#print axioms exists_slit_map
#print axioms slit_deriv_ne_zero

end
end BoydClean.Reciprocal
