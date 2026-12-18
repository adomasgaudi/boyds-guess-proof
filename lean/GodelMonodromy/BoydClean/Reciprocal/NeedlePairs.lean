import GodelMonodromy.BoydClean.Reciprocal.Gaps
import GodelMonodromy.BoydClean.Reciprocal.Branch

namespace BoydClean.Reciprocal
open Polynomial
open scoped ComplexConjugate
noncomputable section

variable {P : ℤ[X]}

theorem tips_add (s t : Multiset ℂ) : tips (s + t) = tips s + tips t := by
  simp only [tips, Multiset.map_add]
  ac_rfl

theorem tips_conj (s : Multiset ℂ) :
    (tips s).map (starRingEnd ℂ) = tips (s.map (starRingEnd ℂ)) := by
  simp [tips, Multiset.map_map]

theorem needleTips_conj (P : ℤ[X]) :
    (needleTips P).map (starRingEnd ℂ) = needleTips P := by
  rw [needleTips, tips_conj, show (outsideRoots P).map (starRingEnd ℂ) = outsideRoots P from
    filter_norm_conj P (fun x => 1 < x)]

theorem circleTips_conj (P : ℤ[X]) :
    (circleTips P).map (starRingEnd ℂ) = circleTips P := by
  rw [circleTips, tips_conj, show (circleRoots P).map (starRingEnd ℂ) = circleRoots P from
    filter_norm_conj P (fun x => x = 1)]

theorem tips_split (hP : Admissible P) (hr : Reciprocal P) :
    tips (rts P) = circleTips P + needleTips P + (needleTips P).map (fun z => (conj z)⁻¹) := by
  have he : rts P = circleRoots P + (insideRoots P + outsideRoots P) := by
    rw [← off_eq, circleRoots, Multiset.filter_add_not]
  have hi : (needleTips P).map (fun z => (conj z)⁻¹) = tips (insideRoots P) := by
    change ((needleTips P).map ((fun z : ℂ => z⁻¹) ∘ (starRingEnd ℂ))) = _
    rw [← Multiset.map_map, needleTips_conj, ← inv_outside hP hr]
    simp [needleTips, tips, Multiset.map_map]
  rw [he, tips_add, tips_add, hi, circleTips, needleTips]
  ac_rfl

/-- Entire slit, including the part inside the circle. -/
def radial (w : ℂ) : Set ℂ :=
  (fun t : ℝ => (t : ℂ) * w) '' Set.Icc (‖w‖ ^ 2)⁻¹ 1

def radialCuts (P : ℤ[X]) : Set ℂ := ⋃ w ∈ needleTips P, radial w

theorem radialCuts_compact (P : ℤ[X]) : IsCompact (radialCuts P) := by
  apply (Multiset.finite_toSet (needleTips P)).isCompact_biUnion (f := radial)
  intro w _
  exact isCompact_Icc.image (by fun_prop)

theorem radialCuts_zero (P : ℤ[X]) : 0 ∉ radialCuts P := by
  intro h
  obtain ⟨w, hw, t, ht, he⟩ := Set.mem_iUnion₂.mp h
  have hp := zero_lt_one.trans (norm_needleTip hw)
  have ht' : 0 < t := lt_of_lt_of_le (by positivity) ht.1
  exact mul_ne_zero (Complex.ofReal_ne_zero.mpr ht'.ne') (norm_pos_iff.mp hp) he

theorem radialCuts_conj {z : ℂ} (hz : z ∈ radialCuts P) : conj z ∈ radialCuts P := by
  obtain ⟨w, hw, t, ht, rfl⟩ := Set.mem_iUnion₂.mp hz
  have hc : conj w ∈ needleTips P := by
    rw [← needleTips_conj]
    exact Multiset.mem_map.mpr ⟨w, hw, rfl⟩
  exact Set.mem_iUnion₂.mpr ⟨_, hc, t, by simpa using ht, by simp⟩

