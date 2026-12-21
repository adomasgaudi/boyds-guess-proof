import Mathlib.RingTheory.Polynomial.Cyclotomic.Basic
import Mathlib.Analysis.Complex.Polynomial.Basic
import Mathlib.Analysis.SpecialFunctions.Pow.Real
import Mathlib.Topology.Algebra.Polynomial
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.NormNum
import Mathlib.Tactic.LinearCombination

/-! The definitions used in the statement of `boyd_guess` (Boyd/Main.lean). -/

namespace BoydClean

open Polynomial

noncomputable section

theorem exists_plastic : ∃ θ : ℝ, θ ^ 3 = θ + 1 := by
  obtain ⟨θ, -, h⟩ := intermediate_value_Icc (by norm_num : (1 : ℝ) ≤ 2)
    (f := fun t : ℝ => t ^ 3 - t - 1) (by fun_prop)
    (show (0 : ℝ) ∈ Set.Icc _ _ by norm_num)
  exact ⟨θ, by linarith [show θ ^ 3 - θ - 1 = 0 from h]⟩

def plastic : ℝ := exists_plastic.choose

abbrev rts (P : ℤ[X]) : Multiset ℂ := P.aroots ℂ

def house (P : ℤ[X]) : ℝ := sSup ((fun β : ℂ => ‖β‖) '' {β | β ∈ rts P})

end

end BoydClean
