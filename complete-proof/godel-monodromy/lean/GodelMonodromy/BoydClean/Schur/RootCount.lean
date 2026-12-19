import GodelMonodromy.BoydClean.Basic.MahlerRadius
import GodelMonodromy.BoydClean.Schur.SchurCohn
import GodelMonodromy.BoydClean.Basic.Roots

namespace BoydClean

open Polynomial

noncomputable section

def complexRoots (u : ℝ[X]) : Multiset ℂ := (u.map (algebraMap ℝ ℂ)).roots

def insideCount (u : ℝ[X]) : ℕ := Multiset.card ((complexRoots u).filter fun z => ‖z‖ < 1)

def outsideCount (u : ℝ[X]) : ℕ := Multiset.card ((complexRoots u).filter fun z => 1 < ‖z‖)

def countInAnnulus (u : ℝ[X]) (ρ₁ ρ₂ : ℝ) : ℕ :=
  Multiset.card ((complexRoots u).filter fun z => ρ₁ < ‖z‖ ∧ ‖z‖ < ρ₂)

def NoRootOnCircle (u : ℝ[X]) : Prop := ∀ z : ℂ, aeval z u = 0 → ‖z‖ ≠ 1

def NoRootOnCircleOfRadius (u : ℝ[X]) (ρ : ℝ) : Prop := ∀ z : ℂ, aeval z u = 0 → ‖z‖ ≠ ρ

theorem countInDisc_map (u : ℝ[X]) (ρ : ℝ) :
    countInDisc (u.map (algebraMap ℝ ℂ)) ρ =
      Multiset.card ((complexRoots u).filter fun z => ‖z‖ < ρ) := rfl

theorem insideCount_def (u : ℝ[X]) :
    insideCount u = Multiset.card ((complexRoots u).filter fun z => ‖z‖ < 1) := rfl

theorem insideCount_eq_countInDisc (u : ℝ[X]) :
    insideCount u = countInDisc (u.map (algebraMap ℝ ℂ)) 1 := rfl

