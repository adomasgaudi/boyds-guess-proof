import BelowCertTaylorCell

namespace BoydClean.BelowCert.Taylor

open BoydClean.Below

noncomputable def expSum (x : ℝ) : ℝ :=
  ∑ j ∈ Finset.range 32, x ^ j / (j.factorial : ℝ)

theorem exp_bounds {x : ℝ} (hx : |x| ≤ 1) :
    expSum x - (33 / ((Nat.factorial 32 : ℝ) * 32)) * |x| ^ 32 ≤ Real.exp x ∧
      Real.exp x ≤ expSum x + (33 / ((Nat.factorial 32 : ℝ) * 32)) * |x| ^ 32 := by
  have h := abs_le.mp (Real.exp_bound hx (n := 32) (by decide))
  unfold expSum
  norm_num [Nat.factorial] at h ⊢
  constructor <;> linarith only [h.1, h.2]

theorem exp_double {A : Ball} {x : ℝ} (ha : Ball.Holds A (Real.exp x)) :
    Ball.Holds (ballMul A A) (Real.exp (2*x)) := by
  rw [two_mul, Real.exp_add]
  exact ball_mul ha ha

/-- Use the same frozen cap when the radius enclosure needs more than 48 bits. -/
theorem cap_of_ball (r : Row) {gs : List ℤ} {ws : Weights} {R : Ball} {radius bound : ℝ}
    {b : ℤ} {cs : List (ℤ × ℤ)} (ha : r.auxiliary = auxData ws)
    (hg : ∀ z : ℂ, polyValue gs z = (200000000 : ℂ) *
      (z + ∑ j ∈ Finset.Icc 2 r.N, (r.gamma j : ℂ) * z ^ j))
    (hr : Ball.Holds R radius) (hpos : 0 < radius) (hb : (b : ℝ)/unit ≤ 200000000 * bound)
    (hc : covers (-unit) cs = true)
    (hd : cellsOK (harmonicData R gs) (weightData R ws) b cs = true) :
    LogCircleCap r radius bound := by
  intro z hz hne
  have h := circle_of_taylor hr hpos hc hd z hz (polyValue_of_auxNonzero ha hne)
  rw [potential_scaled r gs ws ha hg] at h
  linarith only [h, hb]

end BoydClean.BelowCert.Taylor

#print axioms BoydClean.BelowCert.Taylor.cap_of_ball
