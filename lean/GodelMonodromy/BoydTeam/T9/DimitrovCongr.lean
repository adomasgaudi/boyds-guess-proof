import Mathlib

/-!
# T9: Dimitrov's Proposition 2.2 (congruence `P₄ ≡ P₂ mod 4`, integrality of `√(P₂P₄)`)

AI-only (Lean team member T9, 12 Dec 2026), unrefereed.  New file; edits nothing.

A cited ingredient of the reciprocal row (Theorem T, via R4).  For `P ∈ ℤ[X]` let `P₂` be the polynomial whose
roots are the squares of the roots of `P` (Graeffe transform), `P₂(x²) = ε P(x) P(-x)`, `ε = (-1)^{deg P}`, and
`P₄ = (P₂)₂`.  Dimitrov (arXiv 1912.12545, Prop. 2.2) uses `P₄ ≡ P₂ (mod 4)` to show that `√(P₂ P₄)` has integer
coefficients; BOYD-REFEREE-RECIP3 §2.1 step 3 uses it at `∞` and at `0`.  Here the congruence is **proved** for
every `P ∈ ℤ[X]` (monic or not), with `x ↦ x²` written as `expand ℤ 2`.

Proof: modulo 2, `P(-x) ≡ P(x)` and `P(x)² ≡ P(x²)` (Frobenius), so `P₂ ≡ P (mod 2)`; write `P₂ = P + 2R`.
Then `P₄(x²) - P₂(x²) = ε(2(R(x)P(-x) + P(x)R(-x)) + 4R(x)R(-x))`, and `R(x)P(-x) + P(x)R(-x) ≡ 2RP ≡ 0 (mod 2)`.

