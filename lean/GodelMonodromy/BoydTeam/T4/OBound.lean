import Mathlib
import GodelMonodromy.BoydAssembly
import GodelMonodromy.BoydF345Chain.Chain
import GodelMonodromy.BoydTeam.T4.CertLemma

/-!
# T4: `sig O_n ≤ B` on a cell, for the actual polynomial `P` (AI-only, unrefereed)

Lean team member T4, 13 Dec 2026.  New file; edits nothing.

* `trivial_bound`: `|O_n| ≤ 2 n x · sinh(y)/y` for every `y ≥ n log house(P)` (BOYD-F.md "trivial bound":
  `|O_n| ≤ Σ_out 2 sinh(n t_j) ≤ 2 x sinh(nτ)/τ`).
* `obound_of_cell`: on a cell `[s1, s2] × [x1, x2]` containing `(1/d, x)`, if the cell value `Bcell` is at least the
  trivial value `2 n x2 · shc` (`shc ≥ sinh(y)/y`, `y = n L0 s2`) or at least the corner maximum of a valid
  certificate (`CertValid`, `s2 d0 ≤ 1`), then `sig O_n ≤ Bcell`.  This is the field `obound` of T10's `K2ARest`
  / T2's adaptive rows, reduced to the per-cell numerical facts (certificate conditions (C0)-(C2), the rational
  comparisons `Bcell ≥ …`) and `d log house(P) < L0`.
-/

namespace BoydTeam.T4

open Polynomial Complex BoydAssembly

noncomputable section

/-- `|Re(β^n - β^{-n})| ≤ 2 sinh(n log|β|)` for `|β| ≥ 1`. -/
theorem abs_re_term {β : ℂ} (hβ : 1 ≤ ‖β‖) (n : ℕ) :
    |(β ^ n - β⁻¹ ^ n).re| ≤ 2 * Real.sinh (n * Real.log ‖β‖) := by
  have hβ0 : β ≠ 0 := by intro h; rw [h, norm_zero] at hβ; linarith
  have hw : exp (Complex.log β) = β := Complex.exp_log hβ0
  have e : β ^ n - β⁻¹ ^ n = exp (n * Complex.log β) - exp (-(n * Complex.log β)) := by
    rw [Complex.exp_neg, Complex.exp_nat_mul, hw, inv_pow]
  rw [e, BoydF345A.CertOutside.re_sinh_term, Complex.log_re]
  have hs : 0 ≤ Real.sinh (n * Real.log ‖β‖) :=
    Real.sinh_nonneg_iff.mpr (mul_nonneg (Nat.cast_nonneg _) (Real.log_nonneg hβ))
  rw [abs_mul, abs_mul, abs_of_nonneg (by norm_num : (0:ℝ) ≤ 2), abs_of_nonneg hs]
  have := Real.abs_cos_le_one (n * (Complex.log β).im)
  nlinarith

