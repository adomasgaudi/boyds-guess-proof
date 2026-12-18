import GodelMonodromy.BoydClean.Reciprocal.CapacityDiameter
import Mathlib.Analysis.SpecialFunctions.Pow.Continuity

/-! Haliste's comparison for zero-length arcs follows by thickening from the
right. Pairwise disjointness is stable because there are finitely many compact arcs. -/
namespace BoydClean.Reciprocal
open Polynomial Filter Real
open scoped Topology
noncomputable section

private theorem arc_closed (t l : ℝ) : IsClosed (arc t l) := by
  have hc : Continuous (fun x : ℝ => Complex.exp (x * Complex.I)) := by fun_prop
  have he : arc t l = (fun x : ℝ => Complex.exp (x * Complex.I)) '' Set.Icc t (t + l) := by
    ext z
    simp [arc, eq_comm]
  rw [he]
  exact (isCompact_Icc.image hc).isClosed

private theorem arc_enlarge {t l : ℝ} (hl : 0 ≤ l) {U : Set ℂ} (ho : IsOpen U)
    (hu : arc t l ⊆ U) : ∀ᶠ e : ℝ in 𝓝 0, arc t (l + e) ⊆ U := by
  have hc : Continuous (fun x : ℝ => Complex.exp (x * Complex.I)) := by fun_prop
  have he : Complex.exp (((t + l : ℝ) : ℂ) * Complex.I) ∈ U :=
    hu ⟨_, ⟨by linarith, le_rfl⟩, rfl⟩
  obtain ⟨δ, hδ, hm⟩ := Metric.mem_nhds_iff.mp
    ((hc.continuousAt (x := t + l)).preimage_mem_nhds (ho.mem_nhds he))
  filter_upwards [gt_mem_nhds hδ] with e he'
  rintro z ⟨x, ⟨hx, hx'⟩, rfl⟩
  by_cases h : x ≤ t + l
  · exact hu ⟨x, ⟨hx, h⟩, rfl⟩
  · apply hm
    rw [Metric.mem_ball, Real.dist_eq, abs_lt]
    constructor <;> linarith

private theorem arcs_still_disjoint {n : ℕ} (t l : Fin n → ℝ) (hl : ∀ i, 0 ≤ l i)
    (hd : Pairwise (fun i j => Disjoint (arc (t i) (l i)) (arc (t j) (l j)))) :
    ∀ᶠ e : ℝ in 𝓝 0, Pairwise (fun i j =>
      Disjoint (arc (t i) (l i + e)) (arc (t j) (l j + e))) := by
  suffices hh : ∀ᶠ e : ℝ in 𝓝 0, ∀ i ∈ (Set.univ : Set (Fin n)), ∀ j ∈ (Set.univ : Set (Fin n)),
      i ≠ j → Disjoint (arc (t i) (l i + e)) (arc (t j) (l j + e)) by
    exact hh.mono fun _ h i j => h i trivial j trivial
  apply (eventually_all_finite Set.finite_univ).mpr
  intro i _
  apply (eventually_all_finite Set.finite_univ).mpr
  intro j _
  by_cases hij : i = j
  · exact Eventually.of_forall fun _ h => (h hij).elim
  obtain ⟨U, V, hu, hv, hi, hj, huv⟩ :=
    normal_separation (arc_closed _ _) (arc_closed _ _) (hd hij)
  filter_upwards [arc_enlarge (hl i) hu hi, arc_enlarge (hl j) hv hj] with e h1 h2
  exact fun _ => huv.mono h1 h2

theorem haliste_of_positive (h : ∀ (n : ℕ), 1 ≤ n → ∀ t ℓ : Fin n → ℝ,
    (∀ k, 0 < ℓ k) → ∑ k, ℓ k < 2 * π →
    Pairwise (fun i j => Disjoint (arc (t i) (ℓ i)) (arc (t j) (ℓ j))) →
    tdCap (⋃ k, arc (t k) (ℓ k)) ≤ Real.sin ((∑ k, ℓ k) / 4) ^ ((1 : ℝ) / n)) :
    HalisteStatement := by
  intro n hn t l hl hs hd
  have hu : ∀ z ∈ ⋃ i, arc (t i) (l i), ‖z‖ = 1 := by
    intro z hz
    obtain ⟨i, hi⟩ := Set.mem_iUnion.mp hz
    exact arc_norm hi
  rcases hs.eq_or_lt with he | hs
  · rw [he, show 2 * π / 4 = π / 2 by ring, Real.sin_pi_div_two, Real.one_rpow]
    apply tdCap_le_of_capacityLE zero_le_one hu
    intro s h1
    exact ⟨X, monic_X, by simp, fun z hz => by simpa [hu z hz] using h1⟩
  let L : ℝ → ℝ := fun e => ∑ i, (l i + e)
  have hc : Continuous L := by unfold L; fun_prop
  have hL : L 0 = ∑ i, l i := by simp [L]
  let g : ℝ → ℝ := fun e => Real.sin (L e / 4) ^ ((1 : ℝ) / n)
  have hg : Continuous g := (Real.continuous_rpow_const (by positivity : 0 ≤ (1 : ℝ) / n)).comp
    (Real.continuous_sin.comp (hc.div_const 4))
  rw [← hL]
  apply ge_of_tendsto (hg.continuousWithinAt (x := 0) (s := Set.Ioi 0))
  have hs' : ∀ᶠ e : ℝ in 𝓝 0, L e < 2 * π :=
    hc.continuousAt.eventually (gt_mem_nhds (hL.trans_lt hs))
  filter_upwards [self_mem_nhdsWithin, hs'.filter_mono nhdsWithin_le_nhds,
    (arcs_still_disjoint t l hl hd).filter_mono nhdsWithin_le_nhds] with e he he' hd'
  change 0 < e at he
  have hpos : ∀ i, 0 < l i + e := fun i => add_pos_of_nonneg_of_pos (hl i) he
  have hp := h n hn t (fun i => l i + e) hpos he' hd'
  have hg0 : 0 ≤ g e := by
    apply Real.rpow_nonneg
    apply Real.sin_nonneg_of_nonneg_of_le_pi
    · exact div_nonneg (Finset.sum_nonneg fun i _ => (hpos i).le) (by norm_num)
    · linarith [Real.pi_pos]
  have hcap := capacityLE_of_tdCap_le hg0 (K := ⋃ i, arc (t i) (l i + e)) (by
    intro z
    obtain ⟨i, hi⟩ := Set.mem_iUnion.mp z.property
    exact arc_norm hi) hp
  apply tdCap_le_of_capacityLE hg0 hu
  refine hcap.mono ?_ le_rfl
  intro z hz
  obtain ⟨i, x, ⟨h1, h2⟩, rfl⟩ := Set.mem_iUnion.mp hz
  exact Set.mem_iUnion.mpr ⟨i, x, ⟨h1, by linarith⟩, rfl⟩

end
end BoydClean.Reciprocal

#print axioms BoydClean.Reciprocal.haliste_of_positive
