import Mathlib.RingTheory.Polynomial.Cyclotomic.Basic
import Mathlib.Analysis.Complex.Polynomial.Basic
import Mathlib.Analysis.SpecialFunctions.Pow.Real
import GodelMonodromy.BoydClean.Basic.Theta

namespace BoydClean

open Polynomial

noncomputable section

abbrev rts (P : ℤ[X]) : Multiset ℂ := P.aroots ℂ

def BoydIneq (θ : ℝ) (P : ℤ[X]) : Prop :=
  ∃ β ∈ rts P, θ ^ ((3 : ℝ) / 2) ≤ ‖β‖ ^ P.natDegree

structure Admissible (P : ℤ[X]) : Prop where
  monic : P.Monic
  irred : Irreducible P
  coeff0 : P.coeff 0 ≠ 0
  noncyc : ∀ n : ℕ, P ≠ cyclotomic n ℤ

def Reciprocal (P : ℤ[X]) : Prop := P.reverse = P ∨ P.reverse = -P

abbrev insideRoots (P : ℤ[X]) : Multiset ℂ := (rts P).filter (fun β => ‖β‖ < 1)

abbrev outsideRoots (P : ℤ[X]) : Multiset ℂ := (rts P).filter (fun β => 1 < ‖β‖)

def kIn (P : ℤ[X]) : ℕ := Multiset.card (insideRoots P)

def logMahler (P : ℤ[X]) : ℝ := ((outsideRoots P).map (fun β => Real.log ‖β‖)).sum

structure NonReciprocalUnit (P : ℤ[X]) : Prop where
  admissible : Admissible P
  unit : IsUnit (P.coeff 0)
  notReciprocal : ¬ Reciprocal P

end

end BoydClean
