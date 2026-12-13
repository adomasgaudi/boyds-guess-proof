import Mathlib.Analysis.Complex.Basic
import Mathlib.Algebra.BigOperators.Fin

namespace BoydClean

open Complex Finset

def natDist (i j : ℕ) : ℕ := (i - j) + (j - i)

def toeplitzForm (c : ℕ → ℝ) {M : ℕ} (x y : Fin M → ℝ) : ℝ :=
  ∑ i, ∑ j, x i * y j * c (natDist i j)

def hankelForm (c : ℕ → ℝ) {m : ℕ} (U : Fin m → ℝ) : ℝ :=
  ∑ i, ∑ j, U i * U j * c (natDist m (i + j))

def powerSumRe {ι : Type*} (s : Finset ι) (w : ι → ℂ) (k : ℕ) : ℝ := (∑ r ∈ s, w r ^ k).re

theorem natDist_comm (i j : ℕ) : natDist i j = natDist j i := by unfold natDist; omega

section SumOfSquares

private def polyAt (w : ℂ) : (m : ℕ) → (Fin m → ℝ) → ℂ
  | 0, _ => 0
  | m + 1, U => (U 0 : ℂ) + w * polyAt w m (Fin.tail U)

private def tailEnergy (w : ℂ) : (m : ℕ) → (Fin m → ℝ) → ℝ
  | 0, _ => 0
  | m + 1, U => normSq (polyAt w m (Fin.tail U)) + tailEnergy w m (Fin.tail U)

private def rowPairing (c : ℕ → ℝ) : (m : ℕ) → (Fin m → ℝ) → ℕ → ℝ
  | 0, _, _ => 0
  | m + 1, V, k => V 0 * c k + rowPairing c m (Fin.tail V) (k + 1)

private def toeplitzQuad (c : ℕ → ℝ) : (m : ℕ) → (Fin m → ℝ) → ℝ
  | 0, _ => 0
  | m + 1, U =>
    c 0 * U 0 ^ 2 + 2 * U 0 * rowPairing c m (Fin.tail U) 1 + toeplitzQuad c m (Fin.tail U)

private theorem tailEnergy_nonneg (w : ℂ) : ∀ (m : ℕ) (U : Fin m → ℝ), 0 ≤ tailEnergy w m U
  | 0, _ => le_refl _
  | m + 1, U => by
    simp only [tailEnergy]; exact add_nonneg (normSq_nonneg _) (tailEnergy_nonneg w m _)

private theorem rowPairing_pow (w : ℂ) : ∀ (m : ℕ) (V : Fin m → ℝ) (k : ℕ),
    rowPairing (fun n => (w ^ n).re) m V k = (w ^ k * polyAt w m V).re
  | 0, _, k => by simp [rowPairing, polyAt]
  | m + 1, V, k => by
    simp only [rowPairing, polyAt, rowPairing_pow w m _ (k + 1), pow_succ, mul_add, add_re,
      mul_assoc]
    rw [mul_comm (w ^ k) (V 0 : ℂ)]
    simp

private theorem toeplitzQuad_pow (w : ℂ) : ∀ (m : ℕ) (U : Fin m → ℝ),
    toeplitzQuad (fun n => (w ^ n).re) m U =
      normSq (polyAt w m U) + (1 - normSq w) * tailEnergy w m U
  | 0, _ => by simp [toeplitzQuad, polyAt, tailEnergy]
  | m + 1, U => by
    simp only [toeplitzQuad, tailEnergy, polyAt, toeplitzQuad_pow w m, rowPairing_pow w m _ 1,
      pow_zero, one_re, pow_one]
    have h1 : normSq ((U 0 : ℂ) + w * polyAt w m (Fin.tail U)) =
        U 0 ^ 2 + 2 * U 0 * (w * polyAt w m (Fin.tail U)).re +
          normSq w * normSq (polyAt w m (Fin.tail U)) := by
      rw [normSq_add, normSq_ofReal, normSq_mul]
      simp [mul_re, conj_re, conj_im, ofReal_re, ofReal_im]
      ring
    rw [h1]; ring

private theorem rowPairing_sum {ι : Type*} (s : Finset ι) (f : ι → ℕ → ℝ) :
    ∀ (m : ℕ) (V : Fin m → ℝ) (k : ℕ),
      rowPairing (fun n => ∑ r ∈ s, f r n) m V k = ∑ r ∈ s, rowPairing (f r) m V k
  | 0, _, k => by simp [rowPairing]
  | m + 1, V, k => by
    simp only [rowPairing, rowPairing_sum s f m _ (k + 1), mul_sum, sum_add_distrib]

private theorem toeplitzQuad_sum {ι : Type*} (s : Finset ι) (f : ι → ℕ → ℝ) :
    ∀ (m : ℕ) (U : Fin m → ℝ),
      toeplitzQuad (fun n => ∑ r ∈ s, f r n) m U = ∑ r ∈ s, toeplitzQuad (f r) m U
  | 0, _ => by simp [toeplitzQuad]
  | m + 1, U => by
    simp only [toeplitzQuad, toeplitzQuad_sum s f m, rowPairing_sum s f m _ 1, sum_mul, mul_sum,
      sum_add_distrib]

