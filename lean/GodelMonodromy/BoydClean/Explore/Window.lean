import GodelMonodromy.BoydClean.Explore.Induced

namespace BoydClean.Explore

open Polynomial BoydClean

noncomputable section

def InducedFrom (P : ℤ[X]) (q : ℕ) : Prop :=
  2 ≤ q ∧ ∃ Q : ℤ[X], P = expand ℤ q Q

def IsPrimitivePoly (P : ℤ[X]) : Prop := ∀ q : ℕ, ¬ InducedFrom P q

def rotationRoot (q : ℕ) : ℂ := Complex.exp (2 * (Real.pi : ℂ) * Complex.I / (q : ℂ))

def TwistInvariant (P : ℤ[X]) (q : ℕ) : Prop :=
  (rts P).map (fun β => rotationRoot q * β) = rts P

def claim_induced_iff_twistInvariant : Prop :=
  ∀ (P : ℤ[X]) (q : ℕ), 2 ≤ q → P.Monic → P.coeff 0 ≠ 0 → (InducedFrom P q ↔ TwistInvariant P q)

def claim_admissible_of_expand : Prop :=
  ∀ (q : ℕ) (Q : ℤ[X]), 1 ≤ q → Admissible (expand ℤ q Q) → Admissible Q

def claim_not_reciprocal_of_expand : Prop :=
  ∀ (q : ℕ) (Q : ℤ[X]), 1 ≤ q → ¬ Reciprocal (expand ℤ q Q) → ¬ Reciprocal Q

def claim_isUnit_of_expand : Prop :=
  ∀ (q : ℕ) (Q : ℤ[X]), IsUnit ((expand ℤ q Q).coeff 0) → IsUnit (Q.coeff 0)

def RowsOneTwo (θ : ℝ) : Prop :=
  ∀ Q : ℤ[X], Admissible Q → ¬ Reciprocal Q → IsUnit (Q.coeff 0) → (kIn Q = 1 ∨ kIn Q = 2) →
    BoydIneq θ Q

def claim_induced_window_proved : Prop :=
  ∀ θ : ℝ, RowsOneTwo θ → ∀ (P : ℤ[X]) (q : ℕ), Admissible P → ¬ Reciprocal P →
    IsUnit (P.coeff 0) → InducedFrom P q → (kIn P = 4 ∨ kIn P = 5) → BoydIneq θ P

def claim_window_only_primitive : Prop :=
  ∀ θ : ℝ, RowsOneTwo θ → ∀ P : ℤ[X], Admissible P → ¬ Reciprocal P → IsUnit (P.coeff 0) →
    (kIn P = 4 ∨ kIn P = 5) → ¬ BoydIneq θ P → IsPrimitivePoly P

theorem kIn_induced_k4 {Q : ℤ[X]} (hm : Q.Monic) {q : ℕ} (hq : 2 ≤ q)
    (h4 : kIn (expand ℤ q Q) = 4) :
    (q = 2 ∧ kIn Q = 2) ∨ (q = 4 ∧ kIn Q = 1) := by
  rw [kIn_expand hm (by omega)] at h4
  have hdvd : q ∣ 4 := ⟨kIn Q, h4.symm⟩
  have hle : q ≤ 4 := Nat.le_of_dvd (by norm_num) hdvd
  interval_cases q <;> omega

theorem kIn_induced_k5 {Q : ℤ[X]} (hm : Q.Monic) {q : ℕ} (hq : 2 ≤ q)
    (h5 : kIn (expand ℤ q Q) = 5) :
    q = 5 ∧ kIn Q = 1 := by
  rw [kIn_expand hm (by omega)] at h5
  have hdvd : q ∣ 5 := ⟨kIn Q, h5.symm⟩
  have hle : q ≤ 5 := Nat.le_of_dvd (by norm_num) hdvd
  interval_cases q <;> omega

end

end BoydClean.Explore
