import GodelMonodromy.BoydTeam.T2.Affine4
import GodelMonodromy.BoydTeam.T10.K2Glue

/-!
# T2: chosen reduction data from Schur chains, for T10's row bundles (AI-only, unrefereed, 12 Dec 2026)

T10's bundles (`BoydTeam.T10.FRowGInputs`, `BoydTeam.T10.K2RowInputs`) take ONE chosen `ReductionData P` per `P`
(field `R`) and its index bound (field `index`).  Here:

* `CenAll m`: the concrete centre `C_m` for `m ≤ 4` (`C_1 = 0`, `C_2 = -4 S K γ1²`, `C_3`, `C_4` from
  `schur_poly.py` via `BoydF345.SchurAlgebra3/4`); `affineAll`: it is local and satisfies the affine formula.
* `SchurReductionData.toRD4`: the `ReductionData` built from the Schur chains with that centre
  (affine formula, slope and `O_m = -I'_m` proved).
* `SchurChooser k`, `chooserRD`, `chooserRD_index`: fill `FRowGInputs.R` / `.index` (and `K2RowInputs.R` /
  `.index`) from Schur chains, for `k ≤ 4`.
* `k2schur_toRD4`: discharges T10's hypothesis `K2Schur` (closed forms for `m ≤ 2`, incl. `S_1 = I_1 + O_1`
  when `m = 2`) for this datum, so `K2RowInputs.schur` becomes a theorem.
-/

namespace BoydTeam.T2

open Polynomial BoydAssembly

noncomputable section

/-- The centre `C_m` for `m ≤ 4` (for `m ≥ 4` it returns `C_4`; only `m ≤ 4` is used). -/
def CenAll : ℕ → ℝ → ℝ → (ℕ → ℝ) → ℝ
  | 0 => Cen1
  | 1 => Cen1
  | 2 => Cen2
  | 3 => Cen3
  | _ => Cen4

theorem affineAll (m : ℕ) (h1 : 1 ≤ m) (h4 : m ≤ 4) :
    CenLocal m (CenAll m) ∧ AffineFormula m (CenAll m) := by
  interval_cases m
  · exact ⟨cenLocal1, affine1⟩
  · exact ⟨cenLocal2, affine2⟩
  · exact ⟨cenLocal3, affine3⟩
  · exact ⟨cenLocal4, affine4⟩

/-- The reduction datum of `P` built from its Schur chains, for `m ≤ 4`. -/
def SchurReductionData.toRD4 {P : ℤ[X]} (R : SchurReductionData P) (h : R.m ≤ 4) : ReductionData P :=
  R.toRD (CenAll R.m) (affineAll R.m R.hm1 h).1 (affineAll R.m R.hm1 h).2

/-- HYPOTHESIS shape `SchurChooser k`: for every admissible unit non-reciprocal `P` with `k` roots in `|z| < 1`,
one chosen datum of Schur chains (`SchurReductionData P`). -/
abbrev SchurChooser (k : ℕ) : Type :=
  ∀ P : ℤ[X], Admissible P → IsUnit (P.coeff 0) → ¬ Reciprocal P → kIn P = k → SchurReductionData P

/-- Field `R` of `T10.FRowGInputs θ k dmin` / `T10.K2RowInputs θ dmin`, for `k ≤ 4`. -/
def chooserRD {k : ℕ} (Hs : SchurChooser k) (hk : k ≤ 4) :
    ∀ P : ℤ[X], Admissible P → IsUnit (P.coeff 0) → ¬ Reciprocal P → kIn P = k → ReductionData P :=
  fun P hP hu hr hkP => (Hs P hP hu hr hkP).toRD4
    (le_trans (Hs P hP hu hr hkP).hmk (hkP ▸ hk))

/-- Field `index` of `T10.FRowGInputs` / `T10.K2RowInputs`: the first index is at most `k`. -/
theorem chooserRD_index {k : ℕ} (Hs : SchurChooser k) (hk : k ≤ 4) :
    ∀ P hP hu hr hkP, (chooserRD Hs hk P hP hu hr hkP).m ≤ k :=
  fun P hP hu hr hkP => hkP ▸ (Hs P hP hu hr hkP).hmk

/-! ## The first log-coefficient, `I_1 = 2 S γ_1` (any depth ≥ 1) -/

