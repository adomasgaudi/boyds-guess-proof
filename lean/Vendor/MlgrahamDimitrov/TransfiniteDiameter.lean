-- Vendored from github.com/mlgraham/lean-eval-dimitrov-submission, commit 661e66a9 (2026-08-27),
-- file dimitrov/Submission/TransfiniteDiameter.lean. Apache License 2.0 (see LICENSE in this folder).
-- Changes: import paths Submission.* -> Vendor.MlgrahamDimitrov.*; port fixes for Lean 4.36 are marked PORT.
import Mathlib

/-!
# Transfinite diameter, combinatorially, and the Fekete polynomial bound

Mathlib has no notion of transfinite diameter or logarithmic capacity. This file builds the part
that approximation arguments actually consume, using **only** compactness and a maximality
argument — no potential theory, no equilibrium measure, no conformal maps.

For a compact `K ⊆ ℂ` we set

* `vdm a` — the Vandermonde-type product `∏_{i<j} ‖a i - a j‖` of a tuple;
* `fekete K n` — its maximum over `n`-tuples drawn from `K` (attained, by compactness).

The payoff is `exists_monic_mul_fekete_le`: from a maximising `n`-tuple one reads off a **monic**
polynomial of degree `n` whose sup-norm on `K` is controlled by `fekete K (n+1) / fekete K n`.
This is exactly the input an arithmetic-algebraization theorem of Pólya–Bertrandias type needs,
and it is obtained without defining capacity at all.
-/

open Finset Polynomial

namespace LeanEval.TransfiniteDiameter

/-- The Vandermonde-type product `∏_{j < i} ‖a i - a j‖`, written with an `if` so that the
`Fin.snoc` split below is a pair of `Fin.prod_univ_castSucc` rewrites. -/
noncomputable def vdm {n : ℕ} (a : Fin n → ℂ) : ℝ :=
  ∏ i : Fin n, ∏ j : Fin n, if j < i then ‖a i - a j‖ else 1

/-- Ordered index pairs `(i, j)` with `j < i`. -/
def lowerPairs (n : ℕ) : Finset (Fin n × Fin n) :=
  Finset.univ.filter fun p => p.2 < p.1

@[simp] theorem mem_lowerPairs {n : ℕ} {p : Fin n × Fin n} :
    p ∈ lowerPairs n ↔ p.2 < p.1 := by simp [lowerPairs]

/-- `vdm` as a single product over ordered pairs. -/
theorem vdm_eq_prod {n : ℕ} (a : Fin n → ℂ) :
    vdm a = ∏ p ∈ lowerPairs n, ‖a p.1 - a p.2‖ := by
  rw [lowerPairs, Finset.prod_filter, ← Finset.univ_product_univ, Finset.prod_product]
  rfl

theorem vdm_nonneg {n : ℕ} (a : Fin n → ℂ) : 0 ≤ vdm a :=
  Finset.prod_nonneg fun _ _ => Finset.prod_nonneg fun _ _ => by
    split_ifs
    · exact norm_nonneg _
    · exact zero_le_one

/-- A configuration of distinct points has strictly positive Vandermonde product. -/
theorem vdm_pos {n : ℕ} {a : Fin n → ℂ} (ha : Function.Injective a) : 0 < vdm a := by
  refine Finset.prod_pos fun i _ => Finset.prod_pos fun j _ => ?_
  split_ifs with hji
  · exact norm_pos_iff.mpr (sub_ne_zero.mpr fun h => absurd (ha h) (ne_of_gt hji))
  · exact zero_lt_one

/-- Tuples with every entry in `K`. -/
def tuples (K : Set ℂ) (n : ℕ) : Set (Fin n → ℂ) := Set.pi Set.univ fun _ => K

theorem isCompact_tuples {K : Set ℂ} (hK : IsCompact K) (n : ℕ) :
    IsCompact (tuples K n) :=
  isCompact_univ_pi fun _ => hK

theorem tuples_nonempty {K : Set ℂ} (hK : K.Nonempty) (n : ℕ) : (tuples K n).Nonempty := by
  obtain ⟨z, hz⟩ := hK
  exact ⟨fun _ => z, fun i _ => hz⟩

theorem continuous_vdm {n : ℕ} : Continuous (vdm (n := n)) := by
  unfold vdm
  refine continuous_finsetProd _ fun i _ => continuous_finsetProd _ fun j _ => ?_
  split_ifs
  · exact ((continuous_apply i).sub (continuous_apply j)).norm
  · exact continuous_const