private theorem rowPairing_eq_sum (c : ℕ → ℝ) :
    ∀ (m : ℕ) (V : Fin m → ℝ) (k : ℕ), rowPairing c m V k = ∑ j : Fin m, V j * c (j + k)
  | 0, _, k => by simp [rowPairing]
  | m + 1, V, k => by
    rw [rowPairing, rowPairing_eq_sum c m _ (k + 1), Fin.sum_univ_succ]
    simp only [Fin.tail, Fin.val_zero, zero_add, Fin.val_succ]
    congr 1; apply sum_congr rfl; intro j _
    rw [show (j : ℕ) + 1 + k = j + (k + 1) by omega]

private theorem toeplitzQuad_eq (c : ℕ → ℝ) :
    ∀ (m : ℕ) (U : Fin m → ℝ), toeplitzQuad c m U = toeplitzForm c U U
  | 0, _ => by simp [toeplitzQuad, toeplitzForm]
  | m + 1, U => by
    rw [toeplitzQuad, toeplitzQuad_eq c m, rowPairing_eq_sum c m _ 1]
    simp only [toeplitzForm, Fin.sum_univ_succ, Fin.tail, Fin.val_zero, Fin.val_succ]
    have hd0 : natDist 0 0 = 0 := by simp [natDist]
    have hdl : ∀ j : ℕ, natDist 0 (j + 1) = j + 1 := by intro j; unfold natDist; omega
    have hdr : ∀ i : ℕ, natDist (i + 1) 0 = i + 1 := by intro i; unfold natDist; omega
    have hdd : ∀ i j : ℕ, natDist (i + 1) (j + 1) = natDist i j := by
      intro i j; unfold natDist; omega
    simp only [hd0, hdl, hdr, hdd, sum_add_distrib]
    have e1 : (∑ j : Fin m, U 0 * U j.succ * c (↑j + 1)) =
        U 0 * ∑ j : Fin m, U j.succ * c (↑j + 1) := by
      rw [mul_sum]; apply sum_congr rfl; intro j _; ring
    have e2 : (∑ j : Fin m, U j.succ * U 0 * c (↑j + 1)) =
        U 0 * ∑ j : Fin m, U j.succ * c (↑j + 1) := by
      rw [mul_sum]; apply sum_congr rfl; intro j _; ring
    rw [e1, e2]; ring

end SumOfSquares

theorem toeplitz_psd {ι : Type*} (s : Finset ι) (w : ι → ℂ) (hw : ∀ r ∈ s, ‖w r‖ ≤ 1)
    {M : ℕ} (x : Fin M → ℝ) : 0 ≤ toeplitzForm (powerSumRe s w) x x := by
  have hc : powerSumRe s w = fun k => ∑ r ∈ s, (w r ^ k).re := by
    funext k; exact re_sum _ _
  rw [hc, ← toeplitzQuad_eq, toeplitzQuad_sum]
  apply sum_nonneg; intro r hr
  rw [toeplitzQuad_pow]
  have h : normSq (w r) ≤ 1 := by
    rw [normSq_eq_norm_sq]; nlinarith [hw r hr, norm_nonneg (w r)]
  exact add_nonneg (normSq_nonneg _) (mul_nonneg (by linarith) (tailEnergy_nonneg _ _ _))

section Bilinear

variable (c : ℕ → ℝ) {M : ℕ}

theorem toeplitzForm_symm (x y : Fin M → ℝ) : toeplitzForm c x y = toeplitzForm c y x := by
  unfold toeplitzForm; rw [sum_comm]; apply sum_congr rfl; intro i _; apply sum_congr rfl
  intro j _; rw [natDist_comm]; ring

