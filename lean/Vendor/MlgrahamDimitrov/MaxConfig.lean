-- Vendored from github.com/mlgraham/lean-eval-dimitrov-submission, commit 661e66a9 (2026-08-27),
-- file dimitrov/Submission/MaxConfig.lean. Apache License 2.0 (see LICENSE in this folder).
-- Changes: import paths Submission.* -> Vendor.MlgrahamDimitrov.*; port fixes for Lean 4.36 are marked PORT.
import Vendor.MlgrahamDimitrov.Config

/-!
# A configuration maximising the shortest arm

The objective is the smallest of the `n` potentials at the tips. On the set of configurations whose
gaps and offsets keep a margin `δ`, the objective is continuous and the set is compact, so the
maximum is attained.

The margin is not an artificial restriction: the potential near a position is arbitrarily negative
(`PotBound`), so for small enough `δ` every configuration outside the margin set is worse than a
fixed reference configuration inside it.
-/

open Real Topology Filter Set

namespace LeanEval.MaxConfig

variable {n : ℕ}

/-- The smallest arm value of a configuration `(g, s)`. -/
noncomputable def obj (p : Fin n → ℝ) (hne : (Finset.univ : Finset (Fin n)).Nonempty)
    (z : (Fin n → ℝ) × (Fin n → ℝ)) : ℝ :=
  Finset.univ.inf' hne fun k => LogPotential.pot p (Config.pos z.1) (Config.tip z.1 z.2 k)

/-- Configurations whose gaps and offsets keep a margin `δ`. -/
def margin (δ : ℝ) : Set ((Fin n → ℝ) × (Fin n → ℝ)) :=
  {z | (∑ k, z.1 k = 2 * π) ∧ (∀ k, δ ≤ z.2 k) ∧ (∀ k, z.2 k + δ ≤ z.1 k)}

lemma gap_pos_of_mem_margin {δ : ℝ} (hδ : 0 < δ) {z : (Fin n → ℝ) × (Fin n → ℝ)}
    (hz : z ∈ margin δ) (k : Fin n) : 0 < z.1 k := by
  have h1 := hz.2.1 k
  have h2 := hz.2.2 k
  linarith

lemma offset_pos_of_mem_margin {δ : ℝ} (hδ : 0 < δ) {z : (Fin n → ℝ) × (Fin n → ℝ)}
    (hz : z ∈ margin δ) (k : Fin n) : 0 < z.2 k :=
  lt_of_lt_of_le hδ (hz.2.1 k)

lemma offset_lt_gap_of_mem_margin {δ : ℝ} (hδ : 0 < δ) {z : (Fin n → ℝ) × (Fin n → ℝ)}
    (hz : z ∈ margin δ) (k : Fin n) : z.2 k < z.1 k := by
  have := hz.2.2 k
  linarith

lemma gap_le_of_mem_margin {δ : ℝ} (hδ : 0 < δ) {z : (Fin n → ℝ) × (Fin n → ℝ)}
    (hz : z ∈ margin δ) (k : Fin n) : z.1 k ≤ 2 * π := by
  have hpos : ∀ l, 0 ≤ z.1 l := fun l => (gap_pos_of_mem_margin hδ hz l).le
  have := Finset.single_le_sum (f := z.1) (fun l _ => hpos l) (Finset.mem_univ k)
  rw [hz.1] at this
  exact this

/-- The margin set is closed. -/
lemma isClosed_margin (δ : ℝ) : IsClosed (margin δ : Set ((Fin n → ℝ) × (Fin n → ℝ))) := by
  have h1 : IsClosed {z : (Fin n → ℝ) × (Fin n → ℝ) | ∑ k, z.1 k = 2 * π} := by
    refine isClosed_eq ?_ continuous_const
    exact continuous_finsetSum _ fun k _ => (continuous_apply k).comp continuous_fst
  have h2 : ∀ k : Fin n, IsClosed {z : (Fin n → ℝ) × (Fin n → ℝ) | δ ≤ z.2 k} := fun k =>
    isClosed_le continuous_const ((continuous_apply k).comp continuous_snd)
  have h3 : ∀ k : Fin n, IsClosed {z : (Fin n → ℝ) × (Fin n → ℝ) | z.2 k + δ ≤ z.1 k} := fun k =>
    isClosed_le (((continuous_apply k).comp continuous_snd).add continuous_const)
      ((continuous_apply k).comp continuous_fst)
  have : (margin δ : Set ((Fin n → ℝ) × (Fin n → ℝ)))
      = {z | ∑ k, z.1 k = 2 * π} ∩ ((⋂ k, {z | δ ≤ z.2 k}) ∩ ⋂ k, {z | z.2 k + δ ≤ z.1 k}) := by
    ext z
    simp [margin, Set.mem_iInter]
  rw [this]
  exact h1.inter ((isClosed_iInter h2).inter (isClosed_iInter h3))

