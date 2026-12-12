-- Vendored from github.com/mlgraham/lean-eval-dimitrov-submission, commit 661e66a9 (2026-08-27),
-- file dimitrov/Submission/CoeffResidue.lean. Apache License 2.0 (see LICENSE in this folder).
-- Changes: import paths Submission.* -> Vendor.MlgrahamDimitrov.*; port fixes for Lean 4.36 are marked PORT.
import Mathlib
import Vendor.MlgrahamDimitrov.ResidueTransfer
import Vendor.MlgrahamDimitrov.TaylorRemainder
import Vendor.MlgrahamDimitrov.Pairing

/-!
# The Taylor coefficients as circle integrals, and the pairing bound

`ResidueTransfer.residue_transfer` reads a coefficient off a circle **given** a Taylor
representation valid on the whole domain; `TaylorRemainder` supplies exactly that, for the
canonical coefficient sequence. Composing them removes the last hypothesis from the residue
formula: for a function holomorphic on the domain the map covers, *every* Taylor coefficient is the
corresponding circle integral.

`ResidueTransfer.norm_lfun_le` then bounds the Pólya pairing by the sup of the polynomial on the
level curve, which is what the Hankel decay hypothesis of `PolyaEndgame` asks for.
-/

open Set Metric Complex Finset
open scoped Real Topology

namespace LeanEval.CoeffResidue

open LeanEval.ResidueTransfer LeanEval.TaylorRemainder LeanEval.Pairing

variable {g G : ℂ → ℂ} {r : ℝ}

/-- **Every Taylor coefficient is a circle integral.** -/
theorem coeff_eq_residue (hd : Data g G) (hr : 0 < r) (hr1 : r < 1)
    {U : Set ℂ} (hUo : IsOpen U) (h0 : (0 : ℂ) ∈ U)
    (hrange : ∀ w ∈ ball (0 : ℂ) 1, g w ∈ U) {H : ℂ → ℂ} (hH : DifferentiableOn ℂ H U) (k : ℕ) :
    (2 * Real.pi * Complex.I : ℂ)⁻¹ •
        (∮ w in C((0 : ℂ), r), H (g w) * (g w ^ (k + 1))⁻¹ * deriv g w) = coeff H k := by
  have hUnhds : U ∈ 𝓝 (0 : ℂ) := hUo.mem_nhds h0
  refine residue_transfer hd hr hr1 hUo hrange
    (R := rem H (k + 1)) (a := coeff H) (k := k)
    (differentiableOn_rem hUnhds hH (k + 1)) ?_
  intro ω _
  exact taylor_rem hUnhds hH k ω

/-- **The pairing bound.** With `M` a bound for the integrand on the circle and `S` a bound for the
polynomial on the level curve, the Pólya pairing is at most `r·M·S`. -/
theorem norm_pairing_le (hd : Data g G) (hr : 0 < r) (hr1 : r < 1)
    {U : Set ℂ} (hUo : IsOpen U) (h0 : (0 : ℂ) ∈ U)
    (hrange : ∀ w ∈ ball (0 : ℂ) 1, g w ∈ U) {H : ℂ → ℂ} (hH : DifferentiableOn ℂ H U)
    (hHc : ContinuousOn (fun w => H (g w)) (sphere (0 : ℂ) r))
    (q : Polynomial ℂ) {N : ℕ} (hdeg : q.natDegree < N + 1) {M S : ℝ}
    (hM : ∀ w ∈ sphere (0 : ℂ) r, ‖H (g w) * (g w)⁻¹ * deriv g w‖ ≤ M)
    (hS : ∀ w ∈ sphere (0 : ℂ) r, ‖q.eval (g w)⁻¹‖ ≤ S) (hS0 : 0 ≤ S) :
    ‖pairing (coeff H) (N + 1) q‖ ≤ r * (M * S) := by
  have hcoef : ∀ k ∈ range (N + 1), (2 * Real.pi * Complex.I : ℂ)⁻¹ •
      (∮ w in C((0 : ℂ), r), H (g w) * (g w ^ (k + 1))⁻¹ * deriv g w) = coeff H k :=
    fun k _ => coeff_eq_residue hd hr hr1 hUo h0 hrange hH k
  have h := norm_lfun_le hd hr hr1 hcoef hHc q hdeg hM hS hS0
  rw [pairing]
  exact h

end LeanEval.CoeffResidue
