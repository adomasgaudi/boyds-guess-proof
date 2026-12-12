-- Vendored from github.com/mlgraham/lean-eval-dimitrov-submission, commit 661e66a9 (2026-08-27),
-- file dimitrov/Submission/ExtRiemann.lean. Apache License 2.0 (see LICENSE in this folder).
-- Changes: import paths Submission.* -> Vendor.MlgrahamDimitrov.*; port fixes for Lean 4.36 are marked PORT.
import Mathlib
import Vendor.MlgrahamDimitrov.ExtSurj
import Vendor.MlgrahamDimitrov.FaberGeneral

/-!
# The exterior map as a Riemann map, and monic polynomials small on the omitted set

The disc-side map is

  `φ(w) = w / L(w)` ,   `φ(0) = 0` , `φ′(0) = 1` ,

holomorphic on the whole open disc (no removable singularity to argue: `L = exp(logSum)` never
vanishes), and for `w ≠ 0` it is `1/F(1/w)`. So `φ` is a bijection of the disc onto the **inverted
complement of the omitted set** `E = ℂ ∖ F({|z|>1})`, and its inverse is the Riemann map the Faber
estimate consumes — with `‖deriv f 0‖ = 1`, i.e. capacity `1`.
-/

open Set Metric Complex Filter
open scoped Topology

namespace LeanEval.ExtRiemann

open LeanEval.CircleProduct LeanEval.Starlike LeanEval.ExtImage LeanEval.ExtProper
open LeanEval.ExtSurj LeanEval.FaberGeneral

variable {n : ℕ} {zs : Fin n → ℂ} {p : Fin n → ℝ}

/-- The omitted set. -/
noncomputable def omitted (zs : Fin n → ℂ) (p : Fin n → ℝ) : Set ℂ := (ext zs p '' {z : ℂ | 1 < ‖z‖})ᶜ -- PORT: marked noncomputable pre-emptively (Hedgehog.hedgehog needed it on 4.36)

/-- The disc-side map. -/
noncomputable def phi (zs : Fin n → ℂ) (p : Fin n → ℝ) (w : ℂ) : ℂ :=
  w * (lift zs p w)⁻¹

@[simp] theorem phi_zero : phi zs p 0 = 0 := by simp [phi]

theorem phi_ne_zero {w : ℂ} (hw : w ≠ 0) : phi zs p w ≠ 0 :=
  mul_ne_zero hw (inv_ne_zero (Complex.exp_ne_zero _))

theorem inv_phi {w : ℂ} (hw : w ≠ 0) : (phi zs p w)⁻¹ = ext zs p w⁻¹ := by
  rw [phi, Starlike.ext, inv_inv, mul_inv, inv_inv]
  try ring

theorem differentiableOn_phi (hzs : ∀ j, ‖zs j‖ = 1) :
    DifferentiableOn ℂ (phi zs p) (ball (0 : ℂ) 1) := by
  intro w hw
  refine (DifferentiableAt.differentiableWithinAt ?_)
  have hL : DifferentiableAt ℂ (lift zs p) w :=
    (hasDerivAt_lift (p := p) hzs hw).differentiableAt
  exact differentiableAt_id.mul (hL.inv (Complex.exp_ne_zero _))

theorem hasDerivAt_phi_zero (hzs : ∀ j, ‖zs j‖ = 1) : HasDerivAt (phi zs p) 1 0 := by
  have hball : (0 : ℂ) ∈ ball (0 : ℂ) 1 := mem_ball_self one_pos
  have hL := hasDerivAt_lift (p := p) hzs hball
  have hLne : lift zs p 0 ≠ 0 := Complex.exp_ne_zero _
  have hinv := hL.inv hLne
  have hprod := (hasDerivAt_id (0 : ℂ)).mul hinv
  have hL0 : lift zs p 0 = 1 := LeanEval.CircleProduct.lift_zero
  have hval : (1 : ℂ) * (lift zs p 0)⁻¹
      + 0 * (-(lift zs p 0 * ∑ j, (p j : ℂ) / (zs j + 0)) / lift zs p 0 ^ 2) = 1 := by
    rw [hL0]
    ring
  rw [← hval]
  exact hprod

