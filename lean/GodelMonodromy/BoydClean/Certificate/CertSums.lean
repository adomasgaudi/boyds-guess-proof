import GodelMonodromy.BoydClean.Certificate.RootBounds
import GodelMonodromy.BoydClean.Arith.ResultantLog
import GodelMonodromy.BoydClean.Arith.Splitting

namespace BoydClean

open Polynomial Complex

noncomputable section

theorem outsideTrace_eq_sum_re (P : ℤ[X]) (n : ℕ) :
    outsideTrace P n = ((outsideRoots P).map fun β => (β ^ n - β⁻¹ ^ n).re).sum := by
  rw [outsideTrace, skewPowerSum, ← Complex.coe_reAddGroupHom, map_multiset_sum,
    Multiset.map_map]
  rfl

theorem sum_neg_log_norm_insideRoots {P : ℤ[X]} (hm : P.Monic) (hu : IsUnit (P.coeff 0))
    (hc : NoCircleRoot P) : ((insideRoots P).map (fun β => -Real.log ‖β‖)).sum = logMahler P := by
  have h0 : P.coeff 0 ≠ 0 := fun h => not_isUnit_zero (h ▸ hu)
  have hpos : ∀ y ∈ (insideRoots P).map (fun β => ‖β‖), 0 < y := by
    intro y hy
    obtain ⟨β, hβ, rfl⟩ := Multiset.mem_map.mp hy
    exact norm_pos_iff.mpr (root_ne_zero h0 (Multiset.mem_of_mem_filter hβ))
  have h := sum_log_eq_log_prod _ hpos
  rw [prod_norm_insideRoots hm hu hc, Real.log_exp, Multiset.map_map] at h
  rw [Multiset.sum_map_neg]
  have : ((insideRoots P).map (fun β => Real.log ‖β‖)).sum = -logMahler P := h
  rw [this, neg_neg]

theorem sum_split_by_circle {P : ℤ[X]} (hc : NoCircleRoot P) (f g h : ℂ → ℝ)
    (hf : ∀ β, f β = if 1 < ‖β‖ then g β else h β) :
    ((rts P).map f).sum = ((outsideRoots P).map g).sum + ((insideRoots P).map h).sum := by
  rw [rts_eq_inside_add_outside hc, Multiset.map_add, Multiset.sum_add, add_comm]
  congr 1
  · apply congrArg; apply Multiset.map_congr rfl
    intro β hβ; simp only [hf, (Multiset.mem_filter.mp hβ).2, ↓reduceIte]
  · apply congrArg; apply Multiset.map_congr rfl
    intro β hβ; simp only [hf, not_lt.mpr (Multiset.mem_filter.mp hβ).2.le, ↓reduceIte]

theorem sum_certStatistic {P : ℤ[X]} (hc : NoCircleRoot P) (C : CertData) :
    ((rts P).map (certStatistic C)).sum = C.sign * outsideTrace P C.n := by
  rw [sum_split_by_circle hc _ (fun β => C.sign * (β ^ C.n - β⁻¹ ^ C.n).re) (fun _ => 0)
    (fun β => by rw [certStatistic])]
  rw [Multiset.map_const', Multiset.sum_replicate, smul_zero, add_zero, outsideTrace_eq_sum_re,
    Multiset.sum_map_mul_left]

theorem sum_certBudget {P : ℤ[X]} (hm : P.Monic) (hu : IsUnit (P.coeff 0)) (hc : NoCircleRoot P)
    (C : CertData) (τ : ℝ) :
    ((rts P).map (certBudget C τ)).sum =
      ((P.natDegree : ℝ) - kIn P) * C.outerLevel + C.outerSlope / τ * logMahler P +
        (kIn P * C.innerLevel + C.innerSlope * logMahler P) := by
  rw [sum_split_by_circle hc _ (fun β => C.outerLevel + C.outerSlope / τ * Real.log ‖β‖)
    (fun β => C.innerLevel + C.innerSlope * (-Real.log ‖β‖)) (fun β => by rw [certBudget])]
  rw [Multiset.sum_map_add, Multiset.sum_map_add, Multiset.map_const', Multiset.map_const',
    Multiset.sum_replicate, Multiset.sum_replicate, Multiset.sum_map_mul_left,
    Multiset.sum_map_mul_left, sum_neg_log_norm_insideRoots hm hu hc, nsmul_eq_mul,
    nsmul_eq_mul, card_outsideRoots hm hc, Nat.cast_sub (kIn_le hm), logMahler, kIn]

end

end BoydClean
