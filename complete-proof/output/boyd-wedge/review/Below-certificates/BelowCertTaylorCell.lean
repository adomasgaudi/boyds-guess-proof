import BelowCertTaylorData

namespace BoydClean.BelowCert.Taylor

open BoydClean.Nine Nine.CircleGrid

/-- Convert a radius enclosure at scale 2^48 to a ball at scale 2^112. -/
def radiusBall (R : Box) : Ball :=
  ((R.lo + R.hi) * 2^63, (R.hi - R.lo) * 2^63)

theorem radiusBall_holds {R : Box} {r : ℝ} (h : R.Holds r) :
    Ball.Holds (radiusBall R) r := by
  have hl := h.1
  have hu := h.2
  norm_num [point, scale] at hl hu
  norm_num [Ball.Holds, radiusBall, unit, Int.cast_add, Int.cast_sub, Int.cast_mul, abs_le]
  constructor <;> linarith only [hl, hu]

private theorem chart_norm (s : ℤ) (hs : s = -1 ∨ s = 1) (r t : ℝ) (hr : 0 < r) :
    ‖chart s r t‖ = r := by
  have hd : (1 + t*t : ℝ) ≠ 0 := by nlinarith only [sq_nonneg t]
  have h : ‖chart s r t‖ ^ 2 = r^2 := by
    rw [Complex.sq_norm, Complex.normSq_apply]
    rcases hs with rfl | rfl <;>
      norm_num [chart] <;> field_simp [hd] <;> ring
  nlinarith only [h, norm_nonneg (chart s r t), hr]

/-- A partition in the cosine coordinate can certify either Cayley chart. -/
theorem cell_certificate {s : ℤ} (hs : s = -1 ∨ s = 1) {R X : Box}
    (hR : 0 < R.lo) {gs : List ℤ} {ws : Weights} {b B : ℤ}
    {cs : List (ℤ × ℤ)} (hc : covers (-unit) cs = true)
    (hcheck : cellsOK (harmonicData (radiusBall R) gs) (weightData (radiusBall R) ws) B cs = true)
    (hb : (B : ℝ)/unit ≤ point b) : Cell s R X gs ws b := by
  intro r t hr _ hne
  have hr' := (point_pos hR).trans_le hr.1
  exact (circle_of_taylor (radiusBall_holds hr) hr' hc hcheck _ (chart_norm s hs r t hr') hne).trans hb

end BoydClean.BelowCert.Taylor

#print axioms BoydClean.BelowCert.Taylor.cell_certificate