theorem mapsTo_phi (hzs : ∀ j, ‖zs j‖ = 1) :
    Set.MapsTo (phi zs p) (ball (0 : ℂ) 1) (invComplOf (omitted zs p)) := by
  intro w hw
  rcases eq_or_ne w 0 with rfl | hne
  · simp only [phi_zero]
    exact zero_mem_invComplOf
  · right
    rw [inv_phi hne]
    intro hcon
    have hmem : ext zs p w⁻¹ ∈ ext zs p '' {z : ℂ | 1 < ‖z‖} := by
      refine ⟨w⁻¹, ?_, rfl⟩
      show 1 < ‖w⁻¹‖
      rw [norm_inv, lt_inv_comm₀ one_pos (norm_pos_iff.mpr hne)]
      simpa [mem_ball, dist_zero_right] using hw
    exact hcon hmem

theorem injOn_phi (hzs : ∀ j, ‖zs j‖ = 1) (hp : ∀ j, 0 < p j) (hsum : ∑ j, p j = 2) :
    Set.InjOn (phi zs p) (ball (0 : ℂ) 1) := by
  intro w₁ h₁ w₂ h₂ heq
  rcases eq_or_ne w₁ 0 with rfl | hne₁
  · rcases eq_or_ne w₂ 0 with rfl | hne₂
    · rfl
    · exact absurd (phi_zero (zs := zs) (p := p) ▸ heq.symm) (phi_ne_zero hne₂)
  · rcases eq_or_ne w₂ 0 with rfl | hne₂
    · exact absurd (phi_zero (zs := zs) (p := p) ▸ heq) (phi_ne_zero hne₁)
    · have hinv : ext zs p w₁⁻¹ = ext zs p w₂⁻¹ := by
        rw [← inv_phi hne₁, ← inv_phi hne₂, heq]
      have hmem : ∀ {w : ℂ}, w ≠ 0 → w ∈ ball (0 : ℂ) 1 → w⁻¹ ∈ {z : ℂ | 1 < ‖z‖} := by
        intro w hw hwb
        show 1 < ‖w⁻¹‖
        rw [norm_inv, lt_inv_comm₀ one_pos (norm_pos_iff.mpr hw)]
        simpa [mem_ball, dist_zero_right] using hwb
      have := LeanEval.Univalent.injOn_ext (p := p) hzs hp hsum (hmem hne₁ h₁) (hmem hne₂ h₂) hinv
      have h1 : w₁ = (w₁⁻¹)⁻¹ := (inv_inv w₁).symm
      rw [h1, this, inv_inv]

theorem surjOn_phi (hzs : ∀ j, ‖zs j‖ = 1) :
    Set.SurjOn (phi zs p) (ball (0 : ℂ) 1) (invComplOf (omitted zs p)) := by
  intro u hu
  rcases eq_or_ne u 0 with rfl | hne
  · exact ⟨0, mem_ball_self one_pos, phi_zero⟩
  · rcases hu with h0 | hnot
    · exact absurd h0 hne
    · have hmem : u⁻¹ ∈ ext zs p '' {z : ℂ | 1 < ‖z‖} := by
        by_contra hcon
        exact hnot hcon
      obtain ⟨z, hz, hzval⟩ := hmem
      have hz1 : 1 < ‖z‖ := hz
      have hzne : z ≠ 0 := by
        intro h
        rw [h, norm_zero] at hz1
        linarith
      refine ⟨z⁻¹, ?_, ?_⟩
      · simp only [mem_ball, dist_zero_right, norm_inv]
        rw [inv_lt_one_iff₀]
        exact Or.inr hz1
      · have hzinv : z⁻¹ ≠ 0 := inv_ne_zero hzne
        have := inv_phi (zs := zs) (p := p) hzinv
        rw [inv_inv] at this
        rw [← inv_inv (phi zs p z⁻¹), this, hzval, inv_inv]

theorem bijOn_phi (hzs : ∀ j, ‖zs j‖ = 1) (hp : ∀ j, 0 < p j) (hsum : ∑ j, p j = 2) :
    Set.BijOn (phi zs p) (ball (0 : ℂ) 1) (invComplOf (omitted zs p)) :=
  ⟨mapsTo_phi hzs, injOn_phi hzs hp hsum, surjOn_phi hzs⟩

/-! ### The omitted set is compact, and the inverted complement is a nice domain -/

theorem image_eq_invComplOf (hzs : ∀ j, ‖zs j‖ = 1) (hp : ∀ j, 0 < p j) (hsum : ∑ j, p j = 2) :
    phi zs p '' (ball (0 : ℂ) 1) = invComplOf (omitted zs p) :=
  (bijOn_phi hzs hp hsum).image_eq

theorem isOpen_invComplOf_omitted (hzs : ∀ j, ‖zs j‖ = 1) (hp : ∀ j, 0 < p j)
    (hsum : ∑ j, p j = 2) : IsOpen (invComplOf (omitted zs p)) := by
  rw [← image_eq_invComplOf hzs hp hsum]
  exact LeanEval.HoloInverse.isOpen_image isOpen_ball (differentiableOn_phi hzs)
    (injOn_phi hzs hp hsum) isOpen_ball (subset_refl _)

