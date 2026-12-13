import GodelMonodromy.BoydClean.Basic.MahlerRadius
import GodelMonodromy.BoydClean.Basic.Roots

namespace BoydClean

open Polynomial Set

noncomputable section

def ronkin (P : ℤ[X]) (t : ℝ) : ℝ :=
  (onRadius (P.map (algebraMap ℤ ℂ)) (Real.exp t)).logMahlerMeasure

def rootTerm (t : ℝ) (a : ℂ) : ℝ := Real.log (max (Real.exp t) ‖a‖)

theorem ronkin_eq_sum {P : ℤ[X]} (hm : P.Monic) (t : ℝ) :
    ronkin P t = ((rts P).map (rootTerm t)).sum := by
  have hpos : ∀ x ∈ (rts P).map fun a => max (Real.exp t) ‖a‖, x ≠ 0 := fun x hx => by
    obtain ⟨a, _, rfl⟩ := Multiset.mem_map.mp hx
    exact (lt_max_of_lt_left (Real.exp_pos t)).ne'
  rw [ronkin, logMahlerMeasure_eq_log_MahlerMeasure, mahlerMeasure_onRadius _ (Real.exp_pos t),
    (hm.map (algebraMap ℤ ℂ)).leadingCoeff, norm_one, one_mul, Real.log_multiset_prod hpos,
    Multiset.map_map]
  rfl

theorem rootTerm_of_le {t : ℝ} {a : ℂ} (h : ‖a‖ ≤ Real.exp t) : rootTerm t a = t := by
  rw [rootTerm, max_eq_left h, Real.log_exp]

theorem rootTerm_of_ge {t : ℝ} {a : ℂ} (h : Real.exp t ≤ ‖a‖) : rootTerm t a = Real.log ‖a‖ := by
  rw [rootTerm, max_eq_right h]

theorem rootTerm_eq_max {a : ℂ} (ha : a ≠ 0) (t : ℝ) : rootTerm t a = max t (Real.log ‖a‖) := by
  have hpos : 0 < ‖a‖ := norm_pos_iff.mpr ha
  rcases le_total ‖a‖ (Real.exp t) with h | h
  · rw [rootTerm_of_le h, max_eq_left]
    rwa [Real.log_le_iff_le_exp hpos]
  · rw [rootTerm_of_ge h, max_eq_right]
    rwa [Real.le_log_iff_exp_le hpos]

theorem convexOn_rootTerm (a : ℂ) : ConvexOn ℝ univ fun t => rootTerm t a := by
  by_cases ha : a = 0
  · have e : (fun t => rootTerm t a) = id := by
      funext t
      exact rootTerm_of_le (by rw [ha, norm_zero]; exact (Real.exp_pos t).le)
    rw [e]
    exact convexOn_id convex_univ
  · have e : (fun t => rootTerm t a) = id ⊔ fun _ => Real.log ‖a‖ := by
      funext t
      exact rootTerm_eq_max ha t
    rw [e]
    exact (convexOn_id convex_univ).sup (convexOn_const _ convex_univ)

theorem convexOn_sum_rootTerm (s : Multiset ℂ) :
    ConvexOn ℝ univ fun t => (s.map (rootTerm t)).sum := by
  induction s using Multiset.induction_on with
  | empty => simpa using convexOn_const (0 : ℝ) convex_univ
  | cons a s ih =>
    simp only [Multiset.map_cons, Multiset.sum_cons]
    exact (convexOn_rootTerm a).add ih

theorem convexOn_ronkin {P : ℤ[X]} (hm : P.Monic) : ConvexOn ℝ univ (ronkin P) := by
  have e : ronkin P = fun t => ((rts P).map (rootTerm t)).sum := funext (ronkin_eq_sum hm)
  rw [e]
  exact convexOn_sum_rootTerm _

