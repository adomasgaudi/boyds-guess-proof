import Mathlib.Analysis.Complex.Basic
import Mathlib.Algebra.BigOperators.Fin
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.NormNum

namespace BoydEngine.Toeplitz

open Complex Finset

def nd (i j : ℕ) : ℕ := (i - j) + (j - i)

lemma nd_comm (i j : ℕ) : nd i j = nd j i := by unfold nd; omega

def TF (c : ℕ → ℝ) {M : ℕ} (x y : Fin M → ℝ) : ℝ := ∑ i, ∑ j, x i * y j * c (nd i j)

def Bf (w : ℂ) : (m : ℕ) → (Fin m → ℝ) → ℂ
  | 0, _ => 0
  | m + 1, U => (U 0 : ℂ) + w * Bf w m (Fin.tail U)

def Kf (w : ℂ) : (m : ℕ) → (Fin m → ℝ) → ℝ
  | 0, _ => 0
  | m + 1, U => normSq (Bf w m (Fin.tail U)) + Kf w m (Fin.tail U)

def Pf (c : ℕ → ℝ) : (m : ℕ) → (Fin m → ℝ) → ℕ → ℝ
  | 0, _, _ => 0
  | m + 1, V, k => V 0 * c k + Pf c m (Fin.tail V) (k + 1)

def Gf (c : ℕ → ℝ) : (m : ℕ) → (Fin m → ℝ) → ℝ
  | 0, _ => 0
  | m + 1, U => c 0 * U 0 ^ 2 + 2 * U 0 * Pf c m (Fin.tail U) 1 + Gf c m (Fin.tail U)

lemma Kf_nonneg (w : ℂ) : ∀ (m : ℕ) (U : Fin m → ℝ), 0 ≤ Kf w m U
  | 0, _ => le_refl _
  | m + 1, U => by simp only [Kf]; exact add_nonneg (normSq_nonneg _) (Kf_nonneg w m _)

lemma Pf_pow (w : ℂ) : ∀ (m : ℕ) (V : Fin m → ℝ) (k : ℕ), Pf (fun n => (w ^ n).re) m V k = (w ^ k * Bf w m V).re
  | 0, _, k => by simp [Pf, Bf]
  | m + 1, V, k => by
    simp only [Pf, Bf, Pf_pow w m _ (k + 1), pow_succ, mul_add, add_re, mul_assoc]
    rw [mul_comm (w ^ k) (V 0 : ℂ)]
    simp

lemma Gf_pow (w : ℂ) : ∀ (m : ℕ) (U : Fin m → ℝ),
    Gf (fun n => (w ^ n).re) m U = normSq (Bf w m U) + (1 - normSq w) * Kf w m U
  | 0, _ => by simp [Gf, Bf, Kf]
  | m + 1, U => by
    simp only [Gf, Kf, Bf, Gf_pow w m, Pf_pow w m _ 1, pow_zero, one_re, pow_one]
    have h1 : normSq ((U 0 : ℂ) + w * Bf w m (Fin.tail U))
        = U 0 ^ 2 + 2 * U 0 * (w * Bf w m (Fin.tail U)).re + normSq w * normSq (Bf w m (Fin.tail U)) := by
      rw [normSq_add, normSq_ofReal, normSq_mul]
      simp [mul_re, conj_re, conj_im, ofReal_re, ofReal_im]
      ring
    rw [h1]; ring

lemma Gf_pow_nonneg (w : ℂ) (hw : normSq w ≤ 1) (m : ℕ) (U : Fin m → ℝ) : 0 ≤ Gf (fun n => (w ^ n).re) m U := by
  rw [Gf_pow]
  exact add_nonneg (normSq_nonneg _) (mul_nonneg (by linarith) (Kf_nonneg w m U))

lemma Pf_sum {ι : Type*} (s : Finset ι) (f : ι → ℕ → ℝ) :
    ∀ (m : ℕ) (V : Fin m → ℝ) (k : ℕ), Pf (fun n => ∑ r ∈ s, f r n) m V k = ∑ r ∈ s, Pf (f r) m V k
  | 0, _, k => by simp [Pf]
  | m + 1, V, k => by simp only [Pf, Pf_sum s f m _ (k + 1), mul_sum, sum_add_distrib]

lemma Gf_sum {ι : Type*} (s : Finset ι) (f : ι → ℕ → ℝ) :
    ∀ (m : ℕ) (U : Fin m → ℝ), Gf (fun n => ∑ r ∈ s, f r n) m U = ∑ r ∈ s, Gf (f r) m U
  | 0, _ => by simp [Gf]
  | m + 1, U => by
    simp only [Gf, Gf_sum s f m, Pf_sum s f m _ 1, sum_mul, mul_sum, sum_add_distrib]