theorem isPreconnected_invComplOf_omitted (hzs : ∀ j, ‖zs j‖ = 1) (hp : ∀ j, 0 < p j)
    (hsum : ∑ j, p j = 2) : IsPreconnected (invComplOf (omitted zs p)) := by
  rw [← image_eq_invComplOf hzs hp hsum]
  exact (convex_ball (0 : ℂ) 1).isPreconnected.image _
    (differentiableOn_phi hzs).continuousOn

theorem isClosed_omitted (hzs : ∀ j, ‖zs j‖ = 1) (hp : ∀ j, 0 < p j) (hsum : ∑ j, p j = 2) :
    IsClosed (omitted zs p) := by
  rw [omitted, isClosed_compl_iff]
  exact LeanEval.HoloInverse.isOpen_image isOpen_exterior (differentiableOn_ext hzs)
    (LeanEval.Univalent.injOn_ext (p := p) hzs hp hsum) isOpen_exterior (subset_refl _)

theorem omitted_nonempty (hzs : ∀ j, ‖zs j‖ = 1) (hp : ∀ j, 0 < p j) (hsum : ∑ j, p j = 2) :
    (omitted zs p).Nonempty :=
  ⟨extC zs p 1, boundary_notMem_image hzs hp hsum (by simp)⟩

/-- **The omitted set is bounded** — everything far away is in the image. -/
theorem isCompact_omitted (hzs : ∀ j, ‖zs j‖ = 1) (hp : ∀ j, 0 < p j) (hsum : ∑ j, p j = 2) :
    IsCompact (omitted zs p) := by
  have hp' : ∀ j, 0 ≤ p j := fun j => (hp j).le
  have hsub : sphere (0 : ℂ) 1 ⊆ {z : ℂ | 1 ≤ ‖z‖} := by
    intro z hz
    show (1 : ℝ) ≤ ‖z‖
    simpa [mem_sphere_iff_norm] using le_of_eq (by simpa [mem_sphere_iff_norm] using hz.symm)
  obtain ⟨A, hA⟩ := (isCompact_sphere (0 : ℂ) 1).exists_bound_of_continuousOn
    ((continuousOn_extC hzs hp).mono hsub)
  set M : ℝ := max A 0 + 1 with hM
  have hM0 : 0 < M := by
    have : (0 : ℝ) ≤ max A 0 := le_max_right _ _
    linarith
  have hbnd : ∀ b : ℂ, ‖b‖ = 1 → ‖extC zs p b‖ < M := by
    intro b hb
    have hmem : b ∈ sphere (0 : ℂ) 1 := by simpa [mem_sphere_iff_norm] using hb
    have h1 := hA b hmem
    have h2 : A ≤ max A 0 := le_max_left _ _
    linarith
  obtain ⟨R, hR1, hRbig⟩ := norm_ext_large (p := p) hzs hp' hsum hM0
  have hbig : ∃ z : ℂ, 1 < ‖z‖ ∧ M < ‖ext zs p z‖ := by
    refine ⟨(R : ℂ), ?_, hRbig _ ?_⟩
    · rw [Complex.norm_real, Real.norm_eq_abs, abs_of_pos (by linarith)]
      exact hR1
    · rw [Complex.norm_real, Real.norm_eq_abs, abs_of_pos (by linarith)]
  have hbdd : omitted zs p ⊆ closedBall (0 : ℂ) M := by
    intro w hw
    simp only [mem_closedBall, dist_zero_right]
    by_contra hcon
    push_neg at hcon
    exact hw (far_subset_image hzs hp hsum hM0 hbnd hbig hcon)
  exact Metric.isCompact_of_isClosed_isBounded (isClosed_omitted hzs hp hsum)
    ((Metric.isBounded_closedBall).subset hbdd)

/-! ### The Riemann map, and the Faber estimate on the omitted set -/

/-- The Riemann map of the inverted complement onto the disc. -/
noncomputable def rmap (zs : Fin n → ℂ) (p : Fin n → ℝ) : ℂ → ℂ :=
  Function.invFunOn (phi zs p) (ball (0 : ℂ) 1)

theorem bijOn_rmap (hzs : ∀ j, ‖zs j‖ = 1) (hp : ∀ j, 0 < p j) (hsum : ∑ j, p j = 2) :
    Set.BijOn (rmap zs p) (invComplOf (omitted zs p)) (ball (0 : ℂ) 1) :=
  Set.BijOn.symm ((bijOn_phi hzs hp hsum).invOn_invFunOn).symm (bijOn_phi hzs hp hsum)

