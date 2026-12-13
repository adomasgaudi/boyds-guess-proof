import Mathlib
import GodelMonodromy.BoydTeam.T10.ModesK

/-!
# T10: every certificate row (k = 2..5) reduced to program output + certificate bounds for the actual `P`

AI-only (Lean team member T10, integrator, 13 Dec 2026), unrefereed.  New file; edits nothing.

`CellsKP θ k specs certs` is the remaining hypothesis of row `k` over the logged stage list `specs` with the
transcribed certificates `certs`:
* `Ts`: the split tree of each grid cell (program data; `.leaf` where the program did not split);
* `accepted`: every leaf passes the program's test `LeafAccept k` with the program's own rationals
  (`sh = R(sinh_up(x2))`, `B = cell_B` from the stage's standard certificates).  For `m ≥ 3` this includes the
  branch-and-bound results `RemBound_m` (T7's kernel checker);
* `obound`: on the leaf containing a counterexample, `sg · O_n ≤ B(n, sg)` for the ACTUAL outside sums
  `O_n = Oout P n`, `1 ≤ n ≤ k`, both signs (the certificate lemma, T4 `OBound`, or the trivial bound).

`CellsKP.toQ` PROVES the old per-leaf field (`sig O_m ≤ B` and the chain's `Mode`) from these, via `leaf_mode`.
-/

namespace BoydTeam.T10

open Polynomial BoydAssembly BoydTeam.T2 BoydF345Chain

noncomputable section

/-- Remaining hypothesis of row `k` (program output and certificate bounds, for the actual `P`). -/
structure CellsKP (θ : ℝ) (k : ℕ) (specs : List StageSpec) (certs : List (List CertRaw)) where
  Ts : StageSpec → ℕ → ℕ → SplitTree
  accepted : ∀ sp ∈ specs, ∀ c, progMem k sp.slo sp.shi sp.ns sp.nx (Ts sp) c →
    LeafAccept k (Rup (sinhUpQ c.x2)) c.x1 c.x2 (progBQ k specs certs sp c)
  obound : ∀ sp ∈ specs, ∀ P : ℤ[X], Admissible P → IsUnit (P.coeff 0) → ¬ Reciprocal P → kIn P = k →
    ¬ BoydIneq θ P → ∀ c, progMem k sp.slo sp.shi sp.ns sp.nx (Ts sp) c →
      (c.s1 : ℝ) ≤ 1 / (P.natDegree : ℝ) → 1 / (P.natDegree : ℝ) ≤ c.s2 →
      (c.x1 : ℝ) ≤ xOut P → xOut P ≤ c.x2 →
      ∀ n, 1 ≤ n → n ≤ k → ∀ sg : ℤ, (sg = 1 ∨ sg = -1) →
        (sg : ℝ) * BoydTeam.T4.Oout P n ≤ progBQ k specs certs sp c n sg

/-- **Program output + certificate bounds ⟹ the per-leaf field of `CellsKQ`.** -/
def CellsKP.toQ {θ : ℝ} {k : ℕ} {specs : List StageSpec} {certs : List (List CertRaw)}
    (F : CellsKP θ k specs certs) (hk : k ≤ 5) (hk2 : 2 ≤ k) : CellsKQ θ k specs certs (datum k hk) where
  Ts := F.Ts
  cells := by
    intro st hst P hP hu hr hkP hlo hhi hB c hc a1 a2 a3 a4
    obtain ⟨sp, hsp, rfl⟩ := List.mem_map.mp hst
    have hO := F.obound sp hsp P hP hu hr hkP hB c hc a1 a2 a3 a4
    refine ⟨?_, leaf_mode hk hk2 P hP hu hr hkP _ c.x1 c.x2 _ a3 a4 hO (F.accepted sp hsp c hc)⟩
    -- `sig O_m ≤ B(m, sig)` for the datum's `m` and sign
    show sigOf (datum k hk P hP hu hr hkP) * (datum k hk P hP hu hr hkP).O (datum k hk P hP hu hr hkP).m ≤
      BR (progBQ k specs certs sp c) (datum k hk P hP hu hr hkP).m (sigOf (datum k hk P hP hu hr hkP))
    rw [datum_O]
    have hm1 := (datum k hk P hP hu hr hkP).hm1
    have hmk := datum_index hk P hP hu hr hkP
    rcases (sigOf_spec (datum k hk P hP hu hr hkP)).1 with h | h <;> rw [h]
    · rw [BR_one]; simpa using hO _ hm1 hmk 1 (Or.inl rfl)
    · rw [BR_neg]; have := hO _ hm1 hmk (-1) (Or.inr rfl); push_cast at this; exact this

end

end BoydTeam.T10
