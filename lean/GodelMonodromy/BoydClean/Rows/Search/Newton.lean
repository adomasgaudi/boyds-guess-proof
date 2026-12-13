import GodelMonodromy.BoydClean.Basic.Roots
import Mathlib.RingTheory.MvPolynomial.Symmetric.NewtonIdentities
import Mathlib.RingTheory.Polynomial.Vieta

namespace BoydClean

open Polynomial Finset

noncomputable section

def revCoeff (P : ℤ[X]) (d j : ℕ) : ℤ := if j ≤ d then P.coeff (d - j) else 0

def powerSum (P : ℤ[X]) (k : ℕ) : ℂ := ((rts P).map (fun z => z ^ k)).sum

def NewtonSeq (P : ℤ[X]) (d : ℕ) (s : ℕ → ℤ) : Prop :=
  s 0 = d ∧
    ∀ k : ℕ, 1 ≤ k → s k = -(k : ℤ) * revCoeff P d k - ∑ j ∈ Ico 1 k, revCoeff P d j * s (k - j)

theorem newton_fin {n : ℕ} (f : Fin n → ℂ) (k : ℕ) :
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

theorem newton_multiset (R : Multiset ℂ) (k : ℕ) :
    (k : ℂ) * R.esymm k = (-1) ^ (k + 1) *
      ∑ a ∈ antidiagonal k with a.1 < k, (-1) ^ a.1 * R.esymm a.1 * (R.map (· ^ a.2)).sum := by
  have hR : R = univ.val.map (fun i : Fin R.toList.length => R.toList[i]) := by
    rw [Fin.univ_val_map]
    conv_lhs => rw [← Multiset.coe_toList R]
    congr 1
    exact (List.ofFn_getElem (xs := R.toList)).symm
  rw [hR]
  exact newton_fin _ k

theorem antidiag_lt_sum (g : ℕ → ℕ → ℂ) (k : ℕ) :
    ∑ a ∈ antidiagonal k with a.1 < k, g a.1 a.2 = ∑ i ∈ range k, g i (k - i) := by
  rw [sum_filter, Nat.sum_antidiagonal_eq_sum_range_succ_mk, sum_range_succ]
  simp only [lt_irrefl, ite_false, add_zero]
  apply sum_congr rfl
  intro i hi
  simp [mem_range.mp hi]

theorem newton_range (R : Multiset ℂ) (k : ℕ) :
    (k : ℂ) * R.esymm k = (-1) ^ (k + 1) *
      ∑ i ∈ range k, (-1) ^ i * R.esymm i * (R.map (· ^ (k - i))).sum := by
  rw [newton_multiset]
  congr 1
  exact antidiag_lt_sum (fun i l => (-1) ^ i * R.esymm i * (R.map (· ^ l)).sum) k

theorem rts_eq {P : ℤ[X]} : rts P = (P.map (Int.castRingHom ℂ)).roots := by
  rw [rts, aroots_def]; rfl

theorem esymm_eq_revCoeff {P : ℤ[X]} (hm : P.Monic) (i : ℕ) :
    (rts P).esymm i = (-1) ^ i * (revCoeff P P.natDegree i : ℂ) := by
  set Pc := P.map (Int.castRingHom ℂ) with hPc
  have hmc : Pc.Monic := hm.map _
  have hdeg : Pc.natDegree = P.natDegree := hm.natDegree_map _
  have hcard : Multiset.card Pc.roots = Pc.natDegree :=
    (splits_iff_card_roots.mp (IsAlgClosed.splits Pc))
  unfold revCoeff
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

theorem revCoeff_zero {P : ℤ[X]} (hm : P.Monic) : revCoeff P P.natDegree 0 = 1 := by
  simp [revCoeff, hm.coeff_natDegree]

