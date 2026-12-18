import GodelMonodromy.BoydClean.Rows.Reciprocal.Kronecker
import GodelMonodromy.BoydClean.Rows.Reciprocal.RootOfUnity
import GodelMonodromy.BoydClean.Arith.ResultantLog
import Mathlib.Algebra.Polynomial.Reverse

namespace BoydClean.Reciprocal

open Polynomial
open scoped ComplexConjugate

noncomputable section

/-- A nonzero integer resultant excludes strict contraction at all conjugates. -/
theorem exists_power_far {P : ℤ[X]} (hP : Admissible P) {m : ℕ} (hm : 0 < m) :
    ∃ z ∈ rts P, 1 ≤ ‖z ^ m - 1‖ := by
  let Q : ℤ[X] := X ^ m - 1
  have he (z : ℂ) : (Q.map (algebraMap ℤ ℂ)).eval z = z ^ m - 1 := by
    simp [Q]
  have hn : ∀ z ∈ rts P, (Q.map (algebraMap ℤ ℂ)).eval z ≠ 0 := by
    intro z hz
    rw [he, sub_ne_zero]
    exact hP.root_pow_ne_one ((mem_rts_iff hP.monic).mp hz) hm
  have hl : (1 : ℝ) ≤ |((resultant P Q P.natDegree Q.natDegree : ℤ) : ℝ)| := by
    exact_mod_cast Int.one_le_abs (resultant_ne_zero_of_eval_ne_zero hP.monic hn)
  rw [← Complex.norm_intCast, resultant_eq_prod_eval_roots hP.monic, Multiset.norm_prod,
    Multiset.map_map] at hl
  by_contra! h
  have hne : rts P ≠ 0 := by
    intro heq
    have hc := card_rts hP.monic
    rw [heq, Multiset.card_zero] at hc
    exact hP.natDegree_pos.ne' hc.symm
  have hh := Multiset.prod_map_lt_prod_map hne
    (fun z => ‖(Q.map (algebraMap ℤ ℂ)).eval z‖) (fun _ => (1 : ℝ))
    (fun z hz => norm_pos_iff.mpr (hn z hz)) (fun z hz => by rw [he]; exact h z hz)
  exact (not_lt.mpr hl) (by simpa [Multiset.map_const'] using hh)

/-- The powers may lie in different sectors before raising them to the common exponent. -/
theorem boyd_of_power_sector {P : ℤ[X]} (hP : Admissible P) {m : ℕ}
    (hm : 0 < m) (hd : m ≤ P.natDegree)
    (h : ∀ z ∈ rts P, (61 / 80 : ℝ) * ‖z ^ m‖ ≤ (z ^ m).re) : BoydIneq plastic P := by
  obtain ⟨z, hz, he⟩ := exists_power_far hP hm
  have hn := norm_pos_iff.mpr (pow_ne_zero m (root_ne_zero hP.coeff0 hz))
  have hs : ‖z ^ m - 1‖ ^ 2 = ‖z ^ m‖ ^ 2 + 1 - 2 * (z ^ m).re := by
    simp only [Complex.sq_norm, Complex.normSq_apply, Complex.sub_re, Complex.sub_im,
      Complex.one_re, Complex.one_im]
    ring
  have hb : (61 / 40 : ℝ) ≤ ‖z ^ m‖ := by
    apply le_of_mul_le_mul_right _ hn
    nlinarith [h z hz, show 1 ≤ ‖z ^ m - 1‖ ^ 2 from one_le_pow₀ he]
  rw [norm_pow] at hb
  rw [boydIneq_iff_house hP]
  exact plastic_rpow_three_halves_lt.le.trans
    ((hb.trans (pow_le_pow_left₀ (norm_nonneg _) (norm_le_house hz) _)).trans
      (pow_le_pow_right₀ (one_le_house hP) hd))

theorem boyd_of_real_powers {P : ℤ[X]} (hP : Admissible P) {m : ℕ}
    (hm : 0 < m) (hd : 2 * m ≤ P.natDegree)
    (h : ∀ z ∈ rts P, (z ^ m).im = 0) : BoydIneq plastic P := by
  refine boyd_of_power_sector hP (by omega : 0 < 2 * m) hd ?_
  intro z hz
  rw [Nat.mul_comm, pow_mul, norm_pow, Complex.sq_norm, Complex.normSq_apply, sq,
    Complex.mul_re, h z hz]
  nlinarith [sq_nonneg (z ^ m).re]

theorem boyd_of_totally_real {P : ℤ[X]} (hP : Admissible P) (hd : 2 ≤ P.natDegree)
    (h : ∀ z ∈ rts P, z.im = 0) : BoydIneq plastic P :=
  boyd_of_real_powers hP (m := 1) one_pos (by omega) (by simpa using h)

theorem boyd_reciprocal_quadratic {P : ℤ[X]} (hP : Admissible P) (hr : Reciprocal P)
    (hd : P.natDegree = 2) : BoydIneq plastic P := by
  apply boyd_of_totally_real hP hd.ge
  intro z hz
  by_contra hn
  have hne : conj z ≠ z := by
    intro h
    have hi := congrArg Complex.im h
    rw [Complex.conj_im] at hi
    exact hn (by linarith)
  have hc : conj z ∈ rts P := by
    rw [← rts_conj (P := P)]
    exact Multiset.mem_map.mpr ⟨z, hz, rfl⟩
  have hpair : rts P = {z, conj z} := by
    obtain ⟨w, hw⟩ := Multiset.exists_cons_of_mem hz
    have hcard := card_rts hP.monic
    rw [hw, Multiset.card_cons, hd] at hcard
    rw [hw, Multiset.mem_cons] at hc
    obtain ⟨t, ht⟩ := Multiset.exists_cons_of_mem (hc.resolve_left hne)
    rw [ht, Multiset.card_cons] at hcard
    have ht0 : t = 0 := Multiset.card_eq_zero.mp (by omega)
    rw [hw, ht, ht0]
    rfl
  have hu : IsUnit (P.coeff 0) := by
    have h := coeff_zero_reverse P
    rw [hP.monic.leadingCoeff] at h
    rcases hr with h' | h'
    · rw [h'] at h
      rw [h]
      exact isUnit_one
    · rw [h', coeff_neg] at h
      rw [show P.coeff 0 = -1 from neg_eq_iff_eq_neg.mp h]
      exact isUnit_one.neg
  have hp := abs_coeff_zero_eq_prod hP.monic
  rw [abs_coeff_zero_eq_one hu, hpair] at hp
  simp at hp
  have hnorm : ‖z‖ = 1 := by nlinarith [norm_nonneg z]
  obtain ⟨w, hw, hw'⟩ := exists_root_off_circle hP
  rw [hpair] at hw
  have hx : w = z ∨ w = conj z := by simpa using hw
  rcases hx with rfl | rfl <;> simp [hnorm] at hw'

end

end BoydClean.Reciprocal

#print axioms BoydClean.Reciprocal.boyd_of_power_sector
#print axioms BoydClean.Reciprocal.boyd_of_real_powers
#print axioms BoydClean.Reciprocal.boyd_reciprocal_quadratic