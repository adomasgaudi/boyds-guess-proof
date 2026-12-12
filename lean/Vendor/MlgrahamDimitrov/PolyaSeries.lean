-- Vendored from github.com/mlgraham/lean-eval-dimitrov-submission, commit 661e66a9 (2026-08-27),
-- file dimitrov/Submission/PolyaSeries.lean. Apache License 2.0 (see LICENSE in this folder).
-- Changes: import paths Submission.* -> Vendor.MlgrahamDimitrov.*; port fixes for Lean 4.36 are marked PORT.
import Mathlib
import Vendor.MlgrahamDimitrov.HoloRoot
import Vendor.MlgrahamDimitrov.AnalyticFormal
import Vendor.MlgrahamDimitrov.InvertedComplement

/-!
# The analytic continuation of Dimitrov's series

Everything now meets: `√(P₂P₄)` is an integer power series (`AlphaSeries`), the polynomial it is the
square root of does not vanish on the inverted complement of the hedgehog (its roots invert into the
spikes), the inverted complement is open and simply connected (`InvertedComplement`), so `HoloRoot`
supplies a holomorphic square root there, and `AnalyticFormal` says its Taylor coefficients are the
integer coefficients of the formal series.

That is exactly the input the Pólya/Hankel argument consumes: an analytic function on the inverted
complement whose Taylor coefficients at the origin are integers.
-/

open Polynomial PowerSeries Set Metric
open scoped Topology

namespace LeanEval.PolyaSeries

open LeanEval.Hedgehog LeanEval.InvertedComplement

variable {ι : Type*} [Finite ι] {b : ι → ℂ}

/-- **The analytic continuation, with integer Taylor coefficients.** -/
theorem exists_analytic_sqrt {M : ℝ} (hM : 0 < M) (hb : ∀ j, ‖b j‖ ≤ M)
    {Qz : ℤ[X]} (hQ0 : Qz.coeff 0 = 1)
    (hQne : ∀ w ∈ invCompl b, (Qz.map (Int.castRingHom ℂ)).eval w ≠ 0)
    {g : ℤ⟦X⟧} (hg0 : constantCoeff g = 1) (hg2 : g ^ 2 = (Qz : ℤ⟦X⟧)) :
    ∃ S : ℂ → ℂ, DifferentiableOn ℂ S (invCompl b) ∧ S 0 = 1 ∧
      (∀ w ∈ invCompl b, S w ^ 2 = (Qz.map (Int.castRingHom ℂ)).eval w) ∧
      ∀ k, LeanEval.TaylorRemainder.coeff S k = ((PowerSeries.coeff k g : ℤ) : ℂ) := by
  classical
  set U : Set ℂ := invCompl b with hU
  set Q : ℂ[X] := Qz.map (Int.castRingHom ℂ) with hQ
  have hUo : IsOpen U := isOpen_invCompl b M hM hb
  have hUc : IsSimplyConnected U := isSimplyConnected_invCompl
  have h0U : (0 : ℂ) ∈ U := zero_mem_invCompl
  have hQd : DifferentiableOn ℂ (fun w => Q.eval w) U :=
    (Polynomial.differentiable_aeval Q).differentiableOn
  obtain ⟨S₀, hS₀d, hS₀sq⟩ := LeanEval.HoloRoot.exists_holo_sqrt hUo hUc hQd hQne
  -- normalise the value at the origin
  have hQ0' : Q.eval 0 = 1 := by
    rw [hQ, ← Polynomial.coeff_zero_eq_eval_zero, Polynomial.coeff_map, hQ0]
    simp
  have hS₀0 : S₀ 0 ^ 2 = 1 := by rw [hS₀sq 0 h0U, hQ0']
  have hpm : S₀ 0 = 1 ∨ S₀ 0 = -1 := by
    have hfac : (S₀ 0 - 1) * (S₀ 0 + 1) = 0 := by linear_combination hS₀0
    rcases mul_eq_zero.mp hfac with h | h
    · exact Or.inl (by linear_combination h)
    · exact Or.inr (by linear_combination h)
  set S : ℂ → ℂ := if S₀ 0 = 1 then S₀ else fun w => -S₀ w with hS
  have hSd : DifferentiableOn ℂ S U := by
    rw [hS]
    split_ifs
    · exact hS₀d
    · exact hS₀d.neg
  have hSsq : ∀ w ∈ U, S w ^ 2 = Q.eval w := by
    intro w hw
    rw [hS]
    split_ifs
    · exact hS₀sq w hw
    · simpa using hS₀sq w hw
  have hS0 : S 0 = 1 := by
    rw [hS]
    split_ifs with h
    · exact h
    · rcases hpm with h1 | h1
      · exact absurd h1 h
      · simp [h1]
  -- the formal series, over `ℂ`
  set t : PowerSeries ℂ := PowerSeries.map (Int.castRingHom ℂ) g with ht
  have ht0 : constantCoeff t = 1 := by
    rw [ht, ← PowerSeries.coeff_zero_eq_constantCoeff, PowerSeries.coeff_map,
      PowerSeries.coeff_zero_eq_constantCoeff, hg0]
    simp
  have htQ : t ^ 2 = (Q : PowerSeries ℂ) := by
    have h := congrArg (PowerSeries.map (Int.castRingHom ℂ)) hg2
    rw [map_pow] at h
    rw [ht, h, hQ, Polynomial.polynomial_map_coe]
  refine ⟨S, hSd, hS0, hSsq, fun k => ?_⟩
  have := LeanEval.AnalyticFormal.coeff_eq_of_sq hUo h0U hSd hS0 hSsq ht0 htQ k
  rw [this, ht, PowerSeries.coeff_map]
  simp

end LeanEval.PolyaSeries
