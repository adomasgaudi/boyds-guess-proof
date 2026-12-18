import GodelMonodromy.BoydClean.KFive.Unified.Convolution
import GodelMonodromy.BoydClean.Schur.Contraction

namespace BoydClean.Fifteen
open Finset PowerSeries
noncomputable section

def normSum (m : ℕ) (E : ℝ⟦X⟧) := ∑ i ∈ range (2*m+1), (coeff i E)^2

def test (m : ℕ) (σ : ℝ) : ℝ⟦X⟧ := 1 + C (2*σ)*X^m + C 0.4*X^(2*m)

theorem split_sum {m : ℕ} (hm : 1 ≤ m) (E : ℝ⟦X⟧) :
    normSum m E = (coeff 0 E)^2 + (coeff m E)^2 + (coeff (2*m) E)^2 +
      ∑ i ∈ rest m, (coeff i E)^2 := by
  have h : range (2*m) = insert 0 (band m) := by
    ext i; simp [band]; omega
  have h' : m ∈ band m := mem_Ico.mpr ⟨hm,by omega⟩
  rw [normSum, sum_range_succ, h, sum_insert (by simp [band]),
    ← add_sum_erase _ _ h', rest]
  ring

theorem lower {m : ℕ} (hm : 1 ≤ m) (E : ℝ⟦X⟧) :
    (coeff 0 E)^2 + (coeff m E)^2 + (coeff (2*m) E)^2 ≤ normSum m E := by
  rw [split_sum hm]
  exact le_add_of_nonneg_right (sum_nonneg fun _ _ => sq_nonneg _)

theorem test_coeff (m : ℕ) (σ : ℝ) (E : ℝ⟦X⟧) (n : ℕ) :
    coeff n (E * test m σ) = coeff n E +
      2*σ*(if m ≤ n then coeff (n-m) E else 0) +
      0.4*(if 2*m ≤ n then coeff (n-2*m) E else 0) := by
  rw [test, mul_add, mul_add, mul_one, map_add, map_add,
    show E * (C (2*σ)*X^m) = C (2*σ)*(E*X^m) by ring,
    show E * (C 0.4*X^(2*m)) = C 0.4*(E*X^(2*m)) by ring,
    coeff_C_mul, coeff_C_mul, coeff_mul_X_pow', coeff_mul_X_pow']

theorem test_main {m : ℕ} (hm : 1 ≤ m) (σ : ℝ) (E : ℝ⟦X⟧) :
    coeff 0 (E * test m σ) = coeff 0 E ∧
    coeff m (E * test m σ) = coeff m E + 2*σ*coeff 0 E ∧
    coeff (2*m) (E * test m σ) =
      coeff (2*m) E + 2*σ*coeff m E + 0.4*coeff 0 E := by
  simp [test_coeff, show m ≠ 0 by omega, show ¬ 2*m ≤ m by omega,
    show m ≤ 2*m by omega, show 2*m-m=m by omega]

private theorem split_rest (m : ℕ) (f : ℕ → ℝ) :
    (∑ i ∈ rest m, f i) = ∑ i ∈ Ico 1 m, (f i + f (i+m)) := by
  have he : rest m = Ico 1 m ∪ Ico (1+m) (m+m) := by
    ext i; simp [rest, band]; omega
  have hd : Disjoint (Ico 1 m) (Ico (1+m) (m+m)) := by
    rw [disjoint_left]; simp; omega
  rw [he, sum_union hd, sum_add_distrib, sum_Ico_add' f]

theorem off_test {m : ℕ} (hm : 1 ≤ m ∧ m ≤ 5)
    {σ : ℝ} (hσ : |σ| = 1) (E : ℝ⟦X⟧) :
    (∑ i ∈ rest m, (coeff i (E * test m σ))^2) ≤
      7.2 * ∑ i ∈ rest m, weight m (fun i => coeff i E) i := by
  rw [split_rest, split_rest, mul_sum]
  apply sum_le_sum
  intro i hi
  obtain ⟨hl,hu⟩ := mem_Ico.mp hi
  simp only [test_coeff, ite_eq_right (by omega : ¬ m ≤ i), ite_eq_right (by omega : ¬ 2*m ≤ i),
    ite_eq_left (by omega : m ≤ i+m), ite_eq_right (by omega : ¬ 2*m ≤ i+m),
    Nat.add_sub_cancel, mul_zero, add_zero]
  have h : (2*σ*coeff i E)^2 = 4*(coeff i E)^2 := by
    rw [mul_pow, mul_pow, ← sq_abs σ, hσ]; ring
  have ht := sq_nonneg (coeff (i+m) E - 2*σ*coeff i E)
  rw [sub_sq, h] at ht
  rw [add_sq, h]
  have h₁ : 9*(coeff i E)^2 ≤ 7.2 * weight m (fun i => coeff i E) i := by
    unfold weight
    have hi' : (0 : ℝ) < i := by exact_mod_cast (show 0 < i from hl)
    have h' : 5*(i : ℝ) ≤ 4*m := by exact_mod_cast (show 5*i ≤ 4*m by omega)
    field_simp
    linarith only [mul_le_mul_of_nonneg_right h' (sq_nonneg (coeff i E))]
  have h₂ : 2*(coeff (i+m) E)^2 ≤ 7.2 * weight m (fun i => coeff i E) (i+m) := by
    unfold weight
    have hi' : (0 : ℝ) < ((i+m : ℕ) : ℝ) := by exact_mod_cast (show 0 < i+m by omega)
    have h' : ((i+m : ℕ) : ℝ) ≤ 2*m := by exact_mod_cast (show i+m ≤ 2*m by omega)
    field_simp
    linarith only [mul_le_mul_of_nonneg_right h' (sq_nonneg (coeff (i+m) E)),
      mul_nonneg (Nat.cast_nonneg (α := ℝ) m) (sq_nonneg (coeff (i+m) E))]
  linarith only [h₁,h₂,ht]

end
end BoydClean.Fifteen

namespace BoydClean.Fifteen
open Finset PowerSeries

/-- The two Schur test inputs, with the same correction factor. -/
theorem inputs {m : ℕ} (hm : 1 ≤ m ∧ m ≤ 5) {E : ℝ⟦X⟧} {a : ℕ → ℝ}
    (he : coeff 0 E = 1) (hl : ∀ i : ℕ, 1 ≤ i → logDerivCoeff E i = i * a i)
    {s : ℝ} (hs : s ≤ 0.051)
    (h : ∑ i ∈ Icc 1 (2*m), weight m a i ≤ s) :
    normSum m E ≤ 1.283 ∧
    ∀ σ : ℝ, |σ| = 1 → normSum m (E * test m σ) ≤ 5.76 + 22*s := by
  let e (i : ℕ) := coeff i E
  have hp : 1 ≤ m := by omega
  have hm' : (m : ℝ) ≠ 0 := by exact_mod_cast (show m ≠ 0 by omega)
  have hr : ∀ n : ℕ, 1 ≤ n → e n - a n =
      ∑ j ∈ Ico 1 n, (j : ℝ) / n * a j * e (n-j) := recurrence he hl
  have hband : ∑ i ∈ band m, weight m a i ≤ 0.051 := by
    refine le_trans (sum_le_sum_of_subset_of_nonneg ?_ (fun i _ _ => weight_pos m a i)) (h.trans hs)
    intro i hi
    have := mem_Ico.mp hi
    exact mem_Icc.mpr ⟨this.1,this.2.le⟩
  have hsum : a m ^ 2 + a (2*m)^2 / 2 + ∑ i ∈ rest m, weight m a i ≤ s := by
    have hi : Icc 1 (2*m) = insert (2*m) (band m) := by ext; simp [band]; omega
    have hm₁ : m ∈ band m := mem_Ico.mpr ⟨hp,by omega⟩
    rw [hi, sum_insert (by simp [band]), ← add_sum_erase _ _ hm₁] at h
    have em : weight m a m = a m ^ 2 := by simp [weight,hm']
    have em₂ : weight m a (2*m) = a (2*m)^2/2 := by
      unfold weight; push_cast; field_simp
    rw [em,em₂] at h
    unfold rest
    linarith
  obtain ⟨hf,hg⟩ := energies hm hr hband
  obtain ⟨h₁,h₂⟩ := endpoints hm hr hband
  have ht : 0 ≤ ∑ i ∈ rest m, weight m a i := sum_nonneg fun i _ => weight_pos _ _ _
  constructor
  · have hy : |a (2*m)| ≤ 0.32 := by nlinarith [sq_abs (a (2*m)), sq_nonneg (a m)]
    have hev : |e (2*m)| ≤ 0.365 := by
      have hh := abs_add_le (e (2*m) - a (2*m)) (a (2*m))
      rw [sub_add_cancel] at hh
      linarith
    have hev' := pow_le_pow_left₀ (abs_nonneg _) hev 2
    rw [sq_abs] at hev'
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
    unfold e at hev'
    linarith only [hb,hf,hev']
  intro σ hσ
  obtain ⟨h₀,h₃,h₄⟩ := test_main hp σ E
  rw [split_sum hp, h₀, h₃, h₄, he, one_pow, mul_one, mul_one]
  have hcost := test_cost hσ ht (hsum.trans hs) h₁ h₂
  have hoff := off_test hm hσ E
  unfold e at hcost hg
  linarith only [hcost,hoff,hg,hsum]

end BoydClean.Fifteen