/-- A maximising tuple exists: `K^n` is compact and `vdm` is continuous. -/
theorem exists_isMaxOn_vdm {K : Set ℂ} (hK : IsCompact K) (hne : K.Nonempty) (n : ℕ) :
    ∃ a ∈ tuples K n, IsMaxOn vdm (tuples K n) a :=
  (isCompact_tuples hK n).exists_isMaxOn (tuples_nonempty hne n) continuous_vdm.continuousOn

/-- **The Fekete quantity**: the largest Vandermonde product of an `n`-tuple from `K`. -/
noncomputable def fekete (K : Set ℂ) (n : ℕ) : ℝ := sSup (vdm '' tuples K n)

theorem le_fekete {K : Set ℂ} (hK : IsCompact K) {n : ℕ} {a : Fin n → ℂ}
    (ha : a ∈ tuples K n) : vdm a ≤ fekete K n := by
  exact le_csSup ((isCompact_tuples hK n).image continuous_vdm).bddAbove ⟨a, ha, rfl⟩

theorem fekete_nonneg {K : Set ℂ} (hK : IsCompact K) (hne : K.Nonempty) (n : ℕ) :
    0 ≤ fekete K n := by
  obtain ⟨a, ha⟩ := tuples_nonempty hne n
  exact (vdm_nonneg a).trans (le_fekete hK ha)

/-- Hence `fekete` is positive as soon as `K` carries `n` distinct points. -/
theorem fekete_pos {K : Set ℂ} (hK : IsCompact K) {n : ℕ} {a : Fin n → ℂ}
    (ha : Function.Injective a) (hmem : ∀ i, a i ∈ K) : 0 < fekete K n :=
  lt_of_lt_of_le (vdm_pos ha) (le_fekete hK fun i _ => hmem i)

/-- At a maximiser, `fekete` is attained. -/
theorem fekete_le_vdm {K : Set ℂ} {n : ℕ} {a : Fin n → ℂ}
    (ha : a ∈ tuples K n) (hmax : IsMaxOn vdm (tuples K n) a) : fekete K n ≤ vdm a := by
  refine csSup_le ⟨vdm a, a, ha, rfl⟩ ?_
  rintro y ⟨b, hb, rfl⟩
  exact hmax hb

/-- Appending a point multiplies the Vandermonde product by the distances to the new point. -/
theorem vdm_snoc {n : ℕ} (a : Fin n → ℂ) (z : ℂ) :
    vdm (Fin.snoc a z) = vdm a * ∏ j : Fin n, ‖z - a j‖ := by
  unfold vdm
  rw [Fin.prod_univ_castSucc]
  congr 1
  · refine Finset.prod_congr rfl fun i _ => ?_
    rw [Fin.prod_univ_castSucc]
    have hlast : ¬ (Fin.last n < i.castSucc) := by
      simp [not_lt, (Fin.castSucc_lt_last i).le]
    simp only [Fin.snoc_castSucc, Fin.snoc_last, Fin.castSucc_lt_castSucc_iff, hlast, if_false,
      mul_one]
  · rw [Fin.prod_univ_castSucc]
    simp only [Fin.snoc_castSucc, Fin.snoc_last, lt_irrefl, if_false, mul_one]
    exact Finset.prod_congr rfl fun j _ => by simp [Fin.castSucc_lt_last j]

/-- **`vdm` is the modulus of the Vandermonde determinant.** This connects the combinatorial
object the Fekete theory is built on to Mathlib's determinant API, and is what any argument passing
through row or column operations needs. -/
theorem vdm_eq_norm_det_vandermonde {n : ℕ} (a : Fin n → ℂ) :
    vdm a = ‖(Matrix.vandermonde a).det‖ := by
  rw [Matrix.det_vandermonde, vdm_eq_prod]
  simp only [norm_prod]
  rw [Finset.prod_sigma' Finset.univ (fun i : Fin n => Finset.Ioi i)
    (fun i j => ‖a j - a i‖)]
  refine Finset.prod_nbij (i := fun p : Fin n × Fin n => (⟨p.2, p.1⟩ : Σ _ : Fin n, Fin n))
    ?_ ?_ ?_ ?_
  · intro p hp
    simp only [mem_lowerPairs] at hp
    simp [Finset.mem_sigma, Finset.mem_Ioi, hp]
  · intro p _ q _ h
    have h1 := congrArg Sigma.fst h
    have h2 : p.1 = q.1 := by
      simpa using congrArg (fun x : Σ _ : Fin n, Fin n => x.2) h
    exact Prod.ext h2 (by simpa using h1)
  · rintro ⟨i, j⟩ hq
    simp only [Finset.mem_coe, Finset.mem_sigma, Finset.mem_univ, Finset.mem_Ioi,
      true_and] at hq
    exact ⟨(j, i), by simpa [mem_lowerPairs] using hq, rfl⟩
  · intro p _
    rfl

