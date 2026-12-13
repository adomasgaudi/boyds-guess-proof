import Mathlib
import GodelMonodromy.BoydAssembly

/-!
# T5 / Newton: power sums of the roots of a monic integer polynomial

AI-written (Lean team member T5, 12 Dec 2026), unrefereed.

Let `P = x^d + a₁ x^{d-1} + ⋯ + a_d ∈ ℤ[x]` be monic of degree `d`, with complex roots `β₁ … β_d`
(with multiplicity), and power sums `s_k = Σ βᵢ^k`.  Put `a_0 = 1` and `a_j = 0` for `j > d`.

* `newton_complex` (Newton's identities, all `k ≥ 1`):  `Σ_{j<k} a_j s_{k-j} + k a_k = 0`.
* `newtonSeq_psum`: the integer sequence `nsum P` defined by the program's recursion
  (`rigor_search.js`, `newtonT`):  `s_0 = d`,  `s_k = -k a_k - Σ_{j=1}^{k-1} a_j s_{k-j}`,
  satisfies `(nsum P k : ℂ) = Σ βᵢ^k`.  In particular the power sums are integers.

So the program's exact integers `s[k]` are the power sums of the roots: this discharges the
"Newton's identities" part of `BoydAssembly.SearchOutput`.
-/

namespace BoydTeam.T5

open Polynomial Finset BoydAssembly

noncomputable section

/-- The program's coefficient `a_j` of `P = x^d + a₁ x^{d-1} + ⋯ + a_d`, with `a_j = 0` for `j > d`. -/
def acoef (P : ℤ[X]) (d j : ℕ) : ℤ := if j ≤ d then P.coeff (d - j) else 0

/-- `s_k = Σ βᵢ^k`, the power sum of the complex roots of `P` (with multiplicity). -/
def psumR (P : ℤ[X]) (k : ℕ) : ℂ := ((rts P).map (fun z => z ^ k)).sum

/-- **The program's recursion** (`newtonT` in `rigor_search.js`): `s_0 = d` and
`s_k = -k a_k - Σ_{j=1}^{k-1} a_j s_{k-j}` for `k ≥ 1` (with `a_j = 0` for `j > d`, so the sum
stops at `min(k-1, d)` as in the code).  The recursion determines `s` uniquely. -/
def NewtonSeq (P : ℤ[X]) (d : ℕ) (s : ℕ → ℤ) : Prop :=
  s 0 = d ∧ ∀ k : ℕ, 1 ≤ k → s k = -(k : ℤ) * acoef P d k - ∑ j ∈ Ico 1 k, acoef P d j * s (k - j)

/-! ## Newton's identity for a finite family, from Mathlib's `MvPolynomial.mul_esymm_eq_sum` -/

lemma newton_fin {n : ℕ} (f : Fin n → ℂ) (k : ℕ) :
    (k : ℂ) * (univ.val.map f).esymm k = (-1) ^ (k + 1) *
      ∑ a ∈ antidiagonal k with a.1 < k,
        (-1) ^ a.1 * (univ.val.map f).esymm a.1 * ((univ.val.map f).map (· ^ a.2)).sum := by
  have h := congrArg (MvPolynomial.aeval f) (MvPolynomial.mul_esymm_eq_sum (Fin n) ℂ k)
  simp only [map_mul, map_sum, map_pow, map_neg, map_one, map_natCast,
    MvPolynomial.aeval_esymm_eq_multiset_esymm] at h
  rw [h]
  congr 1
  apply sum_congr rfl
  intro a _
  congr 1
  simp only [MvPolynomial.psum, map_sum, map_pow, MvPolynomial.aeval_X, Multiset.map_map]
  rfl

lemma newton_multiset (R : Multiset ℂ) (k : ℕ) :
    (k : ℂ) * R.esymm k = (-1) ^ (k + 1) *
      ∑ a ∈ antidiagonal k with a.1 < k, (-1) ^ a.1 * R.esymm a.1 * (R.map (· ^ a.2)).sum := by
  have hR : R = univ.val.map (fun i : Fin R.toList.length => R.toList[i]) := by
    rw [Fin.univ_val_map]
    conv_lhs => rw [← Multiset.coe_toList R]
    congr 1
    exact (List.ofFn_getElem (xs := R.toList)).symm
  rw [hR]
  exact newton_fin _ k

/-- The antidiagonal sum with `i < k` is the sum over `i < k` with `l = k - i`. -/
lemma antidiag_lt_sum (g : ℕ → ℕ → ℂ) (k : ℕ) :
    ∑ a ∈ antidiagonal k with a.1 < k, g a.1 a.2 = ∑ i ∈ range k, g i (k - i) := by
  rw [sum_filter, Nat.sum_antidiagonal_eq_sum_range_succ_mk, sum_range_succ]
  simp only [lt_irrefl, ite_false, add_zero]
  apply sum_congr rfl
  intro i hi
  simp [mem_range.mp hi]

lemma newton_range (R : Multiset ℂ) (k : ℕ) :
    (k : ℂ) * R.esymm k = (-1) ^ (k + 1) *
      ∑ i ∈ range k, (-1) ^ i * R.esymm i * (R.map (· ^ (k - i))).sum := by
  rw [newton_multiset]
  congr 1
  exact antidiag_lt_sum (fun i l => (-1) ^ i * R.esymm i * (R.map (· ^ l)).sum) k

/-! ## Vieta: `e_i = (-1)^i a_i` -/

lemma rts_eq {P : ℤ[X]} : rts P = (P.map (Int.castRingHom ℂ)).roots := by
  rw [rts, aroots_def]; rfl

lemma esymm_eq_acoef {P : ℤ[X]} (hm : P.Monic) (i : ℕ) :
    (rts P).esymm i = (-1) ^ i * (acoef P P.natDegree i : ℂ) := by
  set Pc := P.map (Int.castRingHom ℂ) with hPc
  have hmc : Pc.Monic := hm.map _
  have hdeg : Pc.natDegree = P.natDegree := hm.natDegree_map _
  have hcard : Multiset.card Pc.roots = Pc.natDegree :=
    (splits_iff_card_roots.mp (IsAlgClosed.splits Pc))
  unfold acoef
  split_ifs with hi
  · have hk : P.natDegree - i ≤ Pc.natDegree := by rw [hdeg]; omega
    have h := coeff_eq_esymm_roots_of_card hcard hk
    rw [hmc.leadingCoeff, hdeg, Nat.sub_sub_self hi, one_mul] at h
    rw [hPc, coeff_map] at h
    have h' : ((P.coeff (P.natDegree - i) : ℤ) : ℂ) = (-1) ^ i * Pc.roots.esymm i := by
      simpa using h
    have hs : (-1 : ℂ) ^ i * (-1) ^ i = 1 := by rw [← mul_pow]; norm_num
    rw [rts_eq, ← hPc]
    linear_combination (-(-1 : ℂ) ^ i) * h' - Pc.roots.esymm i * hs
  · push Not at hi
    rw [Multiset.esymm_of_card_lt]
    · simp
    · rw [rts_eq, ← hPc, hcard, hdeg]; exact hi

lemma acoef_zero {P : ℤ[X]} (hm : P.Monic) : acoef P P.natDegree 0 = 1 := by
  simp [acoef, hm.coeff_natDegree]

/-- **Newton's identities** for a monic `P ∈ ℤ[X]` of degree `d`, `k ≥ 1`:
`Σ_{j<k} a_j s_{k-j} + k a_k = 0`, with `a_0 = 1`, `a_j = 0` for `j > d`, `s_k = Σ βᵢ^k`. -/
theorem newton_complex {P : ℤ[X]} (hm : P.Monic) (k : ℕ) :
    ∑ j ∈ range k, (acoef P P.natDegree j : ℂ) * psumR P (k - j)
      + (k : ℂ) * (acoef P P.natDegree k : ℂ) = 0 := by
  have h := newton_range (rts P) k
  have hsum : ∑ i ∈ range k, (-1 : ℂ) ^ i * (rts P).esymm i * ((rts P).map (· ^ (k - i))).sum
      = ∑ i ∈ range k, (acoef P P.natDegree i : ℂ) * psumR P (k - i) := by
    apply sum_congr rfl
    intro i _
    have hsi : (-1 : ℂ) ^ i * (-1) ^ i = 1 := by rw [← mul_pow]; norm_num
    rw [esymm_eq_acoef hm]
    unfold psumR
    linear_combination ((acoef P P.natDegree i : ℂ) * ((rts P).map (· ^ (k - i))).sum) * hsi
  rw [hsum, esymm_eq_acoef hm] at h
  have hs : (-1 : ℂ) ^ k * (-1) ^ k = 1 := by rw [← mul_pow]; norm_num
  linear_combination (-1 : ℂ) ^ k * h - (∑ i ∈ range k, (acoef P P.natDegree i : ℂ) * psumR P (k - i)
    + (k : ℂ) * (acoef P P.natDegree k : ℂ)) * hs

lemma psumR_zero {P : ℤ[X]} (hm : P.Monic) : psumR P 0 = P.natDegree := by
  simp [psumR, card_rts hm]

/-- The program's form: `s_k = -k a_k - Σ_{j=1}^{k-1} a_j s_{k-j}` (complex version). -/
theorem newton_step {P : ℤ[X]} (hm : P.Monic) {k : ℕ} (hk : 1 ≤ k) :
    psumR P k = -(k : ℂ) * (acoef P P.natDegree k : ℂ)
      - ∑ j ∈ Ico 1 k, (acoef P P.natDegree j : ℂ) * psumR P (k - j) := by
  have h := newton_complex hm k
  rw [range_eq_Ico, sum_eq_sum_Ico_succ_bot (by omega : 0 < k), acoef_zero hm] at h
  simp only [Int.cast_one, one_mul, Nat.sub_zero] at h
  linear_combination h

/-- The power sums of the roots of a monic integer polynomial are integers. -/
theorem psumR_int {P : ℤ[X]} (hm : P.Monic) : ∀ k : ℕ, ∃ z : ℤ, (z : ℂ) = psumR P k := by
  intro k
  induction k using Nat.strong_induction_on with
  | _ k ih =>
    rcases Nat.eq_zero_or_pos k with rfl | hk
    · exact ⟨P.natDegree, by rw [psumR_zero hm]; simp⟩
    · choose g hg using fun j : Ico 1 k => ih (k - j) (by have := mem_Ico.mp j.2; omega)
      refine ⟨-(k : ℤ) * acoef P P.natDegree k
        - ∑ j ∈ (Ico 1 k).attach, acoef P P.natDegree j * g j, ?_⟩
      rw [newton_step hm hk]
      push_cast
      congr 1
      rw [← sum_attach (Ico 1 k)]
      apply sum_congr rfl
      intro j _
      rw [hg j]

/-- The integer power sums `s_k` of the roots of `P` (defined by `psumR_int`). -/
def nsum (P : ℤ[X]) (hm : P.Monic) (k : ℕ) : ℤ := Classical.choose (psumR_int hm k)

theorem nsum_spec {P : ℤ[X]} (hm : P.Monic) (k : ℕ) : (nsum P hm k : ℂ) = psumR P k :=
  Classical.choose_spec (psumR_int hm k)

/-- **Newton's identities, program form**: the integer power sums of the roots satisfy the
recursion of `rigor_search.js` (`newtonT`). -/
theorem newtonSeq_nsum {P : ℤ[X]} (hm : P.Monic) : NewtonSeq P P.natDegree (nsum P hm) := by
  constructor
  · have h := nsum_spec hm 0
    rw [psumR_zero hm] at h
    exact_mod_cast h
  · intro k hk
    have h := nsum_spec hm k
    rw [newton_step hm hk] at h
    have h2 : ((nsum P hm k : ℤ) : ℂ) = (((-(k : ℤ) * acoef P P.natDegree k
        - ∑ j ∈ Ico 1 k, acoef P P.natDegree j * nsum P hm (k - j)) : ℤ) : ℂ) := by
      rw [h]; push_cast
      congr 1
      apply sum_congr rfl; intro j _; rw [nsum_spec hm]
    exact_mod_cast h2

/-- Uniqueness: any sequence satisfying the program's recursion is the power-sum sequence. -/
theorem newtonSeq_unique {P : ℤ[X]} {d : ℕ} {s t : ℕ → ℤ} (hs : NewtonSeq P d s)
    (ht : NewtonSeq P d t) : ∀ k, s k = t k := by
  intro k
  induction k using Nat.strong_induction_on with
  | _ k ih =>
    rcases Nat.eq_zero_or_pos k with rfl | hk
    · rw [hs.1, ht.1]
    · rw [hs.2 k hk, ht.2 k hk]
      congr 1
      apply sum_congr rfl
      intro j hj
      have := mem_Ico.mp hj
      rw [ih (k - j) (by omega)]

end

end BoydTeam.T5