theorem newton_complex {P : ℤ[X]} (hm : P.Monic) (k : ℕ) :
    ∑ j ∈ range k, (revCoeff P P.natDegree j : ℂ) * powerSum P (k - j)
      + (k : ℂ) * (revCoeff P P.natDegree k : ℂ) = 0 := by
  have h := newton_range (rts P) k
  have hsum : ∑ i ∈ range k, (-1 : ℂ) ^ i * (rts P).esymm i * ((rts P).map (· ^ (k - i))).sum
      = ∑ i ∈ range k, (revCoeff P P.natDegree i : ℂ) * powerSum P (k - i) := by
    apply sum_congr rfl
    intro i _
    have hsi : (-1 : ℂ) ^ i * (-1) ^ i = 1 := by rw [← mul_pow]; norm_num
    rw [esymm_eq_revCoeff hm]
    unfold powerSum
    linear_combination ((revCoeff P P.natDegree i : ℂ) * ((rts P).map (· ^ (k - i))).sum) * hsi
  rw [hsum, esymm_eq_revCoeff hm] at h
  have hs : (-1 : ℂ) ^ k * (-1) ^ k = 1 := by rw [← mul_pow]; norm_num
  linear_combination (-1 : ℂ) ^ k * h -
    (∑ i ∈ range k, (revCoeff P P.natDegree i : ℂ) * powerSum P (k - i) +
      (k : ℂ) * (revCoeff P P.natDegree k : ℂ)) * hs

theorem powerSum_zero {P : ℤ[X]} (hm : P.Monic) : powerSum P 0 = P.natDegree := by
  simp [powerSum, card_rts hm]

theorem newton_step {P : ℤ[X]} (hm : P.Monic) {k : ℕ} (hk : 1 ≤ k) :
    powerSum P k = -(k : ℂ) * (revCoeff P P.natDegree k : ℂ)
      - ∑ j ∈ Ico 1 k, (revCoeff P P.natDegree j : ℂ) * powerSum P (k - j) := by
  have h := newton_complex hm k
  rw [range_eq_Ico, sum_eq_sum_Ico_succ_bot (by omega : 0 < k), revCoeff_zero hm] at h
  simp only [Int.cast_one, one_mul, Nat.sub_zero] at h
  linear_combination h

theorem powerSum_int {P : ℤ[X]} (hm : P.Monic) : ∀ k : ℕ, ∃ z : ℤ, (z : ℂ) = powerSum P k := by
  intro k
  induction k using Nat.strong_induction_on with
  | _ k ih =>
    rcases Nat.eq_zero_or_pos k with rfl | hk
    · exact ⟨P.natDegree, by rw [powerSum_zero hm]; simp⟩
    · choose g hg using fun j : Ico 1 k => ih (k - j) (by have := mem_Ico.mp j.2; omega)
      refine ⟨-(k : ℤ) * revCoeff P P.natDegree k
        - ∑ j ∈ (Ico 1 k).attach, revCoeff P P.natDegree j * g j, ?_⟩
      rw [newton_step hm hk]
      push_cast
      congr 1
      rw [← sum_attach (Ico 1 k)]
      apply sum_congr rfl
      intro j _
      rw [hg j]

def intPowerSum (P : ℤ[X]) (hm : P.Monic) (k : ℕ) : ℤ := Classical.choose (powerSum_int hm k)

theorem intPowerSum_spec {P : ℤ[X]} (hm : P.Monic) (k : ℕ) :
    (intPowerSum P hm k : ℂ) = powerSum P k :=
  Classical.choose_spec (powerSum_int hm k)

theorem newtonSeq_intPowerSum {P : ℤ[X]} (hm : P.Monic) :
    NewtonSeq P P.natDegree (intPowerSum P hm) := by
  constructor
  · have h := intPowerSum_spec hm 0
    rw [powerSum_zero hm] at h
    exact_mod_cast h
  · intro k hk
    have h := intPowerSum_spec hm k
    rw [newton_step hm hk] at h
    have h2 : ((intPowerSum P hm k : ℤ) : ℂ) = (((-(k : ℤ) * revCoeff P P.natDegree k
        - ∑ j ∈ Ico 1 k, revCoeff P P.natDegree j * intPowerSum P hm (k - j)) : ℤ) : ℂ) := by
      rw [h]; push_cast
      congr 1
      apply sum_congr rfl; intro j _; rw [intPowerSum_spec hm]
    exact_mod_cast h2

end

end BoydClean
