import Resultant

open Polynomial Finset
open scoped ComplexConjugate BigOperators

namespace BoydClean.Below

noncomputable section

def geom (n : ℕ) (z : ℂ) : ℂ := ∑ k ∈ range n, z ^ k

private theorem geom_succ (n : ℕ) (z : ℂ) : geom (n + 1) z = 1 + z * geom n z := by
  unfold geom
  rw [sum_range_succ', mul_sum]
  simp only [pow_zero, pow_succ, mul_comm z, add_comm]

/-- Harmonic Fejér polynomial, written with indices 0 through N−1. -/
def fejerRange (N : ℕ) (z : ℂ) : ℝ :=
  2 * (∑ n ∈ range N, (1 - (n : ℝ) / N) * (z ^ n).re) - 1

private theorem triangular (N : ℕ) (z : ℂ) :
    ∑ n ∈ range N, ((N : ℝ) - n) * (z ^ n).re =
      ∑ n ∈ range N, (geom (n + 1) z).re := by
  induction N with
  | zero => simp
  | succ N ih =>
    rw [sum_range_succ, sum_range_succ, ← ih]
    push_cast
    rw [geom, Complex.re_sum, sum_range_succ]
    have he : ∑ x ∈ range N, (↑N + 1 - (x : ℝ)) * (z ^ x).re =
        ∑ x ∈ range N, ((↑N - (x : ℝ)) * (z ^ x).re + (z ^ x).re) := by
      apply sum_congr rfl
      intro x _
      ring
    rw [he, sum_add_distrib]
    ring

theorem fejer_mul (N : ℕ) (hN : 0 < N) (z : ℂ) :
    (N : ℝ) * fejerRange N z =
      2 * (∑ n ∈ range N, (geom (n + 1) z).re) - N := by
  have hN' : (N : ℝ) ≠ 0 := by exact_mod_cast hN.ne'
  rw [← triangular, fejerRange]
  have he : (N : ℝ) * ∑ n ∈ range N, (1 - (n : ℝ) / N) * (z ^ n).re =
      ∑ n ∈ range N, ((N : ℝ) - n) * (z ^ n).re := by
    rw [mul_sum]
    apply sum_congr rfl
    intro n _
    field_simp
  linear_combination 2 * he

private theorem fejer_squares (N : ℕ) (z : ℂ) :
    2 * (∑ n ∈ range N, (geom (n + 1) z).re) - N =
      ‖geom N z‖ ^ 2 + (1 - ‖z‖ ^ 2) * ∑ n ∈ range N, ‖geom n z‖ ^ 2 := by
  induction N with
  | zero => simp [geom]
  | succ N ih =>
    rw [sum_range_succ, sum_range_succ, geom_succ]
    have hsq (w : ℂ) : ‖1 + w‖ ^ 2 = 1 + 2 * w.re + ‖w‖ ^ 2 := by
      rw [Complex.sq_norm, Complex.sq_norm]
      simp [Complex.normSq_apply]
      ring
    rw [hsq, norm_mul, Complex.add_re, Complex.one_re]
    push_cast
    linear_combination ih

theorem fejer_nonneg {N : ℕ} (hN : 0 < N) {z : ℂ} (hz : ‖z‖ ≤ 1) :
    0 ≤ fejerRange N z := by
  have hN' : 0 < (N : ℝ) := by exact_mod_cast hN
  apply nonneg_of_mul_nonneg_right _ hN'
  rw [fejer_mul N hN, fejer_squares]
  have hsq : 0 ≤ 1 - ‖z‖ ^ 2 := by
    have := mul_nonneg (sub_nonneg.mpr hz) (add_nonneg zero_le_one (norm_nonneg z))
    nlinarith
  positivity

theorem geom_mul_one_sub (n : ℕ) (z : ℂ) : (1 - z) * geom n z = 1 - z ^ n := by
  induction n with
  | zero => simp [geom]
  | succ n ih =>
    rw [geom_succ, mul_add, mul_one, mul_left_comm (1 - z) z, ih, pow_succ]
    ring

theorem fejer_closed {N : ℕ} (hN : 0 < N) {z : ℂ} (hz : z ≠ 1) :
    fejerRange N z = 1 + 2 * (z / (1 - z)).re -
      2 / (N : ℝ) * (z * (1 - z ^ N) / (1 - z) ^ 2).re := by
  have hN' : (N : ℝ) ≠ 0 := by exact_mod_cast hN.ne'
  have hN'' : (N : ℂ) ≠ 0 := by exact_mod_cast hN.ne'
  have hz' : 1 - z ≠ 0 := sub_ne_zero.mpr hz.symm
  have hS : (1 - z) * (∑ n ∈ range N, geom (n + 1) z) = (N : ℂ) - z * geom N z := by
    rw [mul_sum]
    simp only [geom_mul_one_sub, pow_succ, sum_sub_distrib, sum_const, card_range, nsmul_eq_mul, mul_one]
    rw [← sum_mul, mul_comm, geom]
  have hgeom : geom N z = (1 - z ^ N) / (1 - z) := by
    apply (eq_div_iff hz').mpr
    rw [mul_comm, geom_mul_one_sub]
  have hS' : (∑ n ∈ range N, geom (n + 1) z) =
      (N : ℂ) + N * (z / (1 - z)) - z * (1 - z ^ N) / (1 - z) ^ 2 := by
    apply (mul_right_inj' hz').mp
    rw [hS, hgeom]
    field_simp
    <;> ring
  have h := congrArg Complex.re hS'
  simp only [Complex.re_sum, Complex.sub_re, Complex.add_re, ← Complex.ofReal_natCast,
    Complex.ofReal_re, Complex.re_ofReal_mul] at h
  rw [← mul_right_inj' hN', fejer_mul N hN]
  field_simp
  linarith

theorem poisson_kernel_eq {z : ℂ} (hz : z ≠ 1) :
    1 + 2 * (z / (1 - z)).re = (1 - ‖z‖ ^ 2) / ‖1 - z‖ ^ 2 := by
  have hz' : 1 - z ≠ 0 := sub_ne_zero.mpr hz.symm
  rw [Complex.div_re, Complex.sq_norm, Complex.sq_norm]
  have hSq : Complex.normSq (1 - z) ≠ 0 := by
    rw [← Complex.sq_norm]
    exact pow_ne_zero _ (norm_ne_zero_iff.mpr hz')
  field_simp
  simp [Complex.normSq_apply]
  ring

def weight (h : ℝ) (L : ℕ) (t : ℝ) : ℝ := 1 - h * t * max (1 - t / L) 0

theorem weight_nonneg {h : ℝ} {L : ℕ} (hL : 0 < L)
    (hh : h ≤ 4 / (L : ℝ)) {t : ℝ} (ht : 0 ≤ t) :
    0 ≤ weight h L t := by
  have hL' : 0 < (L : ℝ) := by exact_mod_cast hL
  unfold weight
  by_cases hb : 0 ≤ 1 - t / (L : ℝ)
  · rw [max_eq_left hb]
    have h1 : t * (1 - t / (L : ℝ)) ≤ (L : ℝ) / 4 := by
      have hs := sq_nonneg (2 * t - L)
      have hz : t * (1 - t / (L : ℝ)) * L = t * (L - t) := by field_simp
      apply (le_of_mul_le_mul_right _ hL')
      rw [hz]
      nlinarith
    have h2 := mul_le_mul_of_nonneg_right hh (mul_nonneg ht hb)
    have h3 := mul_le_mul_of_nonneg_left h1 (by positivity : 0 ≤ 4 / (L : ℝ))
    have h4 : 4 / (L : ℝ) * ((L : ℝ) / 4) = 1 := by field_simp
    rw [h4] at h3
    linarith [h2.trans h3]
  · simp [max_eq_right (le_of_not_ge hb)]

theorem fejer_expansion {P : ℤ[X]} (hm : P.Monic) {L : ℕ}
    (hN : 0 < L * P.natDegree) (C : ℝ) :
    (∑ i : RootIndex P, ∑ j : RootIndex P,
      fejerRange (L * P.natDegree)
        ((root P i / ((radius C P.natDegree ^ 2 : ℝ) : ℂ)) *
          conj (root P j / ((radius C P.natDegree ^ 2 : ℝ) : ℂ)))) =
      (P.natDegree : ℝ) ^ 2 +
        2 * (∑ n ∈ range (L * P.natDegree),
          (1 - (n : ℝ) / (L * P.natDegree)) *
            ((P.natDegree : ℝ) * n) * energy P C n) := by
  let d : ℝ := P.natDegree
  let N := L * P.natDegree
  let z := fun i : RootIndex P => root P i / ((radius C P.natDegree ^ 2 : ℝ) : ℂ)
  change (∑ i, ∑ j, fejerRange N (z i * conj (z j))) =
    d ^ 2 + 2 * ∑ n ∈ range N, (1 - (n : ℝ) / (L * d)) * (d * n) * energy P C n
  have hd : 0 < d := by
    dsimp [d]
    exact_mod_cast Nat.pos_of_ne_zero (fun hh => by simp [hh] at hN)
  have hs : ∑ i, ∑ j, ∑ n ∈ range N, (1 - (n : ℝ) / N) * ((z i * conj (z j)) ^ n).re =
      ∑ n ∈ range N, (1 - (n : ℝ) / N) * ‖∑ i, z i ^ n‖ ^ 2 := by
    simp_rw [norm_sq_sum_pow, mul_sum]
    simp_rw [sum_comm (s := (univ : Finset (RootIndex P))) (t := range N)]
  have h0 : ‖∑ i, z i ^ 0‖ ^ 2 = d ^ 2 := by
    simp [d, card_rootIndex hm]
  have hh : ∑ n ∈ range N, (1 - (n : ℝ) / N) * ‖∑ i, z i ^ n‖ ^ 2 =
      d ^ 2 + ∑ n ∈ range N, (1 - (n : ℝ) / (L * d)) * (d * n) * energy P C n := by
    rw [← insert_erase (mem_range.mpr hN), sum_insert (notMem_erase _ _),
      sum_insert (notMem_erase _ _), h0]
    simp only [Nat.cast_zero, zero_div, sub_zero, one_mul, mul_zero, zero_mul, zero_add]
    congr 1
    apply sum_congr rfl
    intro n hn
    have hn' : (n : ℝ) ≠ 0 := by exact_mod_cast ne_of_mem_erase hn
    have hcast : ((N : ℕ) : ℝ) = L * d := by simp [N, d]
    rw [hcast]
    change _ = _ * (d * n) * (‖∑ i, z i ^ n‖ ^ 2 / (d * n))
    field_simp
  simp only [fejerRange, sum_sub_distrib, ← mul_sum, sum_const, card_univ, card_rootIndex hm,
    nsmul_eq_mul, mul_one]
  dsimp [d] at hh
  rw [hs, hh]
  ring

end
end BoydClean.Below
