import Mathlib.Analysis.SpecialFunctions.Complex.LogBounds
import GodelMonodromy.BoydClean.Statement

/-!
The kernel -log |1-z conj w| on the open unit disk is positive semidefinite.
A finite Blaschke product fixing zero pulls it back with norm bounded by
the degree. This provides a discrete route to arc comparison.
-/
namespace BoydClean.Reciprocal

open scoped ComplexConjugate
noncomputable section

def diskKernel (z w : ℂ) : ℝ := -Real.log ‖1 - z * conj w‖

theorem diskKernel_symm (z w : ℂ) : diskKernel z w = diskKernel w z := by
  unfold diskKernel
  rw [← Complex.norm_conj (1 - z * conj w), map_sub, map_one, map_mul, starRingEnd_self_apply,
    mul_comm]

theorem diskKernel_hasSum {z w : ℂ} (hz : ‖z‖ < 1) (hw : ‖w‖ < 1) :
    HasSum (fun n : ℕ => ((z ^ n * conj (w ^ n)) / n).re) (diskKernel z w) := by
  have h : ‖z * conj w‖ < 1 := by
    rw [norm_mul, Complex.norm_conj]
    exact (mul_le_of_le_one_right (norm_nonneg _) hw.le).trans_lt hz
  simpa only [mul_pow, map_pow, Complex.neg_re, Complex.log_re, diskKernel] using
    Complex.hasSum_re (Complex.hasSum_taylorSeries_neg_log h)

theorem diskKernel_psd {ι : Type*} [Fintype ι] (z : ι → ℂ) (c : ι → ℝ)
    (hz : ∀ i, ‖z i‖ < 1) :
    0 ≤ ∑ i, ∑ j, c i * c j * diskKernel (z i) (z j) := by
  have h : HasSum (fun n : ℕ => ∑ i, ∑ j, c i * c j *
        ((z i ^ n * conj (z j ^ n)) / n).re)
      (∑ i, ∑ j, c i * c j * diskKernel (z i) (z j)) :=
    hasSum_sum fun i _ => hasSum_sum fun j _ =>
      (diskKernel_hasSum (hz i) (hz j)).mul_left _
  apply h.nonneg
  intro n
  let s := ∑ i, (c i : ℂ) * z i ^ n
  have hs : 0 ≤ (s * conj s / n).re := by
    rw [Complex.mul_conj', ← Complex.ofReal_pow, ← Complex.ofReal_natCast,
      ← Complex.ofReal_div, Complex.ofReal_re]
    positivity
  convert hs using 1
  unfold s
  rw [map_sum, Finset.sum_mul, Finset.sum_div, Complex.re_sum]
  apply Finset.sum_congr rfl
  intro i _
  rw [Finset.mul_sum, Finset.sum_div, Complex.re_sum]
  apply Finset.sum_congr rfl
  intro j _
  rw [map_mul, Complex.conj_ofReal, ← Complex.re_ofReal_mul, Complex.ofReal_mul]
  congr 1
  ring

#print axioms diskKernel_psd