lemma Pf_eq_sum (c : ℕ → ℝ) : ∀ (m : ℕ) (V : Fin m → ℝ) (k : ℕ), Pf c m V k = ∑ j : Fin m, V j * c (j + k)
  | 0, _, k => by simp [Pf]
  | m + 1, V, k => by
    rw [Pf, Pf_eq_sum c m _ (k + 1), Fin.sum_univ_succ]
    simp only [Fin.tail, Fin.val_zero, zero_add, Fin.val_succ]
    congr 1; apply sum_congr rfl; intro j _
    rw [show (j : ℕ) + 1 + k = j + (k + 1) by omega]

lemma Gf_eq_TF (c : ℕ → ℝ) : ∀ (m : ℕ) (U : Fin m → ℝ), Gf c m U = TF c U U
  | 0, _ => by simp [Gf, TF]
  | m + 1, U => by
    rw [Gf, Gf_eq_TF c m, Pf_eq_sum c m _ 1]
    simp only [TF, Fin.sum_univ_succ, Fin.tail, Fin.val_zero, Fin.val_succ]
    have hd0 : nd 0 0 = 0 := by simp [nd]
    have hdl : ∀ j : ℕ, nd 0 (j + 1) = j + 1 := by intro j; unfold nd; omega
    have hdr : ∀ i : ℕ, nd (i + 1) 0 = i + 1 := by intro i; unfold nd; omega
    have hdd : ∀ i j : ℕ, nd (i + 1) (j + 1) = nd i j := by intro i j; unfold nd; omega
    simp only [hd0, hdl, hdr, hdd, sum_add_distrib]
    have e1 : (∑ j : Fin m, U 0 * U j.succ * c (↑j + 1)) = U 0 * ∑ j : Fin m, U j.succ * c (↑j + 1) := by
      rw [mul_sum]; apply sum_congr rfl; intro j _; ring
    have e2 : (∑ j : Fin m, U j.succ * U 0 * c (↑j + 1)) = U 0 * ∑ j : Fin m, U j.succ * c (↑j + 1) := by
      rw [mul_sum]; apply sum_congr rfl; intro j _; ring
    rw [e1, e2]; ring

theorem toeplitz_psd {ι : Type*} (s : Finset ι) (z : ι → ℂ) (ρ : ℝ) (hz : ∀ r ∈ s, ‖(ρ : ℂ) * z r‖ ≤ 1)
    {M : ℕ} (x : Fin M → ℝ) :
    0 ≤ TF (fun k => (∑ r ∈ s, ((ρ : ℂ) * z r) ^ k).re) x x := by
  have hc : (fun k => (∑ r ∈ s, ((ρ : ℂ) * z r) ^ k).re) = fun k => ∑ r ∈ s, (((ρ : ℂ) * z r) ^ k).re := by
    funext k; exact re_sum _ _
  rw [hc, ← Gf_eq_TF, Gf_sum]
  apply sum_nonneg; intro r hr
  apply Gf_pow_nonneg
  have h := hz r hr
  rw [normSq_eq_norm_sq]
  nlinarith [norm_nonneg ((ρ : ℂ) * z r)]

lemma TF_symm (c : ℕ → ℝ) {M : ℕ} (x y : Fin M → ℝ) : TF c x y = TF c y x := by
  unfold TF; rw [sum_comm]; apply sum_congr rfl; intro i _; apply sum_congr rfl; intro j _
  rw [nd_comm]; ring

lemma TF_add_left (c : ℕ → ℝ) {M : ℕ} (x x' y : Fin M → ℝ) : TF c (x + x') y = TF c x y + TF c x' y := by
  unfold TF; rw [← sum_add_distrib]; apply sum_congr rfl; intro i _; rw [← sum_add_distrib]
  apply sum_congr rfl; intro j _; simp only [Pi.add_apply]; ring

lemma TF_neg_left (c : ℕ → ℝ) {M : ℕ} (x y : Fin M → ℝ) : TF c (-x) y = - TF c x y := by
  unfold TF; rw [← sum_neg_distrib]; apply sum_congr rfl; intro i _; rw [← sum_neg_distrib]
  apply sum_congr rfl; intro j _; simp only [Pi.neg_apply]; ring

