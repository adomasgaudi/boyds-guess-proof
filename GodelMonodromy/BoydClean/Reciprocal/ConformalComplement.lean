import GodelMonodromy.BoydClean.Reciprocal.GapsSymmetry
import Mathlib.Algebra.Order.ToIntervalMod

namespace BoydClean.Reciprocal
open Polynomial Real
noncomputable section

namespace Placed
variable {x y u : ℝ} {gs : List ℝ}

theorem hole_chart (p : Placed x (x + 1) (prune gs)) (hne : 1 ≤ gs.length)
    (hn : ∀ t ∈ gs, 0 ≤ t) (a : ℝ) :
    (∃ i : Fin (prune gs).length, (p.chart hne hn).start i.castSucc < a ∧
      a < (p.chart hne hn).start i.castSucc + (prune gs).get i) ↔ p.Hole a := by
  simp only [chart, Fin.snoc_castSucc, Hole]

end Placed

namespace GapChart

variable {gs : List ℝ} (g : GapChart gs)

private theorem start_mono : Monotone g.start := by
  apply Fin.monotone_iff_le_succ.mpr
  intro i
  have hn : 0 ≤ (prune gs).get i := by
    have hm := List.get_mem (prune gs) i
    suffices ∀ x ∈ prune gs, 0 ≤ x from this _ hm
    unfold prune
    dsimp only
    split
    · simp
    · exact fun x hx => g.nonneg x (List.mem_filter.mp hx).1
  exact (le_add_of_nonneg_right hn).trans (g.sep i)

