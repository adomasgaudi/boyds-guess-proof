import Boyd.Wedge.Interfaces
import Boyd.Nine.CircleCommon
import Boyd.Nine.Schur
import Boyd.Check.TKCompute

namespace BoydClean.BelowCert

open BoydClean.Below BoydClean.Nine Nine.CircleGrid

noncomputable def polyValue (ks : List ℤ) (z : ℂ) : ℂ :=
  Polynomial.aeval z (Nine.Schur.poly ks)

theorem polyValue_eq (p : List ℤ) (z : ℂ) : polyValue p z = NineTrace.evalAux (Nine.Schur.poly p) z := by
  simp [polyValue, NineTrace.evalAux, Polynomial.eval_map, Polynomial.aeval_def]

noncomputable def auxEntry (p : List ℤ × ℕ) : Auxiliary :=
  ⟨Schur.poly p.1, (p.2 : ℚ) / 100000000⟩

noncomputable def auxData (ws : Weights) : List Auxiliary :=
  ws.map auxEntry

noncomputable def expSum (x : ℝ) : ℝ :=
  ∑ j ∈ Finset.range 12, x ^ j / (j.factorial : ℝ)

theorem exp_sum_bounds {x : ℝ} (hx : |x| ≤ 1) :
    expSum x - (13 / (479001600 * 12) : ℝ) * |x| ^ 12 ≤ Real.exp x ∧
    Real.exp x ≤ expSum x + (13 / (479001600 * 12) : ℝ) * |x| ^ 12 := by
  have := abs_le.mp (Real.exp_bound hx (n := 12) (by decide))
  norm_num [Nat.factorial] at this
  unfold expSum
  constructor <;> linarith only [this.1, this.2]

theorem exp_two_box {A : Box} {x : ℝ} (hx : A.Holds (Real.exp x)) :
    (A.mul A).Holds (Real.exp (2 * x)) := by
  rw [two_mul, Real.exp_add]
  exact mul_holds hx hx

end BoydClean.BelowCert