theorem tf_cauchy (c : ℕ → ℝ) {M : ℕ} (hpsd : ∀ v : Fin M → ℝ, 0 ≤ TF c v v) (x y : Fin M → ℝ) :
    |TF c x y| ≤ (TF c x x + TF c y y) / 2 := by
  have h1 := hpsd (x + y)
  have h2 := hpsd (x + -y)
  have e1 : TF c (x + y) (x + y) = TF c x x + 2 * TF c x y + TF c y y := by
    rw [TF_add_left, TF_symm c x (x + y), TF_symm c y (x + y), TF_add_left, TF_add_left, TF_symm c y x]; ring
  have e2 : TF c (x + -y) (x + -y) = TF c x x - 2 * TF c x y + TF c y y := by
    rw [TF_add_left, TF_neg_left, TF_symm c x (x + -y), TF_symm c y (x + -y), TF_add_left, TF_add_left,
      TF_neg_left, TF_neg_left, TF_symm c y x]; ring
  rw [abs_le]; constructor <;> linarith

def xv {m : ℕ} (U : Fin m → ℝ) : Fin (m + 1) → ℝ := Fin.lastCases 0 U

def yv {m : ℕ} (U : Fin m → ℝ) : Fin (m + 1) → ℝ := Fin.cases 0 (fun i => U (Fin.rev i))

lemma TF_xv (c : ℕ → ℝ) {m : ℕ} (U : Fin m → ℝ) : TF c (xv U) (xv U) = TF c U U := by
  unfold TF xv
  rw [Fin.sum_univ_castSucc]; simp only [Fin.lastCases_last, zero_mul, Finset.sum_const_zero, add_zero,
    Fin.lastCases_castSucc]
  apply sum_congr rfl; intro i _
  rw [Fin.sum_univ_castSucc]; simp [Fin.lastCases_castSucc, Fin.lastCases_last]

lemma TF_yv (c : ℕ → ℝ) {m : ℕ} (U : Fin m → ℝ) : TF c (yv U) (yv U) = TF c U U := by
  unfold TF yv
  rw [Fin.sum_univ_succ]; simp only [Fin.cases_zero, zero_mul, Finset.sum_const_zero, zero_add, Fin.cases_succ]
  have hstep : ∀ i : Fin m, (∑ j : Fin (m + 1), U i.rev * Fin.cases (motive := fun _ => ℝ) 0 (fun i => U i.rev) j
      * c (nd (i.succ : ℕ) j)) = ∑ j : Fin m, U i.rev * U j.rev * c (nd i j) := by
    intro i
    rw [Fin.sum_univ_succ]; simp only [Fin.cases_zero, mul_zero, zero_mul, zero_add, Fin.cases_succ, Fin.val_succ]
    apply sum_congr rfl; intro j _; congr 2; unfold nd; omega
  simp only [hstep]
  rw [← Equiv.sum_comp Fin.revPerm]
  apply sum_congr rfl; intro i _
  rw [← Equiv.sum_comp Fin.revPerm]
  apply sum_congr rfl; intro j _
  simp only [Fin.revPerm_apply, Fin.rev_rev]
  congr 2; simp only [Fin.val_rev]; unfold nd; have := i.isLt; have := j.isLt; omega

theorem leaf_test {ι : Type*} (s : Finset ι) (z : ι → ℂ) (ρ : ℝ) (hz : ∀ r ∈ s, ‖(ρ : ℂ) * z r‖ ≤ 1)
    {m : ℕ} (U : Fin m → ℝ) :
    |TF (fun k => (∑ r ∈ s, ((ρ : ℂ) * z r) ^ k).re) (xv U) (yv U)|
      ≤ TF (fun k => (∑ r ∈ s, ((ρ : ℂ) * z r) ^ k).re) U U := by
  have h := tf_cauchy _ (fun v => toeplitz_psd s z ρ hz v) (xv U) (yv U)
  rw [TF_xv, TF_yv] at h; linarith

lemma corner_entry (c : ℕ → ℝ) {m : ℕ} (U : Fin (m + 1) → ℝ) :
    xv U 0 * yv U (Fin.last (m + 1)) * c (nd 0 (m + 1)) = U 0 * U 0 * c (m + 1) := by
  have h1 : xv U 0 = U 0 := by
    unfold xv; rw [show (0 : Fin (m + 2)) = Fin.castSucc (0 : Fin (m + 1)) from rfl, Fin.lastCases_castSucc]
  have h2 : yv U (Fin.last (m + 1)) = U 0 := by
    unfold yv; rw [show Fin.last (m + 1) = (Fin.last m).succ from rfl, Fin.cases_succ]; simp
  rw [h1, h2]; congr 2; unfold nd; omega

lemma ge_theta (θ y : ℝ) (hθ : 1 ≤ θ) (hθc : θ ^ 3 = θ + 1) (hy : 1 ≤ y) (hyc : 0 ≤ y ^ 3 - y - 1) : θ ≤ y := by
  by_contra h; push Not at h
  nlinarith [mul_pos (by linarith : (0 : ℝ) < θ - y) (by nlinarith : (0 : ℝ) < θ ^ 2 + θ * y + y ^ 2 - 1)]