/-- The margin set is compact. -/
lemma isCompact_margin {δ : ℝ} (hδ : 0 < δ) :
    IsCompact (margin δ : Set ((Fin n → ℝ) × (Fin n → ℝ))) := by
  refine IsCompact.of_isClosed_subset (isCompact_Icc (a := ((0 : Fin n → ℝ), (0 : Fin n → ℝ)))
    (b := ((fun _ => 2 * π : Fin n → ℝ), (fun _ => 2 * π : Fin n → ℝ)))) (isClosed_margin δ) ?_
  intro z hz
  have hgap := fun k => gap_pos_of_mem_margin hδ hz k
  have hoff := fun k => offset_pos_of_mem_margin hδ hz k
  have hgle := fun k => gap_le_of_mem_margin hδ hz k
  refine ⟨⟨fun k => (hgap k).le, fun k => (hoff k).le⟩, ⟨fun k => hgle k, fun k => ?_⟩⟩
  exact le_trans (offset_lt_gap_of_mem_margin hδ hz k).le (hgle k)

/-- Positions depend continuously on the gaps. -/
lemma continuous_pos : Continuous (fun g : Fin n → ℝ => Config.pos g) := by
  refine continuous_pi fun k => ?_
  simp only [Config.pos]
  exact continuous_finsetSum _ fun l _ => continuous_apply l

/-- The objective is continuous on the margin set. -/
lemma continuousOn_obj (p : Fin n → ℝ) (hne : (Finset.univ : Finset (Fin n)).Nonempty)
    {δ : ℝ} (hδ : 0 < δ) : ContinuousOn (obj p hne) (margin δ) := by
  intro z hz
  refine ContinuousAt.continuousWithinAt ?_
  have hgap := fun k => gap_pos_of_mem_margin hδ hz k
  have hoff := fun k => offset_pos_of_mem_margin hδ hz k
  have hoff' := fun k => offset_lt_gap_of_mem_margin hδ hz k
  have hterm : ∀ k : Fin n, ContinuousAt
      (fun w : (Fin n → ℝ) × (Fin n → ℝ) =>
        LogPotential.pot p (Config.pos w.1) (Config.tip w.1 w.2 k)) z := by
    intro k
    have hnd : ∀ j, Real.sin ((Config.tip z.1 z.2 k - Config.pos z.1 j) / 2) ≠ 0 :=
      fun j => Config.sin_tip_sub_pos_ne_zero hgap hz.1 hoff hoff' k j
    have hinner : ContinuousAt
        (fun w : (Fin n → ℝ) × (Fin n → ℝ) => (Config.pos w.1, Config.tip w.1 w.2 k)) z := by
      refine ContinuousAt.prodMk (continuous_pos.continuousAt.comp continuousAt_fst) ?_
      have h1 : ContinuousAt (fun w : (Fin n → ℝ) × (Fin n → ℝ) => Config.pos w.1 k) z :=
        ((continuous_apply k).comp continuous_pos).continuousAt.comp continuousAt_fst
      have h2 : ContinuousAt (fun w : (Fin n → ℝ) × (Fin n → ℝ) => w.2 k) z :=
        (continuous_apply k).continuousAt.comp continuousAt_snd
      simp only [Config.tip]
      exact h1.add h2
    have houter := LogPotential.continuousAt_pot p (Config.pos z.1) (Config.tip z.1 z.2 k) hnd
    have hcomp := ContinuousAt.comp
      (g := fun u : (Fin n → ℝ) × ℝ => LogPotential.pot p u.1 u.2)
      (f := fun w : (Fin n → ℝ) × (Fin n → ℝ) => (Config.pos w.1, Config.tip w.1 w.2 k))
      houter hinner
    exact hcomp
  exact Filter.Tendsto.finset_inf'_nhds_apply hne fun k _ => hterm k

/-- The equally spaced configuration, with tips at the arc midpoints. -/
noncomputable def unif (n : ℕ) : (Fin n → ℝ) × (Fin n → ℝ) :=
  (fun _ => 2 * π / n, fun _ => π / n)

lemma unif_mem_margin {n : ℕ} (hn : 0 < n) {δ : ℝ} (hδ : 0 < δ) (hδ' : δ ≤ π / n) :
    unif n ∈ margin δ := by
  have hnpos : (0 : ℝ) < n := Nat.cast_pos.2 hn
  refine ⟨?_, fun k => hδ', fun k => ?_⟩
  · simp only [unif, Finset.sum_const, Finset.card_univ, Fintype.card_fin, nsmul_eq_mul]
    field_simp
  · simp only [unif]
    have : π / n + π / n = 2 * π / n := by ring
    linarith [hδ']

/-- **A configuration maximising the shortest arm exists.** -/
theorem exists_max (p : Fin n → ℝ) (hne : (Finset.univ : Finset (Fin n)).Nonempty)
    {δ : ℝ} (hδ : 0 < δ) (hδ' : δ ≤ π / n) :
    ∃ z ∈ margin (n := n) δ, ∀ w ∈ margin (n := n) δ, obj p hne w ≤ obj p hne z := by
  obtain ⟨k, -⟩ := hne
  have hn : 0 < n := lt_of_le_of_lt (Nat.zero_le _) k.isLt
  have hne : (Finset.univ : Finset (Fin n)).Nonempty := ⟨k, Finset.mem_univ k⟩
  obtain ⟨z, hz, hmax⟩ := (isCompact_margin hδ).exists_isMaxOn ⟨unif n, unif_mem_margin hn hδ hδ'⟩
    (continuousOn_obj p hne hδ)
  exact ⟨z, hz, fun w hw => hmax hw⟩

end LeanEval.MaxConfig
