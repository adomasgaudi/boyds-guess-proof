import GodelMonodromy.BoydClean.Reciprocal.HalisteAlgebra
import GodelMonodromy.BoydClean.Reciprocal.HalisteInterior
import GodelMonodromy.BoydClean.Reciprocal.HalisteSigns
import GodelMonodromy.BoydClean.Reciprocal.HalisteComparison

namespace BoydClean.Reciprocal.Endpoint
open Polynomial
open scoped ComplexConjugate
noncomputable section
variable {n : ℕ}

private theorem separate (t l : Fin n → ℝ) (hl : ∀ i, 0 < l i)
    (hs : ∑ i, l i < 2 * Real.pi)
    (hd : Pairwise (fun i j => Disjoint (arc (t i) (l i)) (arc (t j) (l j))))
    (z : ℂ) (hp : (endpointPoly t).eval z = 0) : (endpointPoly (t + l)).eval z ≠ 0 := by
  intro hq
  simp only [endpointPoly, eval_prod, eval_sub, eval_X, eval_C, Finset.prod_eq_zero_iff,
    sub_eq_zero, Pi.add_apply] at hp hq
  obtain ⟨i, _, hi⟩ := hp
  obtain ⟨j, _, hj⟩ := hq
  by_cases h : i = j
  · subst j
    have hu := (Finset.single_le_sum (f := l) (fun k _ => (hl k).le)
      (Finset.mem_univ i)).trans_lt hs
    have he := hi.symm.trans hj
    rw [Complex.ofReal_add, add_mul, Complex.exp_add] at he
    have he' : Complex.exp (l i * Complex.I) = 1 :=
      mul_left_cancel₀ (Complex.exp_ne_zero _) (by rw [← he, mul_one])
    have hn := phase_sq_ne (w := Complex.exp (((l i / 2 : ℝ) : ℂ) * Complex.I))
      (by rw [Complex.exp_ofReal_mul_I_im]; exact Real.sin_pos_of_pos_of_lt_pi (by linarith [hl i]) (by linarith))
    apply hn
    rw [sq, ← Complex.exp_add, ← add_mul, ← Complex.ofReal_add, add_halves, he']
  · exact Set.disjoint_left.mp (hd h) 
      (show z ∈ arc (t i) (l i) from ⟨t i, ⟨le_rfl, le_add_of_nonneg_right (hl i).le⟩, hi⟩)
      ⟨t j + l j, ⟨le_add_of_nonneg_right (hl j).le, le_rfl⟩, hj⟩

private theorem conj_unit {w : ℂ} (hw : ‖w‖ = 1) : conj w = w⁻¹ := by
  apply eq_inv_of_mul_eq_one_left
  rw [mul_comm, Complex.mul_conj, Complex.normSq_eq_norm_sq, hw]
  norm_num

private theorem reflection {N D : ℂ[X]} {w a : ℂ} {p q : ℂ[X]}
    (ha : ‖a‖ = 1) (hw : ‖w‖ = 1) (hi : 0 < w.im)
    (hn : ∀ z, N.eval z = (w ^ 2 * p.eval z - q.eval z) / (w ^ 2 - 1))
    (hd : ∀ z, D.eval z = (q.eval z - p.eval z) / (a * (w ^ 2 - 1)))
    {z : ℂ} (_hz : z ≠ 0)
    (hp : z ^ n * conj (p.eval (conj z)⁻¹) = conj a * p.eval z)
    (hq : z ^ n * conj (q.eval (conj z)⁻¹) = conj (w ^ 2 * a) * q.eval z) :
    z ^ n * conj (N.eval (conj z)⁻¹) = D.eval z := by
  have ha0 : a ≠ 0 := norm_ne_zero_iff.mp (by rw [ha]; exact one_ne_zero)
  have hw0 : w ≠ 0 := norm_ne_zero_iff.mp (by rw [hw]; exact one_ne_zero)
  have hv := sub_ne_zero.mpr (phase_sq_ne hi)
  have hv' : 1 - w ^ 2 ≠ 0 := sub_ne_zero.mpr (phase_sq_ne hi).symm
  rw [hn, hd, map_div₀, map_sub, map_sub, map_mul, map_one, ← mul_div_assoc,
    mul_sub, mul_left_comm (z ^ n), hp, hq, map_mul, map_pow, conj_unit hw, conj_unit ha,
    inv_pow, inv_eq_one_div, div_sub_one (pow_ne_zero 2 hw0)]
  field_simp
  ring

private theorem outer {N D : ℂ[X]}
    (href : ∀ z : ℂ, z ≠ 0 → z ^ n * conj (N.eval (conj z)⁻¹) = D.eval z)
    (hin : ∀ z : ℂ, ‖z‖ < 1 → ‖N.eval z‖ < ‖D.eval z‖)
    (hne : ∀ z, N.eval z = 0 → D.eval z ≠ 0)
    (z : ℂ) (hz : 1 ≤ ‖z‖) : ‖D.eval z‖ ≤ ‖N.eval z‖ ∧ N.eval z ≠ 0 := by
  have hz0 := norm_pos_iff.mp (zero_lt_one.trans_le hz)
  suffices h : ‖D.eval z‖ ≤ ‖N.eval z‖ by
    refine ⟨h, fun he => ?_⟩
    rw [he, norm_zero] at h
    exact (norm_pos_iff.mpr (hne z he)).not_ge h
  rw [← href z hz0, norm_mul, norm_pow, Complex.norm_conj]
  rcases hz.eq_or_lt with he | ht
  · rw [← he, one_pow, one_mul, conj_unit he.symm, inv_inv]
  have hi := hin (conj z)⁻¹ (by rw [norm_inv, Complex.norm_conj]; exact inv_lt_one_of_one_lt₀ ht)
  rw [← href _ (inv_ne_zero (by simpa using hz0)), norm_mul, norm_pow, norm_inv,
    Complex.norm_conj, Complex.norm_conj, map_inv₀, starRingEnd_self_apply, inv_inv] at hi
  rw [inv_pow, ← div_eq_inv_mul, lt_div_iff₀ (pow_pos (norm_pos_iff.mpr hz0) _), mul_comm] at hi
  exact hi.le

private theorem interior {w a p q : ℂ} (hw : ‖w‖ = 1) (ha : ‖a‖ = 1) (hi : 0 < w.im)
    (hr : (w * p / q).im < 0) :
    ‖(w ^ 2 * p - q) / (w ^ 2 - 1)‖ < ‖(q - p) / (a * (w ^ 2 - 1))‖ := by
  let r := w * p / q
  have hq : q ≠ 0 := by intro h; simp [h] at hr
  have hv := sub_ne_zero.mpr (phase_sq_ne hi)
  have he := norm_diff hw r
  have ht : ‖1 - w * r‖ < ‖w - r‖ := by
    have hh := mul_pos_of_neg_of_neg (show -4 * w.im < 0 by linarith) (show r.im < 0 from hr)
    nlinarith [norm_nonneg (w - r), norm_nonneg (1 - w * r)]
  rw [norm_div, norm_div, norm_mul a, ha, one_mul, div_lt_div_iff_of_pos_right (norm_pos_iff.mpr hv)]
  have h1 : w ^ 2 * p - q = -(1 - w * r) * q := by unfold r; field_simp; ring
  have h2 : w * (q - p) = (w - r) * q := by unfold r; field_simp
  rw [h1, norm_mul, norm_neg, ← one_mul ‖q - p‖, ← hw, ← norm_mul w (q - p), h2, norm_mul (w - r)]
  exact mul_lt_mul_of_pos_right ht (norm_pos_iff.mpr hq)

private theorem boundary {w a p q : ℂ} (hw : ‖w‖ = 1) (ha : ‖a‖ = 1) (hi : 0 < w.im)
    (hd : (q - p) / (a * (w ^ 2 - 1)) ≠ 0)
    (hr : q ≠ 0 → (w * p / q).im = 0 ∧ (w * p / q).re ≤ 0) :
    w.re ≤ (-(a * w)⁻¹ * (((w ^ 2 * p - q) / (w ^ 2 - 1)) /
      ((q - p) / (a * (w ^ 2 - 1))))).re := by
  have ha0 := norm_ne_zero_iff.mp (show ‖a‖ ≠ 0 by rw [ha]; exact one_ne_zero)
  have hw0 := norm_ne_zero_iff.mp (show ‖w‖ ≠ 0 by rw [hw]; exact one_ne_zero)
  have hv := sub_ne_zero.mpr (phase_sq_ne hi)
  have hd' : q - p ≠ 0 := fun h => hd (by rw [h, zero_div])
  by_cases hq : q = 0
  · apply le_of_eq
    congr 1
    subst q
    have hp : p ≠ 0 := by simpa using hd'
    field_simp
    ring
  · obtain ⟨hr1, hr2⟩ := hr hq
    refine (ratio_re hw hi hr1 hr2).trans_eq ?_
    congr 1
    have hne : w - w * p / q ≠ 0 := sub_ne_zero.mpr fun h => by
      have hh := congrArg Complex.im h
      linarith
    field_simp
    ring

set_option maxHeartbeats 800000 in
theorem haliste : HalisteStatement := by
  apply haliste_of_endpoints
  intro n hn t l hl hs hd
  let p := endpointPoly t
  let q := endpointPoly (t + l)
  let a := p.eval 0
  let w := Complex.exp (((∑ i, l i) / 2 : ℝ) * Complex.I)
  have hw : ‖w‖ = 1 := Complex.norm_exp_ofReal_mul_I _
  have ha : ‖a‖ = 1 := unit t
  have hi : 0 < w.im := by
    have hsum : 0 < ∑ i, l i := Finset.sum_pos (fun i _ => hl i)
      ⟨⟨0, hn⟩, Finset.mem_univ _⟩
    rw [show w = _ from rfl, Complex.exp_ofReal_mul_I_im]
    exact Real.sin_pos_of_pos_of_lt_pi (by linarith) (by linarith)
  have hv := sub_ne_zero.mpr (phase_sq_ne hi)
  let B := C (w ^ 2 - 1)⁻¹ * (q - p)
  let N := p - B
  let D := C a⁻¹ * B
  have hb : B.natDegree < n :=
    lt_of_le_of_lt (natDegree_C_mul_le _ _) (IsMonicOfDegree.natDegree_sub_lt
      (by omega) (deg (t + l)) (deg t))
  have hp : p.natDegree = n := (deg t).natDegree_eq
  have hneval (z : ℂ) : N.eval z = (w ^ 2 * p.eval z - q.eval z) / (w ^ 2 - 1) := by
    simp only [N, B, eval_sub, eval_mul, eval_C]
    field_simp
    ring
  have hdeval (z : ℂ) : D.eval z = (q.eval z - p.eval z) / (a * (w ^ 2 - 1)) := by
    simp only [D, B, eval_sub, eval_mul, eval_C, div_eq_mul_inv, mul_inv]
    ring
  have hs0 : q.eval 0 = w ^ 2 * a := shift t l
  have href (z : ℂ) (hz : z ≠ 0) :
      z ^ n * conj (N.eval (conj z)⁻¹) = D.eval z := by
    apply reflection ha hw hi hneval hdeval hz (reflect t hz)
    rw [← hs0]
    exact reflect (t + l) hz
  have hin (z : ℂ) (hz : ‖z‖ < 1) : ‖N.eval z‖ < ‖D.eval z‖ := by
    rw [hneval, hdeval]
    exact interior hw ha hi (endpointRatio_interior hn t l hl hs hd z hz)
  have hne (z : ℂ) (h : N.eval z = 0) : D.eval z ≠ 0 := by
    intro he
    rw [show D = C a⁻¹ * B from rfl, eval_mul, eval_C, mul_eq_zero, inv_eq_zero] at he
    have ha0 := norm_ne_zero_iff.mp (show ‖a‖ ≠ 0 by rw [ha]; exact one_ne_zero)
    have hB := he.resolve_left ha0
    rw [show N = p - B from rfl, eval_sub, hB, sub_zero] at h
    apply separate t l hl hs hd z h
    change q.eval z = 0
    simpa [B, eval_mul, eval_sub, h, hv] using hB
  have hbp : B.natDegree < p.natDegree := hb.trans_eq hp.symm
  let Q : DiskQuotient n := {
    N := N, D := D
    monic := (deg t).monic.sub_of_left (degree_lt_degree hbp)
    at_zero := by rw [hneval, hs0, show p.eval 0 = a from rfl, sub_self, zero_div]
    degree := (natDegree_sub_eq_left_of_natDegree_lt hbp).trans hp
    lower := lt_of_le_of_lt (natDegree_C_mul_le _ _) hb
    inside := hin
    outside := outer href hin hne
    reflect := href }
  refine ⟨Q, -(a * w)⁻¹, by simp [ha, hw], ?_⟩
  intro z hz
  obtain ⟨i, hi'⟩ := Set.mem_iUnion.mp hz
  have hz1 := arc_norm hi'
  have hz0 : z ≠ 0 := norm_ne_zero_iff.mp (by rw [hz1]; exact one_ne_zero)
  have he : ‖D.eval z‖ = ‖N.eval z‖ := by
    rw [← href z hz0, norm_mul, norm_pow, Complex.norm_conj, hz1, one_pow, one_mul,
      conj_unit hz1, inv_inv]
  have hD : D.eval z ≠ 0 := norm_ne_zero_iff.mp (by
    rw [he]; exact norm_ne_zero_iff.mpr ((Q.outside z hz1.ge).2))
  refine ⟨hD, ?_, ?_⟩
  · change ‖N.eval z / D.eval z‖ = 1
    rw [norm_div, ← he, div_self (norm_ne_zero_iff.mpr hD)]
  · change _ ≤ (-(a * w)⁻¹ * (N.eval z / D.eval z)).re
    rw [hneval, hdeval, ← Complex.exp_ofReal_mul_I_re]
    rw [hdeval] at hD
    exact boundary hw ha hi hD (endpointRatio_boundary t l hl hs hd z hz)

end
end BoydClean.Reciprocal.Endpoint
#print axioms BoydClean.Reciprocal.Endpoint.haliste
