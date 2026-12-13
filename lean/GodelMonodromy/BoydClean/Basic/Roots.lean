import GodelMonodromy.BoydClean.Statement
import Mathlib.Analysis.SpecialFunctions.Log.Basic
import Mathlib.Analysis.SpecialFunctions.Exp

namespace BoydClean

open Polynomial

noncomputable section

def NoCircleRoot (P : ℤ[X]) : Prop := ∀ β ∈ rts P, ‖β‖ ≠ 1

structure CircleFreeUnit (P : ℤ[X]) : Prop where
  monic : P.Monic
  unit : IsUnit (P.coeff 0)
  noCircle : NoCircleRoot P

theorem card_rts {P : ℤ[X]} (hm : P.Monic) : Multiset.card (rts P) = P.natDegree := by
  have hs : (P.map (algebraMap ℤ ℂ)).Splits := IsAlgClosed.splits _
  rw [rts, aroots_def, ← hs.natDegree_eq_card_roots, hm.natDegree_map]

theorem map_complex_eq_prod {P : ℤ[X]} (hm : P.Monic) :
    P.map (algebraMap ℤ ℂ) = ((rts P).map (fun β => X - C β)).prod := by
  have hs : (P.map (algebraMap ℤ ℂ)).Splits := IsAlgClosed.splits _
  rw [rts, aroots_def]
  exact (prod_multiset_X_sub_C_of_monic_of_roots_card_eq (hm.map _)
    hs.natDegree_eq_card_roots.symm).symm

theorem Admissible.natDegree_pos {P : ℤ[X]} (hP : Admissible P) : 0 < P.natDegree := by
  rcases Nat.eq_zero_or_pos P.natDegree with h | h
  · exact absurd (hP.monic.natDegree_eq_zero.mp h ▸ hP.irred) not_irreducible_one
  · exact h

theorem root_ne_zero {P : ℤ[X]} (h0 : P.coeff 0 ≠ 0) {β : ℂ} (hβ : β ∈ rts P) : β ≠ 0 := by
  rintro rfl
  obtain ⟨_, hr⟩ := mem_aroots.mp hβ
  rw [aeval_def, eval₂_at_zero] at hr
  exact h0 (by exact_mod_cast (show (P.coeff 0 : ℂ) = 0 by simpa using hr))

theorem abs_coeff_zero_eq_prod {P : ℤ[X]} (hm : P.Monic) :
    |(P.coeff 0 : ℝ)| = ((rts P).map (fun β => ‖β‖)).prod := by
  have hs : (P.map (algebraMap ℤ ℂ)).Splits := IsAlgClosed.splits _
  have h := hs.coeff_zero_eq_prod_roots_of_monic (hm.map (algebraMap ℤ ℂ))
  rw [coeff_map] at h
  have h2 := congrArg (fun z : ℂ => ‖z‖) h
  simp only [norm_mul, norm_pow, norm_neg, norm_one, one_pow, one_mul] at h2
  rw [rts, aroots_def, ← Multiset.norm_prod, ← h2]
  simp

theorem abs_coeff_zero_eq_one {P : ℤ[X]} (hu : IsUnit (P.coeff 0)) : |(P.coeff 0 : ℝ)| = 1 := by
  rcases Int.isUnit_iff.mp hu with h | h <;> rw [h] <;> simp

def house (P : ℤ[X]) : ℝ := sSup ((fun β : ℂ => ‖β‖) '' {β | β ∈ rts P})

theorem norm_le_house {P : ℤ[X]} {β : ℂ} (hβ : β ∈ rts P) : ‖β‖ ≤ house P :=
  le_csSup ((Multiset.finite_toSet (rts P)).image _).bddAbove ⟨β, hβ, rfl⟩

theorem house_eq_norm {P : ℤ[X]} {β₀ : ℂ} (hβ₀ : β₀ ∈ rts P) (hmax : ∀ β ∈ rts P, ‖β‖ ≤ ‖β₀‖) :
    house P = ‖β₀‖ :=
  IsGreatest.csSup_eq ⟨⟨β₀, hβ₀, rfl⟩, by rintro _ ⟨β, hβ, rfl⟩; exact hmax β hβ⟩

