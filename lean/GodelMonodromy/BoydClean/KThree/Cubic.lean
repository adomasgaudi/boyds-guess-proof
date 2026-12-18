import Mathlib.Algebra.Order.Ring.Abs
import GodelMonodromy.BoydClean.LowTrace.Dot
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

namespace BoydClean.LowTrace

/-- Apply the convolution bound to a vector with second and third
denominator outputs zero and last output equal to ±a*b³. -/
theorem cubic {a b a1 a2 a3 b1 b2 b3 : ℤ} (_ha : 0 ≤ a) (_hab : a < b)
    (hs : ∀ x : List ℤ, ss [a3,a2,a1,a] x ≤ ss [b3,b2,b1,b] x) :
    let c1 := b*a1 - a*b1
    let c2 := b^2*a2 - b*a*b2 - c1*b1
    |b^3*a3 - b^2*a*b3 - (b*c1*b2 + c2*b1)| ≤ b^2*(b^2-a^2) := by
  intro c1 c2
  let c3 := b^3*a3 - b^2*a*b3 - (b*c1*b2 + c2*b1)
  have bound (z : ℤ) (hz : z^2 = a^2) : |c3 + a*z*b^2| ≤ b^4 := by
    let x := [b^3, -b^2*b1, b*(b1^2-b*b2), z*b^2-b1^3+2*b*b1*b2-b^2*b3]
    have left : dot [a3,a2,a1,a] x = c3 + a*z*b^2 := by
      simp only [x, dot, c3, c2, c1]; ring
    have right : dot [b3,b2,b1,b] x = z*b^3 := by simp only [x, dot]; ring
    have r2 : dot [b2,b1,b] x = 0 := by simp only [x, dot]; ring
    have r1 : dot [b1,b] x = 0 := by simp only [x, dot]; ring
    have r0 : dot [b] x = b^4 := by simp only [x, dot]; ring
    have l0 : dot [a] x = a*b^3 := by simp only [x, dot]; ring
    have h := hs x
    simp only [ss, left, right, r2, r1, r0, l0, mul_pow, hz] at h
    have hsq : (c3 + a*z*b^2)^2 ≤ (b^4)^2 := by
      linarith only [h, sq_nonneg (dot [a2,a1,a] x), sq_nonneg (dot [a1,a] x)]
    have hb : 0 ≤ b^4 := by rw [show b^4 = (b^2)^2 by ring]; exact sq_nonneg _
    exact le_of_sq_le_sq (by rw [sq_abs]; exact hsq) hb
  have lo := (abs_le.mp (bound (-a) (neg_sq _))).1
  have hi := (abs_le.mp (bound a rfl)).2
  change |c3| ≤ _
  rw [abs_le]
  constructor <;> linarith only [lo, hi]

end BoydClean.LowTrace