theorem sum_map_filter_eq (s : Multiset ℂ) (p : ℂ → Prop) [DecidablePred p] (f : ℂ → ℝ) :
    ((s.filter p).map f).sum = (s.map fun a => if p a then f a else 0).sum := by
  induction s using Multiset.induction_on with
  | empty => simp
  | cons x s ih =>
    by_cases h : p x
    · rw [Multiset.filter_cons_of_pos _ h, Multiset.map_cons, Multiset.sum_cons, ih,
        Multiset.map_cons, Multiset.sum_cons, ite_eq_left h]
    · rw [Multiset.filter_cons_of_neg _ h, ih, Multiset.map_cons, Multiset.sum_cons,
        ite_eq_right h, zero_add]

theorem ronkin_sub {P : ℤ[X]} (hm : P.Monic) {t₁ t₂ : ℝ} (h₁₂ : t₁ ≤ t₂)
    (hgap : ∀ a ∈ rts P, ‖a‖ ≤ Real.exp t₁ ∨ Real.exp t₂ ≤ ‖a‖) :
    ronkin P t₂ - ronkin P t₁ =
      Multiset.card ((rts P).filter fun a => ‖a‖ ≤ Real.exp t₁) * (t₂ - t₁) := by
  have he : Real.exp t₁ ≤ Real.exp t₂ := Real.exp_le_exp.mpr h₁₂
  rw [ronkin_eq_sum hm, ronkin_eq_sum hm, ← Multiset.sum_map_sub]
  have hterm : ∀ a ∈ rts P, rootTerm t₂ a - rootTerm t₁ a =
      if ‖a‖ ≤ Real.exp t₁ then t₂ - t₁ else 0 := by
    intro a ha
    by_cases h : ‖a‖ ≤ Real.exp t₁
    · rw [ite_eq_left h, rootTerm_of_le h, rootTerm_of_le (le_trans h he)]
    · have h2 := (hgap a ha).resolve_left h
      rw [ite_eq_right h, rootTerm_of_ge h2, rootTerm_of_ge (not_le.mp h).le, sub_self]
  rw [Multiset.map_congr rfl hterm, ← sum_map_filter_eq, Multiset.map_const',
    Multiset.sum_replicate, nsmul_eq_mul]

theorem ronkin_zero {P : ℤ[X]} (hm : P.Monic) : ronkin P 0 = logMahler P := by
  rw [ronkin_eq_sum hm, logMahler, sum_map_filter_eq]
  apply congrArg
  apply Multiset.map_congr rfl
  intro a _
  by_cases h : 1 < ‖a‖
  · rw [ite_eq_left h, rootTerm_of_ge (by rw [Real.exp_zero]; exact h.le)]
  · rw [ite_eq_right h, rootTerm_of_le (by rw [Real.exp_zero]; exact not_lt.mp h)]