theorem aeval_eq_zero_of_mem_complexRoots {u : ℝ[X]} {z : ℂ} (h : z ∈ complexRoots u) :
    aeval z u = 0 := by
  rw [complexRoots, mem_roots'] at h
  have h2 := h.2
  rw [IsRoot.def, eval_map, ← aeval_def] at h2
  exact h2

theorem mem_complexRoots_iff {u : ℝ[X]} (hu : u ≠ 0) {z : ℂ} :
    z ∈ complexRoots u ↔ aeval z u = 0 := by
  rw [complexRoots, mem_roots (Polynomial.map_ne_zero hu), IsRoot, eval_map, ← aeval_def]

theorem countInDisc_map_eq_insideCount {p : ℝ[X]} {r₁ r₂ : ℝ} (h₁ : r₁ < 1) (h₂ : 1 < r₂)
    (hz : ∀ z : ℂ, aeval z p = 0 → ‖z‖ < r₁ ∨ r₂ < ‖z‖) :
    countInDisc (p.map (algebraMap ℝ ℂ)) r₁ = insideCount p := by
  rw [countInDisc_map, insideCount_def]
  congr 1
  apply Multiset.filter_congr
  intro a ha
  rcases hz a (aeval_eq_zero_of_mem_complexRoots ha) with h | h
  · exact ⟨fun _ => by linarith, fun _ => h⟩
  · exact ⟨fun h' => by linarith, fun h' => by linarith⟩

theorem rts_eq_complexRoots (P : ℤ[X]) : rts P = complexRoots (P.map (Int.castRingHom ℝ)) := by
  rw [complexRoots, Polynomial.map_map,
    RingHom.ext_int ((algebraMap ℝ ℂ).comp (Int.castRingHom ℝ)) (algebraMap ℤ ℂ)]

theorem kIn_eq_insideCount (P : ℤ[X]) : kIn P = insideCount (P.map (Int.castRingHom ℝ)) := by
  rw [kIn, insideCount, ← rts_eq_complexRoots]

theorem noCircleRoot_iff_noRootOnCircle {P : ℤ[X]} (hm : P.Monic) :
    NoCircleRoot P ↔ NoRootOnCircle (P.map (Int.castRingHom ℝ)) := by
  simp only [NoCircleRoot, NoRootOnCircle, rts_eq_complexRoots,
    mem_complexRoots_iff (hm.map (Int.castRingHom ℝ)).ne_zero]

theorem insideCount_add_outsideCount {u : ℝ[X]} (hc : NoRootOnCircle u) :
    insideCount u + outsideCount u = u.natDegree := by
  have key : Multiset.card ((complexRoots u).filter fun z => ‖z‖ < 1) +
      Multiset.card ((complexRoots u).filter fun z => ¬ ‖z‖ < 1) = u.natDegree := by
    rw [← Multiset.card_add, Multiset.filter_add_not, complexRoots, card_roots_map_complex]
  have hcong : ((complexRoots u).filter fun z => ¬ ‖z‖ < 1) =
      (complexRoots u).filter fun z => 1 < ‖z‖ := by
    apply Multiset.filter_congr
    intro z hz
    have h1 := hc z (aeval_eq_zero_of_mem_complexRoots hz)
    exact ⟨fun h2 => lt_of_le_of_ne (not_lt.mp h2) (Ne.symm h1), fun h2 => not_lt.mpr h2.le⟩
  rw [hcong] at key
  exact key

theorem counts_of_natDegree_eq_zero {u : ℝ[X]} (h : u.natDegree = 0) :
    insideCount u = 0 ∧ outsideCount u = 0 := by
  have hr : complexRoots u = 0 := by
    rw [complexRoots, eq_C_of_natDegree_eq_zero h, Polynomial.map_C, roots_C]
  simp [insideCount_def, outsideCount, hr]

theorem ne_zero_of_mem_complexRoots {u : ℝ[X]} (h0 : u.coeff 0 ≠ 0) {a : ℂ}
    (ha : a ∈ complexRoots u) : a ≠ 0 := by
  rintro rfl
  have hz := aeval_eq_zero_of_mem_complexRoots ha
  rw [← coeff_zero_eq_aeval_zero'] at hz
  exact h0 ((algebraMap ℝ ℂ).injective (by rw [hz, map_zero]))

theorem roots_one_sub_C_mul_X {a : ℂ} (ha : a ≠ 0) : (1 - C a * X : ℂ[X]).roots = {a⁻¹} := by
  have e : (1 - C a * X : ℂ[X]) = C (-a) * X - C (-1) := by
    rw [C_neg, C_neg, C_1]
    ring
  rw [e, roots_C_mul_X_sub_C (-1) (neg_ne_zero.mpr ha)]
  congr 1
  rw [inv_neg, neg_mul_neg, mul_one]

theorem complexRoots_reverse {u : ℝ[X]} (h0 : u.coeff 0 ≠ 0) :
    complexRoots u.reverse = (complexRoots u).map fun a => a⁻¹ := by
  have hu : u ≠ 0 := fun h => h0 (by rw [h, coeff_zero])
  set U := u.map (algebraMap ℝ ℂ) with hU
  have hU0 : U.leadingCoeff ≠ 0 := by
    rw [hU, leadingCoeff_map_of_injective (algebraMap ℝ ℂ).injective]
    exact (map_ne_zero (algebraMap ℝ ℂ)).mpr (leadingCoeff_ne_zero.mpr hu)
  have hfac := C_leadingCoeff_mul_prod_multiset_X_sub_C (p := U)
    IsAlgClosed.card_roots_eq_natDegree
  have hrev : U.reverse =
      C U.leadingCoeff * (U.roots.map fun a => (1 - C a * X : ℂ[X])).prod := by
    conv_lhs => rw [← hfac]
    rw [reverse_mul_of_domain, reverse_C, reverse_prod_X_sub_C]
  have hnz : (0 : ℂ[X]) ∉ U.roots.map fun a => (1 - C a * X : ℂ[X]) := by
    intro h
    obtain ⟨a, _, ha⟩ := Multiset.mem_map.mp h
    have := congrArg (fun p : ℂ[X] => p.coeff 0) ha
    simp at this
  rw [complexRoots, ← reverse_map_of_injective (algebraMap ℝ ℂ) (algebraMap ℝ ℂ).injective,
    ← hU, hrev, roots_C_mul _ hU0, roots_multiset_prod _ hnz, Multiset.bind_map]
  rw [Multiset.bind_congr (g := fun a => ({a⁻¹} : Multiset ℂ)), Multiset.bind_singleton]
  · rfl
  · intro a ha
    exact roots_one_sub_C_mul_X (ne_zero_of_mem_complexRoots h0 ha)

theorem insideCount_reverse {u : ℝ[X]} (h0 : u.coeff 0 ≠ 0) :
    insideCount u.reverse = outsideCount u := by
  rw [insideCount_def, outsideCount, complexRoots_reverse h0, Multiset.filter_map,
    Multiset.card_map]
  congr 1
  apply Multiset.filter_congr
  intro a ha
  have hpos : 0 < ‖a‖ := norm_pos_iff.mpr (ne_zero_of_mem_complexRoots h0 ha)
  show ‖a⁻¹‖ < 1 ↔ 1 < ‖a‖
  rw [norm_inv]
  exact inv_lt_one₀ hpos

theorem outsideCount_reverse {u : ℝ[X]} (h0 : u.coeff 0 ≠ 0) :
    outsideCount u.reverse = insideCount u := by
  rw [insideCount_def, outsideCount, complexRoots_reverse h0, Multiset.filter_map,
    Multiset.card_map]
  congr 1
  apply Multiset.filter_congr
  intro a ha
  have hpos : 0 < ‖a‖ := norm_pos_iff.mpr (ne_zero_of_mem_complexRoots h0 ha)
  show 1 < ‖a⁻¹‖ ↔ ‖a‖ < 1
  rw [norm_inv]
  exact one_lt_inv₀ hpos

theorem complexRoots_C_mul {c : ℝ} (hc : c ≠ 0) (p : ℝ[X]) :
    complexRoots (C c * p) = complexRoots p := by
  rw [complexRoots, complexRoots, Polynomial.map_mul, Polynomial.map_C]
  exact roots_C_mul _ (by simpa using hc)

theorem noRootOnCircle_reverse {u : ℝ[X]} (hc : NoRootOnCircle u) :
    NoRootOnCircle u.reverse := by
  intro z hz hz1
  have hz0 : z ≠ 0 := by
    rintro rfl
    simp at hz1
  rw [aeval_reverse_eq_pow_mul_aeval_inv u hz0] at hz
  have hinv : aeval z⁻¹ u = 0 := by
    rcases mul_eq_zero.mp hz with h | h
    · exact absurd (pow_eq_zero_iff'.mp h).1 hz0
    · exact h
  exact hc z⁻¹ hinv (by rw [norm_inv, hz1, inv_one])

theorem noRootOnCircle_C_mul {c : ℝ} (hc : c ≠ 0) {p : ℝ[X]} (hp : NoRootOnCircle p) :
    NoRootOnCircle (C c * p) := by
  intro z hz
  rw [map_mul, aeval_C] at hz
  apply hp z
  rcases mul_eq_zero.mp hz with h | h
  · exact absurd (by simpa using h) hc
  · exact h

theorem insideCount_mul {p q : ℝ[X]} (hp : p ≠ 0) (hq : q ≠ 0) :
    insideCount (p * q) = insideCount p + insideCount q := by
  have hne : p.map (algebraMap ℝ ℂ) * q.map (algebraMap ℝ ℂ) ≠ 0 :=
    mul_ne_zero (Polynomial.map_ne_zero hp) (Polynomial.map_ne_zero hq)
  rw [insideCount_def, insideCount_def, insideCount_def, complexRoots, complexRoots, complexRoots,
    Polynomial.map_mul, roots_mul hne, Multiset.filter_add, Multiset.card_add]

theorem insideCount_X : insideCount (X : ℝ[X]) = 1 := by
  simp [insideCount_def, complexRoots, Multiset.filter_singleton]

theorem noRootOnCircle_of_rootsInDisc {u : ℝ[X]} (h : RootsInDisc u) : NoRootOnCircle u :=
  fun z hz => (h z hz).ne

theorem insideCount_of_rootsInDisc {u : ℝ[X]} (h : RootsInDisc u) :
    insideCount u = u.natDegree := by
  rw [insideCount_def, Multiset.filter_eq_self.mpr, complexRoots, card_roots_map_complex]
  intro z hz
  exact h z (aeval_eq_zero_of_mem_complexRoots hz)

theorem outsideCount_of_rootsInDisc {u : ℝ[X]} (h : RootsInDisc u) : outsideCount u = 0 := by
  rw [outsideCount, Multiset.card_eq_zero, Multiset.filter_eq_nil]
  intro z hz h1
  have := h z (aeval_eq_zero_of_mem_complexRoots hz)
  linarith

theorem rootsInDisc_of_insideCount_eq {u : ℝ[X]} (hu : u ≠ 0)
    (h : insideCount u = u.natDegree) : RootsInDisc u := by
  intro z hz
  rw [insideCount_def, ← card_roots_map_complex u] at h
  have hall := Multiset.eq_of_le_of_card_le (Multiset.filter_le _ _) h.ge
  exact Multiset.filter_eq_self.mp hall z ((mem_complexRoots_iff hu).mpr hz)

end

end BoydClean
