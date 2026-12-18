import GodelMonodromy.BoydClean.KFive.Unified.Scalar
import Mathlib.Algebra.BigOperators.Group.Finset.Sigma

namespace BoydClean.Fifteen
open Finset
noncomputable section

def band (m : ℕ) := Ico 1 (2*m)
def rest (m : ℕ) := (band m).erase m

/-- Inject (n,j) into (j,n-j) and complete the triangle to a rectangle. -/
private theorem triangle {m : ℕ} {s : Finset ℕ} (hs : s ⊆ band m)
    {u v : ℕ → ℝ} (hu : ∀ i, 0 ≤ u i) (hv : ∀ i, 0 ≤ v i) :
    ∑ n ∈ s, ∑ j ∈ Ico 1 n, u j * v (n-j) ≤
      (∑ j ∈ band m, u j)*(∑ j ∈ band m, v j) := by
  rw [sum_sigma', sum_mul_sum, ← sum_product']
  apply sum_le_sum_of_injOn (fun p : Σ _ : ℕ, ℕ => (p.2, p.1-p.2))
  · rintro ⟨i,j⟩ h₁ ⟨k,l⟩ h₂ h
    simp only [mem_coe, mem_sigma, mem_Ico, Prod.mk.injEq] at h₁ h₂ h
    obtain ⟨rfl,rfl⟩ : i = k ∧ j = l := by omega
    rfl
  · intro p hp
    obtain ⟨⟨i,j⟩,h,rfl⟩ := mem_image.mp hp
    obtain ⟨hi,hj⟩ := mem_sigma.mp h
    have hi' := mem_Ico.mp (hs hi)
    have hj' := mem_Ico.mp hj
    change 1 ≤ i ∧ i < 2*m at hi'
    change 1 ≤ j ∧ j < i at hj'
    change (j,i-j) ∈ band m ×ˢ band m
    simp only [mem_product, band, mem_Ico]
    omega
  · intro i _
    exact le_rfl
  · intro p _ _
    exact mul_nonneg (hu _) (hv _)

theorem energies {m : ℕ} (hm : 1 ≤ m ∧ m ≤ 5) {a e : ℕ → ℝ}
    (hr : ∀ n : ℕ, 1 ≤ n → e n - a n =
      ∑ j ∈ Ico 1 n, (j : ℝ) / n * a j * e (n-j))
    (h : ∑ i ∈ band m, weight m a i ≤ 0.051) :
    (∑ i ∈ band m, weight m e i) ≤ 0.083 ∧
    (∑ i ∈ rest m, weight m e i) ≤ 2.12 * ∑ i ∈ rest m, weight m a i := by
  let u := weight m a
  let v := weight m e
  have hu : ∀ i, 0 ≤ u i := weight_pos _ _
  have hv : ∀ i, 0 ≤ v i := weight_pos _ _
  have base (s : Finset ℕ) (hs : s ⊆ band m) :
      ∑ i ∈ s, v i ≤ 1.25 * ∑ i ∈ s, u i +
        4.5 * ∑ n ∈ s, ∑ j ∈ Ico 1 n, u j * v (n-j) := by
    rw [mul_sum, mul_sum, ← sum_add_distrib]
    apply sum_le_sum
    intro n hn
    obtain ⟨hl,hh⟩ := mem_Ico.mp (hs hn)
    exact step hm hl hh (hr n hl)
  refine budgets h (sum_nonneg fun i _ => hu i) (sum_nonneg fun i _ => hv i)
    (sum_nonneg fun i _ => hv i) ?_ ?_
  · have hb := base _ (Subset.refl (band m))
    have ht := triangle (Subset.refl (band m)) hu hv
    change (∑ i ∈ band m, v i) ≤ 1.25 * ∑ i ∈ band m, u i +
      4.5 * (∑ i ∈ band m, u i) * ∑ i ∈ band m, v i
    linarith only [hb,ht]
  have sub : rest m ⊆ band m := erase_subset _ _
  apply (base _ sub).trans
  refine add_le_add le_rfl (mul_le_mul_of_nonneg_left ?_ (by norm_num))
  let skipAt := fun (f : ℕ → ℝ) i => if i ≠ m then f i else (0 : ℝ)
  have om (f : ℕ → ℝ) : ∑ i ∈ band m, skipAt f i = ∑ i ∈ rest m, f i := by
    unfold skipAt
    rw [← sum_filter]
    congr 1
    ext i
    simp [rest, and_comm]
  have ho (f : ℕ → ℝ) (hf : ∀ i, 0 ≤ f i) (i : ℕ) : 0 ≤ skipAt f i := by
    unfold skipAt; split <;> simp [hf]
  have h₁ := triangle sub hu (ho v hv)
  have h₂ := triangle sub (ho u hu) hv
  rw [om] at h₁ h₂
  apply le_trans _ (add_le_add h₁ h₂)
  rw [← sum_add_distrib]
  apply sum_le_sum
  intro n hn
  rw [← sum_add_distrib]
  apply sum_le_sum
  intro j hj
  have hn' := mem_Ico.mp (sub hn)
  have hj' := mem_Ico.mp hj
  have hp := mul_nonneg (hu j) (hv (n-j))
  unfold skipAt
  split_ifs <;> first | omega | linarith only [hp]

