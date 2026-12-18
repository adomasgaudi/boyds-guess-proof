import GodelMonodromy.BoydClean.KFour.Twelve.Convolution
import GodelMonodromy.BoydClean.KFive.Unified.Tests

namespace BoydClean.Twelve
open Finset PowerSeries Fifteen
noncomputable section

def test (m : ℕ) (σ : ℝ) : ℝ⟦X⟧ := 1 + C (2*σ)*X^m + C 0.5*X^(2*m)

theorem test_coeff (m : ℕ) (σ : ℝ) (E : ℝ⟦X⟧) (n : ℕ) :
    coeff n (E * test m σ) = coeff n E +
      2*σ*(if m ≤ n then coeff (n-m) E else 0) +
      0.5*(if 2*m ≤ n then coeff (n-2*m) E else 0) := by
  rw [test, mul_add, mul_add, mul_one, map_add, map_add,
    show E * (C (2*σ)*X^m) = C (2*σ)*(E*X^m) by ring,
    show E * (C 0.5*X^(2*m)) = C 0.5*(E*X^(2*m)) by ring,
    coeff_C_mul, coeff_C_mul, coeff_mul_X_pow', coeff_mul_X_pow']

theorem test_main {m : ℕ} (hm : 1 ≤ m) (σ : ℝ) (E : ℝ⟦X⟧) :
    coeff 0 (E * test m σ) = coeff 0 E ∧
    coeff m (E * test m σ) = coeff m E + 2*σ*coeff 0 E ∧
    coeff (2*m) (E * test m σ) =
      coeff (2*m) E + 2*σ*coeff m E + 0.5*coeff 0 E := by
  simp [test_coeff, show m ≠ 0 by omega, show ¬ 2*m ≤ m by omega,
    show m ≤ 2*m by omega, show 2*m-m=m by omega]

