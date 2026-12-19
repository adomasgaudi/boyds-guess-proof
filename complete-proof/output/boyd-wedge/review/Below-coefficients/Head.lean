import Carlson
import INTERFACES

namespace BoydClean.Below

open Finset PowerSeries
open scoped Polynomial

noncomputable section

private theorem skew_eq_traces {P : ℤ[X]} (hP : NonReciprocalUnit P)
    {n : ℕ} (hn : 0 < n) :
    skewTrace P n = Nine.trace P n - inverseTrace P n := by
  have hs := congrArg Complex.re (skewTrace_eq_skewPowerSum hP.monic hP.unit hn)
  simpa only [Complex.ofReal_re, skewPowerSum, Multiset.sum_map_sub, Complex.sub_re,
    Nine.trace, inverseTrace] using hs

/-- A closed-radius contractive jet, with the direct and inverse moments in its
logarithmic derivative. -/
theorem quotient_logJet {P : ℤ[X]} (hP : NonReciprocalUnit P) {ρ : ℝ}
    (hρ : 1 < ρ) (hr : ∀ z ∈ rts P, ‖z‖ ≤ ρ) :
    ∃ g : ℝ⟦X⟧, IsSchur g ∧ coeff 0 g = (ρ ^ P.natDegree)⁻¹ ∧
      ∀ n : ℕ, 0 < n → logDerivCoeff g n =
        Nine.trace P n * (ρ ^ n)⁻¹ - inverseTrace P n * ρ ^ n := by
  obtain ⟨g, hg, hc, hlog⟩ := Nine.scaled_closed hP hρ hr
  refine ⟨g, hg, hc, fun n hn => ?_⟩
  rw [hlog n hn, skew_eq_traces hP hn]
  change ρ ^ n * (Nine.trace P n - inverseTrace P n) -
      (ρ ^ n - (ρ ^ n)⁻¹) * Nine.trace P n = _
  ring

private theorem comp_scaled_factors (s : Multiset ℂ) {R : ℂ} (hR : R ≠ 0) :
    (((s.map fun a => (Polynomial.X - Polynomial.C a : ℂ[X])).prod).comp
        (Polynomial.C R * Polynomial.X)) =
      Polynomial.C (R ^ s.card) *
        (s.map fun a => (Polynomial.X - Polynomial.C (a / R) : ℂ[X])).prod := by
  induction s using Multiset.induction_on with
  | empty => simp
  | cons a s ih =>
    simp only [Multiset.map_cons, Multiset.prod_cons, Multiset.card_cons,
      Polynomial.mul_comp, Polynomial.sub_comp, Polynomial.X_comp, Polynomial.C_comp, ih, pow_succ,
      Polynomial.C_mul]
    have h : Polynomial.C R * Polynomial.X - Polynomial.C a =
        Polynomial.C R * (Polynomial.X - Polynomial.C (a / R)) := by
      rw [mul_sub, ← Polynomial.C_mul, mul_div_cancel₀ _ hR]
    rw [h]
    ring