end
end BoydClean.Fifteen

namespace BoydClean.Fifteen
open Finset

private theorem product_bound {m n j k c : ℝ} (hm : 0 < m) (hn : 0 < n)
    (hj : 0 < j) (hk : 0 < k) (hc : 0 ≤ c)
    (h : j^3*k ≤ c^2*n^2*m^2) (x y : ℝ) :
    |j/n*x*y| ≤ c/2 * (m/j*x^2 + m/k*y^2) := by
  have hh : (j/n*x*y)^2 ≤ c^2 * (m/j*x^2) * (m/k*y^2) := by
    field_simp
    linarith only [mul_le_mul_of_nonneg_right h (by positivity : 0 ≤ x^2*y^2)]
  apply le_of_sq_le_sq _ (by positivity)
  rw [sq_abs]
  nlinarith only [hh,sq_nonneg (c * (m/j*x^2 - m/k*y^2))]

private theorem at_index {m n : ℕ} {a e : ℕ → ℝ} {c : ℝ}
    (hm : 0 < m) (hn : 1 ≤ n) (hc : 0 ≤ c)
    (hb : ∀ j ∈ Ico 1 n, (j : ℝ)^3 * (↑(n-j) : ℝ) ≤ c^2*n^2*m^2)
    (h : e n - a n = ∑ j ∈ Ico 1 n, (j : ℝ) / n * a j * e (n-j)) :
    |e n - a n| ≤ c/2 * ((∑ i ∈ Ico 1 n, weight m a i) + ∑ i ∈ Ico 1 n, weight m e i) := by
  have rev : (∑ i ∈ Ico 1 n, weight m e (n-i)) = ∑ i ∈ Ico 1 n, weight m e i := by
    rw [sum_Ico_reflect (weight m e) 1 (Nat.le_succ n),
      show n + 1 - n = 1 by omega, Nat.add_sub_cancel]
  rw [h, ← rev, ← sum_add_distrib, mul_sum]
  refine (abs_sum_le_sum_abs _ _).trans (sum_le_sum ?_)
  intro j hj
  have hj' := mem_Ico.mp hj
  exact product_bound (by positivity) (by exact_mod_cast (show 0 < n from hn))
    (by exact_mod_cast (show 0 < j from hj'.1)) (by exact_mod_cast Nat.sub_pos_of_lt hj'.2)
    hc (hb j hj) (a j) (e (n-j))

theorem endpoints {m : ℕ} (hm : 1 ≤ m ∧ m ≤ 5) {a e : ℕ → ℝ}
    (hr : ∀ n : ℕ, 1 ≤ n → e n - a n =
      ∑ j ∈ Ico 1 n, (j : ℝ) / n * a j * e (n-j))
    (h : ∑ i ∈ band m, weight m a i ≤ 0.051) :
    |e m - a m| ≤ 0.52 * ∑ i ∈ rest m, weight m a i ∧
    |e (2*m) - a (2*m)| ≤ 0.045 := by
  have hp : 0 < m := by omega
  obtain ⟨hf,hg⟩ := energies hm hr h
  have sub : Ico 1 m ⊆ rest m := by
    intro i hi
    simp only [mem_Ico] at hi
    simp only [rest, band, mem_erase, mem_Ico]
    omega
  have le (f : ℕ → ℝ) : ∑ i ∈ Ico 1 m, weight m f i ≤ ∑ i ∈ rest m, weight m f i :=
    sum_le_sum_of_subset_of_nonneg sub (fun i _ _ => weight_pos _ _ _)
  constructor
  · have hb : ∀ j ∈ Ico 1 m, (j : ℝ)^3 * (↑(m-j) : ℝ) ≤ (0.325:ℝ)^2*m^2*m^2 := by
      intro j hj
      obtain ⟨hl,hu⟩ := mem_Ico.mp hj
      obtain ⟨hm1,hm5⟩ := hm; interval_cases m <;> interval_cases j <;> norm_num
    have := at_index hp hp (by norm_num) hb (hr _ hp)
    linarith only [this, le a, le e, hg, sum_nonneg (s := rest m)
      (fun i _ => weight_pos m a i)]
  have hn : 1 ≤ 2*m := by omega
  have hb : ∀ j ∈ Ico 1 (2*m), (j : ℝ)^3 * (↑(2*m-j) : ℝ) ≤
      (0.65:ℝ)^2*((2*m : ℕ) : ℝ)^2*m^2 := by
    intro j hj
    obtain ⟨hl,hu⟩ := mem_Ico.mp hj
    obtain ⟨hm1,hm5⟩ := hm; interval_cases m <;> norm_num at hu <;> interval_cases j <;> norm_num
  have := at_index hp hn (by norm_num) hb (hr _ hn)
  unfold band at hf h
  linarith only [this,h,hf]

end BoydClean.Fifteen
