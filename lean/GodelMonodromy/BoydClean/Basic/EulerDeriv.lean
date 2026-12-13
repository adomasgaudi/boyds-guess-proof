import Mathlib.RingTheory.PowerSeries.Basic
import Mathlib.Algebra.BigOperators.Intervals
import Mathlib.Tactic.Ring

namespace BoydClean

open PowerSeries Finset

noncomputable section

def eulerDeriv {R : Type*} [CommRing R] (φ : R⟦X⟧) : R⟦X⟧ :=
  PowerSeries.mk fun n => (n : R) * coeff n φ

theorem coeff_eulerDeriv {R : Type*} [CommRing R] (φ : R⟦X⟧) (n : ℕ) :
    coeff n (eulerDeriv φ) = (n : R) * coeff n φ := by
  rw [eulerDeriv, coeff_mk]

theorem constantCoeff_eulerDeriv {R : Type*} [CommRing R] (φ : R⟦X⟧) :
    constantCoeff (eulerDeriv φ) = 0 := by
  rw [← coeff_zero_eq_constantCoeff_apply, coeff_eulerDeriv]; simp

theorem eulerDeriv_add {R : Type*} [CommRing R] (φ ψ : R⟦X⟧) :
    eulerDeriv (φ + ψ) = eulerDeriv φ + eulerDeriv ψ := by
  ext n; simp only [coeff_eulerDeriv, map_add]; ring

theorem eulerDeriv_mul {R : Type*} [CommRing R] (φ ψ : R⟦X⟧) :
    eulerDeriv (φ * ψ) = eulerDeriv φ * ψ + φ * eulerDeriv ψ := by
  ext n
  simp only [coeff_eulerDeriv, map_add, coeff_mul, Finset.mul_sum]
  rw [← Finset.sum_add_distrib]
  apply Finset.sum_congr rfl
  intro p hp
  have hp' : ((p.1 + p.2 : ℕ) : R) = n := by rw [mem_antidiagonal.mp hp]
  rw [← hp']
  push_cast
  ring

theorem eulerDeriv_C {R : Type*} [CommRing R] (c : R) : eulerDeriv (C c) = 0 := by
  ext n; rw [coeff_eulerDeriv, coeff_C]; split_ifs with h <;> simp [h]

theorem eulerDeriv_X_pow {R : Type*} [CommRing R] (m : ℕ) :
    eulerDeriv (X ^ m : R⟦X⟧) = C (m : R) * X ^ m := by
  ext n
  rw [coeff_eulerDeriv, coeff_C_mul, coeff_X_pow]
  split_ifs with h <;> simp [h]

end

end BoydClean
