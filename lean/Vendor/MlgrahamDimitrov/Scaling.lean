-- Vendored from github.com/mlgraham/lean-eval-dimitrov-submission, commit 661e66a9 (2026-08-27),
-- file dimitrov/Submission/Scaling.lean. Apache License 2.0 (see LICENSE in this folder).
-- Changes: import paths Submission.* -> Vendor.MlgrahamDimitrov.*; port fixes for Lean 4.36 are marked PORT.
import Vendor.MlgrahamDimitrov.ExtRiemann
import Vendor.MlgrahamDimitrov.FaberGeneral
import Vendor.MlgrahamDimitrov.Hedgehog
import Vendor.MlgrahamDimitrov.InvertedComplement

/-!
# Scaling a star, and its conformal map

A dilation `z ↦ λz` acts on everything in sight, and every piece of the transformation is an
identity rather than an estimate:

* a hedgehog scales spike by spike, `hedgehog (λ·b) = λ · hedgehog b`;
* the inverted complement scales the other way, `w ∈ invComplOf (λ·K) ↔ λw ∈ invComplOf K`;
* so a conformal map `F` of `invComplOf K` gives one of `invComplOf (λ·K)`, namely `w ↦ F (λw)`,
  whose derivative at the origin is `λ · F′(0)`.

The point of writing this down: the omitted set of an exterior map has conformal radius exactly `1`
by an explicit formula, so **`λ · omitted` has conformal radius exactly `λ`** — with no Riemann
mapping theorem and no Schwarz lemma anywhere. A hedgehog contained in `λ · omitted` with `λ < 1`
then inherits a domain on which the Pólya argument runs.
-/

open Set Metric Complex
open scoped Topology

namespace LeanEval.Scaling

open LeanEval.Hedgehog LeanEval.FaberGeneral LeanEval.ExtRiemann

/-- The dilation of a set. -/
noncomputable def dil (t : ℂ) (K : Set ℂ) : Set ℂ := (fun z => t * z) '' K -- PORT: marked noncomputable pre-emptively (Hedgehog.hedgehog needed it on 4.36)

theorem mem_dil {t : ℂ} (ht : t ≠ 0) {K : Set ℂ} {z : ℂ} : z ∈ dil t K ↔ t⁻¹ * z ∈ K := by
  constructor
  · rintro ⟨y, hy, rfl⟩
    rwa [← mul_assoc, inv_mul_cancel₀ ht, one_mul]
  · intro h
    refine ⟨t⁻¹ * z, h, ?_⟩
    show t * (t⁻¹ * z) = z
    rw [← mul_assoc, mul_inv_cancel₀ ht, one_mul]

/-- A segment from the origin scales. -/
theorem dil_segment (t : ℂ) (v : ℂ) :
    dil t (segment ℝ 0 v) = segment ℝ 0 (t * v) := by
  ext z
  simp only [dil, Set.mem_image, segment_eq_image]
  constructor
  · rintro ⟨y, ⟨r, hr, rfl⟩, rfl⟩
    refine ⟨r, hr, ?_⟩
    simp only [smul_zero, zero_add, Complex.real_smul]
    ring
  · rintro ⟨r, hr, rfl⟩
    refine ⟨(r : ℂ) * v, ⟨r, hr, ?_⟩, ?_⟩
    · simp only [smul_zero, zero_add, Complex.real_smul]
    · simp only [smul_zero, zero_add, Complex.real_smul]
      ring

/-- **A hedgehog scales spike by spike.** -/
theorem dil_hedgehog {ι : Type*} (t : ℂ) (v : ι → ℂ) :
    dil t (Hedgehog.hedgehog v) = Hedgehog.hedgehog (fun k => t * v k) := by
  ext z
  simp only [dil, Hedgehog.hedgehog, Set.mem_image, Set.mem_iUnion]
  constructor
  · rintro ⟨y, ⟨k, hk⟩, rfl⟩
    refine ⟨k, ?_⟩
    rw [← dil_segment t (v k)]
    exact ⟨y, hk, rfl⟩
  · rintro ⟨k, hk⟩
    rw [← dil_segment t (v k)] at hk
    obtain ⟨y, hy, rfl⟩ := hk
    exact ⟨y, ⟨k, hy⟩, rfl⟩

/-- **The inverted complement scales the other way.** -/
theorem mem_invComplOf_dil {t : ℂ} (ht : t ≠ 0) {K : Set ℂ} {w : ℂ} :
    w ∈ invComplOf (dil t K) ↔ t * w ∈ invComplOf K := by
  simp only [invComplOf, Set.mem_ofPred_eq]
  constructor
  · rintro (rfl | hnot)
    · exact Or.inl (by simp)
    · refine Or.inr fun hmem => hnot ?_
      rw [mem_dil ht]
      rwa [mul_inv] at hmem
  · rintro (h0 | hnot)
    · exact Or.inl (by simpa [ht] using h0)
    · refine Or.inr fun hmem => hnot ?_
      rw [mem_dil ht] at hmem
      rwa [mul_inv]

theorem invComplOf_dil {t : ℂ} (ht : t ≠ 0) (K : Set ℂ) :
    invComplOf (dil t K) = (fun w => t * w) ⁻¹' invComplOf K := by
  ext w
  exact mem_invComplOf_dil ht

