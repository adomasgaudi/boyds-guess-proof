import GodelMonodromy.BoydTeam.T8.SmythCore
import Mathlib.RingTheory.PowerSeries.Trunc

/-!
# T8: the Schur algorithm on truncation contractions

AI-only (Lean team member T8, 12-13 Dec 2026), unrefereed.  New file, edits nothing.

For a real power series `g` with `ContrR g` (multiplication by `g` is a contraction on every truncation, see
`SmythCore.lean`) and `γ = g(0)` with `γ² < 1`, the **Schur step** `g₁ = (g - γ)/(z (1 - γ g))` again
satisfies `ContrR` (`contr_sstep`).  The proof is the identity
`(a - γ b)² - (b - γ a)² = (1 - γ²)(a² - b²)`.  **Rigidity**: if `γ² = 1` then `g = γ` is constant
(`rigid`, from the first-order Schur bound).  Iterating, if some Schur parameter `γ_k` has `γ_k² = 1`, then `g`
is a rational function `N/D` with `deg D ≤ k`, `D(0) = 1` (`rational_of_rigid`).
-/

namespace BoydTeam.T8

open PowerSeries Finset

noncomputable section

/-- Möbius image `(g - γ)/(1 - γ g)`. -/
def mob (γ : ℝ) (g : ℝ⟦X⟧) : ℝ⟦X⟧ := (g - C γ) * (1 - C γ * g)⁻¹

theorem contr_mob {g : ℝ⟦X⟧} (hg : ContrR g) {γ : ℝ} (hγ : γ ^ 2 ≤ 1)
    (h0 : γ * coeff 0 g ≠ 1) : ContrR (mob γ g) := by
  intro N p
  set D : ℝ⟦X⟧ := 1 - C γ * g with hD
  have hD0 : constantCoeff D ≠ 0 := by
    rw [hD, map_sub, map_one, map_mul, constantCoeff_C, ← coeff_zero_eq_constantCoeff_apply]
    intro h; apply h0; linarith
  obtain ⟨w, hw⟩ : ∃ w, w = D⁻¹ * p := ⟨_, rfl⟩
  have hDw : D * w = p := by rw [hw, ← mul_assoc, PowerSeries.mul_inv_cancel _ hD0, one_mul]
  have hy : mob γ g * p = g * w - C γ * w := by
    rw [mob, ← hD, ← hDw]
    have : D * D⁻¹ = 1 := PowerSeries.mul_inv_cancel _ hD0
    linear_combination (g - C γ) * w * this
  have hp : p = w - C γ * (g * w) := by rw [← hDw, hD]; ring
  have key : ∀ j, (coeff j p) ^ 2 - (coeff j (mob γ g * p)) ^ 2 =
      (1 - γ ^ 2) * ((coeff j w) ^ 2 - (coeff j (g * w)) ^ 2) := by
    intro j
    rw [hy]
    conv_lhs => rw [hp]
    simp only [map_sub, coeff_C_mul]
    ring
  have hsum : ∑ j ∈ range N, ((coeff j p) ^ 2 - (coeff j (mob γ g * p)) ^ 2) =
      (1 - γ ^ 2) * (∑ j ∈ range N, (coeff j w) ^ 2 - ∑ j ∈ range N, (coeff j (g * w)) ^ 2) := by
    rw [sum_congr rfl (fun j _ => key j), ← mul_sum, sum_sub_distrib]
  have := hg N w
  have h1 : 0 ≤ (1 - γ ^ 2) * (∑ j ∈ range N, (coeff j w) ^ 2 - ∑ j ∈ range N, (coeff j (g * w)) ^ 2) :=
    mul_nonneg (by linarith) (by linarith)
  rw [← hsum, sum_sub_distrib] at h1
  linarith

/-- Shift `g ↦ (g - g(0))/z`, as coefficients. -/
def shiftR (g : ℝ⟦X⟧) : ℝ⟦X⟧ := PowerSeries.mk fun j => coeff (j + 1) g

theorem X_mul_shiftR {g : ℝ⟦X⟧} (h0 : coeff 0 g = 0) : X * shiftR g = g := by
  ext j
  rcases j with _ | j
  · simp [h0]
  · rw [coeff_succ_X_mul, shiftR, coeff_mk]

