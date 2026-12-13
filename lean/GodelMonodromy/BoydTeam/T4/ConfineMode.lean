import Mathlib
import GodelMonodromy.BoydF345Chain.Chain
import GodelMonodromy.BoydTeam.T4.ConfineP

/-!
# T4: "annulus mode" for the cells of k = 4, d = 44–48 (AI-only, unrefereed)

Lean team member T4, 13 Dec 2026.  New file; edits nothing.  Answer to audit C8 (AUDIT.md §23).

In `fc_region.py` the cell bound `B_std = cell_B(standard certificates)` is unconditional; an annulus certificate `i`
(bound `B_i`) is used only inside `prove_box_ann`, on a parameter box where the Schur–Cohn test confines the inside
roots to `(ρ_in, ρ_out)`.  Logically, at the actual configuration the program uses ONE threshold, belonging to a
bound `B'` that is either `B_std` or some `B_i` whose annulus test passed at the configuration's parameters.

* `annulus_obound`: if the exact Schur–Cohn tests pass (both `σ`) at the configuration's inside-chain parameters
  for the annulus of a certificate `C` with `CertValidAnn`, matching `(n, sig)`, `s2 d0 ≤ 1`, and `B_i` is at least
  the corner maximum of its bound on the cell, then `sig O_n ≤ B_i` for `P`.
* `annulus_mode_contradiction`: `∃ B', sig O_m ≤ B' ∧ Mode m x sh B' S_m I_m sig` is contradictory (it is
  `BoydF345Chain.cell_contradiction` with the per-configuration bound `B'`).  So the `cells` field for those
  stages should be stated with an existential `B'` (standard bound or a confirmed annulus bound), not with
  the cell bound alone.

What stays outside Lean: that the program's Arb test on a BOX (`annulus_ok`, with γ_{k-1} replaced by the hull
of J(v)) implies the exact test `scOK` at every point of the box (interval-arithmetic soundness).
-/

namespace BoydTeam.T4

open Polynomial BoydAssembly

noncomputable section

/-- **Annulus bound for `P`.** -/
theorem annulus_obound {P : ℤ[X]} (hP : Admissible P) (hu : IsUnit (P.coeff 0)) (hnr : ¬ Reciprocal P)
    (hk : 1 ≤ kIn P) {m : ℕ} (hmk : m ≤ kIn P)
    {L0 : ℝ} (hL0 : 0 < L0) {C : CertData} {ρo ρi : ℝ} (hv : CertValidAnn L0 C ρo ρi)
    (htest : ∀ s : ℝ, (s = 1 ∨ s = -1) →
      scOK (kIn P) (scale ρo (PQ (fun j => (bChain (cIn hP.monic hu
        (BoydTeam.T1.noUnimodularRoot_of_not_reciprocal hP hnr)) m hmk).γ j) s (kIn P) 0).1) ∧
      scOK (kIn P) (reflect (kIn P) (scale ρi (PQ (fun j => (bChain (cIn hP.monic hu
        (BoydTeam.T1.noUnimodularRoot_of_not_reciprocal hP hnr)) m hmk).γ j) s (kIn P) 0).1)))
    {β0 : ℂ} (hβ0 : β0 ∈ rts P) (hmax : ∀ β ∈ rts P, ‖β‖ ≤ ‖β0‖)
    (hL : (P.natDegree : ℝ) * Real.log ‖β0‖ < L0)
    {s1 s2 x1 x2 Bi : ℝ} (hs1 : s1 ≤ 1 / (P.natDegree : ℝ)) (hs2 : 1 / (P.natDegree : ℝ) ≤ s2)
    (hx1 : x1 ≤ xOut P) (hx2 : xOut P ≤ x2) (hd0 : s2 * C.d0 ≤ 1)
    (hB : BoydF345Chain.cornerMax (BoydF345Chain.certBound C.lam L0 C.a C.w0 C.w1 (kIn P)) s1 s2 x1 x2 ≤ Bi) :
    C.sig * Oout P C.n ≤ Bi := by
  have hd : (0 : ℝ) < P.natDegree := by exact_mod_cast natDegree_pos hP
  have hcb := confined_certBound hP hu hnr hk hmk hL0 hv htest hβ0 hmax hL
  have hdd : C.d0 ≤ P.natDegree := by
    have h1 : C.d0 * (1 / (P.natDegree : ℝ)) ≤ 1 := by
      have := mul_le_mul_of_nonneg_left hs2 hv.hd0.le; nlinarith
    rw [mul_one_div, div_le_one hd] at h1; exact h1
  have h1 := hcb hdd
  have h2 := BoydF345Chain.corner_bound (lam := C.lam) (a := C.a) (w0 := C.w0) (w1 := C.w1) (k := (kIn P : ℝ))
    hL0.le hs1 hs2 hx1 hx2
  exact le_trans h1 (le_trans h2 hB)

/-- **Annulus mode.**  A per-configuration bound `B'` (standard or a confirmed annulus bound) with an accepted
mode contradicts `m ≤ sig S_m`. -/
theorem annulus_mode_contradiction {m : ℕ} {x sh Sm Im Om sig : ℝ} (hm1 : 1 ≤ m)
    (hsig : sig = 1 ∨ sig = -1) (hS : Sm = Im + Om) (hSm : (m : ℝ) ≤ sig * Sm)
    (hsh : Real.sinh x ≤ sh) (hS0 : |Sm| ≤ 4 * m * Real.sinh x)
    (hmode : ∃ B', sig * Om ≤ B' ∧ BoydF345Chain.Mode m x sh B' Sm Im sig) : False := by
  obtain ⟨B', hB, hM⟩ := hmode
  exact BoydF345Chain.cell_contradiction hm1 hsig hS hSm hsh hB hS0 hM

end

end BoydTeam.T4

#print axioms BoydTeam.T4.annulus_obound
#print axioms BoydTeam.T4.annulus_mode_contradiction