theorem exists_root_norm_eq_house {P : ℤ[X]} (hP : Admissible P) :
    ∃ β₀ ∈ rts P, ‖β₀‖ = house P := by
  obtain ⟨β₀, hβ₀, hmax⟩ := Multiset.exists_max_image (fun β : ℂ => ‖β‖) (s := rts P) (by
    intro h
    have := card_rts hP.monic
    rw [h, Multiset.card_zero] at this
    exact absurd this.symm hP.natDegree_pos.ne')
  exact ⟨β₀, hβ₀, (house_eq_norm hβ₀ hmax).symm⟩

theorem house_pos {P : ℤ[X]} (hP : Admissible P) : 0 < house P := by
  obtain ⟨β₀, hβ₀, h⟩ := exists_root_norm_eq_house hP
  exact h ▸ norm_pos_iff.mpr (root_ne_zero hP.coeff0 hβ₀)

theorem boydIneq_iff_house {θ : ℝ} {P : ℤ[X]} (hP : Admissible P) :
    BoydIneq θ P ↔ θ ^ ((3 : ℝ) / 2) ≤ house P ^ P.natDegree := by
  obtain ⟨β₀, hβ₀, heq⟩ := exists_root_norm_eq_house hP
  constructor
  · rintro ⟨β, hβ, h⟩
    exact h.trans (pow_le_pow_left₀ (norm_nonneg _) (norm_le_house hβ) _)
  · intro h
    exact ⟨β₀, hβ₀, heq ▸ h⟩

theorem abs_coeff_zero_le_house_pow {P : ℤ[X]} (hP : Admissible P) :
    |(P.coeff 0 : ℝ)| ≤ house P ^ P.natDegree := by
  rw [abs_coeff_zero_eq_prod hP.monic, ← card_rts hP.monic]
  calc ((rts P).map (fun β => ‖β‖)).prod ≤ ((rts P).map (fun _ => house P)).prod :=
        Multiset.prod_map_le_prod_map₀ _ _ (fun _ _ => norm_nonneg _) fun _ => norm_le_house
    _ = house P ^ Multiset.card (rts P) := by simp [Multiset.map_const']

theorem one_le_house {P : ℤ[X]} (hP : Admissible P) : 1 ≤ house P := by
  have h := (show (1 : ℝ) ≤ |(P.coeff 0 : ℝ)| by exact_mod_cast Int.one_le_abs hP.coeff0).trans
    (abs_coeff_zero_le_house_pow hP)
  exact (one_le_pow_iff_of_nonneg (house_pos hP).le hP.natDegree_pos.ne').mp h

theorem one_lt_house {P : ℤ[X]} (hP : Admissible P) (hc : NoCircleRoot P) : 1 < house P := by
  obtain ⟨β₀, hβ₀, h⟩ := exists_root_norm_eq_house hP
  exact lt_of_le_of_ne (one_le_house hP) (h ▸ Ne.symm (hc β₀ hβ₀))

theorem house_le {P : ℤ[X]} {r : ℝ} (hr : 0 ≤ r) (h : ∀ β ∈ rts P, ‖β‖ ≤ r) : house P ≤ r :=
  Real.sSup_le (by rintro _ ⟨β, hβ, rfl⟩; exact h β hβ) hr

theorem rts_conj {P : ℤ[X]} : (rts P).map (starRingEnd ℂ) = rts P := by
  have hs : (P.map (algebraMap ℤ ℂ)).Splits := IsAlgClosed.splits _
  have h := roots_map_of_injective_of_card_eq_natDegree (f := starRingEnd ℂ) (RingHom.injective _)
    hs.natDegree_eq_card_roots.symm
  rw [Polynomial.map_map, show (starRingEnd ℂ).comp (algebraMap ℤ ℂ) = algebraMap ℤ ℂ from
    RingHom.ext_int _ _] at h
  rw [rts, aroots_def]
  exact h

theorem filter_norm_conj (P : ℤ[X]) (p : ℝ → Prop) [DecidablePred p] :
    ((rts P).filter (fun β => p ‖β‖)).map (starRingEnd ℂ) = (rts P).filter (fun β => p ‖β‖) := by
  conv_rhs => rw [← rts_conj]
  rw [Multiset.filter_map]
  congr 1
  apply Multiset.filter_congr
  intro β _
  simp [Function.comp]

theorem rts_eq_inside_add_outside {P : ℤ[X]} (hc : NoCircleRoot P) :
    rts P = insideRoots P + outsideRoots P := by
  conv_lhs => rw [← Multiset.filter_add_not (fun β : ℂ => ‖β‖ < 1) (rts P)]
  congr 1
  apply Multiset.filter_congr
  intro β hβ
  exact ⟨fun h => lt_of_le_of_ne (not_lt.mp h) (Ne.symm (hc β hβ)), fun h => not_lt.mpr h.le⟩

theorem card_outsideRoots {P : ℤ[X]} (hm : P.Monic) (hc : NoCircleRoot P) :
    Multiset.card (outsideRoots P) = P.natDegree - kIn P := by
  have h := congrArg Multiset.card (rts_eq_inside_add_outside hc)
  rw [Multiset.card_add, card_rts hm] at h
  rw [kIn]
  omega

theorem kIn_le {P : ℤ[X]} (hm : P.Monic) : kIn P ≤ P.natDegree := by
  rw [← card_rts hm]
  exact Multiset.card_le_card (Multiset.filter_le _ _)

theorem exp_neg_logMahler (P : ℤ[X]) :
    Real.exp (-logMahler P) = ((outsideRoots P).map (fun β => ‖β‖⁻¹)).prod := by
  rw [logMahler, ← Multiset.sum_map_neg, Real.exp_multiset_sum, Multiset.map_map]
  apply congrArg
  apply Multiset.map_congr rfl
  intro β hβ
  have h1 : 0 < ‖β‖ := lt_trans one_pos (Multiset.mem_filter.mp hβ).2
  simp only [Function.comp, Real.exp_neg, Real.exp_log h1]

theorem prod_norm_insideRoots {P : ℤ[X]} (hm : P.Monic) (hu : IsUnit (P.coeff 0))
    (hc : NoCircleRoot P) :
    ((insideRoots P).map (fun β => ‖β‖)).prod = Real.exp (-logMahler P) := by
  have h1 := abs_coeff_zero_eq_prod hm
  rw [abs_coeff_zero_eq_one hu, rts_eq_inside_add_outside hc, Multiset.map_add,
      Multiset.prod_add] at h1
  rw [exp_neg_logMahler, Multiset.prod_map_inv]
  have hpos : 0 < ((outsideRoots P).map (fun β => ‖β‖)).prod := by
    apply Multiset.prod_pos
    intro a ha
    obtain ⟨β, hβ, rfl⟩ := Multiset.mem_map.mp ha
    exact lt_trans one_pos (Multiset.mem_filter.mp hβ).2
  field_simp
  linarith

theorem logMahler_le_mul_log_house {P : ℤ[X]} (hP : Admissible P) :
    logMahler P ≤ ((P.natDegree : ℝ) - kIn P) * Real.log (house P) := by
  have hsum : logMahler P ≤ Multiset.card (outsideRoots P) • Real.log (house P) := by
    have := Multiset.sum_le_card_nsmul ((outsideRoots P).map (fun β => Real.log ‖β‖))
      (Real.log (house P)) (by
        intro y hy
        obtain ⟨β, hβ, rfl⟩ := Multiset.mem_map.mp hy
        exact Real.log_le_log (by linarith [(Multiset.mem_filter.mp hβ).2])
          (norm_le_house (Multiset.mem_of_mem_filter hβ)))
    simpa [logMahler] using this
  have hcard : Multiset.card (outsideRoots P) + kIn P ≤ P.natDegree := by
    have hc := congrArg Multiset.card (Multiset.filter_add_not (fun β : ℂ => ‖β‖ < 1) (rts P))
    rw [Multiset.card_add, card_rts hP.monic] at hc
    have hle : outsideRoots P ≤ (rts P).filter (fun β => ¬ ‖β‖ < 1) :=
      Multiset.monotone_filter_right (rts P) (fun b hb => not_lt.mpr hb.le)
    have := Multiset.card_le_card hle
    have hk : kIn P = Multiset.card ((rts P).filter (fun β => ‖β‖ < 1)) := rfl
    omega
  rw [nsmul_eq_mul] at hsum
  have hc' : (Multiset.card (outsideRoots P) : ℝ) ≤ (P.natDegree : ℝ) - kIn P := by
    have : ((Multiset.card (outsideRoots P) + kIn P : ℕ) : ℝ) ≤ P.natDegree
        := by exact_mod_cast hcard
    push_cast at this
    linarith
  nlinarith [Real.log_nonneg (one_le_house hP)]

end

end BoydClean
