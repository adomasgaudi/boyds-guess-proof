/-
T3 (Lean team, AI-only, unrefereed, 12 Dec 2026).  Hand-written assembly of the generated pieces.

# Schur-interval formula for m ≤ 5

Same statement as `BoydF345.SchurAlgebra4.schur_I_formula` (m ≤ 4, fork L1) extended to m = 5, and the same
statement as the never-built `BoydF345A.SchurAlgebra5.schur_I_formula`, with the centres `C1 .. C5` taken from
`BoydF345A.Sch5Defs` (copied verbatim from `schur_poly.py` by agent A).

Setting: truncated power series `f_j(z) = Σ_n f_j_n z^n`, `j = 0..5`, linked by the inverse Schur step
`f_j (1 + γj z f_(j+1)) = γj + z f_(j+1)` (coefficient form), `f_j(0) = γj`, and the log-derivative recursion
`n c_n = Σ_(j=1..n) I_j c_(n-j)` for `c = f_0`.  Conclusion: `I_n = C_n(S, K, γ) + 2 n S Π_(j<n) (1 - γj²) γn`
with `S = (1/γ0 - γ0)/2`, `K = (1/γ0 + γ0)/2` (`= sinh x, cosh x` when `γ0 = e^(-x)`).

Route (avoids the expansion of `f_0` in the γ's, which made the earlier attempts time out):
1. `Sch5Log.log_lift`: with `h = 1/γ0` and the coefficients of `f_1` as atoms,
   `I_n = n Σ_k (-1)^(k+1) (h^k - γ0^k)/k [z^(n-k)] f_1^k`;
2. `Sch5Cheb.it_is*`: `h^k - γ0^k = 2 S U_(k-1)(K)` (Chebyshev U) since `γ0 h = 1`;
3. `Sch5F1.f1_vals`: coefficients of `f_1` in `γ1..γ5`;
4. `Sch5Fin*.fin*`: the resulting polynomial in `S, K, γ1..γ5` equals `C_n + slope` identically.
-/
import Mathlib.Tactic.FieldSimp
import GodelMonodromy.BoydTeam.T3.Sch5Log
import GodelMonodromy.BoydTeam.T3.Sch5Cheb
import GodelMonodromy.BoydTeam.T3.Sch5F1
import GodelMonodromy.BoydTeam.T3.Sch5Fin1
import GodelMonodromy.BoydTeam.T3.Sch5Fin2
import GodelMonodromy.BoydTeam.T3.Sch5Fin3
import GodelMonodromy.BoydTeam.T3.Sch5Fin4
import GodelMonodromy.BoydTeam.T3.Sch5Fin5

namespace BoydTeam.T3

open BoydF345A.SchurAlgebra5 in
/-- **Schur-interval formula, m ≤ 5.**  Under the truncated inverse Schur steps and the logarithmic-derivative
recursion, each `I_n` (`n ≤ 5`) is affine in `γn` with slope `2 n sinh(x) Π_(j<n)(1 - γj²)` and centre `C_n`
(the polynomial of `schur_poly.py`). -/
theorem schur_I_formula (γ0 γ1 γ2 γ3 γ4 γ5 I1 I2 I3 I4 I5 f0_0 f0_1 f0_2 f0_3 f0_4 f0_5 f1_0 f1_1 f1_2 f1_3 f1_4 f2_0 f2_1 f2_2 f2_3 f3_0 f3_1 f3_2 f4_0 f4_1 f5_0 : ℝ)
    (hγ0 : γ0 ≠ 0)
    (h0_0 : f0_0 = γ0)
    (h1_0 : f1_0 = γ1)
    (h2_0 : f2_0 = γ2)
    (h3_0 : f3_0 = γ3)
    (h4_0 : f4_0 = γ4)
    (h5_0 : f5_0 = γ5)
    (h0_1 : f0_1 + γ0 * (f0_0 * f1_0) = f1_0)
    (h0_2 : f0_2 + γ0 * (f0_0 * f1_1 + f0_1 * f1_0) = f1_1)
    (h0_3 : f0_3 + γ0 * (f0_0 * f1_2 + f0_1 * f1_1 + f0_2 * f1_0) = f1_2)
    (h0_4 : f0_4 + γ0 * (f0_0 * f1_3 + f0_1 * f1_2 + f0_2 * f1_1 + f0_3 * f1_0) = f1_3)
    (h0_5 : f0_5 + γ0 * (f0_0 * f1_4 + f0_1 * f1_3 + f0_2 * f1_2 + f0_3 * f1_1 + f0_4 * f1_0) = f1_4)
    (h1_1 : f1_1 + γ1 * (f1_0 * f2_0) = f2_0)
    (h1_2 : f1_2 + γ1 * (f1_0 * f2_1 + f1_1 * f2_0) = f2_1)
    (h1_3 : f1_3 + γ1 * (f1_0 * f2_2 + f1_1 * f2_1 + f1_2 * f2_0) = f2_2)
    (h1_4 : f1_4 + γ1 * (f1_0 * f2_3 + f1_1 * f2_2 + f1_2 * f2_1 + f1_3 * f2_0) = f2_3)
    (h2_1 : f2_1 + γ2 * (f2_0 * f3_0) = f3_0)
    (h2_2 : f2_2 + γ2 * (f2_0 * f3_1 + f2_1 * f3_0) = f3_1)
    (h2_3 : f2_3 + γ2 * (f2_0 * f3_2 + f2_1 * f3_1 + f2_2 * f3_0) = f3_2)
    (h3_1 : f3_1 + γ3 * (f3_0 * f4_0) = f4_0)
    (h3_2 : f3_2 + γ3 * (f3_0 * f4_1 + f3_1 * f4_0) = f4_1)
    (h4_1 : f4_1 + γ4 * (f4_0 * f5_0) = f5_0)
    (hr1 : (1 : ℝ) * f0_1 = I1 * f0_0)
    (hr2 : (2 : ℝ) * f0_2 = I1 * f0_1 + I2 * f0_0)
    (hr3 : (3 : ℝ) * f0_3 = I1 * f0_2 + I2 * f0_1 + I3 * f0_0)
    (hr4 : (4 : ℝ) * f0_4 = I1 * f0_3 + I2 * f0_2 + I3 * f0_1 + I4 * f0_0)
    (hr5 : (5 : ℝ) * f0_5 = I1 * f0_4 + I2 * f0_3 + I3 * f0_2 + I4 * f0_1 + I5 * f0_0)
    : (I1 = C1 ((1/γ0 - γ0)/2) ((1/γ0 + γ0)/2) γ1 γ2 γ3 γ4 γ5 + 2 * 1 * ((1/γ0 - γ0)/2) * γ1) ∧ (I2 = C2 ((1/γ0 - γ0)/2) ((1/γ0 + γ0)/2) γ1 γ2 γ3 γ4 γ5 + 2 * 2 * ((1/γ0 - γ0)/2) * (1 - γ1^2) * γ2) ∧ (I3 = C3 ((1/γ0 - γ0)/2) ((1/γ0 + γ0)/2) γ1 γ2 γ3 γ4 γ5 + 2 * 3 * ((1/γ0 - γ0)/2) * (1 - γ1^2) * (1 - γ2^2) * γ3) ∧ (I4 = C4 ((1/γ0 - γ0)/2) ((1/γ0 + γ0)/2) γ1 γ2 γ3 γ4 γ5 + 2 * 4 * ((1/γ0 - γ0)/2) * (1 - γ1^2) * (1 - γ2^2) * (1 - γ3^2) * γ4) ∧ (I5 = C5 ((1/γ0 - γ0)/2) ((1/γ0 + γ0)/2) γ1 γ2 γ3 γ4 γ5 + 2 * 5 * ((1/γ0 - γ0)/2) * (1 - γ1^2) * (1 - γ2^2) * (1 - γ3^2) * (1 - γ4^2) * γ5) := by
  have hgh : γ0 * (1 / γ0) = 1 := by field_simp
  obtain ⟨p1, p2, p3, p4, p5⟩ := log_lift γ0 (1 / γ0) f1_0 f1_1 f1_2 f1_3 f1_4 f0_0 f0_1 f0_2 f0_3 f0_4 f0_5
    I1 I2 I3 I4 I5 hγ0 hgh h0_0 h0_1 h0_2 h0_3 h0_4 h0_5 hr1 hr2 hr3 hr4 hr5
  obtain ⟨e1, e2, e3, e4⟩ := f1_vals γ1 γ2 γ3 γ4 γ5 f1_0 f1_1 f1_2 f1_3 f1_4 f2_0 f2_1 f2_2 f2_3 f3_0 f3_1 f3_2
    f4_0 f4_1 f5_0 h1_0 h2_0 h3_0 h4_0 h5_0 h1_1 h1_2 h1_3 h1_4 h2_1 h2_2 h2_3 h3_1 h3_2 h4_1
  rw [it_is1 _ _ _ _ _ _ _ hgh] at p1
  rw [it_is2 _ _ _ _ _ _ _ hgh] at p2
  rw [it_is3 _ _ _ _ _ _ _ hgh] at p3
  rw [it_is4 _ _ _ _ _ _ _ hgh] at p4
  rw [it_is5 _ _ _ _ _ _ _ hgh] at p5
  rw [h1_0, e1, e2, e3, e4] at p1 p2 p3 p4 p5
  refine ⟨?_, ?_, ?_, ?_, ?_⟩
  · rw [p1]; exact fin1 _ _ _ _ _ _ _
  · rw [p2]; exact fin2 _ _ _ _ _ _ _
  · rw [p3]; exact fin3 _ _ _ _ _ _ _
  · rw [p4]; exact fin4 _ _ _ _ _ _ _
  · rw [p5]; exact fin5 _ _ _ _ _ _ _

end BoydTeam.T3

#print axioms BoydTeam.T3.schur_I_formula
