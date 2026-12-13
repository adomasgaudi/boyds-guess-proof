import GodelMonodromy.BoydTeam.T10.Chains
import GodelMonodromy.BoydTeam.T3.CrudeMode

/-!
# T3: the crude-remainder (`direct`) mode for T10's datum of every row (AI-only, unrefereed, 12 Dec 2026)

For T10's reduction datum `datum k hk P ..` (built from `P` by T4's chains, `k ≤ 5`):
* `xOut_pos_of`: `x = log M(P) > 0` (unit, non-reciprocal; T1's no-unimodular-root theorem);
* `datum_abs_I`: `|I_n| = |O_n|` for `1 ≤ n < m` (T4's `I_eq_neg_O`; `I = Iin P`, `O = Oout P`);
* **`datum_mode_direct`**: if the program's bounds satisfy `|O_n| ≤ B_n` (`n < m`; the program uses
  `B_n = Bmax_n = max(B(n,+), B(n,-))`) and its rational test `qrem B m < m - B(m,sig) - 2 m sh` holds
  (`pipe.py region`, crude branch, `rem = qplus_m(m, Bmax)`), then the cell is accepted in mode
  `BoydF345Chain.Mode.direct` for the datum.  No other hypothesis.
-/

namespace BoydTeam.T3

open Polynomial BoydAssembly BoydTeam.T2

/-- `x = log M(P) > 0` for an admissible unit non-reciprocal `P`. -/
theorem xOut_pos_of {P : ℤ[X]} (hP : Admissible P) (hu : IsUnit (P.coeff 0)) (hr : ¬ Reciprocal P) :
    0 < xOut P := by
  obtain ⟨β0, hβ0, hmax⟩ := exists_max_root hP
  exact xOut_pos hβ0 (one_le_max hP hu hmax) (BoydTeam.T1.noUnimodularRoot_of_not_reciprocal hP hr)

/-- The inside chain of the datum has log-coefficients `Iin P n` for every `n`. -/
theorem datum_cin_I (k : ℕ) (P : ℤ[X]) hP hu hr hkP (n : ℕ) :
    (BoydTeam.T4.schurChooser k P hP hu hr hkP).cin.I n = BoydTeam.T4.Iin P n := rfl

/-- `|I_n| = |O_n|` below the first nonzero index. -/
theorem datum_abs_I {k : ℕ} (hk : k ≤ 5) (P : ℤ[X]) hP hu hr hkP (n : ℕ) (h1 : 1 ≤ n)
    (h2 : n < (BoydTeam.T10.datum k hk P hP hu hr hkP).m) :
    |(BoydTeam.T10.datum k hk P hP hu hr hkP).I n| = |BoydTeam.T4.Oout P n| := by
  rw [BoydTeam.T10.datum_I, BoydTeam.T4.I_eq_neg_O hP.monic hu hr n h1
    (by rwa [BoydTeam.T10.datum_m] at h2), abs_neg]

/-- **Direct mode for T10's datum, from the program's rational test alone.** -/
theorem datum_mode_direct {k : ℕ} (hk : k ≤ 5) (P : ℤ[X]) hP hu hr hkP (B : ℕ → ℝ)
    (hB : ∀ n, 1 ≤ n → n < (BoydTeam.T10.datum k hk P hP hu hr hkP).m → |BoydTeam.T4.Oout P n| ≤ B n)
    {sig : ℝ} (hsig : sig = 1 ∨ sig = -1) {sh Bm Sm : ℝ}
    (hcheck : qrem B (BoydTeam.T10.datum k hk P hP hu hr hkP).m <
      (BoydTeam.T10.datum k hk P hP hu hr hkP).m - Bm - 2 * (BoydTeam.T10.datum k hk P hP hu hr hkP).m * sh) :
    BoydF345Chain.Mode (BoydTeam.T10.datum k hk P hP hu hr hkP).m (xOut P) sh Bm Sm
      ((BoydTeam.T10.datum k hk P hP hu hr hkP).I (BoydTeam.T10.datum k hk P hP hu hr hkP).m) sig :=
  mode_direct_crude (BoydTeam.T4.schurChooser k P hP hu hr hkP) (xOut_pos_of hP hu hr) B
    (fun n h1 h2 => by
      have e := datum_abs_I hk P hP hu hr hkP n h1 h2
      rw [BoydTeam.T10.datum_I] at e
      rw [datum_cin_I, e]
      exact hB n h1 h2)
    hsig hcheck

end BoydTeam.T3

#print axioms BoydTeam.T3.datum_mode_direct
