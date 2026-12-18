import GodelMonodromy.BoydClean.Reciprocal.CapacityExact
import GodelMonodromy.BoydClean.Reciprocal.Haliste
import Mathlib.LinearAlgebra.Vandermonde
import Mathlib.Analysis.SpecificLimits.Normed
import Mathlib.Data.Fintype.Perm

/-! The other direction of the Chebyshev–Fekete equivalence. -/
namespace BoydClean.Reciprocal
open Polynomial Filter Finset
noncomputable section

private theorem monic_family {K : Set ℂ} {r t D : ℝ} (hr : 0 ≤ r) (ht : r < t)
    (hD : 0 < D) (hb : ∀ z ∈ K, ‖z‖ ≤ D) (h : CapacityLE K r) :
    ∃ B : ℝ, 0 < B ∧ ∀ n : ℕ, ∃ q : ℂ[X], q.Monic ∧ q.natDegree = n ∧
      ∀ z ∈ K, ‖q.eval z‖ ≤ B * t ^ n := by
  obtain ⟨p, hp, hn, he⟩ := h t ht
  have ht0 := hr.trans_lt ht
  let B := (max 1 (D / t)) ^ p.natDegree
  refine ⟨B, by unfold B; positivity, ?_⟩
  intro n
  induction n using Nat.strong_induction_on with
  | ind n ih =>
    by_cases hlt : n < p.natDegree
    · refine ⟨X ^ n, monic_X.pow _, natDegree_X_pow _, ?_⟩
      intro z hz
      rw [eval_pow, eval_X, norm_pow, ← div_le_iff₀ (pow_pos ht0 _), ← div_pow]
      exact (pow_le_pow_left₀ (by positivity)
        ((div_le_div_of_nonneg_right (hb z hz) ht0.le).trans (le_max_right 1 _)) _).trans
          (pow_le_pow_right₀ (le_max_left _ _) hlt.le)
    · obtain ⟨q, hq, hd, he'⟩ := ih (n - p.natDegree) (by omega)
      refine ⟨q * p, hq.mul hp, by rw [natDegree_mul hq.ne_zero hp.ne_zero]; omega, ?_⟩
      intro z hz
      rw [eval_mul, norm_mul]
      refine (mul_le_mul (he' z hz) (he z hz).le (norm_nonneg _) (by unfold B; positivity)).trans ?_
      rw [mul_assoc, ← pow_add, Nat.sub_add_cancel (by omega)]

private theorem pair_bound {K : Set ℂ} {B t : ℝ} (hB : 0 < B) (ht : 0 < t)
    (h : ∀ n : ℕ, ∃ q : ℂ[X], q.Monic ∧ q.natDegree = n ∧
      ∀ z ∈ K, ‖q.eval z‖ ≤ B * t ^ n) {n : ℕ} (z : Fin n → K) :
    pairProduct z ≤ ((n : ℝ) * B) ^ n * t ^ (∑ i ∈ range n, i) := by
  choose q hm hd he using h
  let v : Fin n → ℂ := fun i => z i
  have hv : pairProduct z = ‖(Matrix.vandermonde v).det‖ := by
    rw [Matrix.det_vandermonde, norm_prod]
    apply prod_congr rfl
    intro i _
    rw [norm_prod, ← prod_filter]
    have hi : univ.filter (fun j => i < j) = Ioi i := by ext; simp
    rw [hi]
    exact prod_congr rfl (fun j _ => norm_sub_rev _ _)
  rw [hv, Matrix.det_eval_matrixOfPolynomials_eq_det_vandermonde v (fun j => q j.val)
    (fun j => hd _) (fun j => hm _), Matrix.det_apply]
  refine (norm_sum_le _ _).trans ?_
  calc
    _ ≤ ∑ _σ : Equiv.Perm (Fin n), ∏ i : Fin n, B * t ^ i.val := by
      apply sum_le_sum
      intro σ _
      have hsign (x : ℂ) : ‖Equiv.Perm.sign σ • x‖ = ‖x‖ := by
        rcases Int.units_eq_one_or (Equiv.Perm.sign σ) with hs | hs <;> simp [hs]
      rw [hsign, norm_prod]
      exact prod_le_prod₀ (fun _ _ => norm_nonneg _) (fun i _ => he _ _ (z (σ i)).property)
    _ ≤ _ := by
      rw [prod_mul_distrib, prod_const, card_univ, Fintype.card_fin, Finset.prod_pow_eq_pow_sum,
        sum_const, card_univ, Fintype.card_perm, Fintype.card_fin, nsmul_eq_mul, mul_pow]
      rw [← Fin.sum_univ_eq_sum_range (fun i : ℕ => i) n, ← mul_assoc]
      exact mul_le_mul_of_nonneg_right
        (mul_le_mul_of_nonneg_right (by exact_mod_cast Nat.factorial_le_pow n) (by positivity))
        (by positivity)


theorem tdCap_le_of_capacityLE_bounded {K : Set ℂ} {r D : ℝ} (hr : 0 ≤ r)
    (hD : 0 < D) (hb : ∀ z ∈ K, ‖z‖ ≤ D) (h : CapacityLE K r) : tdCap K ≤ r := by
  by_contra! hbad
  obtain ⟨s, hs, hs'⟩ := exists_between hbad
  obtain ⟨t, ht, ht'⟩ := exists_between hs
  obtain ⟨B, hB, hq⟩ := monic_family hr ht hD hb h
  have ht0 := hr.trans_lt ht
  have hs0 := hr.trans_lt hs
  have hlim := tendsto_self_mul_const_pow_of_lt_one (div_nonneg ht0.le hs0.le)
    ((div_lt_one hs0).mpr ht')
  obtain ⟨m, hm, hsmall⟩ := ((eventually_ge_atTop (1 : ℕ)).and
    (hlim.eventually (gt_mem_nhds (show (0 : ℝ) < 1 / (3 * B) by positivity)))).exists
  change (m : ℝ) * (t / s) ^ m < 1 / (3 * B) at hsmall
  rw [div_pow, ← mul_div_assoc, div_lt_div_iff₀ (pow_pos hs0 _) (by positivity)] at hsmall
  let n := 2 * m + 1
  have hn : 2 ≤ n := by unfold n; omega
  have hmn : (n : ℝ) ≤ 3 * m := by exact_mod_cast (show n ≤ 3 * m by unfold n; omega)
  have he : n * B * t ^ m ≤ s ^ m := by
    calc
      _ ≤ 3 * m * B * t ^ m := by gcongr
      _ ≤ _ := by linarith
  apply hs'.not_ge
  have hbd : BddBelow (Set.range (fun j : {n : ℕ // 2 ≤ n} => tdN K j)) := by
    refine ⟨0, ?_⟩
    rintro _ ⟨j, rfl⟩
    exact Real.iSup_nonneg (fun z => Real.rpow_nonneg (pairProduct_nonneg z) _)
  refine (ciInf_le hbd ⟨n, hn⟩).trans (Real.iSup_le ?_ hs0.le)
  intro z
  have hsum : ∑ i ∈ range n, i = n * m := by
    rw [sum_range_id, show n - 1 = m * 2 by unfold n; omega, ← Nat.mul_assoc,
      Nat.mul_div_cancel _ (by decide : 0 < 2)]
  have hpair := pair_bound hB ht0 hq z
  rw [hsum, Nat.mul_comm n m, pow_mul, ← mul_pow] at hpair
  have hn' : 2 ≤ (n : ℝ) := by exact_mod_cast hn
  have hn0 : 0 < (n : ℝ) := by linarith
  have hm0 : 0 < (m : ℝ) := by exact_mod_cast hm
  have hn1 : (n : ℝ) - 1 = 2 * m := by unfold n; push_cast; ring
  change pairProduct z ^ ((2 : ℝ) / ((n : ℝ) * (n - 1))) ≤ s
  rw [hn1]
  refine (Real.rpow_le_rpow (pairProduct_nonneg z)
    (hpair.trans (pow_le_pow_left₀ (by positivity) he n)) (by positivity)).trans_eq ?_
  rw [← pow_mul, ← Real.rpow_natCast_mul hs0.le, Nat.cast_mul,
    show (m : ℝ) * n * (2 / (n * (2 * m))) = 1 by field_simp, Real.rpow_one]

theorem tdCap_le_of_capacityLE {K : Set ℂ} {r : ℝ} (hr : 0 ≤ r)
    (hu : ∀ z ∈ K, ‖z‖ = 1) (h : CapacityLE K r) : tdCap K ≤ r :=
  tdCap_le_of_capacityLE_bounded hr zero_lt_one (fun z hz => (hu z hz).le) h

theorem tdCap_arc {a : ℝ} (ha : 0 ≤ a) (ha1 : a ≤ 1) :
    tdCap {z : ℂ | ‖z‖ = 1 ∧ 1 - 2 * a ^ 2 ≤ z.re} = a := by
  apply le_antisymm
  · exact tdCap_le_of_capacityLE ha (fun _ hz => hz.1) (capacityLE_arc ha)
  · have hnn : 0 ≤ tdCap {z : ℂ | ‖z‖ = 1 ∧ 1 - 2 * a ^ 2 ≤ z.re} := by
      let : Nonempty {n : ℕ // 2 ≤ n} := ⟨⟨2, le_rfl⟩⟩
      exact le_ciInf fun _ => Real.iSup_nonneg fun z => Real.rpow_nonneg (pairProduct_nonneg z) _
    exact (capacityLE_arc_iff ha ha1 hnn).mp
      (capacityLE_of_tdCap_le hnn (fun z => z.property.1) le_rfl)

end
end BoydClean.Reciprocal

#print axioms BoydClean.Reciprocal.capacityLE_joukowski_pow
#print axioms BoydClean.Reciprocal.capacityLE_joukowski_one
#print axioms BoydClean.Reciprocal.capacityLE_of_weighted
#print axioms BoydClean.Reciprocal.capacityLE_arc_iff
#print axioms BoydClean.Reciprocal.tdCap_le_of_capacityLE_bounded
#print axioms BoydClean.Reciprocal.tdCap_arc
