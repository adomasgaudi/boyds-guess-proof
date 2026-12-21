import Boyd.Wedge.Interfaces
import Boyd.Wedge.PairCosts
import Boyd.Wedge.Proximity

open AnalyticTools CertCheck

namespace BoydClean.Below

open Finset Polynomial
open scoped ComplexConjugate

noncomputable section

theorem weighted_summable {P : ℤ[X]} {L : ℕ} {h : ℝ} (hP : NonReciprocalUnit P)
    (hR : SmallHouse P) (hs : Spectral L h) : Summable fun n => weightedTerm P L h (n + 1) :=
  (summable_nat_add_iff 1).2 (energy_identity h hP hR hs.1).summable

private theorem pairCost_comm (P : ℤ[X]) (L : ℕ) (h : ℝ) (a b : ℂ) :
    pairCost P L h a b = pairCost P L h b a := by
  have hc : b * conj a = conj (a * conj b) := by simp [mul_comm]
  simp only [pairCost, resultantKernel, fejer, hc, ← map_pow, Complex.conj_re]
  rw [show (1 : ℂ) - conj (a * conj b) / (rho P : ℂ) ^ 4 = conj (1 - a * conj b / (rho P : ℂ) ^ 4) by
    simp, show (1 : ℂ) - conj (a * conj b) = conj (1 - a * conj b) by simp, Complex.norm_conj,
    Complex.norm_conj, show conj (a * conj b) / (rho P : ℂ) ^ 4 = conj (a * conj b / (rho P : ℂ) ^ 4)
    by simp]
  simp only [← map_pow, Complex.conj_re]

theorem weighted_bound {P : ℤ[X]} {L : ℕ} {h : ℝ} (hP : NonReciprocalUnit P)
    (hR : SmallHouse P) (hs : Spectral L h) : weightedEnergy P L h ≤ energyBudget P L h := by
  have hd := d_pos hP
  set I := insideRoots P
  set O := outsideRoots P
  have hI : ∀ a ∈ I, a ∈ rts P := fun _ => Multiset.mem_of_mem_filter
  have hO : ∀ a ∈ O, a ∈ rts P := fun _ => Multiset.mem_of_mem_filter

  have hdiag (S : Multiset ℂ) (hS : ∀ a ∈ S, a ∈ rts P) :
      (S.map fun a => pairCost P L h a a).sum ≤ pairSum S S (pairCost P L h) := by
    unfold pairSum
    refine Multiset.sum_map_le_sum_map _ _ fun a ha => ?_
    rw [← Multiset.cons_erase ha, Multiset.map_cons, Multiset.sum_cons]
    exact le_add_of_nonneg_right (Multiset.sum_nonneg fun x hx => by
      obtain ⟨b, hb, rfl⟩ := Multiset.mem_map.mp hx
      exact pair_nonneg hP hR hs (hS a ha) (hS b (Multiset.mem_of_mem_erase hb)))

  have hcross : (I.map fun b => 2 * Gamma L h (depth P b) *
      Real.log (Real.cosh (u P * depth P b))).sum ≤ pairSum I O (pairCost P L h) + pairSum O I (pairCost P L h) := by
    rw [show pairSum O I (pairCost P L h) = (I.map fun b => (O.map fun a => pairCost P L h a b).sum).sum
      from Multiset.sum_map_sum_map _ _, pairSum, ← Multiset.sum_map_add]
    refine Multiset.sum_map_le_sum_map _ _ fun b hb => ?_
    have hw : 0 < depth P b := neg_pos.mpr (mul_neg_of_pos_of_neg hd (Real.log_neg
      (norm_pos_iff.mpr (root_ne_zero hP.unit.ne_zero (hI b hb))) (Multiset.mem_filter.mp hb).2))
    have hG := zero_le_one.trans (gamma_one_le hs hw)
    have : Gamma L h (depth P b) * Real.log (Real.cosh (u P * depth P b)) ≤
        (O.map (pairCost P L h b)).sum :=
      (mul_le_mul_of_nonneg_left (root_potential hP hb) hG).trans (by
        rw [← Multiset.sum_map_mul_left]
        exact Multiset.sum_map_le_sum_map _ _ fun a ha => cross hP hR hs a ha b hb)
    rw [Multiset.map_congr rfl fun a _ => pairCost_comm P L h a b]
    linarith
  have hsplit : pairSum (rts P) (rts P) (pairCost P L h) =
      pairSum I I (pairCost P L h) + pairSum I O (pairCost P L h) + pairSum O I (pairCost P L h) + pairSum O O (pairCost P L h) := by
    rw [rts_eq_inside_add_outside hP.toCircleFreeUnit.noCircle]
    simp only [pairSum, Multiset.map_add, Multiset.sum_add, Multiset.sum_map_add]
    ring
  have hF : ∀ β ∈ rts P, (P.reverse.map (algebraMap ℤ ℂ)).eval β ≠ 0 := fun b hb he =>
    hP.notReciprocal (reciprocal_of_common_root hP.admissible (mem_aroots.mp hb).2
      (by rwa [eval_map, ← aeval_def] at he))
  have hres : 0 ≤ Real.log |(P.resultant P.reverse : ℝ)| :=
    (sum_log_norm_eval_nonneg hP.monic hF).trans_eq (sum_log_norm_eval_eq_log_abs_resultant hP.monic hF)
  have hId := Multiset.sum_map_le_sum_map _ _ fun b hb => diagonal_in hP hR hs b hb
  have hOd := Multiset.sum_map_le_sum_map _ _ fun a ha => diagonal_out hP hR hs a ha
  rw [weightedEnergy, ((hasSum_nat_add_iff' 1).2 (energy_identity h hP hR hs.1)).tsum_eq]
  simp only [energyBudget, rootAvg, fIn, Multiset.sum_map_add, sum_range_one, weightedTerm,
    energyTerm, Nat.cast_zero, zero_div, div_zero, mul_zero, sub_zero, hsplit]
  rw [sub_sub, sub_sub, sub_le_sub_iff_left, ← add_div, ← add_div, div_le_div_iff_of_pos_right hd]
  linarith [hdiag I hI, hdiag O hO]

end
end BoydClean.Below