theorem rmap_zero (hzs : ∀ j, ‖zs j‖ = 1) (hp : ∀ j, 0 < p j) (hsum : ∑ j, p j = 2) :
    rmap zs p 0 = 0 := by
  have h := (injOn_phi hzs hp hsum).leftInvOn_invFunOn (mem_ball_self one_pos)
  rw [phi_zero] at h
  exact h

theorem deriv_phi_zero (hzs : ∀ j, ‖zs j‖ = 1) : deriv (phi zs p) 0 = 1 :=
  (hasDerivAt_phi_zero (p := p) hzs).deriv

theorem differentiableOn_rmap (hzs : ∀ j, ‖zs j‖ = 1) (hp : ∀ j, 0 < p j) (hsum : ∑ j, p j = 2) :
    DifferentiableOn ℂ (rmap zs p) (invComplOf (omitted zs p)) :=
  LeanEval.HoloInverse.differentiableOn_invFunOn isOpen_ball (convex_ball (0 : ℂ) 1).isPreconnected
    (isOpen_invComplOf_omitted hzs hp hsum) (differentiableOn_phi hzs) (bijOn_phi hzs hp hsum)
    (mem_ball_self one_pos) (by rw [deriv_phi_zero hzs]; exact one_ne_zero)

theorem deriv_rmap_zero (hzs : ∀ j, ‖zs j‖ = 1) (hp : ∀ j, 0 < p j) (hsum : ∑ j, p j = 2) :
    deriv (rmap zs p) 0 = 1 := by
  have h0 : (0 : ℂ) ∈ invComplOf (omitted zs p) := zero_mem_invComplOf
  have hrm : HasDerivAt (rmap zs p) (deriv (rmap zs p) 0) 0 :=
    ((differentiableOn_rmap hzs hp hsum).differentiableAt
      ((isOpen_invComplOf_omitted hzs hp hsum).mem_nhds h0)).hasDerivAt
  have hrm0 : HasDerivAt (rmap zs p) (deriv (rmap zs p) 0) (phi zs p 0) := by
    rw [phi_zero]
    exact hrm
  have hcomp := hrm0.comp (0 : ℂ) (hasDerivAt_phi_zero (p := p) hzs)
  have heq : (rmap zs p ∘ phi zs p) =ᶠ[𝓝 (0 : ℂ)] id := by
    filter_upwards [isOpen_ball.mem_nhds (mem_ball_self (x := (0:ℂ)) one_pos)] with w hw
    exact (injOn_phi hzs hp hsum).leftInvOn_invFunOn hw
  have hid : HasDerivAt (rmap zs p ∘ phi zs p) 1 0 := by
    have : HasDerivAt id (1 : ℂ) (0 : ℂ) := hasDerivAt_id 0
    exact this.congr_of_eventuallyEq heq
  have := hid.unique hcomp
  rw [mul_one] at this
  exact this.symm

/-- **Monic polynomials of every degree, uniformly small on the omitted set.** The conformal radius
is `1`, so the bound is `C·r^{−m}` for every `r < 1`: the omitted set has transfinite diameter at
most `1`. -/
theorem exists_monic_small (hzs : ∀ j, ‖zs j‖ = 1) (hp : ∀ j, 0 < p j) (hsum : ∑ j, p j = 2)
    {r : ℝ} (hr : 0 < r) (hr1 : r < 1) :
    ∃ C : ℝ, 0 < C ∧ ∀ m : ℕ, ∃ q : Polynomial ℂ, q.Monic ∧ q.natDegree = m ∧
      ∀ z ∈ omitted zs p, ‖q.eval z‖ ≤ C * (1 / r) ^ m := by
  have hmain := FaberGeneral.exists_monic_norm_le (K := omitted zs p) (f := rmap zs p)
    (isCompact_omitted hzs hp hsum) (omitted_nonempty hzs hp hsum)
    (isOpen_invComplOf_omitted hzs hp hsum) (isPreconnected_invComplOf_omitted hzs hp hsum)
    (differentiableOn_rmap hzs hp hsum) (bijOn_rmap hzs hp hsum) (rmap_zero hzs hp hsum)
    (by rw [deriv_rmap_zero hzs hp hsum]; exact one_ne_zero) hr hr1
  rw [deriv_rmap_zero hzs hp hsum] at hmain
  simpa using hmain

end LeanEval.ExtRiemann
