import Mathlib
import GodelMonodromy.BoydTeam.T7.Slope
import GodelMonodromy.BoydF345.SchurAlgebra4
import GodelMonodromy.BoydF345A.Sch5Defs
import GodelMonodromy.BoydTeam.T2.Affine4
import GodelMonodromy.BoydTeam.T3.Affine5

/-!
# T1: the Schur centres `C_4`, `C_5` as T7 expressions (`BoydTeam.T7.Ex`)

AI-only (Lean team member T1, 12 Dec 2026), unrefereed.  New file; edits nothing.  Agreed with T7 in T7.md.

For T7's kernel-checked branch and bound at depth `m = 4, 5`:
* `eC4 S K g1 g2 g3`, `eC5 S K g1 g2 g3 g4 : Ex` are the centres `C_4`, `C_5` of the affine formula
  `I_n = C_n + Sl_n γ_n` as functions of sub-expressions (T7 plugs in `var`/`bv` terms), written as
  `S · (Horner form in γ1, γ2, γ3, γ4, K)` to keep the number of multiplications small
  (C4: 23 monomials; C5: 80 monomials).  The Horner forms were generated mechanically from the polynomials in
  `BoydF345/SchurAlgebra4.lean` and `BoydF345A/Sch5Defs.lean`; their correctness is checked here by `ring`.
* `eval_eC4`, `eval_eC5`: evaluation equals `BoydF345.SchurAlgebra4.C4`, `BoydF345A.SchurAlgebra5.C4/C5`, and the
  centres `BoydTeam.T2.Cen4`, `BoydTeam.T3.Cen5` of the proved affine formulas (`affineUpTo4`, `affine5`).
* `eSl4`, `eSl5` (slopes `2 n S ∏_{j<n} (1 − γ_j²)`) and `eGam I C Sl = (I − C)/Sl` (the inverse map
  `γ_n = (I_n − C_n)/Sl_n`), with evaluation lemmas.
-/

namespace BoydTeam.T1.ExC45

open BoydTeam.T7 BoydTeam.T7.Ex

/-- `C4 / S` in Horner form (γ1 outermost, K innermost). -/
def eQ4 (K g1 g2 g3 : Ex) : Ex :=
  add (mul g2 (add (mul g3 (mul g3 (const (-8)))) (mul g2 (add (mul K (const (-8))) (mul g2 (mul g3 (mul g3 (const (8))))))))) (mul g1 (add (add (mul g3 (mul K (const (-16)))) (mul g2 (add (mul g3 (const (-16))) (mul g2 (add (mul g3 (mul K (const (16)))) (mul g2 (mul g3 (const (16))))))))) (mul g1 (add (mul g2 (add (add (add (const (-8)) (mul K (mul K (const (32))))) (mul g3 (mul g3 (const (8))))) (mul g2 (add (mul K (const (32))) (mul g2 (add (const (8)) (mul g3 (mul g3 (const (-8)))))))))) (mul g1 (add (add (mul g3 (mul K (const (16)))) (mul g2 (add (mul g3 (const (16))) (mul g2 (add (mul g3 (mul K (const (-16)))) (mul g2 (mul g3 (const (-16))))))))) (mul g1 (add (mul K (add (const (8)) (mul K (mul K (const (-16)))))) (mul g2 (add (add (const (8)) (mul K (mul K (const (-32))))) (mul g2 (add (mul K (const (-24))) (mul g2 (const (-8)))))))))))))))