theorem toeplitzForm_add_left (x x' y : Fin M → ℝ) :
    toeplitzForm c (x + x') y = toeplitzForm c x y + toeplitzForm c x' y := by
  unfold toeplitzForm; rw [← sum_add_distrib]; apply sum_congr rfl; intro i _
  rw [← sum_add_distrib]; apply sum_congr rfl; intro j _; simp only [Pi.add_apply]; ring

theorem toeplitzForm_neg_left (x y : Fin M → ℝ) : toeplitzForm c (-x) y = -toeplitzForm c x y := by
  unfold toeplitzForm; rw [← sum_neg_distrib]; apply sum_congr rfl; intro i _
  rw [← sum_neg_distrib]; apply sum_congr rfl; intro j _; simp only [Pi.neg_apply]; ring

theorem abs_toeplitzForm_le_of_psd (hpsd : ∀ v : Fin M → ℝ, 0 ≤ toeplitzForm c v v)
    (x y : Fin M → ℝ) : |toeplitzForm c x y| ≤ (toeplitzForm c x x + toeplitzForm c y y) / 2 := by
  have h1 := hpsd (x + y)
  have h2 := hpsd (x + -y)
  have e1 : toeplitzForm c (x + y) (x + y) =
      toeplitzForm c x x + 2 * toeplitzForm c x y + toeplitzForm c y y := by
    rw [toeplitzForm_add_left, toeplitzForm_symm c x (x + y), toeplitzForm_symm c y (x + y),
      toeplitzForm_add_left, toeplitzForm_add_left, toeplitzForm_symm c y x]; ring
  have e2 : toeplitzForm c (x + -y) (x + -y) =
      toeplitzForm c x x - 2 * toeplitzForm c x y + toeplitzForm c y y := by
    rw [toeplitzForm_add_left, toeplitzForm_neg_left, toeplitzForm_symm c x (x + -y),
      toeplitzForm_symm c y (x + -y), toeplitzForm_add_left, toeplitzForm_add_left,
      toeplitzForm_neg_left, toeplitzForm_neg_left, toeplitzForm_symm c y x]; ring
  rw [abs_le]; constructor <;> linarith

end Bilinear

section Padding

private def padRight {m : ℕ} (U : Fin m → ℝ) : Fin (m + 1) → ℝ := Fin.lastCases 0 U

private def padLeftReversed {m : ℕ} (U : Fin m → ℝ) : Fin (m + 1) → ℝ :=
  Fin.cases 0 (fun i => U (Fin.rev i))

private theorem toeplitzForm_padRight (c : ℕ → ℝ) {m : ℕ} (U : Fin m → ℝ) :
    toeplitzForm c (padRight U) (padRight U) = toeplitzForm c U U := by
  unfold toeplitzForm padRight
  rw [Fin.sum_univ_castSucc]
  simp only [Fin.lastCases_last, zero_mul, Finset.sum_const_zero, add_zero, Fin.lastCases_castSucc]
  apply sum_congr rfl; intro i _
  rw [Fin.sum_univ_castSucc]; simp [Fin.lastCases_castSucc, Fin.lastCases_last]

private theorem toeplitzForm_padLeftReversed (c : ℕ → ℝ) {m : ℕ} (U : Fin m → ℝ) :
    toeplitzForm c (padLeftReversed U) (padLeftReversed U) = toeplitzForm c U U := by
  unfold toeplitzForm padLeftReversed
  rw [Fin.sum_univ_succ]
  simp only [Fin.cases_zero, zero_mul, Finset.sum_const_zero, zero_add, Fin.cases_succ]
  have hstep : ∀ i : Fin m,
      (∑ j : Fin (m + 1), U i.rev * Fin.cases (motive := fun _ => ℝ) 0 (fun i => U i.rev) j
        * c (natDist (i.succ : ℕ) j)) = ∑ j : Fin m, U i.rev * U j.rev * c (natDist i j) := by
    intro i
    rw [Fin.sum_univ_succ]
    simp only [Fin.cases_zero, mul_zero, zero_mul, zero_add, Fin.cases_succ, Fin.val_succ]
    apply sum_congr rfl; intro j _; congr 2; unfold natDist; omega
  simp only [hstep]
  rw [← Equiv.sum_comp Fin.revPerm]
  apply sum_congr rfl; intro i _
  rw [← Equiv.sum_comp Fin.revPerm]
  apply sum_congr rfl; intro j _
  simp only [Fin.revPerm_apply, Fin.rev_rev]
  congr 2; simp only [Fin.val_rev]; unfold natDist; have := i.isLt; have := j.isLt; omega

private theorem toeplitzForm_pad_eq_hankelForm (c : ℕ → ℝ) {m : ℕ} (U : Fin m → ℝ) :
    toeplitzForm c (padRight U) (padLeftReversed U) = hankelForm c U := by
  unfold toeplitzForm hankelForm padRight padLeftReversed
  rw [Fin.sum_univ_castSucc]
  simp only [Fin.lastCases_last, zero_mul, Finset.sum_const_zero, add_zero, Fin.lastCases_castSucc]
  apply sum_congr rfl; intro i _
  rw [Fin.sum_univ_succ]
  simp only [Fin.cases_zero, mul_zero, zero_mul, zero_add, Fin.cases_succ, Fin.val_castSucc,
    Fin.val_succ]
  rw [← Equiv.sum_comp Fin.revPerm]
  apply sum_congr rfl; intro j _
  simp only [Fin.revPerm_apply, Fin.rev_rev]
  congr 2; simp only [Fin.val_rev]; unfold natDist; have := i.isLt; have := j.isLt; omega

end Padding

theorem abs_hankelForm_le_toeplitzForm {ι : Type*} (s : Finset ι) (w : ι → ℂ)
    (hw : ∀ r ∈ s, ‖w r‖ ≤ 1) {m : ℕ} (U : Fin m → ℝ) :
    |hankelForm (powerSumRe s w) U| ≤ toeplitzForm (powerSumRe s w) U U := by
  have h := abs_toeplitzForm_le_of_psd _ (fun v => toeplitz_psd s w hw v) (padRight U)
    (padLeftReversed U)
  rw [toeplitzForm_padRight, toeplitzForm_padLeftReversed, toeplitzForm_pad_eq_hankelForm] at h
  linarith

end BoydClean