private theorem split_rest (m : ℕ) (f : ℕ → ℝ) :
    (∑ i ∈ rest m, f i) = ∑ i ∈ Ico 1 m, (f i + f (i+m)) := by
  have he : rest m = Ico 1 m ∪ Ico (1+m) (m+m) := by
    ext i; simp [rest, band]; omega
  have hd : Disjoint (Ico 1 m) (Ico (1+m) (m+m)) := by
    rw [disjoint_left]; simp; omega
  rw [he, sum_union hd, sum_add_distrib, sum_Ico_add' f]

theorem off_test {m : ℕ} (hm : m = 4)
    {σ : ℝ} (hσ : |σ| = 1) (E : ℝ⟦X⟧) :
    (∑ i ∈ rest m, (coeff i (E * test m σ))^2) ≤
      5.25 * ∑ i ∈ rest m, weight m (fun i => coeff i E) i := by
  rw [split_rest, split_rest, mul_sum]
  apply sum_le_sum
  intro i hi
  obtain ⟨hl,hu⟩ := mem_Ico.mp hi
  simp only [test_coeff, ite_eq_right (by omega : ¬ m ≤ i), ite_eq_right (by omega : ¬ 2*m ≤ i),
    ite_eq_left (by omega : m ≤ i+m), ite_eq_right (by omega : ¬ 2*m ≤ i+m),
    Nat.add_sub_cancel, mul_zero, add_zero]
  have h : (2*σ*coeff i E)^2 = 4*(coeff i E)^2 := by
    rw [mul_pow, mul_pow, ← sq_abs σ, hσ]; ring
  have ht := sq_nonneg (2*coeff (i+m) E - 2*σ*coeff i E)
  rw [sub_sq, h] at ht
  rw [add_sq, h]
  have h₁ : 7*(coeff i E)^2 ≤ 5.25 * weight m (fun i => coeff i E) i := by
    unfold weight
    have hi' : (0 : ℝ) < i := by exact_mod_cast (show 0 < i from hl)
    have h' : 4*(i : ℝ) ≤ 3*m := by exact_mod_cast (show 4*i ≤ 3*m by omega)
    field_simp
    linarith only [mul_le_mul_of_nonneg_right h' (sq_nonneg (coeff i E))]
  have h₂ : 3*(coeff (i+m) E)^2 ≤ 5.25 * weight m (fun i => coeff i E) (i+m) := by
    unfold weight
    have hi' : (0 : ℝ) < ((i+m : ℕ) : ℝ) := by exact_mod_cast (show 0 < i+m by omega)
    have h' : 4*((i+m : ℕ) : ℝ) ≤ 7*m := by exact_mod_cast (show 4*(i+m) ≤ 7*m by omega)
    field_simp
    linarith only [mul_le_mul_of_nonneg_right h' (sq_nonneg (coeff (i+m) E)),
      mul_nonneg (Nat.cast_nonneg (α := ℝ) m) (sq_nonneg (coeff (i+m) E))]
  linarith only [h₁,h₂,ht]

end
end BoydClean.Twelve

namespace BoydClean.Twelve
open Finset PowerSeries Fifteen

/-- The two Schur test inputs, with the same correction factor. -/
theorem inputs {m : ℕ} (hm : m = 4) {E : ℝ⟦X⟧} {a : ℕ → ℝ}
    (he : coeff 0 E = 1) (hl : ∀ i : ℕ, 1 ≤ i → logDerivCoeff E i = i * a i)
    {s : ℝ} (hs : s ≤ 0.0675)
    (h : ∑ i ∈ Icc 1 (2*m), (if i = m then 1.15 else 1 : ℝ) * weight m a i ≤ s) :
    normSum m E ≤ 1.283 ∧
    ∀ σ : ℝ, |σ| = 1 → normSum m (E * test m σ) ≤ 5.96 + 18.5*s := by
  let e (i : ℕ) := coeff i E
  have hp : 1 ≤ m := by omega
  have hm' : (m : ℝ) ≠ 0 := by exact_mod_cast (show m ≠ 0 by omega)
  have hr : ∀ n : ℕ, 1 ≤ n → e n - a n =
      ∑ j ∈ Ico 1 n, (j : ℝ) / n * a j * e (n-j) := recurrence he hl
  have hi : Icc 1 (2*m) = insert (2*m) (band m) := by ext; simp [band]; omega
  have hm₁ : m ∈ band m := mem_Ico.mpr ⟨hp,by omega⟩
  have em : weight m a m = a m ^ 2 := by simp [weight,hm']
  have em₂ : weight m a (2*m) = a (2*m)^2/2 := by
    unfold weight; push_cast; field_simp
  have hsum : 1.15*a m ^ 2 + a (2*m)^2 / 2 + ∑ i ∈ rest m, weight m a i ≤ s := by
    rw [hi, sum_insert (by simp [band]), ← add_sum_erase _ _ hm₁] at h
    have eq : ∑ i ∈ (band m).erase m, (if i = m then 1.15 else 1 : ℝ) * weight m a i =
        ∑ i ∈ rest m, weight m a i := by
      refine sum_congr rfl fun i hi' => ?_
      rw [ite_eq_right (mem_erase.mp hi').1, one_mul]
    rw [eq, ite_eq_right (by omega : 2*m ≠ m), one_mul, ite_eq_left (rfl : m = m), em, em₂] at h
    linarith only [h]
  have hband : (∑ i ∈ band m, weight m a i) + a (2*m)^2 / 2 ≤ 0.0675 := by
    rw [← add_sum_erase _ _ hm₁, em]
    unfold rest at hsum
    linarith only [hsum,hs,sq_nonneg (a m)]
  have hb₀ : ∑ i ∈ band m, weight m a i ≤ 0.0675 := by
    linarith only [hband,sq_nonneg (a (2*m))]
  have ht : 0 ≤ ∑ i ∈ rest m, weight m a i := sum_nonneg fun i _ => weight_pos _ _ _
  obtain ⟨hf,hg⟩ := energies hm hr hb₀
  obtain ⟨h₁,h₂⟩ := endpoints hm hr hb₀ (by linarith only [hsum,hs,ht,sq_nonneg (a (2*m))])
  constructor
  · have hev : |e (2*m)| ≤ |a (2*m)| + 0.1 := by
      have hh := abs_add_le (e (2*m) - a (2*m)) (a (2*m))
      rw [sub_add_cancel] at hh
      linarith only [hh,h₂,hsum,hs,sq_nonneg (a m),sq_nonneg (a (2*m))]
    have hev' := pow_le_pow_left₀ (abs_nonneg _) hev 2
    rw [sq_abs] at hev'
    have hsq : e (2*m)^2 ≤ 4/3*a (2*m)^2 + 0.04 := by
      nlinarith only [hev',sq_abs (a (2*m)),sq_nonneg (|a (2*m)|-0.3)]
    have hb : ∑ i ∈ band m, (coeff i E)^2 ≤ 1.8 * ∑ i ∈ band m, weight m e i := by
      rw [mul_sum]
      apply sum_le_sum
      intro i hi
      obtain ⟨hi',hu⟩ := mem_Ico.mp hi
      have hl' : 0 < (i : ℝ) := by exact_mod_cast (show 0 < i from hi')
      have hu' : 5 * (i : ℝ) ≤ 9 * m := by exact_mod_cast (show 5*i ≤ 9*m by omega)
      unfold weight e
      field_simp
      linarith only [mul_le_mul_of_nonneg_right hu' (sq_nonneg (coeff i E))]
    have hi : range (2*m) = insert 0 (band m) := by ext; simp [band]; omega
    rw [normSum, sum_range_succ, hi, sum_insert (by simp [band]), he]
    unfold e at hsq
    linarith only [hb,hf,hband,hsq,sq_nonneg (a (2*m))]
  intro σ hσ
  obtain ⟨h₀,h₃,h₄⟩ := test_main hp σ E
  rw [split_sum hp, h₀, h₃, h₄, he, one_pow, mul_one, mul_one]
  have hcost := test_cost hσ ht (hsum.trans hs) h₁ h₂
  have hoff := off_test hm hσ E
  unfold e at hcost hg
  linarith only [hcost,hoff,hg,hsum]

end BoydClean.Twelve

