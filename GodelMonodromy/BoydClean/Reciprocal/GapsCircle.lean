import GodelMonodromy.BoydClean.Reciprocal.Gaps
import GodelMonodromy.BoydClean.Reciprocal.Branch

namespace BoydClean.Reciprocal
open Polynomial
open scoped ComplexConjugate
noncomputable section

variable {P : ℤ[X]} {a b u z : ℂ}

private theorem unit_conj (h : ‖z‖ = 1) : conj z = z⁻¹ := by
  rw [Complex.inv_def, Complex.normSq_eq_norm_sq, h]
  simp

private theorem unit_ne_zero (h : ‖z‖ = 1) : z ≠ 0 :=
  norm_pos_iff.mp (by rw [h]; exact one_pos)

theorem circleTip_pow_ne_one (hP : Admissible P) (hz : z ∈ circleTips P)
    {k : ℕ} (hk : 0 < k) : z ^ k ≠ 1 := by
  rcases mem_tips.mp hz with ⟨w, hw, rfl⟩ | ⟨w, hw, rfl⟩ <;>
    rw [← pow_mul] <;> exact hP.root_pow_ne_one
      ((mem_rts_iff hP.monic).mp (Multiset.mem_filter.mp hw).1) (by positivity)

theorem circleTip_im_ne_zero (hP : Admissible P) (hz : z ∈ circleTips P) : z.im ≠ 0 := by
  intro he
  apply circleTip_pow_ne_one hP hz (k := 2) (by decide)
  have hc := norm_circleTip hz
  rw [sq]
  exact (congrArg (fun x => z * x) ((Complex.conj_eq_iff_im.mpr he).symm.trans
    (unit_conj hc))).trans (mul_inv_cancel₀ (unit_ne_zero hc))

