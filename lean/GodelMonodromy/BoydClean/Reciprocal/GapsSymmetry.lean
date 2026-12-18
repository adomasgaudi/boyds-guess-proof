import GodelMonodromy.BoydClean.Reciprocal.GapsPlacement

namespace BoydClean.Reciprocal.GapChart
open Real
noncomputable section

variable {gs : List ℝ} (g : GapChart gs)

def image : Set ℂ := ⋃ i, arc (g.t i) (g.len i)

theorem norm_eq_one {z : ℂ} (hz : z ∈ g.image) : ‖z‖ = 1 := by
  obtain ⟨i, hi⟩ := Set.mem_iUnion.mp hz
  exact arc_norm hi

/-- Reflection of the two ends of each closed interval, allowing a full
turn to be cut at an arbitrary point. Distances are measured in turns. -/
def Symmetric : Prop :=
  ∀ i : Fin g.J, g.len i = 2 * π ∨ ∃ j : Fin g.J, ∃ k : ℤ,
    g.start j.castSucc + (prune gs).get j = k - g.start i.succ ∧
    g.start j.succ = k - (g.start i.castSucc + (prune gs).get i)

private theorem reflect_angle (u : ℝ) (k : ℤ) :
    (Complex.exp (u * Complex.I))⁻¹ = Complex.exp (((2 * π * k - u : ℝ) : ℂ) * Complex.I) := by
  rw [← Complex.exp_neg, eq_comm, Complex.exp_eq_exp_iff_exists_int]
  exact ⟨k, by push_cast; ring⟩

theorem inversion (hs : g.Symmetric) {z : ℂ} (hz : z ∈ g.image) : z⁻¹ ∈ g.image := by
  obtain ⟨i, u, ⟨hl, hr⟩, rfl⟩ := Set.mem_iUnion.mp hz
  rcases hs i with he | ⟨j, k, h1, h2⟩
  · let k := ⌈(g.t i + u) / (2 * π)⌉
    have hp := mul_pos two_pos pi_pos
    have h1 := (div_le_iff₀ hp).mp (Int.le_ceil ((g.t i + u) / (2 * π)))
    have h2 := (lt_div_iff₀ hp).mp (show (k : ℝ) - 1 < (g.t i + u) / (2 * π) by
      unfold k; linarith [Int.ceil_lt_add_one ((g.t i + u) / (2 * π))])
    refine Set.mem_iUnion.mpr ⟨i, 2 * π * k - u, ?_, reflect_angle u k⟩
    rw [he]
    unfold k at h2 ⊢
    constructor <;> linarith
  · refine Set.mem_iUnion.mpr ⟨j, 2 * π * k - u, ?_, reflect_angle u k⟩
    rw [g.arc_end] at hr ⊢
    unfold t at hl ⊢
    rw [h1, h2]
    constructor <;> linarith

end
end BoydClean.Reciprocal.GapChart
#print axioms BoydClean.Reciprocal.GapChart.inversion