theorem SchurTrunc.I1_eq {N : ℕ} (D : SchurTrunc N) (hN : 1 ≤ N) (h0 : D.γ 0 ≠ 0) :
    D.I 1 = 2 * sS (D.γ 0) * D.γ 1 := by
  have e00 := D.hf0 0 (Nat.zero_le _)
  have e10 := D.hf0 1 hN
  have s01 := D.hstep 0 0 (by omega)
  have r1 := D.hlog 0 (by omega)
  simp only [Finset.sum_range_one, Nat.sub_zero, zero_add, Nat.cast_zero] at s01 r1
  rw [e00, e10] at s01
  rw [e00] at r1
  have hJ : D.γ 0 * D.I 1 = D.γ 1 - D.γ 0 ^ 2 * D.γ 1 := by linear_combination -r1 + s01
  have hI : D.I 1 = (D.γ 1 - D.γ 0 ^ 2 * D.γ 1) / D.γ 0 := by
    rw [eq_div_iff h0]; linear_combination hJ
  rw [hI, sS]
  field_simp

theorem SchurReductionData.cin_I1 {P : ℤ[X]} (R : SchurReductionData P) :
    R.cin.I 1 = 2 * Real.sinh (xOut P) * R.cin.γ 1 := by
  rw [R.cin.I1_eq R.hm1 (by rw [R.hγ0in]; exact (Real.exp_pos _).ne'), R.hγ0in, sS_exp]

theorem SchurReductionData.cout_I1 {P : ℤ[X]} (R : SchurReductionData P) :
    R.cout.I 1 = 2 * Real.sinh (xOut P) * R.cout.γ 1 := by
  rw [R.cout.I1_eq R.hm1 (by rw [R.hγ0out]; exact (Real.exp_pos _).ne'), R.hγ0out, sS_exp]

/-! ## Discharging T10's `K2Schur` -/

/-- **`K2Schur` for the datum built from Schur chains** (`m ≤ 2`): `C_1 = 0`; `C_2 = -4 sinh x cosh x γ_1²`;
for `m = 2`, `I_1 = 2 sinh x γ_1` and `S_1 = I_1 + O_1` (both sides vanish: `S_1 = 0` as `m = 2` is the first
nonzero index, and `I_1 = I'_1` because `γ_1` is shared). -/
theorem k2schur_toRD4 {P : ℤ[X]} (R : SchurReductionData P) (h : R.m ≤ 4) :
    BoydTeam.T10.K2Schur (R.toRD4 h) where
  hS1 := by
    intro hm
    change ((R.S 1 : ℚ) : ℝ) = R.cin.I 1 + -R.cout.I 1
    have hm' : R.m = 2 := hm
    rw [R.hz 1 le_rfl (by omega), R.cin_I1, R.cout_I1, R.hshare 1 le_rfl (by omega)]
    simp
  hC1 := by
    intro hm
    have hm' : R.m = 1 := hm
    change CenAll R.m _ _ _ = 0
    have e : CenAll R.m = CenAll 1 := by rw [hm']
    rw [e]; rfl
  hC2 := by
    intro hm
    have hm' : R.m = 2 := hm
    change CenAll R.m _ _ _ = -4 * Real.sinh (xOut P) * Real.cosh (xOut P) * R.gpad 1 ^ 2
    have e : CenAll R.m = CenAll 2 := by rw [hm']
    have g1 : R.gpad 1 = R.cin.γ 1 := by
      simp [SchurReductionData.gpad, hm']
    rw [e, g1]
    simp only [CenAll, Cen2, BoydF345.SchurAlgebra4.C2]
    ring
  hI1 := by
    intro hm
    have hm' : R.m = 2 := hm
    change R.cin.I 1 = 2 * Real.sinh (xOut P) * R.gpad 1
    have g1 : R.gpad 1 = R.cin.γ 1 := by
      simp [SchurReductionData.gpad, hm']
    rw [g1, R.cin_I1]

/-- Field `schur` of `T10.K2RowInputs θ dmin` for `R := chooserRD Hs _`. -/
theorem chooserRD_k2schur (Hs : SchurChooser 2) :
    ∀ P hP hu hr hkP, BoydTeam.T10.K2Schur (chooserRD Hs (by norm_num) P hP hu hr hkP) :=
  fun _ _ _ _ _ => k2schur_toRD4 _ _

end

end BoydTeam.T2

#print axioms BoydTeam.T2.chooserRD_index
#print axioms BoydTeam.T2.k2schur_toRD4
#print axioms BoydTeam.T2.chooserRD_k2schur