/-- Projection inequality. For each target point, subtract the fibre over
zero from the fibre over that point. Their potential difference is the
kernel evaluated on the image. Apply positivity to the original collection
taken with weight n, minus this signed collection. -/
theorem diskKernel_image_le {ι : Type*} [Fintype ι] {n : ℕ} (hn : 0 < n)
    (B : ℂ → ℂ) (z : ι → ℂ) (u : ι → Fin n → ℂ) (v : Fin n → ℂ)
    (hz : ∀ i, ‖z i‖ < 1) (hu : ∀ i k, ‖u i k‖ < 1) (hv : ∀ k, ‖v k‖ < 1)
    (hBu : ∀ i k, B (u i k) = B (z i)) (hBv : ∀ k, B (v k) = 0)
    (hf : ∀ i w, ‖w‖ < 1 →
      (∑ k, diskKernel w (u i k)) - (∑ k, diskKernel w (v k)) =
        diskKernel (B w) (B (z i))) :
    (∑ i, ∑ j, diskKernel (B (z i)) (B (z j))) ≤
      n * ∑ i, ∑ j, diskKernel (z i) (z j) := by
  let p : ι ⊕ (ι × Fin n) ⊕ (ι × Fin n) → ℂ :=
    Sum.elim z (Sum.elim (fun x => u x.1 x.2) (fun x => v x.2))
  let c : ι ⊕ (ι × Fin n) ⊕ (ι × Fin n) → ℝ :=
    Sum.elim (fun _ => n) (Sum.elim (fun _ => -1) (fun _ => 1))
  have hp : ∀ i, ‖p i‖ < 1 := by
    rintro (i | ⟨i, k⟩ | ⟨i, k⟩)
    · exact hz i
    · exact hu i k
    · exact hv k
  let V (w : ℂ) := ∑ j, c j * diskKernel w (p j)
  have he : ∀ w, ‖w‖ < 1 →
      V w = n * (∑ j, diskKernel w (z j)) - ∑ j, diskKernel (B w) (B (z j)) := by
    intro w hw
    simp only [V, p, c, Fintype.sum_sum_type, Fintype.sum_prod_type, Sum.elim_inl,
      Sum.elim_inr, neg_one_mul, one_mul, Finset.sum_neg_distrib, ← Finset.mul_sum,
      ← hf _ w hw, Finset.sum_sub_distrib]
    ring
  have zero (i : ι) : (∑ k, V (u i k)) - (∑ k, V (v k)) = 0 := by
    simp_rw [fun k => he (u i k) (hu i k), fun k => he (v k) (hv k), hBu, hBv]
    have h0 (a : ℂ) : diskKernel 0 a = 0 := by simp [diskKernel]
    simp only [h0, Finset.sum_const_zero, sub_zero, Finset.sum_sub_distrib,
      ← Finset.mul_sum, Finset.sum_const, Finset.card_univ, Fintype.card_fin, nsmul_eq_mul]
    rw [Finset.sum_comm (f := fun k j => diskKernel (u i k) (z j)),
        Finset.sum_comm (f := fun k j => diskKernel (v k) (z j))]
    have hsum : (∑ j, ∑ k, diskKernel (u i k) (z j)) -
        (∑ j, ∑ k, diskKernel (v k) (z j)) = ∑ j, diskKernel (B (z i)) (B (z j)) := by
      rw [← Finset.sum_sub_distrib]
      apply Finset.sum_congr rfl
      intro j _
      simpa only [diskKernel_symm (z j), diskKernel_symm (B (z j))] using hf i (z j) (hz j)
    rw [← hsum]
    ring
  have hpos : 0 ≤ ∑ i, c i * V (p i) := by
    simpa only [V, Finset.mul_sum, mul_assoc] using diskKernel_psd p c hp
  have hzsum : (∑ i, ((∑ k, V (u i k)) - ∑ k, V (v k))) = ∑ _i : ι, (0 : ℝ) :=
    Finset.sum_congr rfl fun i _ => zero i
  rw [Finset.sum_sub_distrib, Finset.sum_const_zero] at hzsum
  simp only [Fintype.sum_sum_type, Fintype.sum_prod_type, c, p, Sum.elim_inl, Sum.elim_inr,
    neg_one_mul, one_mul, Finset.sum_neg_distrib, ← Finset.mul_sum] at hpos
  rw [sub_eq_zero.mp hzsum, neg_add_cancel, add_zero] at hpos
  simp_rw [fun i => he (z i) (hz i)] at hpos
  rw [Finset.sum_sub_distrib, ← Finset.mul_sum] at hpos
  exact sub_nonneg.mp (nonneg_of_mul_nonneg_right hpos (by positivity : 0 < (n : ℝ)))

#print axioms diskKernel_image_le
end
end BoydClean.Reciprocal


namespace BoydClean.Reciprocal
open Polynomial
open scoped ComplexConjugate
noncomputable section

theorem monic_complex_eval_factor {p : ℂ[X]} (hp : p.Monic) {n : ℕ} (hn : p.natDegree = n) :
    ∃ a : Fin n → ℂ, ∀ z : ℂ, p.eval z = ∏ i, (z - a i) := by
  have hs : p.Splits := IsAlgClosed.splits _
  have hlen : p.roots.toList.length = n := by
    rw [Multiset.length_toList, hs.natDegree_eq_card_roots.symm, hn]
  rw [← hlen]
  exact ⟨fun i => p.roots.toList[i.1], fun z => by
    rw [hs.eval_eq_prod_roots_of_monic hp, Fin.prod_univ_fun_getElem _ (z - ·)]
    simp⟩