/-- `C5 / S` in Horner form (γ1 outermost, K innermost). -/
def eQ5 (K g1 g2 g3 g4 : Ex) : Ex :=
  add (add (mul g3 (add (mul g4 (mul g4 (const (-10)))) (mul g3 (mul g3 (mul g4 (mul g4 (const (10)))))))) (mul g2 (add (mul g3 (add (add (mul K (const (-20))) (mul g4 (const (-20)))) (mul g3 (mul g3 (mul g4 (const (20))))))) (mul g2 (add (mul g3 (add (mul g4 (mul g4 (const (10)))) (mul g3 (mul g3 (add (const (10)) (mul g4 (mul g4 (const (-10))))))))) (mul g2 (add (mul g3 (add (add (mul K (const (20))) (mul g4 (const (20)))) (mul g3 (mul g3 (mul g4 (const (-20))))))) (mul g2 (mul g3 (mul g3 (mul g3 (const (-10))))))))))))) (mul g1 (add (add (add (mul g4 (mul K (const (-20)))) (mul g3 (mul g3 (add (const (-10)) (mul g4 (mul K (const (20)))))))) (mul g2 (add (add (mul g4 (const (-20))) (mul g3 (mul g3 (add (mul K (const (20))) (mul g4 (const (20))))))) (mul g2 (add (add (add (add (const (-10)) (mul K (mul K (const (40))))) (mul g4 (mul K (const (20))))) (mul g3 (mul g3 (add (const (40)) (mul g4 (mul K (const (-20)))))))) (mul g2 (add (add (add (mul K (const (20))) (mul g4 (const (20)))) (mul g3 (mul g3 (add (mul K (const (-20))) (mul g4 (const (-20))))))) (mul g2 (mul g3 (mul g3 (const (-30)))))))))))) (mul g1 (add (add (mul g3 (add (add (add (const (-10)) (mul K (mul K (const (40))))) (mul g4 (mul g4 (const (10))))) (mul g3 (mul g3 (mul g4 (mul g4 (const (-10)))))))) (mul g2 (add (mul g3 (add (add (mul K (const (80))) (mul g4 (const (20)))) (mul g3 (mul g3 (mul g4 (const (-20))))))) (mul g2 (add (mul g3 (add (add (add (const (40)) (mul K (mul K (const (-40))))) (mul g4 (mul g4 (const (-10))))) (mul g3 (mul g3 (add (const (-10)) (mul g4 (mul g4 (const (10))))))))) (mul g2 (add (mul g3 (add (add (mul K (const (-80))) (mul g4 (const (-20)))) (mul g3 (mul g3 (mul g4 (const (20))))))) (mul g2 (mul g3 (add (const (-30)) (mul g3 (mul g3 (const (10)))))))))))))) (mul g1 (add (add (add (mul g4 (mul K (const (20)))) (mul g3 (mul g3 (add (const (10)) (mul g4 (mul K (const (-20)))))))) (mul g2 (add (add (add (mul K (add (const (40)) (mul K (mul K (const (-80)))))) (mul g4 (const (20)))) (mul g3 (mul g3 (add (mul K (const (-20))) (mul g4 (const (-20))))))) (mul g2 (add (add (add (add (const (30)) (mul K (mul K (const (-120))))) (mul g4 (mul K (const (-20))))) (mul g3 (mul g3 (add (const (-40)) (mul g4 (mul K (const (20)))))))) (mul g2 (add (add (add (mul K (const (-60))) (mul g4 (const (-20)))) (mul g3 (mul g3 (add (mul K (const (20))) (mul g4 (const (20))))))) (mul g2 (add (const (-10)) (mul g3 (mul g3 (const (30))))))))))))) (mul g1 (add (add (mul g3 (add (const (10)) (mul K (mul K (const (-40)))))) (mul g2 (add (mul g3 (mul K (const (-60)))) (mul g2 (add (mul g3 (add (const (-40)) (mul K (mul K (const (40)))))) (mul g2 (add (mul g3 (mul K (const (60)))) (mul g2 (mul g3 (const (30))))))))))) (mul g1 (add (add (const (2)) (mul K (mul K (add (const (-24)) (mul K (mul K (const (32)))))))) (mul g2 (add (mul K (add (const (-40)) (mul K (mul K (const (80)))))) (mul g2 (add (add (const (-20)) (mul K (mul K (const (80))))) (mul g2 (add (mul K (const (40))) (mul g2 (const (10)))))))))))))))))))

/-- `C_4 = S · Q_4(K, γ1, γ2, γ3)`. -/
def eC4 (S K g1 g2 g3 : Ex) : Ex := mul S (eQ4 K g1 g2 g3)

/-- `C_5 = S · Q_5(K, γ1, γ2, γ3, γ4)`. -/
def eC5 (S K g1 g2 g3 g4 : Ex) : Ex := mul S (eQ5 K g1 g2 g3 g4)

/-- `1 − g²`. -/
def eOm (g : Ex) : Ex := sub (const 1) (mul g g)

/-- `Sl_4 = 8 S (1 − γ1²)(1 − γ2²)(1 − γ3²)`. -/
def eSl4 (S g1 g2 g3 : Ex) : Ex := mul (const 8) (mul S (mul (eOm g1) (mul (eOm g2) (eOm g3))))

/-- `Sl_5 = 10 S (1 − γ1²)(1 − γ2²)(1 − γ3²)(1 − γ4²)`. -/
def eSl5 (S g1 g2 g3 g4 : Ex) : Ex :=
  mul (const 10) (mul S (mul (eOm g1) (mul (eOm g2) (mul (eOm g3) (eOm g4)))))

/-- `γ_n = (I_n − C_n) / Sl_n`. -/
def eGam (I C Sl : Ex) : Ex := div (sub I C) Sl

section
variable (v : ℕ → ℝ) (ρ : List ℝ)

theorem eval_eC4 (S K g1 g2 g3 : Ex) (γ4 : ℝ) :
    (eC4 S K g1 g2 g3).eval v ρ = BoydF345.SchurAlgebra4.C4 (S.eval v ρ) (K.eval v ρ) (g1.eval v ρ)
      (g2.eval v ρ) (g3.eval v ρ) γ4 := by
  simp only [eC4, eQ4, eval_add, eval_mul, eval_const]
  unfold BoydF345.SchurAlgebra4.C4
  push_cast
  ring

