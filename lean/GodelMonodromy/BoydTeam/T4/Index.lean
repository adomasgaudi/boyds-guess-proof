import Mathlib
import GodelMonodromy.BoydAssembly
import GodelMonodromy.BoydF345.Logic
import GodelMonodromy.BoydF345A.S0Index
import GodelMonodromy.BoydTeam.T4.Series
import GodelMonodromy.BoydTeam.T4.Winding

/-!
# T4: the winding/index lemma `m ≤ min(k, d - k)` for the actual polynomial (AI-only, unrefereed)

Lean team member T4, 12 Dec 2026.  New file; edits nothing.

For a monic `P ∈ ℤ[X]` with `P(0) = ε = ±1`, not reciprocal (`P* ≠ ±P`), without roots on the unit circle,
with `k` roots inside and degree `d`:

* `Q := εP - P*` has at least `|d - 2k|` distinct zeros on the unit circle (`Q_roots_on_circle`): proof by the
  intermediate value theorem applied to `ψ(t) = d t - 2 A(t) - c`, `A` a continuous argument of `P(e^{it})`
  (`Winding.arg_lift`), `e^{ic} = ε`;
* hence (`BoydF345A.S0Index.index_lemma`) the first index `m` with `S_m ≠ 0` satisfies `m ≤ k` and `m ≤ d - k`
  (`index_bound`).
-/

namespace BoydTeam.T4

open Polynomial Complex

noncomputable section

/-- `P(z) = ∏_β (z - β)` over `ℂ`. -/
theorem eval_map_eq_prod {P : ℤ[X]} (hm : P.Monic) (z : ℂ) :
    (P.map (algebraMap ℤ ℂ)).eval z = ((rts P).map (fun β => z - β)).prod := by
  rw [map_eq_prod hm, eval_multiset_prod, Multiset.map_map]
  congr 1
  apply Multiset.map_congr rfl
  intro β _
  simp

/-- On the unit circle, `P*(z) = z^d · conj(P(z))`. -/
theorem eval_rev {P : ℤ[X]} (hm : P.Monic) {z : ℂ} (hz : ‖z‖ = 1) :
    ((P.reverse).map (algebraMap ℤ ℂ)).eval z
      = z ^ P.natDegree * (starRingEnd ℂ) ((P.map (algebraMap ℤ ℂ)).eval z) := by
  have hz0 : z ≠ 0 := by rintro rfl; simp at hz
  have hzi : z⁻¹ ≠ 0 := inv_ne_zero hz0
  letI : Invertible (z⁻¹) := invertibleOfNonzero hzi
  have h := eval₂_reverse_mul_pow (RingHom.id ℂ) (z⁻¹) (P.map (algebraMap ℤ ℂ))
  rw [invOf_eq_inv, inv_inv, eval₂_id, eval₂_id, hm.natDegree_map] at h
  have hconj : (starRingEnd ℂ) z = z⁻¹ := by
    rw [Complex.inv_def, ← Complex.sq_norm, hz]; simp
  have hc : (starRingEnd ℂ) ((P.map (algebraMap ℤ ℂ)).eval z) = (P.map (algebraMap ℤ ℂ)).eval z⁻¹ := by
    rw [eval_map, eval_map, ← hconj, Polynomial.hom_eval₂]
    congr 1
  rw [reverse_map_eq hm, hc, ← h, inv_pow]
  field_simp

/-- `Σ_{j ≤ d} q_j z^j = ε P(z) - P*(z)` with `q_j = ε p_j - p*_j`. -/
theorem Q_sum {P : ℤ[X]} (z : ℂ) :
    ∑ j ∈ Finset.range (P.natDegree + 1), ((eps P * P.coeff j - P.reverse.coeff j : ℤ) : ℂ) * z ^ j
      = (eps P : ℂ) * (P.map (algebraMap ℤ ℂ)).eval z - ((P.reverse).map (algebraMap ℤ ℂ)).eval z := by
  rw [eval_eq_sum_range' (n := P.natDegree + 1), eval_eq_sum_range' (n := P.natDegree + 1),
    Finset.mul_sum, ← Finset.sum_sub_distrib]
  · apply Finset.sum_congr rfl
    intro j _
    simp only [Polynomial.coeff_map, eq_intCast]
    push_cast; ring
  · calc ((P.reverse).map (algebraMap ℤ ℂ)).natDegree ≤ P.reverse.natDegree := natDegree_map_le
      _ ≤ P.natDegree := reverse_natDegree_le P
      _ < P.natDegree + 1 := Nat.lt_succ_self _
  · calc (P.map (algebraMap ℤ ℂ)).natDegree ≤ P.natDegree := natDegree_map_le
      _ < P.natDegree + 1 := Nat.lt_succ_self _

