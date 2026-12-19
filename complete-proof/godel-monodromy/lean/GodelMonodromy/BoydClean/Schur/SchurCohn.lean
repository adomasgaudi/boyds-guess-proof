import GodelMonodromy.BoydClean.Basic.ComplexEval
import Mathlib.LinearAlgebra.Complex.Module

namespace BoydClean

open Polynomial Complex

def RootsInDisc (u : ℝ[X]) : Prop := ∀ z : ℂ, aeval z u = 0 → ‖z‖ < 1

theorem normSq_sub_sub_normSq_one_sub_conj_mul (z a : ℂ) :
    ‖z - a‖ ^ 2 - ‖1 - (starRingEnd ℂ) z * a‖ ^ 2 = (‖z‖ ^ 2 - 1) * (1 - ‖a‖ ^ 2) := by
  simp only [Complex.sq_norm, Complex.normSq_apply, Complex.sub_re, Complex.sub_im, Complex.mul_re,
    Complex.mul_im, Complex.conj_re, Complex.conj_im, Complex.one_re, Complex.one_im]
  ring

theorem norm_one_sub_conj_mul_le (z a : ℂ) (hz : 1 ≤ ‖z‖) (ha : ‖a‖ ≤ 1) :
    ‖1 - (starRingEnd ℂ) z * a‖ ≤ ‖z - a‖ := by
  have h := normSq_sub_sub_normSq_one_sub_conj_mul z a
  have h1 : 0 ≤ ‖z‖ ^ 2 - 1 := by nlinarith [norm_nonneg z]
  have h2 : 0 ≤ 1 - ‖a‖ ^ 2 := by nlinarith [norm_nonneg a]
  have key : ‖1 - (starRingEnd ℂ) z * a‖ ^ 2 ≤ ‖z - a‖ ^ 2 := by nlinarith [mul_nonneg h1 h2]
  exact (pow_le_pow_iff_left₀ (norm_nonneg _) (norm_nonneg _) two_ne_zero).mp key

theorem RootsInDisc.ne_zero {u : ℝ[X]} (hu : RootsInDisc u) : u ≠ 0 := by
  intro h
  have := hu 2 (by simp [h])
  norm_num at this

