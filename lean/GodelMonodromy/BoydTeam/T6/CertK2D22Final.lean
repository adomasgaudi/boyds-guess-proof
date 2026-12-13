/-
T6 (AI-only, unrefereed, 12 Dec 2026).  End-to-end statement for ONE real certificate
(`f_code/certs/k2_d22.json` #1): the kernel checks `check0/1/2` plugged into `CertK2D22.lean`.

Build: `lake build GodelMonodromy.BoydTeam.T6.CertK2D22Final` (from `lean/`).  The three kernel checks take
about 3 + 5 + 2 minutes (C0 176 s, C1 287 s in 8 declarations, C2 123 s) on one core of the (loaded) shared machine.
-/
import GodelMonodromy.BoydTeam.T6.CertK2D22
import GodelMonodromy.BoydTeam.T6.CertK2D22C0
import GodelMonodromy.BoydTeam.T6.CertK2D22C1
import GodelMonodromy.BoydTeam.T6.CertK2D22C2

namespace BoydTeam.T6.K2D22

open BoydTeam.T6 Complex

theorem rangeOK_split {c : Cfg} {f k a m b n : ℕ} (h1 : rangeOK c f k a m = true)
    (h2 : rangeOK c f k b n = true) (hb : b = a + m) : rangeOK c f k a (m + n) = true := by
  subst hb; rw [rangeOK_append, h1, h2]; rfl

/-- The eight (C1) chunks together. -/
theorem check1 : rangeOK cfg1 14 6 0 (2 ^ 6) = true := by
  have h7 : rangeOK cfg1 14 6 48 16 = true := rangeOK_split (m := 8) (n := 8) check1_6 check1_7 rfl
  have h6 : rangeOK cfg1 14 6 40 24 = true := rangeOK_split (m := 8) (n := 16) check1_5 h7 rfl
  have h5 : rangeOK cfg1 14 6 32 32 = true := rangeOK_split (m := 8) (n := 24) check1_4 h6 rfl
  have h4 : rangeOK cfg1 14 6 24 40 = true := rangeOK_split (m := 8) (n := 32) check1_3 h5 rfl
  have h3 : rangeOK cfg1 14 6 16 48 = true := rangeOK_split (m := 8) (n := 40) check1_2 h4 rfl
  have h2 : rangeOK cfg1 14 6 8 56 = true := rangeOK_split (m := 8) (n := 48) check1_1 h3 rfl
  have h1 : rangeOK cfg1 14 6 0 64 = true := rangeOK_split (m := 8) (n := 56) check1_0 h2 rfl
  exact h1

/-- The certificate satisfies T4's `CertValid` (all side conditions and (C0)-(C2) for every real θ). -/
theorem final_valid : BoydTeam.T4.CertValid L0 Cdata := valid check0 check1 check2

/-- **`BoydF345Chain.CertBound` for this certificate and every admissible unit non-reciprocal `P` with
`d log house(P) < L0`** (T4's `certBound_of_valid` applied to `final_valid`).  No hypothesis about the
certificate remains. -/
theorem final_certBound {P : Polynomial ℤ} (hP : BoydAssembly.Admissible P) (hu : IsUnit (P.coeff 0))
    (hnr : ¬ BoydAssembly.Reciprocal P) {β0 : ℂ} (hβ0 : β0 ∈ BoydAssembly.rts P)
    (hmax : ∀ β ∈ BoydAssembly.rts P, ‖β‖ ≤ ‖β0‖) (hL : (P.natDegree : ℝ) * Real.log ‖β0‖ < L0) :
    BoydF345Chain.CertBound L0 (BoydAssembly.kIn P) P.natDegree (BoydAssembly.xOut P) (BoydTeam.T4.Oout P)
      ⟨1, 1, 22, a, lam, w0, w1⟩ :=
  BoydTeam.T4.certBound_of_valid hP hu hnr (by unfold L0; norm_num) final_valid hβ0 hmax hL

end BoydTeam.T6.K2D22

#print axioms BoydTeam.T6.K2D22.check0
#print axioms BoydTeam.T6.K2D22.check1
#print axioms BoydTeam.T6.K2D22.check2
#print axioms BoydTeam.T6.K2D22.final_valid
#print axioms BoydTeam.T6.K2D22.final_certBound
#print axioms BoydTeam.T6.full_sound
#print axioms BoydTeam.T6.circle_bound