/-- **Root count on the circle.**  `Q = εP - P*` has at least `|d - 2k|` distinct (nonzero) roots. -/
theorem Q_roots_on_circle {P : ℤ[X]} (hm : P.Monic) (hu : IsUnit (P.coeff 0))
    (hnu : ∀ β ∈ rts P, ‖β‖ ≠ 1) :
    ∃ T : Finset ℂ, T.card = ((P.natDegree : ℤ) - 2 * (BoydAssembly.kIn P : ℤ)).natAbs ∧
      ∀ z ∈ T, z ≠ 0 ∧ (eps P : ℂ) * (P.map (algebraMap ℤ ℂ)).eval z
        - ((P.reverse).map (algebraMap ℤ ℂ)).eval z = 0 := by
  obtain ⟨ρ, A, hA, hA2, hPA⟩ := arg_lift (rts P) hnu
  set d := P.natDegree
  set k := BoydAssembly.kIn P
  have hk : Multiset.card ((rts P).filter (fun β => ‖β‖ < 1)) = k := rfl
  rw [hk] at hA2
  set c : ℝ := if eps P = 1 then 0 else Real.pi
  have hc : Complex.exp ((c : ℂ) * I) = (eps P : ℂ) := by
    rcases Int.isUnit_iff.mp hu with h | h
    · have : eps P = 1 := h
      simp [c, this]
    · have : eps P = -1 := h
      simp [c, this, Complex.exp_pi_mul_I]
  set ψ : ℝ → ℝ := fun t => d * t - 2 * A t - c
  have hψc : Continuous ψ := by
    exact ((continuous_const.mul continuous_id).sub (continuous_const.mul hA)).sub continuous_const
  have hψ2 : ψ (2 * Real.pi) = ψ 0 + 2 * Real.pi * (((d : ℤ) - 2 * (k : ℤ) : ℤ) : ℝ) := by
    simp only [ψ, hA2]; push_cast; ring
  obtain ⟨T, hT, hT2⟩ := ivt_count ψ hψc _ hψ2
  refine ⟨T.image ei, ?_, ?_⟩
  · rw [Finset.card_image_of_injOn, hT]
    intro s hs t ht hst
    exact ei_injOn ⟨(hT2 s hs).1, (hT2 s hs).2.1⟩ ⟨(hT2 t ht).1, (hT2 t ht).2.1⟩ hst
  · intro z hz
    obtain ⟨t, ht, rfl⟩ := Finset.mem_image.mp hz
    obtain ⟨-, -, n, hn⟩ := hT2 t ht
    refine ⟨ei_ne t, ?_⟩
    rw [eval_rev hm (norm_ei t), eval_map_eq_prod hm, hPA t]
    have hconj : (starRingEnd ℂ) ((ρ t : ℂ) * Complex.exp ((A t : ℂ) * I))
        = (ρ t : ℂ) * Complex.exp (-((A t : ℂ) * I)) := by
      rw [map_mul, Complex.conj_ofReal, ← Complex.exp_conj]
      simp
    have hpow : ei t ^ d = Complex.exp ((d * t : ℝ) * I) := by
      rw [ei, ← Complex.exp_nat_mul]; push_cast; ring_nf
    have hkey : Complex.exp ((d * t : ℝ) * I) * Complex.exp (-((A t : ℂ) * I))
        = (eps P : ℂ) * Complex.exp ((A t : ℂ) * I) := by
      rw [← Complex.exp_add, ← hc, ← Complex.exp_add]
      have e : d * t = 2 * A t + c + 2 * Real.pi * n := by
        have := hn; simp only [ψ] at this; linarith
      rw [e]
      have : ((2 * A t + c + 2 * Real.pi * n : ℝ) : ℂ) * I + -((A t : ℂ) * I)
          = (c : ℂ) * I + (A t : ℂ) * I + n * (2 * Real.pi * I) := by push_cast; ring
      rw [this, Complex.exp_add, Complex.exp_int_mul_two_pi_mul_I, mul_one, Complex.exp_add]
    rw [hconj, hpow]
    linear_combination (-(ρ t : ℂ)) * hkey

