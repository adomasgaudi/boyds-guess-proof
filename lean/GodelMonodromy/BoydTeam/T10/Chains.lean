import Mathlib
import GodelMonodromy.BoydTeam.T10.RowsA
import GodelMonodromy.BoydTeam.T4.SchurOfP

/-!
# T10: the reduction datum of every certificate row, built from `P` (fix of audit bug B1)

AI-only (Lean team member T10, integrator, 12 Dec 2026), unrefereed.  New file (replaces the earlier
`ChainsInput` / `chainChooser` version, which chose a chain by `Classical.choice`).

Audit bug B1 (lean-team/AUDIT.md §3, §6): with a chain chosen by `Classical.choice`, the datum's `O n`, `I n`
for `n ≠ m` were not tied to `P`, so the per-cell hypotheses (k = 2 `obound`, branch-and-bound boxes for
k ≥ 3) could not be discharged by the programs' output for the actual `P`, and might be false (making the bundle
unsatisfiable and the final theorem vacuous).

Fix: use T4's explicit chains `T4.schurChains` (T4/SchurOfP.lean), whose log-coefficients are the actual inside
sums `Iin P n` and minus the actual outside sums `Oout P n` for EVERY `n`.  The datum of row `k` is
`datum k hk = chooserRD5 (T4.schurChooser k) hk`; no hypothesis remains in it.

Sanity theorems (non-vacuity of the per-cell hypotheses): `datum_O`, `datum_I`, `datum_S`, `datum_m` show that
the datum's `O n`, `I n`, `S n`, `m` ARE the actual quantities of `P`; `k2_obound_iff` shows that the k = 2 field
`obound` is literally the statement "the program's bounds bound the actual outside sums `Oout P 1`, `Oout P 2`",
which is what the certificate lemma gives.
-/

namespace BoydTeam.T10

open Polynomial BoydAssembly

noncomputable section

/-- The reduction datum of row `k ≤ 5`, built from `P` (T4's chains, affine formula T2/T3). -/
def datum (k : ℕ) (hk : k ≤ 5) :
    ∀ P : ℤ[X], Admissible P → IsUnit (P.coeff 0) → ¬ Reciprocal P → kIn P = k → ReductionData P :=
  chooserRD5 (BoydTeam.T4.schurChooser k) hk

theorem datum_O {k : ℕ} (hk : k ≤ 5) (P : ℤ[X]) hP hu hr hkP (n : ℕ) :
    (datum k hk P hP hu hr hkP).O n = BoydTeam.T4.Oout P n := by
  show -(-BoydTeam.T4.Oout P n) = _
  ring

theorem datum_I {k : ℕ} (hk : k ≤ 5) (P : ℤ[X]) hP hu hr hkP (n : ℕ) :
    (datum k hk P hP hu hr hkP).I n = BoydTeam.T4.Iin P n := rfl

theorem datum_m {k : ℕ} (hk : k ≤ 5) (P : ℤ[X]) hP hu hr hkP :
    (datum k hk P hP hu hr hkP).m = BoydTeam.T4.mIdx P hP.monic hu hr := rfl

theorem datum_S {k : ℕ} (hk : k ≤ 5) (P : ℤ[X]) hP hu hr hkP (n : ℕ) :
    (datum k hk P hP hu hr hkP).S n = ((BoydTeam.T4.Scoef P n : ℤ) : ℚ) := rfl

/-- **Non-vacuity of the k = 2 field `obound`:** for the datum built from `P`, the field's conclusion on a cell
is exactly "the cell's bounds `B(n, sg)` bound `sg · O_n` for the ACTUAL outside sums `O_n = Oout P n`"
(`n = 1, 2`, both signs), i.e. what the certificate lemma (or the trivial bound) gives for `P`. -/
theorem k2_obound_iff (P : ℤ[X]) hP hu hr (hkP : kIn P = 2) (B : ℕ → ℝ → ℝ) :
    (∀ n, 1 ≤ n → n ≤ 2 → ∀ sg : ℝ, (sg = 1 ∨ sg = -1) →
        sg * (datum 2 (by norm_num) P hP hu hr hkP).O n ≤ B n sg) ↔
      (∀ n, 1 ≤ n → n ≤ 2 → ∀ sg : ℝ, (sg = 1 ∨ sg = -1) → sg * BoydTeam.T4.Oout P n ≤ B n sg) := by
  simp only [datum_O]

/-- The k = 2 Schur closed forms and index bound for this datum (no hypothesis). -/
theorem datum_k2schur : ∀ P hP hu hr hkP, K2Schur (datum 2 (by norm_num) P hP hu hr hkP) :=
  chooserRD5_k2schur (BoydTeam.T4.schurChooser 2)

theorem datum_index {k : ℕ} (hk : k ≤ 5) : ∀ P hP hu hr hkP, (datum k hk P hP hu hr hkP).m ≤ k :=
  chooserRD5_index (BoydTeam.T4.schurChooser k) hk

end

end BoydTeam.T10

#print axioms BoydTeam.T10.datum_O
#print axioms BoydTeam.T10.k2_obound_iff
#print axioms BoydTeam.T10.datum_k2schur
