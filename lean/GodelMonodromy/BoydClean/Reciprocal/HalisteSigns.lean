import GodelMonodromy.BoydClean.Reciprocal.HalisteEndpoints
import Mathlib.Algebra.Order.ToIntervalMod

/-! Signs of endpoint ratios on disjoint arcs, including wrapping arcs. -/
namespace BoydClean.Reciprocal
open Polynomial Finset
open scoped Real
noncomputable section

private def phase (x : ℝ) := Complex.exp (x * Complex.I)

private theorem phase_add (x y : ℝ) : phase (x + y) = phase x * phase y := by
  simp [phase, add_mul, Complex.exp_add]

private theorem phase_diff (x y : ℝ) :
    phase x - phase y = phase ((x + y) / 2) * (2 * Complex.I) * Real.sin ((x - y) / 2) := by
  let u := (x - y) / 2
  have he : phase u - phase (-u) = 2 * Complex.I * Real.sin u := by
    simp only [phase, Complex.ofReal_neg, Complex.exp_mul_I, Complex.cos_neg, Complex.sin_neg,
      Complex.ofReal_sin]
    ring
  calc
    _ = phase ((x + y) / 2) * (phase u - phase (-u)) := by
      rw [mul_sub, ← phase_add, ← phase_add, show (x + y) / 2 + u = x by unfold u; ring,
        show (x + y) / 2 + -u = y by unfold u; ring]
    _ = _ := by rw [he, ← mul_assoc]

private def ratio (t l : ℝ) (z : ℂ) : ℂ :=
  phase (l / 2) * (z - phase t) / (z - phase (t + l))

private theorem ratio_eq (t l u : ℝ) :
    ratio t l (phase u) = ((Real.sin ((u - t) / 2) / Real.sin ((u - (t + l)) / 2) : ℝ) : ℂ) := by
  rw [ratio, phase_diff, phase_diff, ← mul_assoc, ← mul_assoc, ← phase_add,
    show l / 2 + (u + t) / 2 = (u + (t + l)) / 2 by ring, Complex.ofReal_div]
  exact mul_div_mul_left _ _ (mul_ne_zero (Complex.exp_ne_zero _)
    (mul_ne_zero (by norm_num) Complex.I_ne_zero))

private theorem ratio_outside {t l u : ℝ} (hl : 0 < l) (hz : phase u ∉ arc t l) :
    ∃ a : ℝ, ratio t l (phase u) = a ∧ 0 ≤ a := by
  obtain ⟨k, hk, _⟩ := existsUnique_sub_zsmul_mem_Ico (by positivity : 0 < 2 * π) u t
  let v := u - k • (2 * π)
  have he : phase v = phase u := by
    unfold phase v
    rw [zsmul_eq_mul]
    push_cast
    rw [sub_mul, Complex.exp_sub, mul_assoc (k : ℂ), Complex.exp_int_mul_two_pi_mul_I, div_one]
  have hv : t + l < v := by
    by_contra! h
    exact hz ⟨v, ⟨hk.1, h⟩, he.symm⟩
  have hvt : v < t + 2 * π := hk.2
  rw [← he, ratio_eq]
  exact ⟨_, rfl, div_nonneg
    (Real.sin_nonneg_of_nonneg_of_le_pi (by linarith) (by linarith))
    (Real.sin_nonneg_of_nonneg_of_le_pi (by linarith) (by linarith))⟩

theorem endpointRatio_prod {n : ℕ} (t l : Fin n → ℝ) (z : ℂ) :
    endpointRatio t l z =
      ∏ i, (Complex.exp (((l i / 2 : ℝ) : ℂ) * Complex.I) *
        (z - Complex.exp (t i * Complex.I)) / (z - Complex.exp ((t i + l i : ℝ) * Complex.I))) := by
  simp only [endpointRatio, endpointPoly, eval_prod, eval_sub, eval_X, eval_C, Pi.add_apply,
    prod_div_distrib, prod_mul_distrib, ← Complex.exp_sum, ← Finset.sum_mul, ← Complex.ofReal_sum,
    ← Finset.sum_div]

theorem endpointRatio_boundary {n : ℕ} (t l : Fin n → ℝ) (hl : ∀ i, 0 < l i)
    (hs : ∑ i, l i < 2 * π)
    (hd : Pairwise (fun i j => Disjoint (arc (t i) (l i)) (arc (t j) (l j)))) :
    ∀ z ∈ ⋃ i, arc (t i) (l i), (endpointPoly (t + l)).eval z ≠ 0 →
      (endpointRatio t l z).im = 0 ∧ (endpointRatio t l z).re ≤ 0 := by
  intro z hz _
  obtain ⟨i, hi⟩ := Set.mem_iUnion.mp hz
  obtain ⟨u, ⟨hu, hv⟩, rfl⟩ := hi
  have hmem : phase u ∈ arc (t i) (l i) := ⟨u, ⟨hu, hv⟩, rfl⟩
  have hli : l i < 2 * π :=
    (single_le_sum (f := l) (fun j _ => (hl j).le) (mem_univ i)).trans_lt hs
  have hout : ∀ j ∈ univ.erase i, ∃ a : ℝ, ratio (t j) (l j) (phase u) = a ∧ 0 ≤ a := by
    intro j hj
    exact ratio_outside (hl j) (Set.disjoint_left.mp (hd (ne_of_mem_erase hj).symm) hmem)
  choose! a ha hpos using hout
  have hin : Real.sin ((u - t i) / 2) / Real.sin ((u - (t i + l i)) / 2) ≤ 0 :=
    div_nonpos_of_nonneg_of_nonpos
      (Real.sin_nonneg_of_nonneg_of_le_pi (by linarith) (by linarith))
      (Real.sin_nonpos_of_nonpos_of_neg_pi_le (by linarith) (by linarith))
  have he : endpointRatio t l (phase u) = ∏ j, ratio (t j) (l j) (phase u) :=
    endpointRatio_prod t l _
  rw [show Complex.exp (u * Complex.I) = phase u from rfl, he,
    ← mul_prod_erase _ _ (mem_univ i), ratio_eq, prod_congr rfl ha, ← Complex.ofReal_prod,
    ← Complex.ofReal_mul, Complex.ofReal_im, Complex.ofReal_re]
  exact ⟨rfl, mul_nonpos_of_nonpos_of_nonneg hin (prod_nonneg hpos)⟩

end
end BoydClean.Reciprocal

#print axioms BoydClean.Reciprocal.endpointRatio_boundary
