import GodelMonodromy.BoydClean.Schur.SchurCohnConverse

namespace BoydClean

open Polynomial Complex

noncomputable section

def dilate (ρ : ℝ) (u : ℝ[X]) : ℝ[X] := u.comp (C ρ * X)

theorem aeval_dilate (ρ : ℝ) (u : ℝ[X]) (z : ℂ) : aeval z (dilate ρ u) = aeval ((ρ : ℂ) * z) u := by
  rw [dilate, aeval_comp]
  simp

def PassesSchurCohnTest (u : ℝ[X]) : Prop :=
  u ≠ 0 ∧ ∀ j < u.natDegree, |schurCohnParam (schurCohnSeq u j)| < 1

theorem PassesSchurCohnTest.rootsInDisc {u : ℝ[X]} (h : PassesSchurCohnTest u) : RootsInDisc u :=
  rootsInDisc_of_abs_schurCohnParam_lt h.1 h.2

theorem norm_lt_of_dilate_rootsInDisc {ρ : ℝ} (hρ : 0 < ρ) {u : ℝ[X]}
    (h : RootsInDisc (dilate ρ u)) {z : ℂ} (hz : aeval z u = 0) : ‖z‖ < ρ := by
  have hρ' : (ρ : ℂ) ≠ 0 := by exact_mod_cast hρ.ne'
  have hroot : aeval (z / ρ) (dilate ρ u) = 0 := by
    rw [aeval_dilate, mul_div_cancel₀ _ hρ', hz]
  have := h _ hroot
  rw [norm_div, Complex.norm_real, Real.norm_eq_abs, abs_of_pos hρ, div_lt_one hρ] at this
  exact this

theorem lt_norm_of_dilate_reverse_rootsInDisc {σ : ℝ} (hσ : 0 < σ) {u : ℝ[X]}
    (h0 : u.coeff 0 ≠ 0) (h : RootsInDisc (dilate σ u.reverse)) {z : ℂ} (hz : aeval z u = 0) :
    1 / σ < ‖z‖ := by
  have hz0 : z ≠ 0 := by
    rintro rfl
    rw [← coeff_zero_eq_aeval_zero'] at hz
    exact h0 ((algebraMap ℝ ℂ).injective (by rw [hz, map_zero]))
  have hinv : aeval z⁻¹ u.reverse = 0 := by
    rw [aeval_reverse_eq_pow_mul_aeval_inv u (inv_ne_zero hz0), inv_inv, hz, mul_zero]
  have hlt := norm_lt_of_dilate_rootsInDisc hσ h hinv
  rw [norm_inv] at hlt
  have hzpos : 0 < ‖z‖ := norm_pos_iff.mpr hz0
  rw [div_lt_iff₀ hσ]
  rw [inv_lt_iff_one_lt_mul₀ hzpos] at hlt
  linarith [mul_comm ‖z‖ σ]

theorem norm_mem_Ioo_of_passesSchurCohnTest {u : ℝ[X]} (h0 : u.coeff 0 ≠ 0) {ρOut σ : ℝ}
    (hρ : 0 < ρOut) (hσ : 0 < σ)
    (hOut : PassesSchurCohnTest (dilate ρOut u))
    (hIn : PassesSchurCohnTest (dilate σ u.reverse)) {z : ℂ} (hz : aeval z u = 0) :
    ‖z‖ ∈ Set.Ioo (1 / σ) ρOut :=
  ⟨lt_norm_of_dilate_reverse_rootsInDisc hσ h0 hIn.rootsInDisc hz,
    norm_lt_of_dilate_rootsInDisc hρ hOut.rootsInDisc hz⟩

def RootsInAnnulus (u : ℝ[X]) (ρIn ρOut : ℝ) : Prop :=
  ∀ z : ℂ, aeval z u = 0 → ρIn < ‖z‖ ∧ ‖z‖ < ρOut

theorem passesSchurCohnTest_iff_rootsInDisc {u : ℝ[X]} : PassesSchurCohnTest u ↔ RootsInDisc u :=
  ⟨PassesSchurCohnTest.rootsInDisc,
    fun h => ⟨h.ne_zero, fun _ hj => abs_schurCohnParam_seq_lt h hj⟩⟩

theorem natDegree_dilate_eq {ρ : ℝ} (hρ : ρ ≠ 0) (u : ℝ[X]) :
    (dilate ρ u).natDegree = u.natDegree := by
  rw [dilate, natDegree_comp, natDegree_C_mul_X ρ hρ, mul_one]

theorem rootsInDisc_dilate_iff {ρ : ℝ} (hρ : 0 < ρ) (u : ℝ[X]) :
    RootsInDisc (dilate ρ u) ↔ ∀ z : ℂ, aeval z u = 0 → ‖z‖ < ρ := by
  refine ⟨fun h _ hz => norm_lt_of_dilate_rootsInDisc hρ h hz, fun h w hw => ?_⟩
  rw [aeval_dilate] at hw
  have := h _ hw
  rw [norm_mul, Complex.norm_real, Real.norm_eq_abs, abs_of_pos hρ] at this
  exact (mul_lt_iff_lt_one_right hρ).mp this

theorem reflect_dilate_eq_reverse {ρ : ℝ} (hρ : ρ ≠ 0) {u : ℝ[X]} {n : ℕ} (hn : u.natDegree = n) :
    reflect n (dilate ρ u) = (dilate ρ u).reverse := by
  rw [Polynomial.reverse, natDegree_dilate_eq hρ, hn]

theorem aeval_reflect_dilate {ρ : ℝ} (hρ : ρ ≠ 0) {u : ℝ[X]} {n : ℕ} (hn : u.natDegree = n)
    {w : ℂ} (hw : w ≠ 0) : aeval w (reflect n (dilate ρ u)) = w ^ n * aeval ((ρ : ℂ) * w⁻¹) u := by
  rw [reflect_dilate_eq_reverse hρ hn, aeval_reverse_eq_pow_mul_aeval_inv _ hw,
    natDegree_dilate_eq hρ, hn, aeval_dilate]

theorem coeff_reflect_dilate_top {ρ : ℝ} (u : ℝ[X]) (n : ℕ) :
    (reflect n (dilate ρ u)).coeff n = u.coeff 0 := by
  rw [coeff_reflect, revAt_le le_rfl, Nat.sub_self, dilate, comp_C_mul_X_coeff, pow_zero, mul_one]

theorem reflect_dilate_rootsInDisc_iff {ρ : ℝ} (hρ : 0 < ρ) {u : ℝ[X]} {n : ℕ}
    (hn : u.natDegree = n) :
    ((reflect n (dilate ρ u)).natDegree = n ∧ RootsInDisc (reflect n (dilate ρ u))) ↔
      ∀ z : ℂ, aeval z u = 0 → ρ < ‖z‖ := by
  have hρ' : (ρ : ℂ) ≠ 0 := by exact_mod_cast hρ.ne'
  have hnorm : ∀ w : ℂ, w ≠ 0 → ‖(ρ : ℂ) * w⁻¹‖ = ρ / ‖w‖ := fun w _ => by
    rw [norm_mul, norm_inv, Complex.norm_real, Real.norm_eq_abs, abs_of_pos hρ, div_eq_mul_inv]
  constructor
  · rintro ⟨hdeg, hdisc⟩ z hz
    have htop : (reflect n (dilate ρ u)).coeff n ≠ 0 := by
      have := leadingCoeff_ne_zero.mpr hdisc.ne_zero
      rwa [leadingCoeff, hdeg] at this
    rw [coeff_reflect_dilate_top] at htop
    have hz0 : z ≠ 0 := by
      rintro rfl
      rw [← coeff_zero_eq_aeval_zero'] at hz
      exact htop ((algebraMap ℝ ℂ).injective (by rw [hz, map_zero]))
    have hw0 : (ρ : ℂ) * z⁻¹ ≠ 0 := mul_ne_zero hρ' (inv_ne_zero hz0)
    have hroot : aeval ((ρ : ℂ) * z⁻¹) (reflect n (dilate ρ u)) = 0 := by
      rw [aeval_reflect_dilate hρ.ne' hn hw0, mul_inv, inv_inv, ← mul_assoc,
        mul_inv_cancel₀ hρ', one_mul, hz, mul_zero]
    have h1 := hdisc _ hroot
    rw [hnorm z hz0, div_lt_one (norm_pos_iff.mpr hz0)] at h1
    exact h1
  · intro h
    have hu0 : u.coeff 0 ≠ 0 := by
      intro h0
      have := h 0 (by rw [← coeff_zero_eq_aeval_zero', h0, map_zero])
      rw [norm_zero] at this
      linarith
    have hdeg : (reflect n (dilate ρ u)).natDegree = n := by
      apply natDegree_eq_of_le_of_coeff_ne_zero
      · exact natDegree_reflect_le.trans (max_le le_rfl (by rw [natDegree_dilate_eq hρ.ne', hn]))
      · rw [coeff_reflect_dilate_top]; exact hu0
    refine ⟨hdeg, fun w hw => ?_⟩
    have hw0 : w ≠ 0 := by
      rintro rfl
      rw [← coeff_zero_eq_aeval_zero', coeff_reflect, revAt_le (Nat.zero_le n), Nat.sub_zero,
        dilate, comp_C_mul_X_coeff] at hw
      have hl : u.coeff n ≠ 0 := by
        rw [← hn]
        exact leadingCoeff_ne_zero.mpr (fun h0 => hu0 (by rw [h0, coeff_zero]))
      have : u.coeff n * ρ ^ n ≠ 0 := mul_ne_zero hl (pow_ne_zero _ hρ.ne')
      exact this ((algebraMap ℝ ℂ).injective (by rw [hw, map_zero]))
    rw [aeval_reflect_dilate hρ.ne' hn hw0] at hw
    have hz := (mul_eq_zero.mp hw).resolve_left (pow_ne_zero _ hw0)
    have h1 := h _ hz
    rw [hnorm w hw0, lt_div_iff₀ (norm_pos_iff.mpr hw0)] at h1
    nlinarith

theorem rootsInAnnulus_iff_dilates {u : ℝ[X]} {n : ℕ} (hn : u.natDegree = n) {ρIn ρOut : ℝ}
    (hIn : 0 < ρIn) (hOut : 0 < ρOut) :
    RootsInAnnulus u ρIn ρOut ↔ RootsInDisc (dilate ρOut u) ∧
      (reflect n (dilate ρIn u)).natDegree = n ∧ RootsInDisc (reflect n (dilate ρIn u)) := by
  rw [rootsInDisc_dilate_iff hOut, reflect_dilate_rootsInDisc_iff hIn hn]
  exact ⟨fun h => ⟨fun z hz => (h z hz).2, fun z hz => (h z hz).1⟩,
    fun h z hz => ⟨h.2 z hz, h.1 z hz⟩⟩

end

end BoydClean