/-- **Replacing the last Vandermonde column by a monic polynomial's values leaves the determinant
unchanged.** This is the column operation at the heart of the `d ≤ τ` direction: `p` monic of
degree `n` means its top coefficient is `1`, and every lower-order term is a multiple of a column
already present. -/
theorem det_vandermonde_updateCol_eval {n : ℕ} (a : Fin (n + 1) → ℂ) {p : ℂ[X]}
    (hmon : p.Monic) (hdeg : p.natDegree = n) :
    ((Matrix.vandermonde a).updateCol (Fin.last n) (fun k => p.eval (a k))).det
      = (Matrix.vandermonde a).det := by
  have hcol : (fun k => p.eval (a k))
      = fun k => ∑ i : Fin (n + 1), p.coeff i • (Matrix.vandermonde a) k i := by
    funext k
    have hlt : p.natDegree < n + 1 := by omega
    rw [Polynomial.eval_eq_sum_range' hlt, ← Fin.sum_univ_eq_sum_range]
    simp [Matrix.vandermonde, smul_eq_mul]
  rw [hcol, Matrix.det_updateCol_sum]
  have : p.coeff ((Fin.last n : Fin (n + 1)) : ℕ) = 1 := by
    simpa [hdeg] using hmon.coeff_natDegree
  rw [this, one_smul]

/-- The minors of a Vandermonde matrix along its last column are the Vandermonde matrices of the
deleted tuples. -/
theorem vandermonde_submatrix_last {n : ℕ} (a : Fin (n + 1) → ℂ) (i : Fin (n + 1))
    (col : Fin (n + 1) → ℂ) :
    (((Matrix.vandermonde a).updateCol (Fin.last n) col).submatrix i.succAbove
      (Fin.last n).succAbove) = Matrix.vandermonde (fun k : Fin n => a (i.succAbove k)) := by
  ext k l
  have hne : (Fin.last n).succAbove l ≠ Fin.last n := Fin.succAbove_ne _ _
  simp [Matrix.submatrix, Matrix.updateCol_ne hne, Matrix.vandermonde,
    Fin.succAbove_last]

/-- Delete the `k`-th entry of an `(n+1)`-tuple. -/
def delete {n : ℕ} (a : Fin (n + 1) → ℂ) (k : Fin (n + 1)) : Fin n → ℂ := a ∘ k.succAbove

theorem delete_mem_tuples {K : Set ℂ} {n : ℕ} {a : Fin (n + 1) → ℂ}
    (ha : a ∈ tuples K (n + 1)) (k : Fin (n + 1)) : delete a k ∈ tuples K n :=
  fun i _ => ha _ (Set.mem_univ _)

/-- The Vandermonde product of a deleted tuple is the product over the pairs avoiding `k`. -/
theorem vdm_delete {n : ℕ} (a : Fin (n + 1) → ℂ) (k : Fin (n + 1)) :
    vdm (delete a k) =
      ∏ p ∈ (lowerPairs (n + 1)).filter (fun p => p.1 ≠ k ∧ p.2 ≠ k), ‖a p.1 - a p.2‖ := by
  rw [vdm_eq_prod]
  refine Finset.prod_nbij (fun p => (k.succAbove p.1, k.succAbove p.2)) ?_ ?_ ?_ ?_
  · intro p hp
    simp only [mem_lowerPairs] at hp
    simp only [Finset.mem_filter, mem_lowerPairs]
    exact ⟨Fin.succAbove_lt_succAbove_iff.mpr hp, k.succAbove_ne p.1, k.succAbove_ne p.2⟩
  · intro p _ q _ h
    have h1 := congrArg Prod.fst h
    have h2 := congrArg Prod.snd h
    exact Prod.ext (k.succAbove_right_injective h1) (k.succAbove_right_injective h2)
  · intro q hq
    simp only [Finset.mem_coe, Finset.mem_filter, mem_lowerPairs] at hq
    obtain ⟨i, hi⟩ := Fin.exists_succAbove_eq hq.2.1
    obtain ⟨j, hj⟩ := Fin.exists_succAbove_eq hq.2.2
    refine ⟨(i, j), ?_, ?_⟩
    · simp only [Finset.mem_coe, mem_lowerPairs]
      rw [← Fin.succAbove_lt_succAbove_iff (p := k), hi, hj]
      exact hq.1
    · exact Prod.ext hi hj
  · intro p _
    rfl

/-- **The deletion identity.** Every ordered pair survives exactly `n - 1` of the `n + 1`
deletions, so the product of the deleted Vandermonde products is a power of the original. -/
theorem prod_vdm_delete {n : ℕ} (a : Fin (n + 1) → ℂ) :
    ∏ k : Fin (n + 1), vdm (delete a k) = vdm a ^ (n - 1) := by
  simp only [vdm_delete]
  rw [Finset.prod_comm' (t' := lowerPairs (n + 1))
    (s' := fun p => Finset.univ.filter fun k => p.1 ≠ k ∧ p.2 ≠ k)
    (by intro k p; simp only [Finset.mem_univ, Finset.mem_filter, true_and]; tauto)]
  rw [vdm_eq_prod, ← Finset.prod_pow]
  refine Finset.prod_congr rfl fun p hp => ?_
  rw [Finset.prod_const]
  congr 1
  simp only [mem_lowerPairs] at hp
  have hne : p.2 ≠ p.1 := hp.ne
  have hset : (Finset.univ.filter fun k : Fin (n + 1) => p.1 ≠ k ∧ p.2 ≠ k)
      = (Finset.univ.erase p.1).erase p.2 := by
    ext k
    constructor
    · intro h
      simp only [Finset.mem_filter, Finset.mem_univ, true_and] at h
      exact Finset.mem_erase.mpr
        ⟨Ne.symm h.2, Finset.mem_erase.mpr ⟨Ne.symm h.1, Finset.mem_univ _⟩⟩
    · intro h
      obtain ⟨h2, h1'⟩ := Finset.mem_erase.mp h
      obtain ⟨h1, -⟩ := Finset.mem_erase.mp h1'
      simp only [Finset.mem_filter, Finset.mem_univ, true_and]
      exact ⟨Ne.symm h1, Ne.symm h2⟩
  rw [hset, Finset.card_erase_of_mem (Finset.mem_erase.mpr ⟨hne, Finset.mem_univ _⟩),
    Finset.card_erase_of_mem (Finset.mem_univ _)]
  simp

/-- **The Fekete polynomial bound.** From a maximising `n`-tuple one reads off a monic polynomial
of degree `n` whose values on `K` are controlled by consecutive Fekete quantities. Stated
multiplicatively so that it holds unconditionally, including when `fekete K n = 0`. -/
theorem exists_monic_mul_fekete_le {K : Set ℂ} (hK : IsCompact K) (hne : K.Nonempty) (n : ℕ) :
    ∃ p : ℂ[X], p.Monic ∧ p.natDegree = n ∧
      ∀ z ∈ K, ‖p.eval z‖ * fekete K n ≤ fekete K (n + 1) := by
  obtain ⟨a, ha, hmax⟩ := exists_isMaxOn_vdm hK hne n
  refine ⟨∏ i : Fin n, (X - C (a i)), monic_prod_of_monic _ _ fun i _ => monic_X_sub_C _, ?_, ?_⟩
  · rw [natDegree_prod _ _ fun i _ => X_sub_C_ne_zero (a i)]
    simp
  · intro z hz
    have hsnoc : Fin.snoc a z ∈ tuples K (n + 1) := by
      intro i _
      rcases Fin.eq_castSucc_or_eq_last i with ⟨j, rfl⟩ | rfl
      · simpa [Fin.snoc_castSucc] using ha j (Set.mem_univ j)
      · simpa [Fin.snoc_last] using hz
    have h1 : vdm (Fin.snoc a z) ≤ fekete K (n + 1) := le_fekete hK hsnoc
    rw [vdm_snoc] at h1
    have h2 : ‖(∏ i : Fin n, (X - C (a i))).eval z‖ = ∏ j : Fin n, ‖z - a j‖ := by
      rw [eval_prod, norm_prod]
      exact Finset.prod_congr rfl fun j _ => by simp
    rw [h2]
    have hnn : (0:ℝ) ≤ ∏ j : Fin n, ‖z - a j‖ :=
      Finset.prod_nonneg fun _ _ => norm_nonneg _
    calc (∏ j : Fin n, ‖z - a j‖) * fekete K n
        ≤ (∏ j : Fin n, ‖z - a j‖) * vdm a :=
          mul_le_mul_of_nonneg_left (fekete_le_vdm ha hmax) hnn
      _ = vdm a * ∏ j : Fin n, ‖z - a j‖ := mul_comm _ _
      _ ≤ fekete K (n + 1) := h1

/-- **Monotonicity of the transfinite diameter, in integral form.** This is the classical
`d_{n+1} ≤ d_n` with all roots cleared: raising to the powers `n - 1` and `n + 1` makes both sides
the same power of `d`, so no `rpow` is needed. -/
theorem fekete_pow_le_pow {K : Set ℂ} (hK : IsCompact K) (hne : K.Nonempty) (n : ℕ) :
    fekete K (n + 1) ^ (n - 1) ≤ fekete K n ^ (n + 1) := by
  obtain ⟨a, ha, hmax⟩ := exists_isMaxOn_vdm hK hne (n + 1)
  have hfek : fekete K (n + 1) = vdm a :=
    le_antisymm (fekete_le_vdm ha hmax) (le_fekete hK ha)
  rw [hfek, ← prod_vdm_delete a]
  calc ∏ k : Fin (n + 1), vdm (delete a k)
      ≤ ∏ _k : Fin (n + 1), fekete K n :=
        Finset.prod_le_prod₀ (fun k _ => vdm_nonneg _) -- PORT: prod_le_prod -> prod_le_prod₀ (Mathlib rename)
          (fun k _ => le_fekete hK (delete_mem_tuples ha k))
    _ = fekete K n ^ (n + 1) := by simp

/-- Combining the Fekete polynomial bound with monotonicity: the `n`-th Fekete polynomial is
controlled by `fekete K (n+1)` alone, with the `n`-th quantity eliminated. Still rpow-free. -/
theorem exists_monic_pow_mul_le {K : Set ℂ} (hK : IsCompact K) (hne : K.Nonempty) (n : ℕ) :
    ∃ p : ℂ[X], p.Monic ∧ p.natDegree = n ∧
      ∀ z ∈ K, ‖p.eval z‖ ^ (n + 1) * fekete K (n + 1) ^ (n - 1)
        ≤ fekete K (n + 1) ^ (n + 1) := by
  obtain ⟨p, hmon, hdeg, hbd⟩ := exists_monic_mul_fekete_le hK hne n
  refine ⟨p, hmon, hdeg, fun z hz => ?_⟩
  have hfn : (0:ℝ) ≤ fekete K n := fekete_nonneg hK hne n
  have hpz : (0:ℝ) ≤ ‖p.eval z‖ := norm_nonneg _
  have step1 : (‖p.eval z‖ * fekete K n) ^ (n + 1) ≤ fekete K (n + 1) ^ (n + 1) :=
    pow_le_pow_left₀ (mul_nonneg hpz hfn) (hbd z hz) _
  rw [mul_pow] at step1
  exact le_trans (mul_le_mul_of_nonneg_left (fekete_pow_le_pow hK hne n) (pow_nonneg hpz _)) step1

/-- **The deliverable for arithmetic algebraization.** If `fekete K (n+1) ^ 2 ≤ ρ ^ (n(n+1))` —
i.e. the transfinite diameter of `K` is at most `ρ` at that stage — then `K` carries a monic
polynomial of degree `n` bounded by `ρ ^ n`.

This is exactly the hypothesis a Pólya–Bertrandias rationality theorem consumes, obtained with no
capacity theory, no equilibrium measure and no conformal map. -/
theorem exists_monic_le_pow {K : Set ℂ} (hK : IsCompact K) (hne : K.Nonempty) {ρ : ℝ}
    (hρ : 0 ≤ ρ) (n : ℕ) (hpos : 0 < fekete K (n + 1))
    (hfek : fekete K (n + 1) ^ 2 ≤ ρ ^ (n * (n + 1))) :
    ∃ p : ℂ[X], p.Monic ∧ p.natDegree = n ∧ ∀ z ∈ K, ‖p.eval z‖ ≤ ρ ^ n := by
  obtain ⟨p, hmon, hdeg, hbd⟩ := exists_monic_pow_mul_le hK hne n
  refine ⟨p, hmon, hdeg, fun z hz => ?_⟩
  have key : ‖p.eval z‖ ^ (n + 1) ≤ ρ ^ (n * (n + 1)) := by
    have h := hbd z hz
    rcases Nat.eq_zero_or_pos n with rfl | hn
    · have h2 : fekete K (0 + 1) ^ 2 ≤ 1 := by simpa using hfek
      have hf1 : fekete K (0 + 1) ≤ 1 := by
        nlinarith [h2, hpos, sq_nonneg (fekete K (0 + 1) - 1)]
      have h3 : ‖eval z p‖ ≤ fekete K (0 + 1) := by simpa using h
      simpa using h3.trans hf1
    · have hrhs : fekete K (n + 1) ^ (n + 1)
          = fekete K (n + 1) ^ 2 * fekete K (n + 1) ^ (n - 1) := by
        rw [← pow_add]; congr 1; omega
      rw [hrhs] at h
      exact (le_of_mul_le_mul_right h (pow_pos hpos (n - 1))).trans hfek
  have hpow : (ρ ^ n) ^ (n + 1) = ρ ^ (n * (n + 1)) := by rw [← pow_mul]
  exact le_of_pow_le_pow_left₀ (Nat.succ_ne_zero n) (pow_nonneg hρ n) (by rw [hpow]; exact key)

/-- **The `d ≤ τ` direction.** A monic polynomial of degree `n` bounded by `M` on `K` forces the
Fekete quantities to grow slowly: `δ_{n+1} ≤ (n+1) M δ_n`. Together with `exists_monic_le_pow`
(which is the `τ ≤ d` direction) this makes the transfinite diameter and the Chebyshev constant the
same number — neither of which Mathlib has. -/
theorem fekete_succ_le {K : Set ℂ} (hK : IsCompact K) (hne : K.Nonempty) {n : ℕ}
    {p : ℂ[X]} (hmon : p.Monic) (hdeg : p.natDegree = n) {M : ℝ}
    (hM : ∀ z ∈ K, ‖p.eval z‖ ≤ M) :
    fekete K (n + 1) ≤ ((n : ℝ) + 1) * M * fekete K n := by
  have hbound : ∀ a ∈ tuples K (n + 1), vdm a ≤ ((n : ℝ) + 1) * M * fekete K n := by
    intro a ha
    have hmem : ∀ i, a i ∈ K := fun i => ha i (Set.mem_univ i)
    -- the determinant is unchanged by the column replacement
    rw [vdm_eq_norm_det_vandermonde, ← det_vandermonde_updateCol_eval a hmon hdeg,
      Matrix.det_succ_column _ (Fin.last n)]
    refine le_trans (norm_sum_le _ _) ?_
    have hterm : ∀ i : Fin (n + 1),
        ‖(-1 : ℂ) ^ ((i : ℕ) + ((Fin.last n : Fin (n + 1)) : ℕ))
            * ((Matrix.vandermonde a).updateCol (Fin.last n) (fun k => p.eval (a k))) i
                (Fin.last n)
            * (((Matrix.vandermonde a).updateCol (Fin.last n)
                (fun k => p.eval (a k))).submatrix i.succAbove (Fin.last n).succAbove).det‖
          ≤ M * fekete K n := by
      intro i
      rw [norm_mul, norm_mul, norm_pow, norm_neg, norm_one, one_pow, one_mul,
        Matrix.updateCol_self, vandermonde_submatrix_last]
      refine mul_le_mul (hM (a i) (hmem i)) ?_ (norm_nonneg _) ?_
      · rw [← vdm_eq_norm_det_vandermonde]
        exact le_fekete hK fun k _ => hmem _
      · exact le_trans (norm_nonneg _) (hM (a i) (hmem i))
    refine le_trans (Finset.sum_le_sum fun i _ => hterm i) (le_of_eq ?_)
    rw [Finset.sum_const, Finset.card_univ, Fintype.card_fin, nsmul_eq_mul]
    push_cast
    ring
  refine csSup_le ?_ ?_
  · obtain ⟨a, ha⟩ := tuples_nonempty hne (n + 1)
    exact ⟨vdm a, a, ha, rfl⟩
  · rintro y ⟨a, ha, rfl⟩
    exact hbound a ha

end LeanEval.TransfiniteDiameter