private theorem inv_eq_scaled {w : ℂ} (hw : 1 < ‖w‖) :
    w⁻¹ = (((‖w‖ ^ 2)⁻¹ : ℝ) : ℂ) * conj w := by
  have hp := zero_lt_one.trans hw
  have hn := norm_pos_iff.mp hp
  apply mul_left_cancel₀ hn
  rw [mul_inv_cancel₀ hn, mul_left_comm, Complex.mul_conj', Complex.ofReal_inv]
  push_cast
  exact (inv_mul_cancel₀ (by exact_mod_cast (pow_ne_zero 2 hp.ne') : (‖w‖ : ℂ) ^ 2 ≠ 0)).symm

theorem radialCuts_inv {z : ℂ} (hz : z ∈ radialCuts P) : z⁻¹ ∈ radialCuts P := by
  obtain ⟨w, hw, t, ht, rfl⟩ := Set.mem_iUnion₂.mp hz
  have hc : conj w ∈ needleTips P := by
    rw [← needleTips_conj]
    exact Multiset.mem_map.mpr ⟨w, hw, rfl⟩
  have hp := zero_lt_one.trans (norm_needleTip hw)
  have ht' : 0 < t := lt_of_lt_of_le (by positivity) ht.1
  refine Set.mem_iUnion₂.mpr ⟨_, hc, (‖w‖ ^ 2)⁻¹ / t, ?_, ?_⟩
  · rw [Complex.norm_conj]
    exact ⟨(le_div_iff₀ ht').mpr (mul_le_of_le_one_right (by positivity) ht.2),
      (div_le_one ht').mpr ht.1⟩
  · dsimp only
    rw [mul_inv, inv_eq_scaled (norm_needleTip hw), Complex.ofReal_div, div_eq_mul_inv]
    ac_rfl

private theorem scaled_pairCut {w : ℂ} (hw : w ≠ 0) {r : ℝ} (hr : r ≤ 1) :
    pairCut w ((r : ℂ) * w) 1 =
      (fun t : ℝ => (t : ℂ) * w) '' Set.Icc r 1 := by
  ext z
  constructor
  · rintro (rfl | h)
    · exact ⟨r, ⟨le_rfl, hr⟩, rfl⟩
    by_cases hz : z = (r : ℂ) * w
    · exact ⟨r, ⟨le_rfl, hr⟩, hz.symm⟩
    rw [one_mul, Complex.mem_slitPlane_iff, not_or, not_lt, not_not] at h
    let q := (z - w) / (z - (r : ℂ) * w)
    have hq : q.re ≤ 0 := h.1
    have eq : (q.re : ℂ) = q := by
      apply Complex.ext
      · simp
      · exact h.2.symm
    have hd : 0 < 1 - q.re := by linarith
    refine ⟨(1 - q.re * r) / (1 - q.re), ⟨(le_div_iff₀ hd).mpr ?_, (div_le_iff₀ hd).mpr ?_⟩, ?_⟩
    · nlinarith
    · nlinarith
    · push_cast
      have hn : (1 - (q.re : ℂ)) ≠ 0 := by exact_mod_cast hd.ne'
      have ee : (q.re : ℂ) * (z - (r : ℂ) * w) = z - w := by
        rw [eq]
        exact div_mul_cancel₀ _ (sub_ne_zero.mpr hz)
      field_simp
      linear_combination ee
  · rintro ⟨t, ⟨ht, ht'⟩, rfl⟩
    right
    rw [one_mul, ← sub_mul, show (t : ℂ) * w - w = ((t : ℂ) - 1) * w by ring,
      mul_div_mul_right _ _ hw]
    have hn : (t - 1) / (t - r) ≤ 0 :=
      div_nonpos_of_nonpos_of_nonneg (sub_nonpos.mpr ht') (sub_nonneg.mpr ht)
    simpa only [Complex.ofReal_div, Complex.ofReal_sub, Complex.ofReal_one] using
      (show (((t - 1) / (t - r) : ℝ) : ℂ) ∉ Complex.slitPlane by
        rw [Complex.ofReal_mem_slitPlane]; exact not_lt.mpr hn)

theorem pairCut_radial {w : ℂ} (h : 1 < ‖w‖) : pairCut w (conj w)⁻¹ 1 = radial w := by
  have he := inv_eq_scaled (w := conj w) (by simpa using h)
  rw [Complex.norm_conj, starRingEnd_self_apply] at he
  rw [he]
  exact scaled_pairCut (norm_pos_iff.mp (one_pos.trans h)) (inv_le_one_of_one_le₀ (one_le_pow₀ h.le))

end

end BoydClean.Reciprocal

#print axioms BoydClean.Reciprocal.tips_split
#print axioms BoydClean.Reciprocal.pairCut_radial
#print axioms BoydClean.Reciprocal.radialCuts_inv
#print axioms BoydClean.Reciprocal.radialCuts_conj
#print axioms BoydClean.Reciprocal.radialCuts_compact
#print axioms BoydClean.Reciprocal.radialCuts_zero