theorem ronkin_of_roots_le {P : ℤ[X]} (hm : P.Monic) {t : ℝ}
    (h : ∀ a ∈ rts P, ‖a‖ ≤ Real.exp t) : ronkin P t = P.natDegree * t := by
  rw [ronkin_eq_sum hm, Multiset.map_congr rfl fun a ha => rootTerm_of_le (h a ha),
    Multiset.map_const', Multiset.sum_replicate, nsmul_eq_mul, card_rts hm]

theorem exists_ronkin_eq_left_of_zero {P : ℤ[X]} (hm : P.Monic) :
    ∃ ε > 0, ∀ t, -ε ≤ t → t ≤ 0 → ronkin P t = logMahler P + kIn P * t := by
  obtain ⟨m, hm0, hm1, hmax⟩ : ∃ m : ℝ, 0 < m ∧ m < 1 ∧ ∀ a ∈ insideRoots P, ‖a‖ ≤ m := by
    by_cases hne : (insideRoots P).toFinset.Nonempty
    · obtain ⟨b, hb, hbmax⟩ := (insideRoots P).toFinset.exists_max_image (fun a => ‖a‖) hne
      have hb1 : ‖b‖ < 1 := (Multiset.mem_filter.mp (Multiset.mem_toFinset.mp hb)).2
      refine ⟨(1 + ‖b‖) / 2, by positivity, by linarith, fun a ha => ?_⟩
      have := hbmax a (Multiset.mem_toFinset.mpr ha)
      linarith [norm_nonneg b]
    · refine ⟨1 / 2, by norm_num, by norm_num, fun a ha => ?_⟩
      exact absurd ⟨a, Multiset.mem_toFinset.mpr ha⟩ hne
  refine ⟨-Real.log m, neg_pos.mpr (Real.log_neg hm0 hm1), fun t ht ht0 => ?_⟩
  have hmt : m ≤ Real.exp t := by
    rw [neg_neg] at ht
    calc m = Real.exp (Real.log m) := (Real.exp_log hm0).symm
      _ ≤ Real.exp t := Real.exp_le_exp.mpr ht
  have hgap : ∀ a ∈ rts P, ‖a‖ ≤ Real.exp t ∨ Real.exp 0 ≤ ‖a‖ := by
    intro a ha
    by_cases h : ‖a‖ < 1
    · exact Or.inl (le_trans (hmax a (Multiset.mem_filter.mpr ⟨ha, h⟩)) hmt)
    · exact Or.inr (by rw [Real.exp_zero]; exact not_lt.mp h)
  rcases ht0.lt_or_eq with htn | rfl
  · have hs := ronkin_sub hm ht0 hgap
    have hk : Multiset.card ((rts P).filter fun a => ‖a‖ ≤ Real.exp t) = kIn P := by
      rw [kIn]
      congr 1
      apply Multiset.filter_congr
      intro a ha
      exact ⟨fun h => lt_of_le_of_lt h (Real.exp_lt_one_iff.mpr htn),
        fun h => le_trans (hmax a (Multiset.mem_filter.mpr ⟨ha, h⟩)) hmt⟩
    rw [hk, ronkin_zero hm] at hs
    linarith
  · rw [ronkin_zero hm, mul_zero, add_zero]

theorem ronkin_of_log_house_le {P : ℤ[X]} (hP : Admissible P) {t : ℝ}
    (ht : Real.log (house P) ≤ t) : ronkin P t = P.natDegree * t := by
  refine ronkin_of_roots_le hP.monic fun a ha => le_trans (norm_le_house ha) ?_
  rw [← Real.exp_log (house_pos hP)]
  exact Real.exp_le_exp.mpr ht

theorem ronkin_value_slope_kink {P : ℤ[X]} (hP : Admissible P) :
    ConvexOn ℝ univ (ronkin P) ∧ ronkin P 0 = logMahler P ∧
      (∃ ε > 0, ∀ t, -ε ≤ t → t ≤ 0 → ronkin P t = logMahler P + kIn P * t) ∧
        ∀ t, Real.log (house P) ≤ t → ronkin P t = P.natDegree * t :=
  ⟨convexOn_ronkin hP.monic, ronkin_zero hP.monic, exists_ronkin_eq_left_of_zero hP.monic,
    fun _ ht => ronkin_of_log_house_le hP ht⟩

theorem logMahler_le_mul_log_house_by_convexity {P : ℤ[X]} (hP : Admissible P) :
    logMahler P ≤ ((P.natDegree : ℝ) - kIn P) * Real.log (house P) := by
  obtain ⟨hconv, h0, ⟨ε, hε, hleft⟩, hright⟩ := ronkin_value_slope_kink hP
  set L := Real.log (house P)
  have hL : 0 ≤ L := Real.log_nonneg (one_le_house hP)
  rcases hL.lt_or_eq with hL | hL
  · have hslope := hconv.slope_mono_adjacent (mem_univ (-ε)) (mem_univ L) (neg_lt_zero.mpr hε)
      hL
    rw [hleft (-ε) le_rfl (neg_nonpos.mpr hε.le), hright L le_rfl, h0, sub_zero, sub_neg_eq_add,
      zero_add] at hslope
    have e : (logMahler P - (logMahler P + kIn P * -ε)) / ε = kIn P := by
      field_simp
      ring
    rw [e, le_div_iff₀ hL] at hslope
    linarith
  · have hx := hright 0 hL.symm.le
    rw [h0, mul_zero] at hx
    rw [← hL, mul_zero, hx]

end

end BoydClean