/-- A rational map with monic numerator and reflected denominator, fixing zero
and mapping the open disk into itself. -/
structure DiskQuotient (n : ℕ) where
  N : ℂ[X]
  D : ℂ[X]
  monic : N.Monic
  at_zero : N.eval 0 = 0
  degree : N.natDegree = n
  lower : D.natDegree < n
  inside : ∀ z : ℂ, ‖z‖ < 1 → ‖N.eval z‖ < ‖D.eval z‖
  outside : ∀ z : ℂ, 1 ≤ ‖z‖ → ‖D.eval z‖ ≤ ‖N.eval z‖ ∧ N.eval z ≠ 0
  reflect : ∀ z : ℂ, z ≠ 0 → z ^ n * conj (N.eval (conj z)⁻¹) = D.eval z

namespace DiskQuotient
variable {n : ℕ} (Q : DiskQuotient n)

def map (z : ℂ) : ℂ := Q.N.eval z / Q.D.eval z

theorem dne {z : ℂ} (hz : ‖z‖ < 1) : Q.D.eval z ≠ 0 :=
  norm_pos_iff.mp ((norm_nonneg _).trans_lt (Q.inside z hz))

theorem maps {z : ℂ} (hz : ‖z‖ < 1) : ‖Q.map z‖ < 1 := by
  rw [map, norm_div]
  exact (div_lt_one (norm_pos_iff.mpr (Q.dne hz))).mpr (Q.inside z hz)

theorem reflect' {z : ℂ} (hz : z ≠ 0) : z ^ n * conj (Q.D.eval (conj z)⁻¹) = Q.N.eval z := by
  rw [← Q.reflect _ (by simpa using hz), map_mul, map_pow, map_inv₀, starRingEnd_self_apply,
    starRingEnd_self_apply, ← mul_assoc, ← mul_pow, mul_inv_cancel₀ hz, one_pow, one_mul, inv_inv]

theorem fiber {w : ℂ} (hw : ‖w‖ < 1) :
    ∃ a : Fin n → ℂ, (∀ i, ‖a i‖ < 1) ∧ (∀ i, Q.map (a i) = w) ∧
      ∀ z : ℂ, Q.N.eval z - w * Q.D.eval z = ∏ i, (z - a i) := by
  have hd : (C w * Q.D).natDegree < Q.N.natDegree :=
    (natDegree_C_mul_le _ _).trans_lt (Q.lower.trans_eq Q.degree.symm)
  obtain ⟨a, ha⟩ := monic_complex_eval_factor
    (Q.monic.sub_of_left (degree_lt_degree hd))
    ((natDegree_sub_eq_left_of_natDegree_lt hd).trans Q.degree)
  simp only [eval_sub, eval_mul, eval_C] at ha
  have he (i : Fin n) : Q.N.eval (a i) = w * Q.D.eval (a i) := by
    apply sub_eq_zero.mp
    rw [ha]
    exact Finset.prod_eq_zero (Finset.mem_univ i) (sub_self _)
  have hi (i : Fin n) : ‖a i‖ < 1 := by
    by_contra! h
    obtain ⟨h₁, h₂⟩ := Q.outside (a i) h
    have hh' : ‖w‖ * ‖Q.D.eval (a i)‖ < ‖Q.N.eval (a i)‖ :=
      (mul_le_mul_of_nonneg_left h₁ (norm_nonneg w)).trans_lt
        (mul_lt_of_lt_one_left (norm_pos_iff.mpr h₂) hw)
    exact hh'.ne (by rw [← norm_mul, ← he])
  exact ⟨a, hi, fun i => (div_eq_iff (Q.dne (hi i))).mpr (he i), ha⟩