private theorem scaledQuotient_jet {P : ℤ[X]} (hP : NonReciprocalUnit P)
    (hsmall : SmallHouse P) :
    IsSchur (scaledQuotient P) ∧ coeff 0 (scaledQuotient P) = c ∧
      ∀ n : ℕ, 0 < n → logDerivCoeff (scaledQuotient P) n =
        Nine.trace P n * (rho P ^ n)⁻¹ - inverseTrace P n * rho P ^ n := by
  let R := rho P
  let q := P.map (algebraMap ℤ ℝ)
  let B := Polynomial.C ((R ^ P.natDegree)⁻¹) * q.comp (Polynomial.C R * Polynomial.X)
  have hC : 0 < C := by norm_num [BoydNine.C]
  have hd : 0 < d P := by exact_mod_cast hP.admissible.natDegree_pos
  have hR : 0 < R := Real.exp_pos _
  have hR' : 1 < R := Real.one_lt_exp_iff.mpr (div_pos hC hd)
  have hpow : (R ^ P.natDegree)⁻¹ = c := by
    change (Real.exp (C / d P) ^ P.natDegree)⁻¹ = Real.exp (-C)
    rw [← Real.exp_nat_mul, mul_div_cancel₀ _ hd.ne', ← Real.exp_neg]
  have hc0 : (P.coeff 0 : ℝ) ≠ 0 := by exact_mod_cast hP.unit.ne_zero
  have hcSq : (P.coeff 0 : ℝ) ^ 2 = 1 := by
    have h := abs_coeff_zero_eq_one hP.unit
    rw [← sq_abs, h]
    norm_num
  have hdeg : B.natDegree = P.natDegree := by
    simp [B, q, Polynomial.natDegree_C_mul, hR.ne', Polynomial.natDegree_comp, hP.monic.ne_zero]
  have hrev : B.reverse =
      (P.reverse.map (algebraMap ℤ ℝ)).comp (Polynomial.C (R⁻¹) * Polynomial.X) := by
    ext n
    rw [Polynomial.coeff_reverse, hdeg, Polynomial.comp_C_mul_X_coeff,
      Polynomial.coeff_map, Polynomial.coeff_reverse]
    by_cases hn : n ≤ P.natDegree
    · rw [Polynomial.revAt_le hn]
      simp only [B, q, Polynomial.coeff_C_mul, Polynomial.comp_C_mul_X_coeff,
        Polynomial.coeff_map, inv_pow]
      have he : R ^ P.natDegree = R ^ (P.natDegree - n) * R ^ n := by
        rw [← pow_add, Nat.sub_add_cancel hn]
      rw [he]
      field_simp [hR.ne']
    · rw [Polynomial.revAt_eq_self_of_lt (lt_of_not_ge hn)]
      have h := Polynomial.coeff_eq_zero_of_natDegree_lt (p := P) (lt_of_not_ge hn)
      simp [B, q, h]
  let z := c * (P.coeff 0 : ℝ) * R ^ P.natDegree
  have hz : z ≠ 0 :=
    mul_ne_zero (mul_ne_zero (Real.exp_pos _).ne' hc0) (pow_ne_zero _ hR.ne')
  have hB : B.map (algebraMap ℝ ℂ) =
      (((rts P).map fun a => a / (R : ℂ)).map
        fun a => (Polynomial.X - Polynomial.C a : ℂ[X])).prod := by
    have hr : (R : ℂ) ≠ 0 := by exact_mod_cast hR.ne'
    simp only [B, q, Polynomial.map_mul, Polynomial.map_C, Polynomial.map_comp,
      Polynomial.map_X, Polynomial.map_map, RingHom.ext_int
        ((algebraMap ℝ ℂ).comp (algebraMap ℤ ℝ)) (algebraMap ℤ ℂ),
      map_complex_eq_prod hP.monic]
    change Polynomial.C (((R ^ P.natDegree)⁻¹ : ℝ) : ℂ) *
      (((rts P).map fun a => (Polynomial.X - Polynomial.C a : ℂ[X])).prod.comp
        (Polynomial.C (R : ℂ) * Polynomial.X)) = _
    rw [comp_scaled_factors _ hr, card_rts hP.monic]
    rw [← mul_assoc, ← Polynomial.C_mul]
    norm_cast
    simp [hR.ne', Multiset.map_map]
  have hmon := monic_of_map_eq_prod_X_sub_C hB
  have hB0 : B.coeff 0 ≠ 0 := by simp [B, q, hR.ne', hc0]
  have hquot : scaledQuotient P = PowerSeries.C z * blaschke B := by
    change PowerSeries.C (c * (P.coeff 0 : ℝ)) *
      (q.comp (Polynomial.C R * Polynomial.X)).toPowerSeries *
      ((P.reverse.map (algebraMap ℤ ℝ)).comp (Polynomial.C (R⁻¹) * Polynomial.X)).toPowerSeries⁻¹ = _
    have hB' : B.toPowerSeries = PowerSeries.C ((R ^ P.natDegree)⁻¹) *
        (q.comp (Polynomial.C R * Polynomial.X)).toPowerSeries := by
      simp [B]
    rw [← hrev, blaschke, ← mul_assoc, hB', ← mul_assoc, ← map_mul]
    rw [show z * (R ^ P.natDegree)⁻¹ = c * (P.coeff 0 : ℝ) by dsimp [z]; field_simp [hR.ne']]
  have hconst : coeff 0 (scaledQuotient P) = c := by
    rw [hquot, coeff_C_mul, coeff_zero_blaschke, schurCohnParam, hmon.leadingCoeff, div_one]
    simp only [B, q, Polynomial.coeff_C_mul, Polynomial.comp_C_mul_X_coeff,
      Polynomial.coeff_map, pow_zero, mul_one, z]
    calc
      c * (P.coeff 0 : ℝ) * R ^ P.natDegree * ((R ^ P.natDegree)⁻¹ * (P.coeff 0 : ℝ)) =
          c * (P.coeff 0 : ℝ) ^ 2 := by field_simp [hR.ne']
      _ = c := by rw [hcSq, mul_one]
  have hl (n : ℕ) (hn : 0 < n) : logDerivCoeff (scaledQuotient P) n =
      Nine.trace P n * (R ^ n)⁻¹ - inverseTrace P n * R ^ n := by
    rw [hquot, logDerivCoeff_C_mul hz (constantCoeff_blaschke_ne_zero hmon hB0)]
    have hs (a : ℂ) (ha : a ∈ (rts P).map (fun a => a / (R : ℂ))) : a ≠ 0 := by
      obtain ⟨b, hb, rfl⟩ := Multiset.mem_map.mp ha
      exact div_ne_zero (root_ne_zero hP.unit.ne_zero hb) (by exact_mod_cast hR.ne')
    have hlog := congrArg Complex.re (logDerivCoeff_blaschke hB hs hn)
    rw [Complex.ofReal_re] at hlog
    rw [hlog]
    change (skewPowerSum ((rts P).map fun a => a / (R : ℂ)) n).re =
      ((rts P).map (fun a => a ^ n)).sum.re * (R ^ n)⁻¹ -
        ((rts P).map (fun a => a⁻¹ ^ n)).sum.re * R ^ n
    generalize rts P = S
    induction S using Multiset.induction_on with
    | empty => simp [skewPowerSum]
    | cons a S ih =>
      simp only [Multiset.map_cons, skewPowerSum, Multiset.sum_cons, Complex.add_re] at ih ⊢
      rw [ih]
      have hpos : (a / (R : ℂ)) ^ n = a ^ n * (((R ^ n)⁻¹ : ℝ) : ℂ) := by
        rw [div_pow, div_eq_mul_inv]
        push_cast
        rfl
      have hneg : (a / (R : ℂ))⁻¹ ^ n = a⁻¹ ^ n * ((R ^ n : ℝ) : ℂ) := by
        rw [inv_div, div_pow, div_eq_mul_inv, mul_comm]
        push_cast
        rw [inv_pow]
      rw [hpos, hneg]
      simp only [Complex.sub_re, Complex.mul_re, Complex.ofReal_re, Complex.ofReal_im,
        mul_zero, sub_zero]
      ring
  obtain ⟨g, hg, hg0, hglog⟩ := quotient_logJet hP hR' hsmall
  have hEq : g = scaledQuotient P := by
    apply eq_of_logDerivCoeff_eq
    · rw [← coeff_zero_eq_constantCoeff_apply, hg0, hpow]
      exact (Real.exp_pos _).ne'
    · simp only [← coeff_zero_eq_constantCoeff_apply, hg0, hpow, hconst]
    · intro n hn
      rw [hglog n hn, hl n hn]
  exact ⟨hEq ▸ hg, hconst, hl⟩

theorem quotient_contracts {P : ℤ[X]} (hP : NonReciprocalUnit P) (hsmall : SmallHouse P) :
    IsSchur (scaledQuotient P) ∧ coeff 0 (scaledQuotient P) = c :=
  ⟨(scaledQuotient_jet hP hsmall).1, (scaledQuotient_jet hP hsmall).2.1⟩

/-- The exact head recursion (5), using logarithmic-derivative coefficients. -/
theorem head_recursion {g : ℝ⟦X⟧} (hc : coeff 0 g ≠ 0)
    {A : ℕ → ℝ} (hlog : ∀ n : ℕ, 0 < n → logDerivCoeff g n = A n)
    (j : ℕ) :
    (j : ℝ) * coeff j g = ∑ n ∈ Ico 1 (j + 1), A n * coeff (j - n) g := by
  cases j with
  | zero => simp
  | succ j =>
    rw [Nat.cast_succ, coeff_succ_eq_sum_logDerivCoeff
      (by simpa only [coeff_zero_eq_constantCoeff_apply] using hc)]
    rw [sum_Ico_eq_sum_range]
    simp only [Nat.succ_sub_one, Nat.add_comm 1]
    apply sum_congr rfl
    intro i hi
    rw [hlog _ (by omega), Nat.succ_sub_succ_eq_sub]

theorem exact_head {P : ℤ[X]} (hP : NonReciprocalUnit P) (hsmall : SmallHouse P)
    (j : ℕ) (_hj : j ∈ Ico 1 (m P)) :
    (j : ℝ) * coeff j (scaledQuotient P) =
      ∑ n ∈ Icc 1 j, (Nine.trace P n / rho P ^ n - inverseTrace P n * rho P ^ n) *
        coeff (j - n) (scaledQuotient P) := by
  have h := scaledQuotient_jet hP hsmall
  have he : Ico 1 (j + 1) = Icc 1 j := by ext n; simp
  simpa only [he, div_eq_mul_inv] using
    head_recursion (h.2.1.trans_ne (Real.exp_pos _).ne') h.2.2 j

/-- At the first trace mismatch, isolate the term of degree (m). -/
theorem mismatch_identity {g : ℝ⟦X⟧} (hc : coeff 0 g ≠ 0) {m : ℕ}
    (hm : 0 < m) (H : ℕ → ℝ) (A : ℝ)
    (hlog : ∀ j ∈ Ico 1 (m + 1), logDerivCoeff g j =
      (if j = m then (m : ℝ) * A else 0) - (m : ℝ) * H j) :
    coeff 0 g * A = coeff m g + coeff 0 g * H m +
      ∑ i ∈ Ico 1 m, H i * coeff (m - i) g := by
  have h := Nine.mismatch_recurrence hc hm H A (fun i hi =>
    hlog (i + 1) (mem_Ico.mpr ⟨by omega, by have := mem_range.mp hi; omega⟩))
  have he : (∑ i ∈ Ico 1 m, H i * coeff (m - i) g) =
      ∑ i ∈ range (m - 1), H (i + 1) * coeff (m - 1 - i) g := by
    rw [sum_Ico_eq_sum_range]
    apply sum_congr rfl
    intro i _
    rw [Nat.add_comm 1, show m - (i + 1) = m - 1 - i by omega]
  rwa [he]

/-- Carlson's coefficient weight before interpolation. -/
def carlsonWeight (c x : ℝ) : ℝ :=
  if x < 1 / 2 then 1 else if x = 1 / 2 then (1 + |c|)⁻¹ else 0

/-- The penalty (P_σ), normalized so the sum of squares is divided by two. -/
def penalty (σ c x : ℝ) : ℝ := (1 - σ) + 2 * σ * carlsonWeight c x

theorem penalty_pos {σ c z : ℝ} (hσ : 0 ≤ σ) (hσ' : σ < 1) :
    0 < penalty σ c z := by
  have hw : 0 ≤ carlsonWeight c z := by
    unfold carlsonWeight
    split
    · exact zero_le_one
    · split <;> positivity
  unfold penalty
  linarith only [mul_nonneg (by positivity : 0 ≤ 2 * σ) hw, hσ']

private theorem sum_carlsonWeight {b : ℕ → ℝ} {m k : ℕ} (hm : 0 < m) (hk0 : 0 < k)
    (h : m = 2 * k ∨ m = 2 * k + 1) :
    (∑ j ∈ Ico 1 m, carlsonWeight (b 0) (NineWeighted.x m j) * b j ^ 2) =
      (∑ j ∈ Ico 1 k, b j ^ 2) +
      (if m = 2 * k then b k ^ 2 / (1 + |b 0|) else b k ^ 2) := by
  have hk : k < m := by omega
  have hmR : 0 < (m : ℝ) := by exact_mod_cast hm
  have hlt (j : ℕ) : NineWeighted.x m j < 1 / 2 ↔ 2 * j < m := by
    rw [NineWeighted.x, div_lt_iff₀ hmR]
    constructor
    · intro H
      exact_mod_cast (show (2 : ℝ) * (j : ℝ) < m by linarith only [H])
    · intro H
      have H' : (2 : ℝ) * (j : ℝ) < m := by exact_mod_cast H
      linarith only [H']
  have heq (j : ℕ) : NineWeighted.x m j = 1 / 2 ↔ 2 * j = m := by
    rw [NineWeighted.x, div_eq_iff hmR.ne']
    constructor
    · intro H
      exact_mod_cast (show (2 : ℝ) * (j : ℝ) = m by linarith only [H])
    · intro H
      have H' : (2 : ℝ) * (j : ℝ) = m := by exact_mod_cast H
      linarith only [H']
  have hweight (j : ℕ) :
      carlsonWeight (b 0) (NineWeighted.x m j) =
        if j < k then 1 else if j = k then
          (if m = 2 * k then (1 + |b 0|)⁻¹ else 1) else 0 := by
    unfold carlsonWeight
    simp only [hlt, heq]
    split_ifs <;> first | rfl | omega
  simp_rw [hweight]
  have hsubset : Ico 1 (k + 1) ⊆ Ico 1 m := by
    intro j hj
    exact mem_Ico.mpr ⟨(mem_Ico.mp hj).1, by have := (mem_Ico.mp hj).2; omega⟩
  rw [← sum_subset hsubset (by
    intro j hj hj'
    have hkj : k < j := by
      have := (mem_Ico.mp hj).1
      by_contra! hle
      exact hj' (mem_Ico.mpr ⟨by omega, by omega⟩)
    simp [hkj.not_gt, hkj.ne'])]
  rw [sum_Ico_succ_top (show 1 ≤ k by omega)]
  have he :
      (∑ j ∈ Ico 1 k, (if j < k then 1 else if j = k then
          (if m = 2 * k then (1 + |b 0|)⁻¹ else 1) else 0) * b j ^ 2) =
      ∑ j ∈ Ico 1 k, b j ^ 2 := by
    apply sum_congr rfl
    intro j hj
    simp [(mem_Ico.mp hj).2]
  rw [he]
  by_cases hm' : m = 2 * k <;> simp [hm', div_eq_mul_inv, mul_comm]

/-- Parseval and Carlson interpolated with weight (σ). -/
theorem interpolated_penalty {g : ℝ⟦X⟧} (hg : IsSchur g) {m : ℕ}
    (hm : 0 < m) {σ : ℝ} (hσ : 0 ≤ σ) (hσ' : σ ≤ 1) :
    |coeff m g| ≤ 1 - coeff 0 g ^ 2 -
      (∑ j ∈ Ico 1 m, penalty σ (coeff 0 g) (NineWeighted.x m j) * coeff j g ^ 2) / 2 := by
  let b := fun j => coeff j g
  have hp := Nine.head_penalty hg hm
  rw [← show (∑ j ∈ Ico 1 m, b j ^ 2) = ∑ j ∈ range (m - 1), b (j + 1) ^ 2 by
    rw [sum_Ico_eq_sum_range]; simp [Nat.add_comm 1]] at hp
  have hc : |b m| ≤ 1 - b 0 ^ 2 -
      ∑ j ∈ Ico 1 m, carlsonWeight (b 0) (NineWeighted.x m j) * b j ^ 2 := by
    let k := m / 2
    have hm' : m = 2 * k ∨ m = 2 * k + 1 := by dsimp [k]; omega
    by_cases hk0 : 0 < k
    swap
    · have h1 : m = 1 := by omega
      rw [h1]
      simpa only [Ico_self, sum_empty, sub_zero, b] using hg.abs_coeff_le_one_sub_sq (n := 1) le_rfl
    rw [sum_carlsonWeight hm hk0 hm']
    rcases hm' with he | ho
    · have hk : 0 < k := by omega
      have H := carlson_even_real hg hk
      change |b (2 * k)| ≤ 1 - (∑ j ∈ range k, b j ^ 2) - b k ^ 2 / (1 + |b 0|) at H
      rw [sum_range_eq_add_Ico _ (show 1 ≤ k by omega)] at H
      rw [ite_eq_left he, he]
      linarith only [H]
    · have H := carlson_odd_real hg k
      change |b (2 * k + 1)| ≤ 1 - ∑ j ∈ range (k + 1), b j ^ 2 at H
      rw [sum_range_succ] at H
      rw [sum_range_eq_add_Ico _ (show 1 ≤ k by omega)] at H
      rw [ite_eq_right (by omega), ho]
      linarith only [H]
  change |b m| ≤ 1 - b 0 ^ 2 - (∑ j ∈ Ico 1 m, penalty σ (b 0) (NineWeighted.x m j) * b j ^ 2) / 2
  simp only [penalty, add_mul, sum_add_distrib, mul_assoc, ← mul_sum]
  have hp' := mul_le_mul_of_nonneg_left hp (sub_nonneg.mpr hσ')
  have hc' := mul_le_mul_of_nonneg_left hc hσ
  linarith only [hp', hc']

theorem row_penalty_eq (r : Row) (x : ℝ) :
    penalty (r.carlson : ℝ) c x = r.penalty x := by
  unfold penalty Row.penalty carlsonWeight
  rw [abs_of_pos (show 0 < c from Real.exp_pos _)]
  rcases lt_trichotomy x (1 / 2) with hx | hx | hx
  · simp only [ite_eq_left hx, mul_one]
    ring
  · simp [hx, div_eq_mul_inv]
    ring
  · simp only [ite_eq_right hx.not_gt, ite_eq_right hx.ne', ite_eq_left hx, mul_zero, add_zero]

theorem head_penalty {r : Row} {g : ℝ⟦X⟧} {m : ℕ}
    (hr : HeadCertificate r) (hg : IsSchur g) (hc : coeff 0 g = c) (hm : 0 < m) :
    |coeff m g| ≤ 1 - c ^ 2 -
      (∑ j ∈ Ico 1 m, r.penalty (NineWeighted.x m j) * (coeff j g) ^ 2) / 2 := by
  have h := interpolated_penalty hg hm (σ := (r.carlson : ℝ))
    (by exact_mod_cast hr.carlson_nonneg)
    (by exact_mod_cast hr.carlson_lt.le)
  rw [hc] at h
  simpa only [row_penalty_eq] using h

theorem mismatch_log {P : ℤ[X]} (hP : NonReciprocalUnit P) (hsmall : SmallHouse P)
    {j : ℕ} (hj : j ∈ Ico 1 (m P + 1)) :
    logDerivCoeff (scaledQuotient P) j =
      (if j = m P then (m P : ℝ) * (Real.exp (v (u P)) * mismatch P) else 0) -
        (m P : ℝ) * Nine.h P (rho P) (m P) j := by
  have hm : 0 < (m P : ℝ) := by exact_mod_cast hP.one_le_firstIndex
  have hr := (scaledQuotient_jet hP hsmall).2.2 j (mem_Ico.mp hj).1
  have hv : rho P ^ m P = Real.exp (v (u P)) := by
    rw [rho, ← Real.exp_nat_mul, v, u]
    congr 1
    ring
  have he : (m P : ℝ) * Nine.h P (rho P) (m P) j =
      (rho P ^ j - (rho P ^ j)⁻¹) * Nine.trace P j := by
    unfold Nine.h
    field_simp [hm.ne']
  have hl : logDerivCoeff (scaledQuotient P) j =
      rho P ^ j * skewTrace P j - (m P : ℝ) * Nine.h P (rho P) (m P) j := by
    rw [hr, he, skew_eq_traces hP (mem_Ico.mp hj).1]
    ring
  rw [hl]
  congr 1
  by_cases hjm : j = m P
  · subst j
    simp only [eq_self, ite_true, mismatch, ← hv]
    field_simp [hm.ne']
  · have hjlt : j < m P := by have := (mem_Ico.mp hj).2; omega
    rw [ite_eq_right hjm, skewTrace_of_lt hP.one_le_firstIndex hjlt, mul_zero]

theorem exact_mismatch {P : ℤ[X]} (hP : NonReciprocalUnit P) (hsmall : SmallHouse P) :
    c * (Real.exp (v (u P)) * mismatch P) =
      coeff (m P) (scaledQuotient P) + c * Nine.h P (rho P) (m P) (m P) +
        ∑ i ∈ Ico 1 (m P), Nine.h P (rho P) (m P) i * coeff (m P - i) (scaledQuotient P) := by
  have hc := (quotient_contracts hP hsmall).2
  simpa only [hc] using mismatch_identity
    (hc.trans_ne (Real.exp_pos _).ne') hP.one_le_firstIndex
    (Nine.h P (rho P) (m P)) (Real.exp (v (u P)) * mismatch P)
    (fun _ hj => mismatch_log hP hsmall hj)

theorem abs_mismatch_ge_one {P : ℤ[X]} (hP : NonReciprocalUnit P) :
    1 ≤ |mismatch P| := by
  have hm : 0 < (m P : ℝ) := by exact_mod_cast hP.one_le_firstIndex
  rw [mismatch, abs_div, abs_of_pos hm, le_div_iff₀ hm, one_mul]
  exact firstIndex_le_abs_skewTrace hP.monic hP.unit hP.notReciprocal

#print axioms quotient_logJet
#print axioms quotient_contracts
#print axioms exact_head
#print axioms head_recursion
#print axioms mismatch_identity
#print axioms interpolated_penalty
#print axioms head_penalty
#print axioms mismatch_log
#print axioms exact_mismatch
#print axioms abs_mismatch_ge_one

end

end BoydClean.Below
