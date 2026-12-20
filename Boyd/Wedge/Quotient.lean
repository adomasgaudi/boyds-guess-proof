import Boyd.Wedge.Carlson
import Boyd.Wedge.Interfaces

namespace BoydClean.Below

open Finset PowerSeries
open scoped Polynomial PowerSeries

noncomputable section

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

def carlsonWeight (c x : ℝ) : ℝ :=
  if x < 1 / 2 then 1 else if x = 1 / 2 then (1 + |c|)⁻¹ else 0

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

theorem exists_quotient {P : ℤ[X]} (hP : NonReciprocalUnit P) (hsmall : SmallHouse P) :
    ∃ g : ℝ⟦X⟧, IsSchur g ∧ coeff 0 g = c ∧ ∀ j ∈ Ico 1 (m P + 1), logDerivCoeff g j =
      (if j = m P then (m P : ℝ) * (Real.exp (v (u P)) * mismatch P) else 0) -
        (m P : ℝ) * Nine.h P (rho P) (m P) j := by
  have hm : 0 < (m P : ℝ) := by exact_mod_cast hP.one_le_firstIndex
  have hd : (0 : ℝ) < d P := by exact_mod_cast hP.admissible.natDegree_pos
  obtain ⟨g, hg, hc, hlog⟩ := Nine.scaled_closed hP
    (Real.one_lt_exp_iff.mpr (div_pos (by norm_num [C, BoydNine.C]) hd)) hsmall
  refine ⟨g, hg, by rw [hc, ← Real.exp_nat_mul, mul_div_cancel₀ _ hd.ne', c, Real.exp_neg],
    fun j hj => ?_⟩
  rw [hlog j (mem_Ico.mp hj).1, show (m P : ℝ) * Nine.h P (rho P) (m P) j =
    (rho P ^ j - (rho P ^ j)⁻¹) * Nine.trace P j by unfold Nine.h; field_simp]
  congr 1
  by_cases hjm : j = m P
  · subst j
    simp only [ite_true, mismatch, v, u, ← Real.exp_nat_mul]
    rw [show C * ((m P : ℝ) / d P) = (m P : ℝ) * (C / d P) by ring]
    field_simp
  · have := (mem_Ico.mp hj).2
    rw [ite_eq_right hjm, skewTrace_of_lt hP.one_le_firstIndex (show j < m P by omega), mul_zero]

theorem abs_mismatch_ge_one {P : ℤ[X]} (hP : NonReciprocalUnit P) :
    1 ≤ |mismatch P| := by
  have hm : 0 < (m P : ℝ) := by exact_mod_cast hP.one_le_firstIndex
  rw [mismatch, abs_div, abs_of_pos hm, le_div_iff₀ hm, one_mul]
  exact firstIndex_le_abs_skewTrace hP.monic hP.unit hP.notReciprocal

end

end BoydClean.Below
