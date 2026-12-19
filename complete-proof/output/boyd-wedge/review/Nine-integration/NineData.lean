import GodelMonodromy.BoydClean.Reduction.IndexBound
import NineTrace
import Scalar

namespace BoydClean.Nine
open scoped Polynomial
open BoydNine (ScalarRow)

/-- Descending coefficients, indexed as in the trace certificate. -/
def auxiliaryCoeffs : ℕ → List ℤ
  | 1 => [1, -2, 2, -2, 1]
  | 2 => [1, -1]
  | 3 => [1, -1, 0, 0, 1, -1]
  | 4 => [1, -1, 0, 0, 1, -1, 1, -1, 1, -1, 1]
  | 5 => [1, -1, 0, 0, 1, -1, 1, 0, 0, -1, 1]
  | 6 => [1, -1, 0, 0, 1, 0, -1, 1, -1, 1]
  | 7 => [1, -1, 0, 1, -1, 0, 1, 0, -1, 1]
  | 8 => [1, -1, 0, 1, -1, 0, 2, -2, 1]
  | 9 => [1, -1, 0, 1, -1, 1, 0, -1, 1]
  | 10 => [1, -1, 0, 1, -1, 1, 0, 0, 0, 0, 1]
  | 11 => [1, -1, 0, 1, 0, -1, 1, 0, -1, 1]
  | 12 => [1, -1, 1]
  | 13 => [1, -1, 1, -1, 1]
  | 14 => [1, -1, 1, -1, 1, -1, 1]
  | 15 => [1, -1, 1, -1, 1, -1, 1, -1, 1, -1, 1]
  | 16 => [1, -1, 1, 0, 0, 0, 1, -1]
  | 17 => [1, 0, 0, -1, 0, 0, 1]
  | 18 => [1, 0, 0, 0, 1]
  | 19 => [1, 0, 0, 1, 0, 0, 1]
  | 20 => [1, -2, 2, -1, 0, 1, -1, 0, 1]
  | 21 => [1, -2, 2, -1, 0, 1, 0, -1, 1]
  | 22 => [1, -2, 2, -1, 1, -1, 1, -1, 1]
  | 23 => [1, -1, 0, 0, 0, 0, 1, -1, 0, 1, -1]
  | 24 => [1, -1, 0, 0, 1, -1, 1]
  | 25 => [1, -1, 0, 1, -1, 1]
  | 26 => [1, -1, 0, 1, 0, -1, 1]
  | 27 => [1, -1, 1, -1, 0, 1]
  | _ => []

noncomputable def auxiliary (j : ℕ) : ℤ[X] :=
  (auxiliaryCoeffs j).foldl (fun p a => p * Polynomial.X + Polynomial.C a) 0

/-- Active polynomial indices paired with positive weight numerators. -/
def rowWeights : ScalarRow → List (ℕ × ℕ)
  | .one => [(1, 68610), (2, 477648), (4, 14696), (5, 16343), (7, 6425),
    (9, 23797), (10, 8205), (12, 291927), (13, 113730), (14, 46484),
    (15, 4903), (17, 4722), (18, 14006), (19, 13121)]
  | .two => [(1, 72396), (2, 468085), (3, 16396), (4, 12893), (5, 15791),
    (7, 8022), (8, 3228), (9, 20650), (10, 5184), (11, 1662),
    (12, 295429), (13, 122031), (14, 41737), (17, 939), (19, 8760)]
  | .three => [(1, 68436), (2, 485137), (3, 17220), (4, 8206), (5, 14582),
    (7, 8884), (8, 5165), (9, 20819), (10, 3900), (11, 948),
    (12, 296629), (13, 127908), (14, 41664), (19, 11050)]
  | .four => [(1, 62513), (2, 517718), (4, 4960), (5, 13337), (6, 197),
    (7, 9441), (8, 6747), (9, 20268), (10, 3018), (11, 149),
    (12, 299421), (13, 132454), (14, 40348), (16, 4366), (18, 14731),
    (19, 9240)]