/-- **Trivial bound.** `|O_n| ≤ 2 n x sinh(y)/y` for `y ≥ n log house(P)`, `y > 0`. -/
theorem trivial_bound {P : ℤ[X]} {β0 : ℂ} (hmax : ∀ β ∈ rts P, ‖β‖ ≤ ‖β0‖) (n : ℕ) (hn : 1 ≤ n) {y : ℝ}
    (hy0 : 0 < y) (hy : n * Real.log ‖β0‖ ≤ y) :
    |Oout P n| ≤ 2 * n * xOut P * (Real.sinh y / y) := by
  have hn' : (0 : ℝ) < n := by exact_mod_cast hn
  rw [Oout, re_multiset_sum]
  have hterm : ∀ β ∈ Rout P, |(β ^ n - β⁻¹ ^ n).re| ≤ 2 * n * (Real.sinh y / y) * Real.log ‖β‖ := by
    intro β hβ
    have hb := Multiset.mem_filter.mp hβ
    have ht : 0 < Real.log ‖β‖ := Real.log_pos hb.2
    have hnt : 0 < n * Real.log ‖β‖ := mul_pos hn' ht
    have hle : n * Real.log ‖β‖ ≤ y := le_trans
      (mul_le_mul_of_nonneg_left (Real.log_le_log (by linarith) (hmax β hb.1)) hn'.le) hy
    have hmono := sinh_div_mono hnt hle
    rw [div_le_div_iff₀ hnt hy0] at hmono
    have h1 := abs_re_term hb.2.le n
    have : Real.sinh (n * Real.log ‖β‖) ≤ n * Real.log ‖β‖ * (Real.sinh y / y) := by
      rw [mul_div_assoc', le_div_iff₀ hy0]; linarith
    nlinarith
  calc |((Rout P).map (fun β => (β ^ n - β⁻¹ ^ n).re)).sum|
      ≤ ((Rout P).map (fun β => |(β ^ n - β⁻¹ ^ n).re|)).sum := by
        have := Multiset.abs_sum_le_sum_abs (s := (Rout P).map (fun β => (β ^ n - β⁻¹ ^ n).re))
        rwa [Multiset.map_map] at this
    _ ≤ ((Rout P).map (fun β => 2 * n * (Real.sinh y / y) * Real.log ‖β‖)).sum :=
        Multiset.sum_map_le_sum_map _ _ hterm
    _ = 2 * n * xOut P * (Real.sinh y / y) := by
        rw [Multiset.sum_map_mul_left]
        have : ((Rout P).map (fun β => Real.log ‖β‖)).sum = xOut P := rfl
        rw [this]; ring

/-- **`sig O_n ≤ Bcell` on a cell, for `P`.**  The analytic content of `obound`. -/
theorem obound_of_cell {P : ℤ[X]} (hP : Admissible P) (hu : IsUnit (P.coeff 0)) (hnr : ¬ Reciprocal P)
    {L0 : ℝ} (hL0 : 0 < L0) {β0 : ℂ} (hβ0 : β0 ∈ rts P) (hmax : ∀ β ∈ rts P, ‖β‖ ≤ ‖β0‖)
    (hL : (P.natDegree : ℝ) * Real.log ‖β0‖ < L0)
    {s1 s2 x1 x2 sig Bcell shc : ℝ} {n : ℕ} (hn : 1 ≤ n) (hsig : sig = 1 ∨ sig = -1)
    (hs1 : s1 ≤ 1 / (P.natDegree : ℝ)) (hs2 : 1 / (P.natDegree : ℝ) ≤ s2)
    (hx1 : x1 ≤ xOut P) (hx2 : xOut P ≤ x2)
    (hshc : Real.sinh (n * L0 * s2) / (n * L0 * s2) ≤ shc)
    (hchoice : 2 * n * x2 * shc ≤ Bcell ∨ ∃ C : CertData, CertValid L0 C ∧ C.n = n ∧ C.sig = sig ∧
      s2 * C.d0 ≤ 1 ∧
      BoydF345Chain.cornerMax (BoydF345Chain.certBound C.lam L0 C.a C.w0 C.w1 (kIn P)) s1 s2 x1 x2 ≤ Bcell) :
    sig * Oout P n ≤ Bcell := by
  have hd : (0 : ℝ) < P.natDegree := by exact_mod_cast natDegree_pos hP
  have h1 := one_le_max hP hu hmax
  have hnu := BoydTeam.T1.noUnimodularRoot_of_not_reciprocal hP hnr
  have hx0 : 0 < xOut P := xOut_pos hβ0 h1 hnu
  have hn' : (0 : ℝ) < n := by exact_mod_cast hn
  -- trivial value
  have hs2pos : 0 < s2 := lt_of_lt_of_le (by positivity) hs2
  have hy0 : 0 < n * L0 * s2 := by positivity
  have hy : n * Real.log ‖β0‖ ≤ n * L0 * s2 := by
    rw [mul_assoc]
    apply mul_le_mul_of_nonneg_left _ hn'.le
    have : Real.log ‖β0‖ < L0 / P.natDegree := by rw [lt_div_iff₀ hd, mul_comm]; exact hL
    have : L0 / P.natDegree ≤ L0 * s2 := by
      rw [div_eq_mul_one_div]; exact mul_le_mul_of_nonneg_left hs2 hL0.le
    linarith
  have htb := trivial_bound hmax n hn hy0 hy
  have htriv : sig * Oout P n ≤ 2 * n * x2 * shc := by
    have h2 : sig * Oout P n ≤ |Oout P n| := by
      rcases hsig with h | h <;> rw [h]
      · rw [one_mul]; exact le_abs_self _
      · rw [neg_one_mul]; exact neg_le_abs _
    have hsd : 0 ≤ Real.sinh (n * L0 * s2) / (n * L0 * s2) := by
      apply div_nonneg _ hy0.le; exact Real.sinh_nonneg_iff.mpr hy0.le
    have h3 : 2 * n * xOut P * (Real.sinh (n * L0 * s2) / (n * L0 * s2)) ≤ 2 * n * x2 * shc := by
      apply mul_le_mul (mul_le_mul_of_nonneg_left hx2 (by positivity)) hshc hsd
        (mul_nonneg (by positivity) (by linarith))
    linarith
  apply BoydF345Chain.cellB_sound (k := kIn P) (d := P.natDegree) hL0.le hd hs1 hs2 hx1 hx2 htriv
  rcases hchoice with h | ⟨C, hv, hCn, hCs, hd0, hle⟩
  · exact Or.inl h
  · refine Or.inr ⟨⟨C.n, C.sig, C.d0, C.a, C.lam, C.w0, C.w1⟩, hCn, hCs, hd0, ?_, hle⟩
    exact certBound_of_valid hP hu hnr hL0 hv hβ0 hmax hL

end

end BoydTeam.T4

#print axioms BoydTeam.T4.trivial_bound
#print axioms BoydTeam.T4.obound_of_cell
