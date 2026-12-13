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

def ProvedRow (P : ℤ[X]) : Prop :=
  Reciprocal P ∨ ¬ IsUnit (P.coeff 0) ∨ P.natDegree ≤ 31 ∨ P.natDegree ≤ 3 * kIn P ∨ kIn P = 1 ∨
    kIn P = 2 ∨ kIn P = 3 ∨ (kIn P = 4 ∧ 44 ≤ P.natDegree) ∨ (kIn P = 5 ∧ 75 ≤ P.natDegree)

structure NonReciprocalUnit (P : ℤ[X]) : Prop where
  admissible : Admissible P
  unit : IsUnit (P.coeff 0)
  notReciprocal : ¬ Reciprocal P

def MainTheoremStatement : Prop :=
  ∀ P : ℤ[X], Admissible P → ProvedRow P → BoydIneq plastic P

theorem boydIneq_iff_plastic {θ : ℝ} (hθ : θ ^ 3 = θ + 1) (P : ℤ[X]) :
    BoydIneq θ P ↔ BoydIneq plastic P := by
  rw [eq_plastic hθ]

end

end BoydClean
