import GodelMonodromy.BoydTeam.T2.Affine4
import GodelMonodromy.BoydTeam.T3.Affine5

/-!
# T3: row k = 5 with the affine Schur formula proved (AI-only, unrefereed, 12 Dec 2026)

`affineUpTo5 : AffineUpTo 5` (T2's depths 1..4 + T3's depth 5) and `boyd_F5_schur`, the k = 5 analogue of
T2's `boyd_F3_schur` / `boyd_F4_schur`.
-/

namespace BoydTeam.T3

open Polynomial BoydAssembly BoydTeam.T2

/-- **The Schur-interval formula `I_n = C_n + 2 n sinh(x) ∏_{j<n}(1-γ_j²) γ_n` for every depth `n ≤ 5`.** -/
theorem affineUpTo5 : AffineUpTo 5 := affineUpTo5_of affineUpTo4

/-- `ReductionInputK 5` from the Schur chains (affine formula proved, not assumed). -/
theorem reductionInput5 (H : SchurInputK 5) : ReductionInputK 5 :=
  reductionInputK_of_schur affineUpTo5 le_rfl H

/-- **Row k = 5, d ≥ 75.**  A monic irreducible non-cyclotomic, non-reciprocal `P ∈ ℤ[X]` with `|P(0)| = 1`,
exactly 5 roots inside the unit circle and degree `d ≥ 75` has `house(P)^d ≥ θ^{3/2}`, given: the certificate
row data `F` (stage numerics, cover, per-cell validity), the Schur chains `Hs` (`SchurInputK 5`: Lemma 1
series, Schur parameters in `[-1,1]`, sharing, index bound `m ≤ k`) and `NoUnimodularInput`.  The affine
Schur-interval formula (for every `m ≤ 5`, including the `C_5` centre of `schur_poly.py`) is proved. -/
theorem boyd_F5_schur {θ : ℝ} (hθ : θ ^ 3 = θ + 1) (F : FRowInputs θ 5 75) (Hs : SchurInputK 5)
    (Hnu : NoUnimodularInput) {P : ℤ[X]} (hP : Admissible P) (hunit : IsUnit (P.coeff 0))
    (hnr : ¬ Reciprocal P) (hk : kIn P = 5) (hd : 75 ≤ P.natDegree) : BoydIneq θ P :=
  boyd_of_FRow_schur hθ affineUpTo5 le_rfl F Hs Hnu hP hunit hnr hk hd

end BoydTeam.T3

#print axioms BoydTeam.T3.affineUpTo5
#print axioms BoydTeam.T3.boyd_F5_schur