/-- The pullback of the negative ray lies on the circle when the phase
satisfies this relation. The slit-plane condition excludes infinity. -/
theorem pairCut_circle (hb : ‖b‖ = 1) (hu : u ∈ Complex.slitPlane)
    (hphase : conj u * b = u * a) : pairCut a b u ⊆ {z | ‖z‖ = 1} := by
  intro z hz
  change ‖z‖ = 1
  by_cases h : z = b
  · exact h ▸ hb
  let q := u * (z - a) / (z - b)
  have hq : q ∉ Complex.slitPlane := hz.resolve_left h
  have hn : u - q ≠ 0 := sub_ne_zero.mpr fun he => hq (he ▸ hu)
  have hi : q.im = 0 := by
    by_contra h'
    exact hq (Complex.mem_slitPlane_iff.mpr (.inr h'))
  have he : q * (z - b) = u * (z - a) := div_mul_cancel₀ _ (sub_ne_zero.mpr h)
  have he' : (u - q) * z = conj (u - q) * b := by
    rw [map_sub, Complex.conj_eq_iff_im.mpr hi, sub_mul (conj u), hphase]
    linear_combination -he
  have hd := congrArg norm he'
  rw [norm_mul, norm_mul, Complex.norm_conj, hb] at hd
  exact mul_left_cancel₀ (norm_ne_zero_iff.mpr hn) hd

/-- Normalize the quotient to equal one at the reference point 1. -/
def arcPhase (a b : ℂ) : ℂ := (1 - b) / (1 - a)

theorem arcPhase_relation (ha : ‖a‖ = 1) (hb : ‖b‖ = 1) (ha1 : a ≠ 1) :
    conj (arcPhase a b) * b = arcPhase a b * a := by
  have ha0 := unit_ne_zero ha
  have hb0 := unit_ne_zero hb
  have h1 := sub_ne_zero.mpr (Ne.symm ha1)
  rw [arcPhase, map_div₀, map_sub, map_sub, map_one, unit_conj ha, unit_conj hb]
  rw [show 1 - a⁻¹ = -(1 - a) / a by field_simp; ring,
    show 1 - b⁻¹ = -(1 - b) / b by field_simp; ring]
  field_simp

theorem phase_mem_slitPlane (h : a ≠ b) (hu : u ≠ 0) (hp : conj u * b = u * a) :
    u ∈ Complex.slitPlane := by
  refine Complex.mem_slitPlane_iff.mpr (.inr ?_)
  intro hi
  rw [Complex.conj_eq_iff_im.mpr hi] at hp
  exact h (mul_left_cancel₀ hu hp.symm)

theorem circleTip_phase (hP : Admissible P) (ha : a ∈ circleTips P) (hb : b ∈ circleTips P)
    (h : a ≠ b) :
    arcPhase a b ∈ Complex.slitPlane ∧ -arcPhase a b ∈ Complex.slitPlane := by
  have ha1 : a ≠ 1 := by simpa using circleTip_pow_ne_one hP ha (k := 1) one_pos
  have hb1 : b ≠ 1 := by simpa using circleTip_pow_ne_one hP hb (k := 1) one_pos
  have hn : arcPhase a b ≠ 0 := div_ne_zero (sub_ne_zero.mpr hb1.symm) (sub_ne_zero.mpr ha1.symm)
  have hp := arcPhase_relation (norm_circleTip ha) (norm_circleTip hb) ha1
  exact ⟨phase_mem_slitPlane h hn hp,
    phase_mem_slitPlane h (neg_ne_zero.mpr hn) (by rw [map_neg, neg_mul, neg_mul, hp])⟩

theorem pairCut_union (ha : ‖a‖ = 1) (hb : ‖b‖ = 1)
    (hu : u ∈ Complex.slitPlane) (hv : -u ∈ Complex.slitPlane)
    (hp : conj u * b = u * a) :
    pairCut a b u ∪ pairCut a b (-u) = {z | ‖z‖ = 1} := by
  refine Set.Subset.antisymm (Set.union_subset (pairCut_circle hb hu hp)
    (pairCut_circle hb hv (by rw [map_neg, neg_mul, neg_mul, hp]))) ?_
  intro z hz
  change ‖z‖ = 1 at hz
  by_cases h : z = b
  · exact .inl (.inl h)
  let q := u * (z - a) / (z - b)
  have he : conj q = q := by
    have ha0 := unit_ne_zero ha
    have hb0 := unit_ne_zero hb
    have hz0 := unit_ne_zero hz
    have hn := sub_ne_zero.mpr h
    have hc : conj u = u * a / b := (eq_div_iff hb0).mpr hp
    unfold q
    rw [map_div₀, map_mul, map_sub, map_sub, hc, unit_conj hz, unit_conj ha, unit_conj hb,
      show z⁻¹ - b⁻¹ = -(z - b) / (z * b) by field_simp; ring]
    field_simp
    <;> ring
  have hi := Complex.conj_eq_iff_im.mp he
  rcases le_total q.re 0 with hq | hq
  · left; right
    exact fun h' => (Complex.mem_slitPlane_iff.mp h').elim (not_lt.mpr hq) (fun hn => hn hi)
  · right; right
    rw [neg_mul, neg_div]
    change -q ∉ Complex.slitPlane
    simp [Complex.mem_slitPlane_iff, hi, hq]

theorem pairCut_inter (hu : u ≠ 0) :
    pairCut a b u ∩ pairCut a b (-u) = {a, b} := by
  ext z
  constructor
  · rintro ⟨h, h'⟩
    by_cases hz : z = b
    · exact .inr hz
    have h₁ := h.resolve_left hz
    have h₂ := h'.resolve_left hz
    rw [neg_mul, neg_div] at h₂
    simp only [Complex.mem_slitPlane_iff, Complex.neg_re, not_or, not_lt, not_not] at h₁ h₂
    have eq : u * (z - a) / (z - b) = 0 := by
      apply Complex.ext
      · rw [Complex.zero_re]
        exact le_antisymm h₁.1 (neg_nonpos.mp h₂.1)
      · exact h₁.2
    exact .inl (sub_eq_zero.mp ((mul_eq_zero.mp
      ((div_eq_zero_iff.mp eq).resolve_right (sub_ne_zero.mpr hz))).resolve_left hu))
  · rintro (rfl | rfl)
    · simp [pairCut, Complex.mem_slitPlane_iff]
    · exact ⟨.inl rfl, .inl rfl⟩

end
end BoydClean.Reciprocal
#print axioms BoydClean.Reciprocal.circleTip_im_ne_zero
#print axioms BoydClean.Reciprocal.circleTip_phase
#print axioms BoydClean.Reciprocal.pairCut_union
#print axioms BoydClean.Reciprocal.pairCut_inter