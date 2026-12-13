import GodelMonodromy.BoydTeam.T3.DatumCrude

/-!
# T3: the affine formula for every `I_n`, `n ≤ m`, of T10's datum (AI-only, unrefereed, 12 Dec 2026)

Preparation for the bb mode (Schur box branch and bound) at the datum level.  For `datum k hk P ..`
(inside chain `cin` of T4's `schurChooser`, `γ0 = e^{-x}`), every `1 ≤ n ≤ m`:
  `I_n = CenAll5 n (sinh x) (cosh x) γ + 2 n sinh x Π_{1≤j<n} (1 - γ_j²) γ_n`,   `γ = cin.γ`
(`datum_I_affine`), by truncating the depth-`m` chain to depth `n` (`truncChain`) and T2/T3's affine formula.
`cenAll5_eq`: `CenAll5 n S K g = BoydF345A.SchurAlgebra5.C_n S K (g 1) (g 2) (g 3) (g 4) 0` for `n = 1..5`.
-/

namespace BoydTeam.T3

open Polynomial BoydAssembly BoydTeam.T2

/-- Truncation of a depth-`N` chain to depth `n ≤ N`. -/
def truncChain {N : ℕ} (D : SchurTrunc N) (n : ℕ) (hn : n ≤ N) : SchurTrunc n where
  γ := D.γ
  f := D.f
  I := D.I
  hf0 j hj := D.hf0 j (hj.trans hn)
  hstep j i h := D.hstep j i (h.trans hn)
  hlog i h := D.hlog i (h.trans hn)

/-- The inside chain of the datum. -/
noncomputable abbrev dcin (k : ℕ) (P : ℤ[X]) hP hu hr hkP : SchurTrunc (BoydTeam.T4.schurChooser k P hP hu hr hkP).m :=
  (BoydTeam.T4.schurChooser k P hP hu hr hkP).cin

/-- **Affine formula for every `I_n`, `1 ≤ n ≤ m`, of the datum.** -/
theorem datum_I_affine {k : ℕ} (hk : k ≤ 5) (P : ℤ[X]) hP hu hr hkP (n : ℕ) (h1 : 1 ≤ n)
    (h2 : n ≤ (BoydTeam.T10.datum k hk P hP hu hr hkP).m) :
    (BoydTeam.T10.datum k hk P hP hu hr hkP).I n =
      BoydTeam.T10.CenAll5 n (Real.sinh (xOut P)) (Real.cosh (xOut P)) (dcin k P hP hu hr hkP).γ
        + 2 * (n : ℝ) * Real.sinh (xOut P) *
          (∏ j ∈ Finset.Ico 1 n, (1 - (dcin k P hP hu hr hkP).γ j ^ 2)) * (dcin k P hP hu hr hkP).γ n := by
  set R := BoydTeam.T4.schurChooser k P hP hu hr hkP
  have hm5 : R.m ≤ 5 := le_trans R.hmk (hkP ▸ hk)
  have hn : n ≤ R.m := h2
  have haff := (BoydTeam.T10.affineAll5 n h1 (hn.trans hm5)).2 (truncChain R.cin n hn)
    (by show R.cin.γ 0 ≠ 0; rw [R.hγ0in]; exact (Real.exp_pos _).ne')
  have e0 : (truncChain R.cin n hn).γ 0 = Real.exp (-xOut P) := R.hγ0in
  rw [e0, sS_exp, sK_exp] at haff
  exact haff

open BoydF345A.SchurAlgebra5 in
/-- The concrete centres. -/
theorem cenAll5_eq (S K : ℝ) (g : ℕ → ℝ) :
    BoydTeam.T10.CenAll5 1 S K g = C1 S K (g 1) (g 2) (g 3) (g 4) 0 ∧
    BoydTeam.T10.CenAll5 2 S K g = C2 S K (g 1) (g 2) (g 3) (g 4) 0 ∧
    BoydTeam.T10.CenAll5 3 S K g = C3 S K (g 1) (g 2) (g 3) (g 4) 0 ∧
    BoydTeam.T10.CenAll5 4 S K g = C4 S K (g 1) (g 2) (g 3) (g 4) 0 ∧
    BoydTeam.T10.CenAll5 5 S K g = C5 S K (g 1) (g 2) (g 3) (g 4) 0 := by
  exact ⟨rfl, rfl, rfl, rfl, rfl⟩

end BoydTeam.T3

#print axioms BoydTeam.T3.datum_I_affine
#print axioms BoydTeam.T3.cenAll5_eq