def active (r : ScalarRow) : Finset ℕ := ((rowWeights r).map Prod.fst).toFinset

def weight (r : ScalarRow) (j : ℕ) : ℕ := ((rowWeights r).lookup j).getD 0

open Finset

theorem active_bounds {r : ScalarRow} {j : ℕ} (hj : j ∈ active r) : 1 ≤ j ∧ j ≤ 19 := by
  cases r <;> simp [active, rowWeights] at hj <;> omega

theorem weight_pos (r : ScalarRow) (j : ℕ) (hj : j ∈ active r) : 0 < weight r j := by
  obtain ⟨hl, hu⟩ := active_bounds hj
  revert hj
  cases r <;> interval_cases j <;> decide

def CircleCertificates : Prop :=
  ∀ r : ScalarRow, NineTrace.CircleCaps (active r) auxiliary (weight r) 1000000
    (BoydNine.C * r.radius) r.discBound r.circleBound

/-- The disk and outer-circle inequalities in the form checked by the
Python certificate, after multiplying through by the weight denominator. -/
def LogCircleCap (r : ScalarRow) (radius bound : ℝ) : Prop :=
  ∀ z : ℂ, ‖z‖ = radius →
    (∀ j ∈ active r, NineTrace.evalAux (auxiliary j) z ≠ 0) →
    (1000000 : ℝ) * z.re + ∑ j ∈ active r,
      (weight r j : ℝ) * Real.log ‖NineTrace.evalAux (auxiliary j) z‖ ≤
      (1000000 : ℝ) * bound

def LogCircleCertificates : Prop :=
  ∀ r : ScalarRow, LogCircleCap r 1 r.discBound ∧
    LogCircleCap r (Real.exp (BoydNine.C * r.radius)) r.circleBound

theorem circles_of_log_caps (logs : LogCircleCertificates) : CircleCertificates := by
  intro r
  exact ⟨fun z hz => NineTrace.norm_cap_of_log_cap (weight_pos r) ((logs r).1 z hz),
    fun z hz => NineTrace.norm_cap_of_log_cap (weight_pos r) ((logs r).2 z hz)⟩

def ExceptionCertificates : Prop :=
  ∀ {P : ℤ[X]}, NonReciprocalUnit P → 9 * firstIndex P ≤ P.natDegree →
    (∀ a ∈ rts P, ‖a‖ ≤ Real.exp (BoydNine.C / P.natDegree)) →
    ∀ (r : ScalarRow) (η : ℤ), (η = 1 ∨ η = -1) →
      ∀ j ∈ active r, ∀ a ∈ rts P,
        NineTrace.evalAux (auxiliary j) ((η : ℂ) * a ^ firstIndex P) ≠ 0

def FactorCertificate (j : ℕ) : Prop :=
  ∀ b : ℂ, Polynomial.aeval b (auxiliary j) = 0 →
    ∃ f : ℚ[X], f.Monic ∧ Irreducible f ∧ Polynomial.aeval b f = 0 ∧
      (f.natDegree < 9 ∨
        ∃ w : ℂ, Polynomial.aeval w f = 0 ∧ ((1049 / 1000 : ℝ) < ‖w‖ ∨ ‖w‖ = 1))

/-- Every active auxiliary polynomial satisfies the factor test. -/
def FactorCertificates : Prop := ∀ (r : ScalarRow), ∀ j ∈ active r, FactorCertificate j

/-- Only these auxiliary polynomials can have degree nine or more. -/
def highDegree : Finset ℕ := {4, 5, 6, 7, 10, 11, 15}

def HighFactorCertificates : Prop := ∀ j ∈ highDegree, FactorCertificate j

/-- Rows 5 and 15 are handled by explicit polynomial division. -/
def remainingHighDegree : Finset ℕ := {4, 6, 7, 10, 11}

def RemainingFactorCertificates : Prop := ∀ j ∈ remainingHighDegree, FactorCertificate j

end BoydClean.Nine

#print axioms BoydClean.Nine.circles_of_log_caps