theorem reflected_fiber {w z : ℂ} {a : Fin n → ℂ}
    (he : ∀ x : ℂ, Q.N.eval x - w * Q.D.eval x = ∏ i, (x - a i)) (hz : z ≠ 0) :
    (∏ i, (1 - z * conj (a i))) = Q.D.eval z - conj w * Q.N.eval z := by
  have h := congrArg (fun x : ℂ => z ^ n * conj x) (he (conj z)⁻¹)

  rw [map_sub, map_mul, mul_sub, Q.reflect _ hz, mul_left_comm (z ^ n), Q.reflect' hz,
    map_prod] at h
  rw [h, show z ^ n = ∏ _i : Fin n, z by simp, ← Finset.prod_mul_distrib]
  apply Finset.prod_congr rfl
  intro i _
  rw [map_sub, map_inv₀, starRingEnd_self_apply, mul_sub, mul_inv_cancel₀ hz]

theorem sum_kernel {w z : ℂ} {a : Fin n → ℂ} (ha : ∀ i, ‖a i‖ < 1)
    (he : ∀ x : ℂ, Q.N.eval x - w * Q.D.eval x = ∏ i, (x - a i))
    (hz : ‖z‖ < 1) (hz0 : z ≠ 0) :
    (∑ k, diskKernel z (a k)) = -Real.log ‖Q.D.eval z - conj w * Q.N.eval z‖ := by
  have hne (k : Fin n) : 1 - z * conj (a k) ≠ 0 := by
    apply sub_ne_zero.mpr
    intro h
    have hh : ‖z * conj (a k)‖ < 1 := by
      rw [norm_mul, Complex.norm_conj]
      exact (mul_le_of_le_one_right (norm_nonneg _) (ha k).le).trans_lt hz
    rw [← h, norm_one] at hh
    exact lt_irrefl _ hh
  unfold diskKernel
  rw [← Q.reflected_fiber he hz0, norm_prod, Real.log_prod (fun i _ => norm_ne_zero_iff.mpr (hne i)),
    Finset.sum_neg_distrib]

/-- Discrete logarithmic energy contraction, with the exact factor given by
the degree of the disk map. No smoothness or separation of the tuple is needed. -/
theorem energy_le {ι : Type*} [Fintype ι] (z : ι → ℂ) (hz : ∀ i, ‖z i‖ < 1) :
    (∑ i, ∑ j, diskKernel (Q.map (z i)) (Q.map (z j))) ≤
      n * ∑ i, ∑ j, diskKernel (z i) (z j) := by
  obtain ⟨v, hv, hBv, hev⟩ := Q.fiber (w := 0) (by simp)
  choose u hu hBu heu using fun i => Q.fiber (Q.maps (hz i))
  refine diskKernel_image_le (Nat.zero_le _ |>.trans_lt Q.lower) Q.map z u v hz hu hv hBu hBv ?_
  intro i x hx
  by_cases hx0 : x = 0
  · simp [hx0, map, Q.at_zero, diskKernel]
  rw [Q.sum_kernel (hu i) (heu i) hx hx0, Q.sum_kernel hv hev hx hx0,
    map_zero, zero_mul, sub_zero]
  have hne : 1 - Q.map x * conj (Q.map (z i)) ≠ 0 := by
    apply sub_ne_zero.mpr
    intro h
    have hlt : ‖Q.map x * conj (Q.map (z i))‖ < 1 := by
      rw [norm_mul, Complex.norm_conj]
      exact (mul_le_of_le_one_right (norm_nonneg _) (Q.maps (hz i)).le).trans_lt (Q.maps hx)
    rw [← h, norm_one] at hlt
    exact lt_irrefl _ hlt
  have he : Q.D.eval x - conj (Q.map (z i)) * Q.N.eval x =
      Q.D.eval x * (1 - Q.map x * conj (Q.map (z i))) := by
    rw [show Q.map x = Q.N.eval x / Q.D.eval x from rfl]
    have := Q.dne hx
    field_simp
  rw [he, norm_mul, Real.log_mul (norm_ne_zero_iff.mpr (Q.dne hx)) (norm_ne_zero_iff.mpr hne)]
  unfold diskKernel
  ring

#print axioms energy_le

end DiskQuotient
end
end BoydClean.Reciprocal
