import GodelMonodromy.BoydClean.Schur.Algorithm
import GodelMonodromy.BoydClean.Schur.SchurCohn

namespace BoydClean

open PowerSeries

noncomputable section

theorem constantCoeff_reverse_coe (u : Polynomial ℝ) :
    constantCoeff ((u.reverse : Polynomial ℝ) : ℝ⟦X⟧) = u.leadingCoeff := by
  rw [Polynomial.constantCoeff_coe, Polynomial.coeff_zero_reverse]

def blaschke (u : Polynomial ℝ) : ℝ⟦X⟧ := (u : ℝ⟦X⟧) * ((u.reverse : Polynomial ℝ) : ℝ⟦X⟧)⁻¹

theorem blaschke_mul_reverse {u : Polynomial ℝ} (hu : u ≠ 0) :
    blaschke u * ((u.reverse : Polynomial ℝ) : ℝ⟦X⟧) = u := by
  rw [blaschke, mul_assoc, PowerSeries.inv_mul_cancel _
    (by rw [constantCoeff_reverse_coe]; exact Polynomial.leadingCoeff_ne_zero.mpr hu), mul_one]

theorem coeff_zero_blaschke (u : Polynomial ℝ) : coeff 0 (blaschke u) = schurCohnParam u := by
  rw [coeff_zero_eq_constantCoeff_apply, blaschke, map_mul, PowerSeries.constantCoeff_inv,
    constantCoeff_reverse_coe, Polynomial.constantCoeff_coe, schurCohnParam, div_eq_mul_inv]

theorem blaschke_of_natDegree_eq_zero {u : Polynomial ℝ} (hu : u ≠ 0) (h0 : u.natDegree = 0) :
    blaschke u = 1 := by
  have hrev : u.reverse = u := by
    rw [Polynomial.eq_C_of_natDegree_eq_zero h0, Polynomial.reverse_C]
  have hunit : IsUnit (u : ℝ⟦X⟧) := by
    rw [isUnit_iff_constantCoeff, Polynomial.constantCoeff_coe]
    rw [Polynomial.eq_C_of_natDegree_eq_zero h0] at hu
    exact isUnit_iff_ne_zero.mpr (by simpa using hu)
  have e := blaschke_mul_reverse hu
  rw [hrev] at e
  exact hunit.mul_left_injective (show blaschke u * (u : ℝ⟦X⟧) = 1 * (u : ℝ⟦X⟧) by rw [e, one_mul])

