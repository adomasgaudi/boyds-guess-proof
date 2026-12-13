import GodelMonodromy.BoydClean.Arith.LogSeries
import GodelMonodromy.BoydClean.Arith.RootSums
import GodelMonodromy.BoydClean.Schur.Algorithm
import Mathlib.Algebra.Polynomial.Expand

namespace BoydClean.Explore

open scoped Polynomial
open PowerSeries BoydClean

noncomputable section

def expandSeries {R : Type*} [CommRing R] (k : ℕ) (g : R⟦X⟧) : R⟦X⟧ :=
  PowerSeries.mk fun n => if k ∣ n then coeff (n / k) g else 0

def pushRoots (m : ℕ) (s : Multiset ℂ) : Multiset ℂ := s.map fun ρ => ρ ^ m

def claim_expand_mul : Prop :=
  ∀ (k : ℕ) (g h : ℝ⟦X⟧), 1 ≤ k → expandSeries k (g * h) = expandSeries k g * expandSeries k h

def claim_expand_isSchur : Prop :=
  ∀ (k : ℕ) (g : ℝ⟦X⟧), 1 ≤ k → IsSchur g → IsSchur (expandSeries k g)

def claim_expand_schurParam : Prop :=
  ∀ (k : ℕ) (g : ℝ⟦X⟧) (j : ℕ), 1 ≤ k → (∀ i, schurParam g i ^ 2 < 1) →
    schurParam (expandSeries k g) j = if k ∣ j then schurParam g (j / k) else 0

def claim_recipRatio_expand : Prop :=
  ∀ (k : ℕ) (Q : ℤ[X]), 1 ≤ k → Q.Monic →
    recipRatio (Polynomial.expand ℤ k Q) = expandSeries k (recipRatio Q)

def claim_skewTrace_expand : Prop :=
  ∀ (k : ℕ) (Q : ℤ[X]) (n : ℕ), 1 ≤ k → Q.Monic →
    skewTrace (Polynomial.expand ℤ k Q) n = if k ∣ n then (k : ℝ) * skewTrace Q (n / k) else 0

def claim_firstIndex_expand : Prop :=
  ∀ (k : ℕ) (Q : ℤ[X]), 1 ≤ k → Q.Monic →
    firstIndex (Polynomial.expand ℤ k Q) = k * firstIndex Q

def claim_kIn_expand : Prop :=
  ∀ (k : ℕ) (Q : ℤ[X]), 1 ≤ k → Q.Monic → Q.coeff 0 ≠ 0 →
    kIn (Polynomial.expand ℤ k Q) = k * kIn Q

def claim_logMahler_expand : Prop :=
  ∀ (k : ℕ) (Q : ℤ[X]), 1 ≤ k → Q.Monic → logMahler (Polynomial.expand ℤ k Q) = logMahler Q

def claim_boydIneq_expand : Prop :=
  ∀ (θ : ℝ) (k : ℕ) (Q : ℤ[X]), 1 ≤ k → Q.Monic → BoydIneq θ Q →
    BoydIneq θ (Polynomial.expand ℤ k Q)

def claim_skewPowerSum_pushRoots : Prop :=
  ∀ (m : ℕ) (s : Multiset ℂ) (n : ℕ), skewPowerSum (pushRoots m s) n = skewPowerSum s (n * m)

def claim_pushRoots_expand : Prop :=
  ∀ (k : ℕ) (Q : ℤ[X]), 1 ≤ k → Q.Monic →
    pushRoots k (rts (Polynomial.expand ℤ k Q)) = k • rts Q

end

end BoydClean.Explore