theorem rho_ok (θ ρ : ℝ) (d : ℕ) (hd : 0 < d) (hρ : 0 < ρ) (hθ : 1 ≤ θ) (hθc : θ ^ 3 = θ + 1)
    (hy1 : 1 ≤ (1 / ρ) ^ (2 * d) - 1) (hyc : 0 ≤ ((1 / ρ) ^ (2 * d) - 1) ^ 3 - ((1 / ρ) ^ (2 * d) - 1) - 1)
    (z : ℂ) (hz : ‖z‖ ^ (2 * d) ≤ θ ^ 3) : ‖(ρ : ℂ) * z‖ ≤ 1 := by
  have hy := ge_theta θ _ hθ hθc hy1 hyc
  have hR : θ ^ 3 ≤ (1 / ρ) ^ (2 * d) := by linarith
  rw [norm_mul, Complex.norm_real, Real.norm_eq_abs, abs_of_pos hρ]
  have h2d : 2 * d ≠ 0 := by omega
  have hz' : ‖z‖ ^ (2 * d) ≤ (1 / ρ) ^ (2 * d) := le_trans hz hR
  have hle : ‖z‖ ≤ 1 / ρ := (pow_le_pow_iff_left₀ (norm_nonneg z) (by positivity) h2d).mp hz'
  calc ρ * ‖z‖ ≤ ρ * (1 / ρ) := mul_le_mul_of_nonneg_left hle hρ.le
    _ = 1 := by field_simp

lemma TF_xy (c : ℕ → ℝ) {m : ℕ} (U : Fin m → ℝ) :
    TF c (xv U) (yv U) = ∑ i : Fin m, ∑ j : Fin m, U i * U j * c (nd m (i + j)) := by
  unfold TF xv yv
  rw [Fin.sum_univ_castSucc]
  simp only [Fin.lastCases_last, zero_mul, Finset.sum_const_zero, add_zero, Fin.lastCases_castSucc]
  apply sum_congr rfl; intro i _
  rw [Fin.sum_univ_succ]
  simp only [Fin.cases_zero, mul_zero, zero_mul, zero_add, Fin.cases_succ, Fin.val_castSucc, Fin.val_succ]
  rw [← Equiv.sum_comp Fin.revPerm]
  apply sum_congr rfl; intro j _
  simp only [Fin.revPerm_apply, Fin.rev_rev]
  congr 2; simp only [Fin.val_rev]; unfold nd; have := i.isLt; have := j.isLt; omega

lemma c_eq (ι : Type*) (s : Finset ι) (z : ι → ℂ) (ρ : ℝ) (k : ℕ) :
    (∑ r ∈ s, ((ρ : ℂ) * z r) ^ k).re = ρ ^ k * (∑ r ∈ s, z r ^ k).re := by
  simp only [mul_pow, ← mul_sum, ← ofReal_pow, re_ofReal_mul]

theorem search_prune {ι : Type*} (s : Finset ι) (z : ι → ℂ) (θ ρ : ℝ) (d : ℕ) (hd : 0 < d) (hρ : 0 < ρ)
    (hθ : 1 ≤ θ) (hθc : θ ^ 3 = θ + 1)
    (hy1 : 1 ≤ (1 / ρ) ^ (2 * d) - 1) (hyc : 0 ≤ ((1 / ρ) ^ (2 * d) - 1) ^ 3 - ((1 / ρ) ^ (2 * d) - 1) - 1)
    (hz : ∀ r ∈ s, ‖z r‖ ^ (2 * d) ≤ θ ^ 3) {m : ℕ} (U : Fin m → ℝ) :
    let c : ℕ → ℝ := fun k => ρ ^ k * (∑ r ∈ s, z r ^ k).re
    0 ≤ TF c U U ∧ |∑ i : Fin m, ∑ j : Fin m, U i * U j * c (nd m (i + j))| ≤ TF c U U := by
  intro c
  have hz' : ∀ r ∈ s, ‖(ρ : ℂ) * z r‖ ≤ 1 := fun r hr => rho_ok θ ρ d hd hρ hθ hθc hy1 hyc (z r) (hz r hr)
  have hc : c = fun k => (∑ r ∈ s, ((ρ : ℂ) * z r) ^ k).re := by funext k; rw [c_eq]
  rw [hc]
  refine ⟨toeplitz_psd s z ρ hz' U, ?_⟩
  have h := leaf_test s z ρ hz' U
  rw [TF_xy] at h; exact h

end BoydEngine.Toeplitz