theorem RootsInDisc.norm_lt {u : ℝ[X]} (hu : RootsInDisc u) {a : ℂ}
    (ha : a ∈ (u.map (algebraMap ℝ ℂ)).roots) : ‖a‖ < 1 := by
  rw [mem_roots'] at ha
  apply hu
  have := ha.2
  rw [IsRoot.def, eval_map, ← aeval_def] at this
  exact this

theorem norm_reverse_le {u : ℝ[X]} (hu : RootsInDisc u) (z : ℂ) (hz : 1 ≤ ‖z‖) :
    ‖aeval z u.reverse‖ ≤ ‖aeval z u‖ := by
  have hz0 : z ≠ 0 := by rintro rfl; simp at hz; linarith
  set R := (u.map (algebraMap ℝ ℂ)).roots with hR
  set w := (starRingEnd ℂ) z⁻¹ with hw
  rw [aeval_reverse_eq_pow_mul_aeval_inv u hz0, norm_mul, norm_pow,
    ← Complex.norm_conj (aeval z⁻¹ u),
    ← aeval_conj, aeval_eq_lead_mul_prod, aeval_eq_lead_mul_prod, norm_mul, norm_mul, ← hR, ←
      hw]
  rw [Multiset.norm_prod, Multiset.norm_prod, Multiset.map_map, Multiset.map_map]
  have hcard : ‖z‖ ^ u.natDegree = (R.map (fun _ => ‖z‖)).prod := by
    rw [Multiset.map_const', Multiset.prod_replicate, hR, card_roots_map_complex]
  rw [hcard, mul_left_comm, ← Multiset.prod_map_mul]
  apply mul_le_mul_of_nonneg_left _ (norm_nonneg _)
  apply Multiset.prod_map_le_prod_map₀
  · intro a _
    exact mul_nonneg (norm_nonneg _) (norm_nonneg _)
  · intro a ha
    have hza : ‖z‖ * ‖w - a‖ = ‖1 - (starRingEnd ℂ) z * a‖ := by
      rw [← Complex.norm_conj z, ← norm_mul, mul_sub, hw, ← map_mul, mul_inv_cancel₀ hz0, map_one]
    simp only [Function.comp_apply]
    rw [hza]
    exact norm_one_sub_conj_mul_le z a hz (hu.norm_lt ha).le

private theorem multiset_prod_lt_one {s : Multiset ℝ} (hs : s ≠ 0) (h0 : ∀ x ∈ s, 0 ≤ x)
    (h1 : ∀ x ∈ s, x < 1) : s.prod < 1 := by
  induction s using Multiset.induction_on with
  | empty => exact absurd rfl hs
  | cons a s ih =>
    rw [Multiset.prod_cons]
    have ha0 := h0 a (Multiset.mem_cons_self a s)
    have ha1 := h1 a (Multiset.mem_cons_self a s)
    have hs1 : s.prod ≤ 1 := by
      by_cases he : s = 0
      · simp [he]
      · exact (ih he (fun x hx => h0 x (Multiset.mem_cons_of_mem hx))
          (fun x hx => h1 x (Multiset.mem_cons_of_mem hx))).le
    calc a * s.prod ≤ a * 1 := mul_le_mul_of_nonneg_left hs1 ha0
      _ < 1 := by linarith

theorem abs_coeff_zero_lt {u : ℝ[X]} (hu : RootsInDisc u) (hn : 1 ≤ u.natDegree) :
    |u.coeff 0| < |u.leadingCoeff| := by
  have h := aeval_eq_lead_mul_prod u 0
  rw [← coeff_zero_eq_aeval_zero'] at h
  have hn' : ‖(algebraMap ℝ ℂ) (u.coeff 0)‖ = |u.coeff 0| := by simp
  rw [← hn', h, norm_mul, Multiset.norm_prod, Multiset.map_map]
  have hl : ‖((u.leadingCoeff : ℝ) : ℂ)‖ = |u.leadingCoeff| := by simp
  rw [hl]
  have hlp : 0 < |u.leadingCoeff| := abs_pos.mpr (leadingCoeff_ne_zero.mpr hu.ne_zero)
  set s := Multiset.map (norm ∘ fun a => 0 - a) (u.map (algebraMap ℝ ℂ)).roots
  have hs0 : ∀ x ∈ s, 0 ≤ x := by
    intro x hx; obtain ⟨a, _, rfl⟩ := Multiset.mem_map.mp hx; exact norm_nonneg _
  have hs1 : ∀ x ∈ s, x < 1 := by
    intro x hx
    obtain ⟨a, ha, rfl⟩ := Multiset.mem_map.mp hx
    simp only [Function.comp_apply, zero_sub, norm_neg]
    exact hu.norm_lt ha
  have hne : s ≠ 0 := by
    intro he
    have := congrArg Multiset.card he
    simp only [s, Multiset.card_map, card_roots_map_complex, Multiset.card_zero] at this
    omega
  have hp : s.prod < 1 := multiset_prod_lt_one hne hs0 hs1
  calc |u.leadingCoeff| * s.prod < |u.leadingCoeff| * 1 := mul_lt_mul_of_pos_left hp hlp
    _ = |u.leadingCoeff| := mul_one _

noncomputable def schurCohnParam (u : ℝ[X]) : ℝ := u.coeff 0 / u.leadingCoeff

noncomputable def schurCohnStep (u : ℝ[X]) : ℝ[X] := divX (u - C (schurCohnParam u) * u.reverse)

noncomputable def schurCohnSeq (u : ℝ[X]) : ℕ → ℝ[X]
  | 0 => u
  | j + 1 => schurCohnStep (schurCohnSeq u j)

theorem abs_schurCohnParam_lt {u : ℝ[X]} (hu : RootsInDisc u) (hn : 1 ≤ u.natDegree) :
    |schurCohnParam u| < 1 := by
  have hl : 0 < |u.leadingCoeff| := abs_pos.mpr (leadingCoeff_ne_zero.mpr hu.ne_zero)
  rw [schurCohnParam, abs_div, div_lt_one hl]
  exact abs_coeff_zero_lt hu hn

theorem X_mul_schurCohnStep (u : ℝ[X]) (hu : u ≠ 0) :
    X * schurCohnStep u = u - C (schurCohnParam u) * u.reverse := by
  have h0 : (u - C (schurCohnParam u) * u.reverse).coeff 0 = 0 := by
    rw [coeff_sub, coeff_C_mul, coeff_zero_reverse, schurCohnParam]
    have : u.leadingCoeff ≠ 0 := leadingCoeff_ne_zero.mpr hu
    field_simp
    ring
  have h := X_mul_divX_add (u - C (schurCohnParam u) * u.reverse)
  rw [h0, C_0, add_zero] at h
  exact h

theorem natDegree_schurCohnStep_of_abs_lt {u : ℝ[X]} (hu : u ≠ 0)
    (hγ : |schurCohnParam u| < 1) : (schurCohnStep u).natDegree = u.natDegree - 1 := by
  have hsub : (u - C (schurCohnParam u) * u.reverse).natDegree = u.natDegree := by
    apply natDegree_eq_of_le_of_coeff_ne_zero
    · exact (natDegree_sub_le _ _).trans (max_le le_rfl
        ((natDegree_C_mul_le _ _).trans
        (by rw [Polynomial.reverse]; exact natDegree_reflect_le.trans (max_le le_rfl le_rfl))))
    · rw [coeff_sub, coeff_C_mul, coeff_reverse, revAt_le le_rfl, Nat.sub_self]
      have hl : u.leadingCoeff ≠ 0 := leadingCoeff_ne_zero.mpr hu
      have h1 : u.coeff u.natDegree - schurCohnParam u * u.coeff 0 =
          u.leadingCoeff * (1 - schurCohnParam u ^ 2) := by
        show u.leadingCoeff - _ = _
        rw [schurCohnParam]; field_simp
      rw [h1]
      apply mul_ne_zero hl
      have : schurCohnParam u ^ 2 < 1 := by
        rw [← sq_abs]; nlinarith [abs_nonneg (schurCohnParam u)]
      linarith
  rw [schurCohnStep, natDegree_divX_eq_natDegree_tsub_one, hsub]

theorem natDegree_schurCohnStep {u : ℝ[X]} (hu : RootsInDisc u) (hn : 1 ≤ u.natDegree) :
    (schurCohnStep u).natDegree = u.natDegree - 1 :=
  natDegree_schurCohnStep_of_abs_lt hu.ne_zero (abs_schurCohnParam_lt hu hn)

theorem rootsInDisc_schurCohnStep {u : ℝ[X]} (hu : RootsInDisc u) (hn : 1 ≤ u.natDegree) :
    RootsInDisc (schurCohnStep u) := by
  intro z hz
  by_contra hge
  push Not at hge
  have hX := congrArg (aeval z) (X_mul_schurCohnStep u hu.ne_zero)
  rw [map_mul, hz, mul_zero, map_sub, map_mul, aeval_C] at hX
  have hux : aeval z u = (algebraMap ℝ ℂ (schurCohnParam u)) * aeval z u.reverse := by
    linear_combination -hX
  have hle := norm_reverse_le hu z hge
  have hg := abs_schurCohnParam_lt hu hn
  have h1 : ‖aeval z u‖ ≤ |schurCohnParam u| * ‖aeval z u‖ := by
    calc ‖aeval z u‖ = |schurCohnParam u| * ‖aeval z u.reverse‖ := by rw [hux, norm_mul]; simp
      _ ≤ |schurCohnParam u| * ‖aeval z u‖ := mul_le_mul_of_nonneg_left hle (abs_nonneg _)
  have h0 : ‖aeval z u‖ = 0 := by nlinarith [norm_nonneg (aeval z u)]
  have := hu z (norm_eq_zero.mp h0)
  linarith

theorem reverse_schurCohnStep_of_abs_lt {u : ℝ[X]} (hu : u ≠ 0)
    (hγ : |schurCohnParam u| < 1) (hn : 1 ≤ u.natDegree) :
    (schurCohnStep u).reverse = u.reverse - C (schurCohnParam u) * u := by
  have hd := natDegree_schurCohnStep_of_abs_lt hu hγ
  have hm : reflect (1 + (u.natDegree - 1)) (X * schurCohnStep u) =
      reflect 1 X * reflect (u.natDegree - 1) (schurCohnStep u) :=
    reflect_mul X (schurCohnStep u) natDegree_X_le hd.le
  rw [reflect_one_X, one_mul, show 1 + (u.natDegree - 1) = u.natDegree by omega,
    X_mul_schurCohnStep u hu, reflect_sub, reflect_C_mul] at hm
  rw [Polynomial.reverse, hd, ← hm, Polynomial.reverse, reflect_reflect]

theorem reverse_schurCohnStep {u : ℝ[X]} (hu : RootsInDisc u) (hn : 1 ≤ u.natDegree) :
    (schurCohnStep u).reverse = u.reverse - C (schurCohnParam u) * u :=
  reverse_schurCohnStep_of_abs_lt hu.ne_zero (abs_schurCohnParam_lt hu hn) hn

private theorem schurCohnSeq_spec {u : ℝ[X]} (hu : RootsInDisc u) :
    ∀ j, j ≤ u.natDegree → RootsInDisc (schurCohnSeq u j) ∧ (schurCohnSeq u j).natDegree =
      u.natDegree - j := by
  intro j
  induction j with
  | zero => intro _; exact ⟨hu, by simp [schurCohnSeq]⟩
  | succ j ih =>
    intro hj
    obtain ⟨h1, h2⟩ := ih (by omega)
    have hn : 1 ≤ (schurCohnSeq u j).natDegree := by omega
    refine ⟨rootsInDisc_schurCohnStep h1 hn, ?_⟩
    rw [schurCohnSeq, natDegree_schurCohnStep h1 hn, h2]
    omega

theorem rootsInDisc_schurCohnSeq {u : ℝ[X]} (hu : RootsInDisc u) {j : ℕ} (hj : j ≤ u.natDegree) :
    RootsInDisc (schurCohnSeq u j) :=
  (schurCohnSeq_spec hu j hj).1

theorem natDegree_schurCohnSeq {u : ℝ[X]} (hu : RootsInDisc u) {j : ℕ} (hj : j ≤ u.natDegree) :
    (schurCohnSeq u j).natDegree = u.natDegree - j :=
  (schurCohnSeq_spec hu j hj).2

theorem abs_schurCohnParam_seq_lt {u : ℝ[X]} (hu : RootsInDisc u) {j : ℕ} (hj : j < u.natDegree) :
    |schurCohnParam (schurCohnSeq u j)| < 1 := by
  obtain ⟨h1, h2⟩ := schurCohnSeq_spec hu j hj.le
  exact abs_schurCohnParam_lt h1 (by omega)

theorem schurCohnParam_seq_natDegree {u : ℝ[X]} (hu : RootsInDisc u) :
    schurCohnParam (schurCohnSeq u u.natDegree) = 1 := by
  obtain ⟨h1, h2⟩ := schurCohnSeq_spec hu u.natDegree le_rfl
  rw [Nat.sub_self] at h2
  have hl : (schurCohnSeq u u.natDegree).leadingCoeff ≠ 0 := leadingCoeff_ne_zero.mpr h1.ne_zero
  have he : (schurCohnSeq u u.natDegree).leadingCoeff = (schurCohnSeq u u.natDegree).coeff 0 := by
    show (schurCohnSeq u u.natDegree).coeff (schurCohnSeq u u.natDegree).natDegree = _
    rw [h2]
  rw [schurCohnParam, he]
  exact div_self (he ▸ hl)

end BoydClean
