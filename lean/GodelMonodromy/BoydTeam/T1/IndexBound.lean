import Mathlib
import GodelMonodromy.BoydAssembly
import GodelMonodromy.BoydF345A.S0Index
import GodelMonodromy.BoydTeam.T1.NoUnimodular
import GodelMonodromy.BoydTeam.T1.CircleRoots

/-!
# T1: the index bound `m ≤ min(k, d − k)` (BOYD-F.md Lemma 2), fully in Lean

AI-only (Lean team member T1, 12 Dec 2026), unrefereed.  New file; edits nothing.

**Theorem** (`index_bound`).  Let `P ∈ ℤ[X]` be admissible (monic, irreducible, `P(0) ≠ 0`, not cyclotomic), with
`P(0) = ε = ±1`, not reciprocal, of degree `d`, with `k` roots of modulus `< 1`.  If the polynomial
`Q = εP − P*` (`P* = X^d P(1/X)`) has its coefficients of `z^0, …, z^{m-1}` equal to zero, then `m ≤ k` and
`m ≤ d − k`.

In the paper `m` is the first index with `S_m ≠ 0`, where `εP/P* = exp(Σ S_n z^n / n)`; then
`Q = P* (εP/P* − 1) = O(z^m)`, which is the hypothesis here (that link is power-series algebra, T4's file).

Ingredients: `noUnimodularRoot_of_not_reciprocal` (T1), `circle_roots` (T1: `Q` has `|d − 2k|` distinct roots on
the circle), and the algebraic part `BoydF345A.S0Index.index_lemma` (already in the repo).
-/

namespace BoydTeam.T1

open Polynomial BoydAssembly

noncomputable section

/-- The coefficients `q_j = ε p_j − p_{d−j}` of `Q = εP − P*`. -/
def qco (P : ℤ[X]) (j : ℕ) : ℤ := (C (P.coeff 0) * P - P.reverse).coeff j

theorem qco_eq {P : ℤ[X]} {j : ℕ} (hj : j ≤ P.natDegree) :
    qco P j = P.coeff 0 * P.coeff j - P.coeff (P.natDegree - j) := by
  rw [qco, coeff_sub, coeff_C_mul, coeff_reverse, revAt_le hj]

theorem natDegree_Q_le (P : ℤ[X]) : (C (P.coeff 0) * P - P.reverse).natDegree ≤ P.natDegree :=
  (natDegree_sub_le _ _).trans (max_le (natDegree_C_mul_le _ _) (reverse_natDegree_le P))

/-- **Index bound** (BOYD-F.md Lemma 2): `εP − P* = O(z^m)` implies `m ≤ k` and `m ≤ d − k`. -/
theorem index_bound {P : ℤ[X]} (hP : Admissible P) (hunit : IsUnit (P.coeff 0)) (hnr : ¬ Reciprocal P)
    (m : ℕ) (hvan : ∀ j < m, (C (P.coeff 0) * P - P.reverse).coeff j = 0) :
    m ≤ kIn P ∧ m ≤ P.natDegree - kIn P := by
  set d := P.natDegree with hd
  set ε := P.coeff 0 with hεdef
  have hε : ε = 1 ∨ ε = -1 := Int.isUnit_iff.mp hunit
  have hεε : ε * ε = 1 := by rcases hε with h | h <;> rw [h] <;> norm_num
  -- symmetry `q_{d-j} = -ε q_j`
  have hsym : ∀ j ≤ d, qco P (d - j) = -ε * qco P j := by
    intro j hj
    rw [qco_eq (by omega), qco_eq hj, show d - (d - j) = j by omega]
    linear_combination (P.coeff j) * hεε
  -- `Q ≠ 0`
  have hq : ∃ j ≤ d, qco P j ≠ 0 := by
    by_contra h
    push Not at h
    apply hnr
    have hQ : C ε * P - P.reverse = 0 := by
      ext j
      rw [coeff_zero]
      by_cases hj : j ≤ d
      · exact h j hj
      · exact coeff_eq_zero_of_natDegree_lt (lt_of_le_of_lt (natDegree_Q_le P) (by omega))
    have hrev : P.reverse = C ε * P := (sub_eq_zero.mp hQ).symm
    rcases hε with h1 | h1
    · left; rw [hrev, h1, C_1, one_mul]
    · right; rw [hrev, h1, C_neg, C_1, neg_one_mul]
  -- roots on the circle
  obtain ⟨T, hTc, hT⟩ := circle_roots hP.monic hP.coeff0
    (noUnimodularRoot_of_not_reciprocal hP hnr) ε hε
  have hroot : ∀ z ∈ T, z ≠ 0 ∧ ∑ j ∈ Finset.range (d + 1), (qco P j : ℂ) * z ^ j = 0 := by
    intro z hz
    obtain ⟨hz1, hzQ⟩ := hT z hz
    refine ⟨fun h => by rw [h, norm_zero] at hz1; exact zero_ne_one hz1, ?_⟩
    have e := aeval_eq_sum_range' (p := C ε * P - P.reverse)
      (Nat.lt_succ_of_le (natDegree_Q_le P)) z
    simp only [zsmul_eq_mul] at e
    have e2 : aeval z (C ε * P - P.reverse) = 0 := by
      rw [map_sub, map_mul, aeval_C, algebraMap_int_eq, eq_intCast, hzQ, sub_self]
    rw [e2] at e
    rw [e]
    rfl
  exact BoydF345A.S0Index.index_lemma d (kIn P) m (kIn_le hP) (qco P) ε hε hsym hvan hq T
    (by rw [hTc]; rfl) hroot

end

end BoydTeam.T1

#print axioms BoydTeam.T1.index_bound
