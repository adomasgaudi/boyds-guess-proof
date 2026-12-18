import Mathlib.Algebra.Order.Ring.Abs
import GodelMonodromy.BoydClean.LowTrace.Sound

namespace BoydClean.LowTrace

/-- Eliminate the three intermediate denominator outputs. Choosing the final
output with each sign gives the sharp bound on the fourth quotient coefficient. -/
theorem quartic {a b a1 a2 a3 a4 b1 b2 b3 b4 : ℤ} (hb : 0 ≤ b)
    (hs : ∀ x : List ℤ, ss [a4,a3,a2,a1,a] x ≤ ss [b4,b3,b2,b1,b] x) :
    let c1 := b*a1 - a*b1
    let c2 := b^2*a2 - b*a*b2 - c1*b1
    let c3 := b^3*a3 - b^2*a*b3 - (b*c1*b2 + c2*b1)
    |b^4*a4 - b^3*a*b4 - (b^2*c1*b3 + b*c2*b2 + c3*b1)| ≤ b^3*(b^2-a^2) := by
  intro c1 c2 c3
  let c4 := b^4*a4 - b^3*a*b4 - (b^2*c1*b3 + b*c2*b2 + c3*b1)
  have bound (z : ℤ) (hz : z^2 = a^2) : |c4 + a*z*b^3| ≤ b^5 := by
    let x := [b^4, -b^3*b1, b^2*(b1^2-b*b2), b*(-b1^3+2*b*b1*b2-b^2*b3),
      z*b^3+b1^4-3*b*b1^2*b2+b^2*b2^2+2*b^2*b1*b3-b^3*b4]
    have left : dot [a4,a3,a2,a1,a] x = c4 + a*z*b^3 := by
      simp only [x, dot, c4, c3, c2, c1]; ring
    have right : dot [b4,b3,b2,b1,b] x = z*b^4 := by simp only [x, dot]; ring
    have r3 : dot [b3,b2,b1,b] x = 0 := by simp only [x, dot]; ring
    have r2 : dot [b2,b1,b] x = 0 := by simp only [x, dot]; ring
    have r1 : dot [b1,b] x = 0 := by simp only [x, dot]; ring
    have r0 : dot [b] x = b^5 := by simp only [x, dot]; ring
    have l0 : dot [a] x = a*b^4 := by simp only [x, dot]; ring
    have h := hs x
    simp only [ss, left, right, r3, r2, r1, r0, l0, mul_pow, hz] at h
    have hsq : (c4 + a*z*b^3)^2 ≤ (b^5)^2 := by
      linarith only [h, sq_nonneg (dot [a3,a2,a1,a] x),
        sq_nonneg (dot [a2,a1,a] x), sq_nonneg (dot [a1,a] x)]
    exact le_of_sq_le_sq (by rw [sq_abs]; exact hsq) (pow_nonneg hb _)
  have lo := (abs_le.mp (bound (-a) (neg_sq _))).1
  have hi := (abs_le.mp (bound a rfl)).2
  change |c4| ≤ _
  rw [abs_le]
  constructor <;> linarith only [lo, hi]

end BoydClean.LowTrace