Also proved: the Graeffe transforms exist (`graeffe_exists`), and for `P(0) = ±1` the power series `√(P₂ P₄)`
has integer coefficients (`dimitrov_prop22`): `P₂P₄ = P₂²(1 + 4w)` with `w(0) = 0`, and `√(1 + 4w)` is
`1 + 2w·C(-w)`, `C` the Catalan series (Mathlib's `catalanSeries`, substituted with `PowerSeries.substAlgHom`).
This is the integrality at `0`; for reciprocal `P` the expansion at `∞` is the same series up to sign
(`z^d F(1/z) = ±F(z)`, BOYD-REFEREE-RECIP.md), which is not formalised here.  The second half of Dimitrov's
Proposition (Lemma 2.3: if `P₂` is not a square and `P₂P₄` is a square then `P` is cyclotomic) is NOT formalised.
-/

namespace BoydTeam.T9

open Polynomial

/-- If all coefficients of `f ∈ ℤ[X]` vanish modulo `n`, then `n ∣ f`. -/
theorem C_dvd_of_map_zmod_eq_zero {n : ℕ} {f : ℤ[X]} (h : f.map (Int.castRingHom (ZMod n)) = 0) :
    C (n : ℤ) ∣ f := by
  rw [C_dvd_iff_dvd_coeff]
  intro i
  have hi := congrArg (fun g => g.coeff i) h
  simp only [coeff_map, coeff_zero, eq_intCast] at hi
  exact (ZMod.intCast_zmod_eq_zero_iff_dvd _ _).mp hi

theorem neg_X_zmod2 : (-X : (ZMod 2)[X]) = X := CharTwo.neg_eq X

/-- **Dimitrov's congruence (Prop. 2.2 of arXiv 1912.12545, the step `P₄ ≡ P₂ mod 4`).**
If `P₂(x²) = ε P(x) P(-x)` and `P₄(x²) = ε P₂(x) P₂(-x)` with `ε = ±1`, then `4 ∣ P₄ - P₂` in `ℤ[X]`. -/
theorem dimitrov_congr (P Q2 Q4 : ℤ[X]) (e : ℤ) (he : e * e = 1)
    (h2 : expand ℤ 2 Q2 = C e * (P * P.comp (-X)))
    (h4 : expand ℤ 2 Q4 = C e * (Q2 * Q2.comp (-X))) :
    C (4 : ℤ) ∣ Q4 - Q2 := by
  set φ := Int.castRingHom (ZMod 2)
  have he2 : φ e = 1 := by
    rcases Int.eq_one_or_neg_one_of_mul_eq_one' he with ⟨h, -⟩ | ⟨h, -⟩ <;> rw [h] <;> decide
  have hmapnegX : (-X : ℤ[X]).map φ = X := by rw [Polynomial.map_neg, map_X, neg_X_zmod2]
  -- step 1: Q2 ≡ P (mod 2)
  have hQ2P : Q2.map φ = P.map φ := by
    apply expand_injective (R := ZMod 2) (n := 2) (by norm_num)
    have h := congrArg (Polynomial.map φ) h2
    rw [map_expand, Polynomial.map_mul, Polynomial.map_mul, map_C, he2, C_1, one_mul, map_comp,
      hmapnegX, comp_X] at h
    rw [h, ZMod.expand_card, sq]
  obtain ⟨R, hR⟩ : C ((2 : ℕ) : ℤ) ∣ Q2 - P := by
    apply C_dvd_of_map_zmod_eq_zero
    rw [Polynomial.map_sub, hQ2P, sub_self]
  have hQ2 : Q2 = P + C 2 * R := by
    have h22 : C ((2 : ℕ) : ℤ) = (C 2 : ℤ[X]) := by norm_num
    rw [h22] at hR; linear_combination hR
  -- step 2: R(x)P(-x) + P(x)R(-x) ≡ 0 (mod 2)
  obtain ⟨V, hV⟩ : C ((2 : ℕ) : ℤ) ∣ R * P.comp (-X) + P * R.comp (-X) := by
    apply C_dvd_of_map_zmod_eq_zero
    rw [Polynomial.map_add, Polynomial.map_mul, Polynomial.map_mul, map_comp, map_comp, hmapnegX,
      comp_X, comp_X, mul_comm (P.map φ)]
    exact CharTwo.add_self_eq_zero _
  -- step 3
  have hexp : expand ℤ 2 (Q4 - Q2) = C 4 * (C e * (V + R * R.comp (-X))) := by
    rw [map_sub, h4, h2, hQ2, add_comp, mul_comp, C_comp]
    have hV' : R * P.comp (-X) + P * R.comp (-X) = C 2 * V := by rw [hV]; push_cast; ring
    have e4 : (C 4 : ℤ[X]) = C 2 * C 2 := by rw [← C_mul]; norm_num
    linear_combination (C e * C 2) * hV' - (C e * (R * R.comp (-X) + V)) * e4
  rw [C_dvd_iff_dvd_coeff]
  intro i
  have h := congrArg (fun g => g.coeff (i * 2)) hexp
  simp only [coeff_expand_mul (by norm_num : 0 < 2), coeff_C_mul] at h
  rw [h]
  exact dvd_mul_right _ _

/-- `√(1 + 4w)` has integer coefficients when `w(0) = 0`: with `C` the Catalan series (`C = 1 + X C²`),
`(1 - 2X C(X))² = 1 - 4X`; substitute `X ↦ -w`. -/
theorem exists_sq_eq_one_add_four_mul (w : PowerSeries ℤ) (hw : PowerSeries.constantCoeff w = 0) :
    ∃ g : PowerSeries ℤ, g ^ 2 = 1 + 4 * w := by
  set Cz : PowerSeries ℤ := PowerSeries.map (Nat.castRingHom ℤ) PowerSeries.catalanSeries
  have hC : Cz ^ 2 * PowerSeries.X + 1 = Cz := by
    have h := congrArg (PowerSeries.map (Nat.castRingHom ℤ)) PowerSeries.catalanSeries_sq_mul_X_add_one
    simpa using h
  have hG : (1 - 2 * PowerSeries.X * Cz) ^ 2 = 1 - 4 * PowerSeries.X := by
    linear_combination (4 * PowerSeries.X) * hC
  have ha : PowerSeries.HasSubst (-w) :=
    PowerSeries.HasSubst.of_constantCoeff_zero' (by rw [map_neg, hw, neg_zero])
  set φ := PowerSeries.substAlgHom (R := ℤ) ha
  refine ⟨φ (1 - 2 * PowerSeries.X * Cz), ?_⟩
  rw [← map_pow, hG, map_sub, map_one, map_mul, PowerSeries.substAlgHom_X]
  have h4 : φ (4 : PowerSeries ℤ) = 4 := map_ofNat φ 4
  rw [h4]
  ring

/-- **Dimitrov, Prop. 2.2 (integrality of `√(P₂ P₄)` at `0`), unit case.**  If `P₂(0) = P₄(0)` is a unit
and `4 ∣ P₄ - P₂`, then `P₂ P₄` is the square of a power series with integer coefficients. -/
theorem sqrt_Q2Q4_integral (Q2 Q4 : Polynomial ℤ) (hu : IsUnit (Q2.coeff 0))
    (h0 : Q4.coeff 0 = Q2.coeff 0) (h4 : Polynomial.C (4 : ℤ) ∣ Q4 - Q2) :
    ∃ f : PowerSeries ℤ, f ^ 2 = ((Q2 * Q4 : Polynomial ℤ) : PowerSeries ℤ) := by
  obtain ⟨R, hR⟩ := h4
  have hR0 : R.coeff 0 = 0 := by
    have h := congrArg (fun p => p.coeff 0) hR
    simp only [Polynomial.coeff_sub, Polynomial.coeff_C_mul, h0, sub_self] at h
    omega
  have hQ2u : IsUnit (Q2 : PowerSeries ℤ) := by
    rw [PowerSeries.isUnit_iff_constantCoeff, Polynomial.constantCoeff_coe]; exact hu
  obtain ⟨v, hv⟩ := hQ2u.exists_right_inv
  set w : PowerSeries ℤ := (R : PowerSeries ℤ) * v
  have hw : PowerSeries.constantCoeff w = 0 := by
    rw [map_mul, Polynomial.constantCoeff_coe, hR0, zero_mul]
  obtain ⟨g, hg⟩ := exists_sq_eq_one_add_four_mul w hw
  refine ⟨(Q2 : PowerSeries ℤ) * g, ?_⟩
  have hQ4 : Q4 = Q2 + Polynomial.C 4 * R := by rw [← hR]; ring
  rw [hQ4, mul_pow, hg]
  push_cast
  simp only [w]
  have h4C : (PowerSeries.C (4 : ℤ)) = 4 := by rfl
  linear_combination (4 * (Q2 : PowerSeries ℤ) * (R : PowerSeries ℤ)) * hv - ((Q2 : PowerSeries ℤ) * (R : PowerSeries ℤ)) * h4C

/-- **Dimitrov, Prop. 2.2 for units**: for `P ∈ ℤ[X]` with `P(0) = ±1` and its Graeffe transforms
`P₂(x²) = ε P(x)P(-x)`, `P₄(x²) = ε P₂(x)P₂(-x)` (`ε = ±1`), `√(P₂ P₄)` has integer coefficients. -/
theorem dimitrov_sqrt_integral (P Q2 Q4 : Polynomial ℤ) (e : ℤ) (he : e * e = 1)
    (hP0 : IsUnit (P.coeff 0))
    (h2 : Polynomial.expand ℤ 2 Q2 = Polynomial.C e * (P * P.comp (-Polynomial.X)))
    (h4 : Polynomial.expand ℤ 2 Q4 = Polynomial.C e * (Q2 * Q2.comp (-Polynomial.X))) :
    ∃ f : PowerSeries ℤ, f ^ 2 = ((Q2 * Q4 : Polynomial ℤ) : PowerSeries ℤ) := by
  have c2 : Q2.coeff 0 = e * (P.coeff 0 * P.coeff 0) := by
    have h := congrArg (fun p => p.coeff 0) h2
    simpa [Polynomial.coeff_zero_eq_eval_zero, Polynomial.eval_comp] using h
  have c4 : Q4.coeff 0 = e * (Q2.coeff 0 * Q2.coeff 0) := by
    have h := congrArg (fun p => p.coeff 0) h4
    simpa [Polynomial.coeff_zero_eq_eval_zero, Polynomial.eval_comp] using h
  have hp2 : P.coeff 0 * P.coeff 0 = 1 := by
    rcases Int.isUnit_iff.mp hP0 with h | h <;> rw [h] <;> norm_num
  have hq2 : Q2.coeff 0 = e := by rw [c2, hp2, mul_one]
  apply sqrt_Q2Q4_integral Q2 Q4
  · rw [hq2]; exact IsUnit.of_mul_eq_one _ he
  · rw [c4, hq2, ← mul_assoc, he, one_mul]
  · exact dimitrov_congr P Q2 Q4 e he h2 h4

/-- Coefficients of `p(-x)`. -/
theorem coeff_comp_neg_X (p : Polynomial ℤ) (n : ℕ) :
    (p.comp (-Polynomial.X)).coeff n = (-1) ^ n * p.coeff n := by
  induction p using Polynomial.induction_on' with
  | add p q hp hq => rw [Polynomial.add_comp, Polynomial.coeff_add, hp, hq, Polynomial.coeff_add, mul_add]
  | monomial k a =>
    have e1 : ((Polynomial.monomial k a).comp (-Polynomial.X) : Polynomial ℤ)
        = Polynomial.C (a * (-1) ^ k) * Polynomial.X ^ k := by
      rw [Polynomial.monomial_comp, neg_pow, Polynomial.C_mul, Polynomial.C_pow, Polynomial.C_neg,
        Polynomial.C_1]; ring
    rw [e1, Polynomial.coeff_C_mul_X_pow, Polynomial.coeff_monomial]
    by_cases h : n = k
    · subst h; simp; ring
    · simp [h]
/-- **The Graeffe transform exists**: for every `P ∈ ℤ[X]` and `ε = ±1` there is `P₂ ∈ ℤ[X]` with
`P₂(x²) = ε P(x) P(-x)` (the odd coefficients of `P(x)P(-x)` vanish). -/
theorem graeffe_exists (P : Polynomial ℤ) (e : ℤ) :
    ∃ Q : Polynomial ℤ, Polynomial.expand ℤ 2 Q = Polynomial.C e * (P * P.comp (-Polynomial.X)) := by
  obtain ⟨f, hf⟩ : ∃ f : Polynomial ℤ, f = P * P.comp (-Polynomial.X) := ⟨_, rfl⟩
  rw [← hf]
  have hsym : f.comp (-Polynomial.X) = f := by
    rw [hf, Polynomial.mul_comp, Polynomial.comp_neg_X_comp_neg_X]
    exact mul_comm _ _
  have hodd : ∀ n, ¬ 2 ∣ n → f.coeff n = 0 := by
    intro n hn
    have h := coeff_comp_neg_X f n
    have hn' : Odd n := Nat.odd_iff.mpr (Nat.two_dvd_ne_zero.mp hn)
    rw [hsym, hn'.neg_one_pow] at h
    linarith
  refine ⟨Polynomial.C e * Polynomial.contract 2 f, ?_⟩
  have hc : Polynomial.expand ℤ 2 (Polynomial.contract 2 f) = f := by
    ext n
    rw [Polynomial.coeff_expand (by norm_num), Polynomial.coeff_contract (by norm_num)]
    split_ifs with h
    · rw [Nat.div_mul_cancel h]
    · exact (hodd n h).symm
  rw [map_mul, Polynomial.expand_C, hc]

/-- **Dimitrov, Prop. 2.2 at `0`, unit case, fully proved**: for every `P ∈ ℤ[X]` with `P(0) = ±1`, its Graeffe
transforms `P₂`, `P₄` (with `ε = (-1)^{deg P}`) exist, `P₄ ≡ P₂ (mod 4)`, and `√(P₂ P₄) ∈ ℤ[[x]]`. -/
theorem dimitrov_prop22 (P : Polynomial ℤ) (hP0 : IsUnit (P.coeff 0)) :
    ∃ Q2 Q4 : Polynomial ℤ,
      Polynomial.expand ℤ 2 Q2 = Polynomial.C ((-1) ^ P.natDegree) * (P * P.comp (-Polynomial.X)) ∧
      Polynomial.expand ℤ 2 Q4 = Polynomial.C ((-1) ^ P.natDegree) * (Q2 * Q2.comp (-Polynomial.X)) ∧
      Polynomial.C (4 : ℤ) ∣ Q4 - Q2 ∧
      ∃ f : PowerSeries ℤ, f ^ 2 = ((Q2 * Q4 : Polynomial ℤ) : PowerSeries ℤ) := by
  set e : ℤ := (-1) ^ P.natDegree
  have he : e * e = 1 := by rw [← pow_add, ← two_mul, pow_mul]; norm_num
  obtain ⟨Q2, h2⟩ := graeffe_exists P e
  obtain ⟨Q4, h4⟩ := graeffe_exists Q2 e
  exact ⟨Q2, Q4, h2, h4, dimitrov_congr P Q2 Q4 e he h2 h4,
    dimitrov_sqrt_integral P Q2 Q4 e he hP0 h2 h4⟩

end BoydTeam.T9

#print axioms BoydTeam.T9.dimitrov_congr
#print axioms BoydTeam.T9.dimitrov_sqrt_integral
#print axioms BoydTeam.T9.dimitrov_prop22