/-! ## The index bound -/

/-- `q_j = ε p_j - p*_j`. -/
def qco (P : ℤ[X]) (j : ℕ) : ℤ := eps P * P.coeff j - P.reverse.coeff j

theorem qco_sym {P : ℤ[X]} (hu : IsUnit (P.coeff 0)) :
    ∀ j ≤ P.natDegree, qco P (P.natDegree - j) = -eps P * qco P j := by
  intro j hj
  have h1 : P.reverse.coeff (P.natDegree - j) = P.coeff j := by
    rw [coeff_reverse, revAt_le (Nat.sub_le _ _), Nat.sub_sub_self hj]
  have h2 : P.reverse.coeff j = P.coeff (P.natDegree - j) := by
    rw [coeff_reverse, revAt_le hj]
  have he := eps_sq hu
  unfold qco
  rw [h1, h2]
  linear_combination (P.coeff j) * he

theorem qco_ne {P : ℤ[X]} (hu : IsUnit (P.coeff 0))
    (hnr : ¬ (P.reverse = P ∨ P.reverse = -P)) : ∃ j ≤ P.natDegree, qco P j ≠ 0 := by
  by_contra h
  push Not at h
  apply hnr
  have e : P.reverse = Polynomial.C (eps P) * P := by
    ext j
    rw [Polynomial.coeff_C_mul]
    by_cases hj : j ≤ P.natDegree
    · have := h j hj; unfold qco at this; linarith
    · push Not at hj
      rw [coeff_eq_zero_of_natDegree_lt hj, mul_zero]
      exact coeff_eq_zero_of_natDegree_lt (lt_of_le_of_lt (reverse_natDegree_le P) hj)
  rcases Int.isUnit_iff.mp hu with h1 | h1
  · left; rw [e, eps, h1, Polynomial.C_1, one_mul]
  · right; rw [e, eps, h1, Polynomial.C_neg, Polynomial.C_1, neg_one_mul]

/-- **Index lemma for `P`** (BOYD-F.md Lemma 2): the first index `m ≥ 1` with `S_m ≠ 0` satisfies
`m ≤ k` and `m ≤ d - k`, where `k` = number of roots inside the unit circle.  Hypotheses: `P` monic,
`P(0) = ±1`, `P* ≠ ±P`, no root on the unit circle. -/
theorem index_bound {P : ℤ[X]} (hm : P.Monic) (hu : IsUnit (P.coeff 0))
    (hnr : ¬ (P.reverse = P ∨ P.reverse = -P)) (hnu : ∀ β ∈ rts P, ‖β‖ ≠ 1) {m : ℕ}
    (hz : ∀ j, 1 ≤ j → j < m → Scoef P j = 0) :
    m ≤ BoydAssembly.kIn P ∧ m ≤ P.natDegree - BoydAssembly.kIn P := by
  have hk : BoydAssembly.kIn P ≤ P.natDegree := by
    rw [← BoydAssembly.card_rts hm]
    exact Multiset.card_le_card (Multiset.filter_le _ _)
  obtain ⟨T, hT, hT2⟩ := Q_roots_on_circle hm hu hnu
  have hε : eps P = 1 ∨ eps P = -1 := Int.isUnit_iff.mp hu
  refine BoydF345A.S0Index.index_lemma P.natDegree (BoydAssembly.kIn P) m hk (qco P) (eps P) hε
    (qco_sym hu) (fun j hj => q_vanish hm hu hz j hj) (qco_ne hu hnr) T hT.ge ?_
  intro z hzT
  obtain ⟨hz0, hzQ⟩ := hT2 z hzT
  refine ⟨hz0, ?_⟩
  rw [← hzQ, ← Q_sum]
  rfl

end

end BoydTeam.T4

#print axioms BoydTeam.T4.Q_roots_on_circle
#print axioms BoydTeam.T4.index_bound