private theorem lift_turn {z : ℂ} (hz : ‖z‖ = 1) (a : ℝ) :
    ∃ u : ℝ, a < u ∧ u ≤ a + 1 ∧ z = Complex.exp (((2 * π * u : ℝ) : ℂ) * Complex.I) := by
  have hp := mul_pos two_pos pi_pos
  obtain ⟨k, hk, _⟩ := existsUnique_sub_zsmul_mem_Ioc hp z.arg (2 * π * a)
  rw [zsmul_eq_mul] at hk
  let v := z.arg - k * (2 * π)
  refine ⟨v / (2 * π), (lt_div_iff₀ hp).mpr (by rw [mul_comm]; exact hk.1),
    (div_le_iff₀ hp).mpr (by rw [mul_comm, mul_add, mul_one]; exact hk.2), ?_⟩
  rw [mul_div_cancel₀ _ hp.ne']
  have he : z = Complex.exp (z.arg * Complex.I) := by
    simpa [hz] using (Complex.norm_mul_exp_arg_mul_I z).symm
  calc
    _ = _ := he
    _ = _ := by
      apply Complex.exp_eq_exp_iff_exists_int.mpr
      exact ⟨k, by unfold v; push_cast; ring⟩

private theorem covers {u : ℝ} (hu : g.start 0 < u) (hv : u ≤ g.start 0 + 1) :
    ∃ i : Fin g.J, g.start i.castSucc < u ∧ u ≤ g.start i.succ := by
  rw [← g.span] at hv
  suffices hh : ∀ j, u ≤ g.start j → ∃ i : Fin g.J, g.start i.castSucc < u ∧ u ≤ g.start i.succ
    from hh _ hv
  intro j
  induction j using Fin.induction with
  | zero => exact fun h => (hu.not_ge h).elim
  | succ i ih =>
    intro h
    rcases lt_or_ge (g.start i.castSucc) u with he | he
    · exact ⟨i, he, h⟩
    · exact ih he

theorem notMem_iff {z : ℂ} (hz : ‖z‖ = 1) :
    z ∉ g.image ↔ ∃ u : ℝ, z = Complex.exp (((2 * π * u : ℝ) : ℂ) * Complex.I) ∧
      ∃ i : Fin (prune gs).length, g.start i.castSucc < u ∧ u < g.start i.castSucc + (prune gs).get i := by
  have hp := mul_pos two_pos pi_pos
  constructor
  · intro hn
    obtain ⟨u, hu, hv, he⟩ := lift_turn hz (g.start 0)
    obtain ⟨i, hi, hi'⟩ := g.covers hu hv
    refine ⟨u, he, i, hi, ?_⟩
    by_contra! h
    apply hn
    apply Set.mem_iUnion.mpr
    refine ⟨i, 2 * π * u, ⟨mul_le_mul_of_nonneg_left h hp.le, ?_⟩, he⟩
    rw [g.arc_end]
    exact mul_le_mul_of_nonneg_left hi' hp.le
  · rintro ⟨u, rfl, i, hl, hr⟩ hmem
    obtain ⟨j, v, ⟨hv, hv'⟩, he⟩ := Set.mem_iUnion.mp hmem
    rw [g.arc_end] at hv'
    have hm := g.start_mono
    have hu0 := (hm (Fin.zero_le i.castSucc)).trans_lt hl
    have hu1 := (hr.trans_le (g.sep i)).trans_le (hm (Fin.le_last i.succ))
    rw [g.span] at hu1
    have hv1 := hv'.trans (mul_le_mul_of_nonneg_left (hm (Fin.le_last j.succ)) hp.le)
    rw [g.span] at hv1
    have hw : 0 ≤ (prune gs).get j := by
      have hh := List.get_mem (prune gs) j
      suffices ∀ x ∈ prune gs, 0 ≤ x from this _ hh
      unfold prune
      dsimp only
      split
      · simp
      · exact fun x hx => g.nonneg x (List.mem_filter.mp hx).1
    unfold t at hv
    have hv0 := (mul_le_mul_of_nonneg_left
      ((hm (Fin.zero_le j.castSucc)).trans (le_add_of_nonneg_right hw)) hp.le).trans hv
    have heq : Circle.exp (2 * π * u) = Circle.exp v := Subtype.ext he
    have h0 := mul_lt_mul_of_pos_left hu0 hp
    have h1 := mul_lt_mul_of_pos_left hu1 hp
    have eq : 2 * π * u = v := by
      rcases le_total (2 * π * u) v with h | h
      · exact Circle.exp_injOn_Icc (a := 2 * π * u) (b := v) (by linarith)
          ⟨le_rfl, h⟩ ⟨h, le_rfl⟩ heq
      · exact Circle.exp_injOn_Icc (a := v) (b := 2 * π * u) (by linarith)
          ⟨h, le_rfl⟩ ⟨le_rfl, h⟩ heq
    rw [← eq] at hv hv'
    have hv2 := (mul_le_mul_iff_right₀ hp).mp hv
    have hv3 := (mul_le_mul_iff_right₀ hp).mp hv'
    rcases lt_trichotomy j i with h | h | h
    · exact hl.not_ge (hv3.trans (hm (show j.succ ≤ i.castSucc from h)))
    · subst j
      exact hr.not_ge hv2
    · exact hr.not_ge (((g.sep i).trans (hm (show i.succ ≤ j.castSucc from h))).trans
        ((le_add_of_nonneg_right hw).trans hv2))

end GapChart


namespace BoundaryPartition

variable {P : ℤ[X]} (b : BoundaryPartition P)

theorem notMem_firstChart {z : ℂ} (hz : ‖z‖ = 1) :
    z ∉ b.firstChart.image ↔ ∃ u : ℝ, z = Complex.exp (((2 * π * u : ℝ) : ℂ) * Complex.I) ∧
      GapEvent.Free b.start b.events false u := by
  rw [GapChart.notMem_iff _ hz]
  apply exists_congr
  intro u
  apply and_congr_right
  intro _
  let p := (GapEvent.positions b.ordered).1
  exact (p.retain.hole_chart b.first_pos b.ordered.gaps_nonneg.1 u).trans
    ((p.hole_retain u).trans (GapEvent.hole_positions b.ordered u).1)

theorem notMem_secondChart (hP : Admissible P) (hr : Reciprocal P) (hs : offCircleShare P < 1)
    {z : ℂ} (hz : ‖z‖ = 1) :
    z ∉ (b.secondChart hP hr hs).image ↔ ∃ u : ℝ,
      z = Complex.exp (((2 * π * u : ℝ) : ℂ) * Complex.I) ∧ GapEvent.Free b.start b.events true u := by
  rw [GapChart.notMem_iff _ hz]
  apply exists_congr
  intro u
  apply and_congr_right
  intro _
  let p := (GapEvent.positions b.ordered).2
  exact (p.retain.hole_chart (b.second_pos hP hr hs) b.ordered.gaps_nonneg.2 u).trans
    ((p.hole_retain u).trans (GapEvent.hole_positions b.ordered u).2)

end BoundaryPartition
end
end BoydClean.Reciprocal

#print axioms BoydClean.Reciprocal.BoundaryPartition.notMem_firstChart
#print axioms BoydClean.Reciprocal.BoundaryPartition.notMem_secondChart