theorem contr_shiftR {g : ℝ⟦X⟧} (hg : ContrR g) (h0 : coeff 0 g = 0) : ContrR (shiftR g) := by
  intro N p
  set q : ℝ⟦X⟧ := ((trunc N p : Polynomial ℝ) : ℝ⟦X⟧) with hq
  have hqc : ∀ j, coeff j q = if j < N then coeff j p else 0 := by
    intro j; rw [hq, Polynomial.coeff_coe, coeff_trunc]
  -- coefficients `j < N` of `shiftR g * p` only see `p_0 .. p_{N-1}`
  have hlow : ∀ j < N, coeff j (shiftR g * p) = coeff j (shiftR g * q) := by
    intro j hj
    rw [coeff_mul, coeff_mul]
    apply sum_congr rfl
    intro x hx
    rw [hqc, if_pos (by have := Finset.mem_antidiagonal.mp hx; omega)]
  have hsh : ∀ j, coeff j (shiftR g * q) = coeff (j + 1) (g * q) := by
    intro j
    conv_rhs => rw [← X_mul_shiftR h0, mul_assoc, coeff_succ_X_mul]
  have h := hg (N + 1) q
  rw [sum_range_succ' (fun j => (coeff j (g * q)) ^ 2)] at h
  rw [sum_range_succ (fun j => (coeff j q) ^ 2), hqc N, if_neg (lt_irrefl N)] at h
  have e1 : ∑ j ∈ range N, (coeff j (shiftR g * p)) ^ 2 = ∑ j ∈ range N, (coeff (j + 1) (g * q)) ^ 2 := by
    apply sum_congr rfl; intro j hj; rw [hlow j (mem_range.mp hj), hsh]
  have e2 : ∑ j ∈ range N, (coeff j q) ^ 2 = ∑ j ∈ range N, (coeff j p) ^ 2 := by
    apply sum_congr rfl; intro j hj; rw [hqc, if_pos (mem_range.mp hj)]
  rw [e1, ← e2]
  nlinarith [sq_nonneg (coeff 0 (g * q))]

/-- The Schur step `g₁ = (g - γ)/(z (1 - γ g))`, `γ = g(0)`. -/
def sstep (g : ℝ⟦X⟧) : ℝ⟦X⟧ := shiftR (mob (coeff 0 g) g)

theorem coeff0_mob (g : ℝ⟦X⟧) (h : (coeff 0 g) ^ 2 < 1) : coeff 0 (mob (coeff 0 g) g) = 0 := by
  rw [mob, coeff_zero_eq_constantCoeff_apply, map_mul, map_sub, constantCoeff_C,
    ← coeff_zero_eq_constantCoeff_apply, sub_self, zero_mul]

theorem contr_sstep {g : ℝ⟦X⟧} (hg : ContrR g) (h : (coeff 0 g) ^ 2 < 1) : ContrR (sstep g) :=
  contr_shiftR (contr_mob hg h.le (by nlinarith)) (coeff0_mob g h)

/-- The defining relation of the Schur step: `g (1 + γ z g₁) = γ + z g₁`. -/
theorem sstep_rel {g : ℝ⟦X⟧} (h : (coeff 0 g) ^ 2 < 1) :
    g * (1 + C (coeff 0 g) * X * sstep g) = C (coeff 0 g) + X * sstep g := by
  set γ := coeff 0 g
  have hX : X * sstep g = mob γ g := X_mul_shiftR (coeff0_mob g h)
  set D : ℝ⟦X⟧ := 1 - C γ * g with hD
  have hD0 : constantCoeff D ≠ 0 := by
    rw [hD, map_sub, map_one, map_mul, constantCoeff_C, ← coeff_zero_eq_constantCoeff_apply]
    intro h'; nlinarith
  have hinv : D * D⁻¹ = 1 := PowerSeries.mul_inv_cancel _ hD0
  have hm : mob γ g * D = g - C γ := by rw [mob, ← hD, mul_assoc, mul_comm D⁻¹, hinv, mul_one]
  rw [mul_assoc (C γ), hX]
  rw [hD] at hm
  linear_combination (-1 : ℝ⟦X⟧) * hm

/-- **Rigidity**: a contraction with `g(0)² = 1` is constant. -/
theorem rigid {g : ℝ⟦X⟧} (hg : ContrR g) (h : (coeff 0 g) ^ 2 = 1) : g = C (coeff 0 g) := by
  ext n
  rcases n with _ | n
  · simp
  · have := (first_order hg (n := n + 1) (by omega)).2
    rw [h, sub_self] at this
    rw [coeff_C, if_neg (by omega)]
    exact abs_nonpos_iff.mp this

/-- Iterated Schur functions. -/
def schurSeq (g : ℝ⟦X⟧) : ℕ → ℝ⟦X⟧
  | 0 => g
  | k + 1 => sstep (schurSeq g k)

/-- Schur parameters. -/
def schurPar (g : ℝ⟦X⟧) (k : ℕ) : ℝ := coeff 0 (schurSeq g k)

theorem contr_schurSeq {g : ℝ⟦X⟧} (hg : ContrR g) :
    ∀ k, (∀ i < k, (schurPar g i) ^ 2 < 1) → ContrR (schurSeq g k)
  | 0, _ => hg
  | k + 1, h => contr_sstep (contr_schurSeq hg k (fun i hi => h i (by omega))) (h k (by omega))

/-- Every Schur parameter of a contraction has `γ_k² ≤ 1` (given the earlier ones are `< 1`). -/
theorem schurPar_sq_le {g : ℝ⟦X⟧} (hg : ContrR g) (k : ℕ) (h : ∀ i < k, (schurPar g i) ^ 2 < 1) :
    (schurPar g k) ^ 2 ≤ 1 :=
  (first_order (contr_schurSeq hg k h) (n := 1) le_rfl).1

/-- **Rational from rigidity**: if `γ_k² = 1` (earlier parameters `< 1`), then `g · D = N` for real
polynomials with `D(0) = 1` and `deg D ≤ k`. -/
theorem rational_of_rigid {g : ℝ⟦X⟧} (hg : ContrR g) :
    ∀ k, (∀ i < k, (schurPar g i) ^ 2 < 1) → (schurPar g k) ^ 2 = 1 →
      ∃ N D : Polynomial ℝ, D.coeff 0 = 1 ∧ D.natDegree ≤ k ∧ N.natDegree ≤ k ∧
        g * (D : ℝ⟦X⟧) = (N : ℝ⟦X⟧)
  | 0, _, h1 => by
    refine ⟨Polynomial.C (coeff 0 g), 1, by simp, by simp, by simp, ?_⟩
    have := rigid hg h1
    simp only [Polynomial.coe_one, mul_one, Polynomial.coe_C]
    exact this
  | k + 1, h, h1 => by
    -- apply the induction hypothesis to `sstep g`
    have h0 : (coeff 0 g) ^ 2 < 1 := h 0 (by omega)
    have hseq : ∀ j, schurSeq (sstep g) j = schurSeq g (j + 1) := by
      intro j
      induction j with
      | zero => rfl
      | succ j ih => simp only [schurSeq, ih]
    have hpar : ∀ j, schurPar (sstep g) j = schurPar g (j + 1) := by
      intro j; simp only [schurPar, hseq]
    obtain ⟨N1, D1, hD1, hdeg, hdegN, hrel⟩ := rational_of_rigid (contr_sstep hg h0) k
      (fun i hi => by rw [hpar]; exact h (i + 1) (by omega)) (by rw [hpar]; exact h1)
    set γ := coeff 0 g
    refine ⟨Polynomial.C γ * D1 + Polynomial.X * N1, D1 + Polynomial.C γ * Polynomial.X * N1, ?_, ?_, ?_, ?_⟩
    · simp [hD1]
    · have hX : (Polynomial.C γ * Polynomial.X : Polynomial ℝ).natDegree ≤ 1 :=
        (Polynomial.natDegree_C_mul_le _ _).trans Polynomial.natDegree_X_le
      refine (Polynomial.natDegree_add_le _ _).trans (max_le (by omega) ?_)
      exact (Polynomial.natDegree_mul_le).trans (by omega)
    · refine (Polynomial.natDegree_add_le _ _).trans (max_le ?_ ?_)
      · exact (Polynomial.natDegree_C_mul_le _ _).trans (by omega)
      · have hX1 : (Polynomial.X : Polynomial ℝ).natDegree ≤ 1 := Polynomial.natDegree_X_le
        exact (Polynomial.natDegree_mul_le).trans (by omega)
    · have e := sstep_rel h0
      simp only [Polynomial.coe_add, Polynomial.coe_mul, Polynomial.coe_C, Polynomial.coe_X]
      linear_combination (D1 : ℝ⟦X⟧) * e + (X - C γ * X * g) * hrel

/-- **HYPOTHESIS `DPTree`**: finiteness at depth 8 of the Dufresnoy–Pisot search tree below `61/40`, in Schur
form.  It is NOT Dufresnoy–Pisot's list of Pisot numbers; it only says that no admissible `(f, c, g)` has its
first eight Schur parameters all strictly inside `(-1, 1)`.  To be proved in Lean (`DPTreeProof.lean`). -/
def DPTree : Prop :=
  ∀ (f : PowerSeries ℤ) (c : ℝ) (g : PowerSeries ℝ), coeff 0 f = 1 → 40 / 61 < c → c < 1 →
    g * (1 - C c * X) = toR f * (C c - X) → ContrR g → ¬ (∀ i ≤ 7, (schurPar g i) ^ 2 < 1)


end

end BoydTeam.T8

#print axioms BoydTeam.T8.contr_sstep
#print axioms BoydTeam.T8.rational_of_rigid