theorem eval_eC4' (S K g1 g2 g3 : Ex) (γ4 γ5 : ℝ) :
    (eC4 S K g1 g2 g3).eval v ρ = BoydF345A.SchurAlgebra5.C4 (S.eval v ρ) (K.eval v ρ) (g1.eval v ρ)
      (g2.eval v ρ) (g3.eval v ρ) γ4 γ5 := by
  simp only [eC4, eQ4, eval_add, eval_mul, eval_const]
  unfold BoydF345A.SchurAlgebra5.C4
  push_cast
  ring

theorem eval_eC5 (S K g1 g2 g3 g4 : Ex) (γ5 : ℝ) :
    (eC5 S K g1 g2 g3 g4).eval v ρ = BoydF345A.SchurAlgebra5.C5 (S.eval v ρ) (K.eval v ρ) (g1.eval v ρ)
      (g2.eval v ρ) (g3.eval v ρ) (g4.eval v ρ) γ5 := by
  simp only [eC5, eQ5, eval_add, eval_mul, eval_const]
  unfold BoydF345A.SchurAlgebra5.C5
  push_cast
  ring

/-- Against T2's centre `Cen4` (affine formula at depth 4, `BoydTeam.T2.affineUpTo4`). -/
theorem eval_eC4_Cen4 (S K g1 g2 g3 : Ex) (g : ℕ → ℝ) (h1 : g 1 = g1.eval v ρ) (h2 : g 2 = g2.eval v ρ)
    (h3 : g 3 = g3.eval v ρ) :
    (eC4 S K g1 g2 g3).eval v ρ = BoydTeam.T2.Cen4 (S.eval v ρ) (K.eval v ρ) g := by
  rw [eval_eC4 v ρ S K g1 g2 g3 0, BoydTeam.T2.Cen4, h1, h2, h3]

/-- Against T3's centre `Cen5` (affine formula at depth 5, `BoydTeam.T3.affine5`). -/
theorem eval_eC5_Cen5 (S K g1 g2 g3 g4 : Ex) (g : ℕ → ℝ) (h1 : g 1 = g1.eval v ρ)
    (h2 : g 2 = g2.eval v ρ) (h3 : g 3 = g3.eval v ρ) (h4 : g 4 = g4.eval v ρ) :
    (eC5 S K g1 g2 g3 g4).eval v ρ = BoydTeam.T3.Cen5 (S.eval v ρ) (K.eval v ρ) g := by
  rw [eval_eC5 v ρ S K g1 g2 g3 g4 0, BoydTeam.T3.Cen5, h1, h2, h3, h4]

theorem eval_eOm (g : Ex) : (eOm g).eval v ρ = 1 - (g.eval v ρ) ^ 2 := by
  simp only [eOm, eval_sub, eval_mul, eval_const]; push_cast; ring

theorem eval_eSl4 (S g1 g2 g3 : Ex) :
    (eSl4 S g1 g2 g3).eval v ρ = 2 * 4 * S.eval v ρ * (1 - (g1.eval v ρ) ^ 2) * (1 - (g2.eval v ρ) ^ 2)
      * (1 - (g3.eval v ρ) ^ 2) := by
  simp only [eSl4, eval_mul, eval_const, eval_eOm]; push_cast; ring

theorem eval_eSl5 (S g1 g2 g3 g4 : Ex) :
    (eSl5 S g1 g2 g3 g4).eval v ρ = 2 * 5 * S.eval v ρ * (1 - (g1.eval v ρ) ^ 2) * (1 - (g2.eval v ρ) ^ 2)
      * (1 - (g3.eval v ρ) ^ 2) * (1 - (g4.eval v ρ) ^ 2) := by
  simp only [eSl5, eval_mul, eval_const, eval_eOm]; push_cast; ring

theorem eval_eGam (I C Sl : Ex) : (eGam I C Sl).eval v ρ = (I.eval v ρ - C.eval v ρ) / Sl.eval v ρ := by
  simp only [eGam, eval_div, eval_sub]

/-- Inverting the affine formula: if `Sl ≠ 0` and `I = C + Sl γ` then `eGam` evaluates to `γ`. -/
theorem eval_eGam_of (I C Sl : Ex) (γ : ℝ) (hSl : Sl.eval v ρ ≠ 0)
    (hI : I.eval v ρ = C.eval v ρ + Sl.eval v ρ * γ) : (eGam I C Sl).eval v ρ = γ := by
  rw [eval_eGam, hI]; field_simp; ring

end

end BoydTeam.T1.ExC45

#print axioms BoydTeam.T1.ExC45.eval_eC4
#print axioms BoydTeam.T1.ExC45.eval_eC5
#print axioms BoydTeam.T1.ExC45.eval_eC5_Cen5