/-- The inverted complement of a hedgehog is the inverted complement of the set. -/
theorem invCompl_eq_invComplOf {ι : Type*} (b : ι → ℂ) :
    LeanEval.InvertedComplement.invCompl b = invComplOf (Hedgehog.hedgehog b) := rfl

/-- **Inverting a complement is antitone.** -/
theorem invComplOf_mono {K L : Set ℂ} (h : K ⊆ L) : invComplOf L ⊆ invComplOf K := by
  rintro w (rfl | hnot)
  · exact zero_mem_invComplOf
  · exact Or.inr fun hmem => hnot (h hmem)

/-! ### The conformal map of a dilated set -/

variable {t : ℂ} {K : Set ℂ} {F : ℂ → ℂ}

/-- The dilated map. -/
noncomputable def dilMap (t : ℂ) (F : ℂ → ℂ) : ℂ → ℂ := fun w => F (t * w)

theorem isOpen_invComplOf_dil (ht : t ≠ 0) (h : IsOpen (invComplOf K)) :
    IsOpen (invComplOf (dil t K)) := by
  rw [invComplOf_dil ht]
  exact h.preimage (by fun_prop)

theorem isPreconnected_invComplOf_dil (ht : t ≠ 0) (h : IsPreconnected (invComplOf K)) :
    IsPreconnected (invComplOf (dil t K)) := by
  have himg : invComplOf (dil t K) = (fun w => t⁻¹ * w) '' invComplOf K := by
    ext w
    rw [mem_invComplOf_dil ht]
    constructor
    · intro hw
      refine ⟨t * w, hw, ?_⟩
      show t⁻¹ * (t * w) = w
      rw [← mul_assoc, inv_mul_cancel₀ ht, one_mul]
    · rintro ⟨y, hy, rfl⟩
      show t * (t⁻¹ * y) ∈ invComplOf K
      rwa [← mul_assoc, mul_inv_cancel₀ ht, one_mul]
  rw [himg]
  have hcont : Continuous (fun w : ℂ => t⁻¹ * w) := by fun_prop
  exact h.image _ hcont.continuousOn

theorem dilMap_zero (hF0 : F 0 = 0) : dilMap t F 0 = 0 := by
  simp [dilMap, hF0]

theorem bijOn_dilMap (ht : t ≠ 0) (hbij : Set.BijOn F (invComplOf K) (ball (0 : ℂ) 1)) :
    Set.BijOn (dilMap t F) (invComplOf (dil t K)) (ball (0 : ℂ) 1) := by
  constructor
  · intro w hw
    exact hbij.mapsTo ((mem_invComplOf_dil ht).1 hw)
  refine ⟨?_, ?_⟩
  · intro w₁ h₁ w₂ h₂ heq
    have := hbij.injOn ((mem_invComplOf_dil ht).1 h₁) ((mem_invComplOf_dil ht).1 h₂) heq
    exact mul_left_cancel₀ ht this
  · intro v hv
    obtain ⟨y, hy, rfl⟩ := hbij.surjOn hv
    refine ⟨t⁻¹ * y, ?_, ?_⟩
    · rw [mem_invComplOf_dil ht, ← mul_assoc, mul_inv_cancel₀ ht, one_mul]
      exact hy
    · show F (t * (t⁻¹ * y)) = F y
      rw [← mul_assoc, mul_inv_cancel₀ ht, one_mul]

theorem differentiableOn_dilMap (ht : t ≠ 0) (hFd : DifferentiableOn ℂ F (invComplOf K)) :
    DifferentiableOn ℂ (dilMap t F) (invComplOf (dil t K)) := by
  intro w hw
  have h1 : DifferentiableWithinAt ℂ F (invComplOf K) (t * w) :=
    hFd _ ((mem_invComplOf_dil ht).1 hw)
  have h2 : DifferentiableWithinAt ℂ (fun v : ℂ => t * v) (invComplOf (dil t K)) w := by
    exact (differentiableAt_id.const_mul t).differentiableWithinAt
  refine (h1.comp w h2 ?_)
  intro v hv
  exact (mem_invComplOf_dil ht).1 hv

/-- **The derivative of the dilated map at the origin is `t` times the original's.** -/
theorem deriv_dilMap_zero (ht : t ≠ 0) (hUo : IsOpen (invComplOf K))
    (hFd : DifferentiableOn ℂ F (invComplOf K)) :
    deriv (dilMap t F) 0 = t * deriv F 0 := by
  have h0K : (0 : ℂ) ∈ invComplOf K := zero_mem_invComplOf
  have hFdiff : DifferentiableAt ℂ F 0 := hFd.differentiableAt (hUo.mem_nhds h0K)
  have hFat : HasDerivAt F (deriv F 0) 0 := hFdiff.hasDerivAt
  have hlin : HasDerivAt (fun v : ℂ => t * v) t 0 := by
    simpa using (hasDerivAt_id (0 : ℂ)).const_mul t
  have hcomp : HasDerivAt (fun w => F (t * w)) (deriv F 0 * t) 0 := by
    have hz : t * (0 : ℂ) = 0 := by ring
    have hFat' : HasDerivAt F (deriv F 0) (t * 0) := by rwa [hz]
    exact HasDerivAt.comp 0 hFat' hlin
  have : HasDerivAt (dilMap t F) (deriv F 0 * t) 0 := hcomp
  rw [this.deriv]
  ring

end LeanEval.Scaling