theorem blaschke_mul_den {u : Polynomial ℝ} (hu : RootsInDisc u) (hn : 1 ≤ u.natDegree) :
    blaschke u * (1 + C (schurCohnParam u) * X * blaschke (schurCohnStep u)) =
      C (schurCohnParam u) + X * blaschke (schurCohnStep u) := by
  set A : ℝ⟦X⟧ := (u : ℝ⟦X⟧)
  set B : ℝ⟦X⟧ := ((u.reverse : Polynomial ℝ) : ℝ⟦X⟧)
  set A' : ℝ⟦X⟧ := ((schurCohnStep u : Polynomial ℝ) : ℝ⟦X⟧)
  set B' : ℝ⟦X⟧ := (((schurCohnStep u).reverse : Polynomial ℝ) : ℝ⟦X⟧)
  set g : ℝ⟦X⟧ := C (schurCohnParam u)
  set b' := blaschke (schurCohnStep u)
  have hu' : RootsInDisc (schurCohnStep u) := rootsInDisc_schurCohnStep hu hn
  have hc : blaschke u * B = A := blaschke_mul_reverse hu.ne_zero
  have hc' : b' * B' = A' := blaschke_mul_reverse hu'.ne_zero
  have hB' : B' = B - g * A := by
    simp only [B', B, g, A, reverse_schurCohnStep hu hn, Polynomial.coe_sub, Polynomial.coe_mul,
      Polynomial.coe_C]
  have hX : X * A' = A - g * B := by
    have := congrArg (fun q : Polynomial ℝ => (q : ℝ⟦X⟧)) (X_mul_schurCohnStep u hu.ne_zero)
    simpa only [Polynomial.coe_mul, Polynomial.coe_X, Polynomial.coe_sub,
      Polynomial.coe_C] using this
  have hB0 : B ≠ 0 := by
    intro h; have := congrArg constantCoeff h
    rw [constantCoeff_reverse_coe, map_zero] at this
    exact Polynomial.leadingCoeff_ne_zero.mpr hu.ne_zero this
  have hB0' : B' ≠ 0 := by
    intro h; have := congrArg constantCoeff h
    rw [constantCoeff_reverse_coe, map_zero] at this
    exact Polynomial.leadingCoeff_ne_zero.mpr hu'.ne_zero this
  have key : (blaschke u * (1 + g * X * b') - (g + X * b')) * (B * B') = 0 := by
    linear_combination (B' + g * X * b' * B') * hc + (g * X * A - X * B) * hc'
      + (A - g * B) * hB' + (g * A - B) * hX
  rcases mul_eq_zero.mp key with h | h
  · exact sub_eq_zero.mp h
  · exact absurd h (mul_ne_zero hB0 hB0')

theorem schurStep_blaschke {u : Polynomial ℝ} (hu : RootsInDisc u) (hn : 1 ≤ u.natDegree) :
    schurStep (blaschke u) = blaschke (schurCohnStep u) := by
  have hγ := abs_schurCohnParam_lt hu hn
  apply schurStep_eq_of_mul_den
  · rw [coeff_zero_blaschke, ← sq_abs]; nlinarith [abs_nonneg (schurCohnParam u)]
  · rw [coeff_zero_blaschke]; exact blaschke_mul_den hu hn

theorem schurSeq_blaschke {u : Polynomial ℝ} (hu : RootsInDisc u) {j : ℕ} (hj : j ≤ u.natDegree) :
    schurSeq (blaschke u) j = blaschke (schurCohnSeq u j) := by
  induction j with
  | zero => rfl
  | succ j ih =>
    rw [schurSeq, ih (by omega),
      schurStep_blaschke (rootsInDisc_schurCohnSeq hu (by omega))
        (by rw [natDegree_schurCohnSeq hu (by omega)]; omega)]
    rfl

theorem schurParam_blaschke {u : Polynomial ℝ} (hu : RootsInDisc u) {j : ℕ} (hj : j ≤ u.natDegree) :
    schurParam (blaschke u) j = schurCohnParam (schurCohnSeq u j) := by
  rw [schurParam, schurSeq_blaschke hu hj, coeff_zero_blaschke]

theorem abs_schurParam_blaschke_lt {u : Polynomial ℝ} (hu : RootsInDisc u) {j : ℕ}
    (hj : j < u.natDegree) : |schurParam (blaschke u) j| < 1 := by
  rw [schurParam_blaschke hu hj.le]
  exact abs_schurCohnParam_seq_lt hu hj

theorem schurParam_blaschke_natDegree {u : Polynomial ℝ} (hu : RootsInDisc u) :
    schurParam (blaschke u) u.natDegree = 1 := by
  rw [schurParam_blaschke hu le_rfl, schurCohnParam_seq_natDegree hu]

theorem blaschke_isSchur {u : Polynomial ℝ} (hu : RootsInDisc u) : IsSchur (blaschke u) := by
  induction h : u.natDegree generalizing u with
  | zero =>
    rw [blaschke_of_natDegree_eq_zero hu.ne_zero h]
    simpa using isSchur_C (κ := 1) (by simp)
  | succ n ih =>
    have h1 : 1 ≤ u.natDegree := by omega
    have hstep : IsSchur (blaschke (schurCohnStep u)) :=
      ih (rootsInDisc_schurCohnStep hu h1) (by rw [natDegree_schurCohnStep hu h1, h]; rfl)
    have hγ := abs_schurCohnParam_lt hu h1
    have hlt : (coeff 0 (blaschke u)) ^ 2 < 1 := by
      rw [coeff_zero_blaschke, ← sq_abs]; nlinarith [abs_nonneg (schurCohnParam u)]
    rw [← inverseSchurStep_schurStep hlt.ne, schurStep_blaschke hu h1]
    exact hstep.inverseSchurStep hlt.le

end

end BoydClean
