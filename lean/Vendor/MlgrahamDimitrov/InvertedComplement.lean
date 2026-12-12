-- Vendored from github.com/mlgraham/lean-eval-dimitrov-submission, commit 661e66a9 (2026-08-27),
-- file dimitrov/Submission/InvertedComplement.lean. Apache License 2.0 (see LICENSE in this folder).
-- Changes: import paths Submission.* -> Vendor.MlgrahamDimitrov.*; port fixes for Lean 4.36 are marked PORT.
import Mathlib
import Vendor.MlgrahamDimitrov.Hedgehog

/-!
# The inverted complement of a hedgehog is star-convex

To apply the Riemann mapping theorem one needs a **simply connected** domain. The complement
`ℂ ∖ K` of a hedgehog is not simply connected — a loop around `K` does not contract — so the
argument is run on the sphere, i.e. on the image of the complement under `z ↦ z⁻¹`, with `0`
standing for `∞`.

I had recorded this as blocked on planar topology, since Mathlib has no Jordan curve theorem and no
"complement of a compact connected set is simply connected". **That was wrong.** Because every
spike of a hedgehog emanates from the origin, its inverted complement is

  `{0} ∪ {w ≠ 0 : w⁻¹ ∉ K}`,

and this set is **star-convex about `0`**: shrinking `w` towards the origin only pushes `w⁻¹`
further out along its own ray, and a hedgehog is closed under shrinking towards `0`. Mathlib then
supplies `StarConvex.contractibleSpace` and `SimplyConnectedSpace.ofContractible`.

No planar topology is needed; the geometry of the hedgehog does the work.
-/

open Set LeanEval.Hedgehog

namespace LeanEval.InvertedComplement

variable {ι : Type*} {b : ι → ℂ}

/-- The image of the complement of a hedgehog under `z ↦ z⁻¹`, with `0` for the point at infinity. -/
noncomputable def invCompl (b : ι → ℂ) : Set ℂ := {w : ℂ | w = 0 ∨ w⁻¹ ∉ hedgehog b} -- PORT: marked noncomputable pre-emptively (Hedgehog.hedgehog needed it on 4.36)

@[simp] theorem zero_mem_invCompl : (0 : ℂ) ∈ invCompl b := Or.inl rfl

theorem invCompl_nonempty : (invCompl b).Nonempty := ⟨0, zero_mem_invCompl⟩

/-- A hedgehog is closed under shrinking towards the origin. -/
theorem smul_mem_hedgehog {t : ℝ} (ht0 : 0 ≤ t) (ht1 : t ≤ 1) {z : ℂ}
    (hz : z ∈ hedgehog b) : (t : ℂ) * z ∈ hedgehog b := by
  obtain ⟨j, s, u, hs, hu, hsu, hzz⟩ := mem_hedgehog.mp hz
  refine mem_hedgehog.mpr ⟨j, 1 - t * u, t * u, by nlinarith, by positivity, by ring, ?_⟩
  rw [← hzz]
  simp only [smul_zero, zero_add, Complex.real_smul]
  push_cast
  ring

/-- **The key geometric fact.** The inverted complement is star-convex about the origin. -/
theorem starConvex_invCompl : StarConvex ℝ 0 (invCompl b) := by
  intro y hy s t hs ht hst
  simp only [smul_zero, zero_add]
  rcases eq_or_ne t 0 with rfl | ht0
  · simpa using zero_mem_invCompl
  rcases hy with rfl | hy
  · simpa using zero_mem_invCompl
  -- `t • y` is non-zero, and its inverse is `y⁻¹` pushed further out along its own ray.
  by_cases hy0 : y = 0
  · simp [hy0]
  refine Or.inr fun hmem => hy ?_
  have htpos : 0 < t := lt_of_le_of_ne ht (Ne.symm ht0)
  have hinv : ((t : ℝ) • y)⁻¹ = ((t : ℂ))⁻¹ * y⁻¹ := by
    rw [Complex.real_smul, mul_inv]
  rw [hinv] at hmem
  -- shrink by `t ≤ 1` to land back inside the hedgehog
  have ht1 : t ≤ 1 := by linarith
  have := smul_mem_hedgehog (t := t) ht ht1 hmem
  rwa [← mul_assoc, mul_inv_cancel₀ (by exact_mod_cast ne_of_gt htpos), one_mul] at this

/-- Hence it is contractible, hence simply connected — which is what the holomorphic square root
of `PolyaSeries` needs. -/
theorem contractibleSpace_invCompl : ContractibleSpace (invCompl b) :=
  starConvex_invCompl.contractibleSpace invCompl_nonempty

theorem simplyConnectedSpace_invCompl : SimplyConnectedSpace (invCompl b) :=
  haveI := contractibleSpace_invCompl (b := b)
  SimplyConnectedSpace.ofContractible _

theorem isSimplyConnected_invCompl : IsSimplyConnected (invCompl b) :=
  simplyConnectedSpace_invCompl

/-! ### Openness -/

variable [Finite ι]

theorem isOpen_invCompl (b : ι → ℂ) (M : ℝ) (hM : 0 < M) (hb : ∀ j, ‖b j‖ ≤ M) :
    IsOpen (invCompl b) := by
  rw [isOpen_iff_mem_nhds]
  intro w hw
  rcases eq_or_ne w 0 with rfl | hw0
  · -- near `0` the inverse is large, and the hedgehog is bounded
    refine Filter.mem_of_superset (Metric.ball_mem_nhds 0 (by positivity : (0:ℝ) < M⁻¹)) ?_
    intro v hv
    rcases eq_or_ne v 0 with rfl | hv0
    · exact zero_mem_invCompl
    refine Or.inr fun hmem => ?_
    have hlt : ‖v‖ < M⁻¹ := by simpa [Metric.mem_ball, dist_zero_right] using hv
    have hbig : M < ‖v⁻¹‖ := by
      rw [norm_inv]
      rw [lt_inv_comm₀ hM (by positivity)]
      exact hlt
    exact absurd (norm_le_of_mem_hedgehog hmem hb) (not_le.mpr hbig)
  · -- away from `0` invert a neighbourhood of `w⁻¹` missing the (closed) hedgehog
    have hnot : w⁻¹ ∉ hedgehog b := hw.resolve_left hw0
    have hopen : IsOpen (hedgehog b)ᶜ := isOpen_compl_hedgehog b
    have hcont : ContinuousAt (fun z : ℂ => z⁻¹) w := continuousAt_inv₀ hw0
    have := hcont (hopen.mem_nhds hnot)
    refine Filter.mem_of_superset this ?_
    intro v hv
    exact Or.inr hv

end LeanEval.InvertedComplement
