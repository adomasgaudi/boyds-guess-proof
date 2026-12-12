-- Vendored from github.com/mlgraham/lean-eval-dimitrov-submission, commit 661e66a9 (2026-08-27),
-- file dimitrov/Submission/MaxMin.lean. Apache License 2.0 (see LICENSE in this folder).
-- Changes: import paths Submission.* -> Vendor.MlgrahamDimitrov.*; port fixes for Lean 4.36 are marked PORT.
import Mathlib

/-!
# Two ingredients of the equalisation argument

**No improving direction.** At a point where `min_k L_k` is largest, no direction increases every
arm that attains the minimum: pushing in such a direction would raise the active arms, while the
inactive ones stay above the minimum by continuity, so the minimum itself would go up.

**Independent rows admit a direction.** If the derivatives of the active arms are linearly
independent, such a direction exists — the linear system `⟨D_k, v⟩ = 1` is solvable, because a
matrix with independent rows has full rank and hence surjective `mulVec`.

Together: at the optimum, the active derivatives are dependent. That is the hypothesis the
cotangent root count refutes whenever the active set is proper.
-/

open Filter Topology Matrix Module

namespace LeanEval.MaxMin

/-- **A matrix with linearly independent rows has surjective `mulVec`.** -/
theorem exists_mulVec_eq {S : Type*} [Fintype S] {n : ℕ}
    (M : Matrix S (Fin n) ℝ) (h : LinearIndependent ℝ M.row) (b : S → ℝ) :
    ∃ v : Fin n → ℝ, M.mulVec v = b := by
  have hrank : M.rank = Fintype.card S := h.rank_matrix
  have htop : LinearMap.range M.mulVecLin = ⊤ := by
    refine Submodule.eq_top_of_finrank_eq ?_
    have : finrank ℝ (LinearMap.range M.mulVecLin) = M.rank := rfl
    rw [this, hrank]
    simp
  obtain ⟨v, hv⟩ := LinearMap.range_eq_top.mp htop b
  exact ⟨v, by simpa using hv⟩

/-- A positive directional derivative gives a strict increase just to the right of the point. -/
lemma eventually_gt_of_hasDerivAt_pos {g : ℝ → ℝ} {c : ℝ} (hg : HasDerivAt g c 0) (hc : 0 < c) :
    ∀ᶠ t in 𝓝[>] (0 : ℝ), g 0 < g t := by
  have hslope : Tendsto (slope g 0) (𝓝[≠] (0 : ℝ)) (𝓝 c) := hasDerivAt_iff_tendsto_slope.1 hg
  have hpos : ∀ᶠ t in 𝓝[≠] (0 : ℝ), 0 < slope g 0 t :=
    hslope (Ioi_mem_nhds hc)
  have hsub : 𝓝[>] (0 : ℝ) ≤ 𝓝[≠] (0 : ℝ) :=
    nhdsWithin_mono _ fun t ht => ne_of_gt ht
  filter_upwards [hsub hpos, self_mem_nhdsWithin] with t ht htpos
  rw [slope_def_field, div_pos_iff] at ht
  rcases ht with ⟨h1, _⟩ | ⟨_, h2⟩
  · linarith [sub_pos.1 h1]
  · exact absurd (sub_neg.1 h2) (not_lt.2 (le_of_lt htpos))

/-- **No direction improves every active arm at a max-min point.** -/
theorem no_improving_direction {ι : Type*} [Fintype ι]
    {n : ℕ} {U : Set (Fin n → ℝ)} (hU : IsOpen U)
    {L : ι → (Fin n → ℝ) → ℝ} {f : ι → ((Fin n → ℝ) →L[ℝ] ℝ)}
    {x : Fin n → ℝ} (hx : x ∈ U) {m : ℝ}
    (hderiv : ∀ k, HasFDerivAt (L k) (f k) x)
    (hmin : ∀ k, m ≤ L k x)
    (hmax : ∀ y ∈ U, ∃ k, L k y ≤ m)
    (v : Fin n → ℝ)
    (hv : ∀ k, L k x = m → 0 < f k v) : False := by
  classical
  have hline : HasDerivAt (fun t : ℝ => x + t • v) v 0 := by
    simpa using ((hasDerivAt_id (0 : ℝ)).smul_const v).const_add x
  have key : ∀ k, ∀ᶠ t in 𝓝[>] (0 : ℝ), m < L k (x + t • v) := by
    intro k
    have h0 : HasFDerivAt (L k) (f k) (x + (0 : ℝ) • v) := by simpa using hderiv k
    have hd : HasDerivAt (fun t : ℝ => L k (x + t • v)) (f k v) 0 :=
      h0.comp_hasDerivAt 0 hline
    rcases eq_or_lt_of_le (hmin k) with heq | hlt
    · have hpos : 0 < f k v := hv k heq.symm
      have := eventually_gt_of_hasDerivAt_pos hd hpos
      filter_upwards [this] with t ht
      simpa [heq] using ht
    · have hc : ContinuousAt (fun t : ℝ => L k (x + t • v)) 0 := hd.continuousAt
      have : ∀ᶠ t in 𝓝 (0 : ℝ), m < L k (x + t • v) := by
        have := hc.eventually (eventually_gt_nhds (by simpa using hlt))
        simpa using this
      exact this.filter_mono nhdsWithin_le_nhds
  have hall : ∀ᶠ t in 𝓝[>] (0 : ℝ), ∀ k, m < L k (x + t • v) := by
    rw [eventually_all]
    exact key
  have hmem : ∀ᶠ t in 𝓝[>] (0 : ℝ), x + t • v ∈ U := by
    have hcont : ContinuousAt (fun t : ℝ => x + t • v) 0 := (hline.continuousAt)
    have h1 : ∀ᶠ t in 𝓝 (0 : ℝ), x + t • v ∈ U :=
      hcont (hU.mem_nhds (by simpa using hx))
    exact h1.filter_mono nhdsWithin_le_nhds
  obtain ⟨t, htall, htU⟩ := (hall.and hmem).exists
  obtain ⟨k, hk⟩ := hmax _ htU
  exact absurd hk (not_le.2 (htall k))

end LeanEval.MaxMin
