import GodelMonodromy.BoydClean.Reciprocal.HalisteSigns
import Mathlib.Analysis.SpecialFunctions.Complex.Arg

namespace BoydClean.Reciprocal
open Real
open scoped ComplexConjugate
noncomputable section

namespace Angular
def pt (t : ℝ) : ℂ := Complex.exp (t * Complex.I)
def factor (z : ℂ) (t l : ℝ) : ℂ :=
  pt (l / 2) * (z - pt t) / (z - pt (t + l))

@[simp] theorem pt_norm (t : ℝ) : ‖pt t‖ = 1 := Complex.norm_exp_ofReal_mul_I t
theorem pt_add (t s : ℝ) : pt (t+s) = pt t * pt s := by
  simp [pt, add_mul, Complex.exp_add]

theorem sub_ne {z : ℂ} (hz : ‖z‖ < 1) (t : ℝ) : z - pt t ≠ 0 :=
  sub_ne_zero.mpr (fun h => hz.ne (by rw [h, pt_norm]))

theorem factor_ne {z : ℂ} (hz : ‖z‖ < 1) (t l : ℝ) : factor z t l ≠ 0 :=
  div_ne_zero (mul_ne_zero (Complex.exp_ne_zero _) (sub_ne hz t)) (sub_ne hz _)

theorem factor_im {z : ℂ} (hz : ‖z‖ < 1) {l : ℝ} (hl : 0 < l) (hu : l < 2 * π)
    (t : ℝ) : (factor z t l).im < 0 := by
  let a := pt t
  let e := pt (l/2)
  have he : e * conj e = 1 := by rw [Complex.mul_conj', show ‖e‖ = 1 from pt_norm _, Complex.ofReal_one, one_pow]
  have hi : 0 < e.im := by
    unfold e pt
    rw [Complex.exp_ofReal_mul_I_im]
    exact Real.sin_pos_of_pos_of_lt_pi (by linarith) (by linarith)
  have hd : z - pt (t + l) = e * (conj e * z - e * a) := by
    rw [pt_add, show pt l = e * e by rw [show l = l / 2 + l / 2 by ring, pt_add],
      mul_sub, ← mul_assoc e (conj e), he]
    unfold a
    ring
  have hn := sub_ne hz (t + l)
  rw [hd] at hn
  have hd' := right_ne_zero_of_mul hn
  unfold factor
  rw [hd, mul_div_mul_left _ _ (left_ne_zero_of_mul hn), Complex.div_im, ← sub_div]
  apply div_neg_of_neg_of_pos _ (Complex.normSq_pos.mpr hd')
  have hs : Complex.normSq z < Complex.normSq a := by
    rw [Complex.normSq_eq_norm_sq, Complex.normSq_eq_norm_sq, show ‖a‖ = 1 from pt_norm _]
    exact pow_lt_pow_left₀ hz (norm_nonneg _) (by decide)
  change (z - a).im * _ - (z - a).re * _ < 0
  convert mul_neg_of_pos_of_neg hi (sub_neg.mpr hs) using 1
  simp only [Complex.sub_im, Complex.sub_re, Complex.mul_im, Complex.mul_re, Complex.conj_re,
    Complex.conj_im, Complex.normSq_apply]
  ring

theorem factor_div {z : ℂ} (hz : ‖z‖ < 1) (t s u : ℝ) :
    factor z t u / factor z t s = factor z (t+s) (u-s) := by
  unfold factor
  rw [show t + s + (u - s) = t + u by ring,
    show pt (u / 2) = pt ((u - s) / 2) * pt (s / 2) by rw [← pt_add]; congr 1; ring]
  have h₁ := sub_ne hz t
  have h₂ := sub_ne hz (t + u)
  have h₃ := sub_ne hz (t + s)
  have h₄ : pt (s / 2) ≠ 0 := Complex.exp_ne_zero _
  field_simp

def phase (z : ℂ) (t s : ℝ) : ℝ := -(factor z t s).arg

theorem phase_mem {z : ℂ} (hz : ‖z‖ < 1) (t : ℝ) {s : ℝ}
    (hs : s ∈ Set.Ico 0 (2 * π)) : phase z t s ∈ Set.Ico 0 π := by
  refine ⟨neg_nonneg.mpr ?_, by unfold phase; linarith [Complex.neg_pi_lt_arg (factor z t s)]⟩
  rcases hs.1.eq_or_lt with h | h
  · subst s
    simp [factor, pt]
  · exact (Complex.arg_neg_iff.mpr (factor_im hz h hs.2 t)).le

theorem phase_diff {z : ℂ} (hz : ‖z‖ < 1) (t : ℝ) {s u : ℝ}
    (hs : s ∈ Set.Ico 0 (2 * π)) (hu : u ∈ Set.Ico 0 (2 * π)) :
    phase z t u - phase z t s = -(factor z (t+s) (u-s)).arg := by
  obtain ⟨h₁, h₂⟩ := phase_mem hz t hs
  obtain ⟨h₃, h₄⟩ := phase_mem hz t hu
  unfold phase at *
  rw [← factor_div hz, ← Complex.arg_coe_angle_toReal_eq_arg (factor z t u / factor z t s),
    Complex.arg_div_coe_angle (factor_ne hz _ _) (factor_ne hz _ _), ← Real.Angle.coe_sub,
    Real.Angle.toReal_coe_eq_self_iff_mem_Ioc.mpr (by constructor <;> linarith)]
  ring

theorem phase_strict {z : ℂ} (hz : ‖z‖ < 1) (t : ℝ) :
    StrictMonoOn (phase z t) (Set.Ico 0 (2 * π)) := by
  intro s hs u hu h
  apply sub_pos.mp
  rw [phase_diff hz t hs hu]
  exact neg_pos.mpr (Complex.arg_neg_iff.mpr (factor_im hz (sub_pos.mpr h)
    (by linarith [hu.2, hs.1]) _))


theorem span_le {ι : Type*} (a b : ι → ℝ) (ha : ∀ i, 0 ≤ a i)
    (hp : ∀ i, a i < b i) (hd : ∀ i j, i ≠ j → b i < a j ∨ b j < a i)
    (s : Finset ι) (u : ℝ) (hu : 0 ≤ u) (hb : ∀ i ∈ s, b i ≤ u) :
    ∑ i ∈ s, (b i - a i) ≤ u := by
  classical
  induction s using Finset.strongInductionOn generalizing u with
  | _ s ih =>
    rcases s.eq_empty_or_nonempty with h | h
    · simpa [h]
    obtain ⟨i, hi, hmax⟩ := s.exists_max_image b h
    have hh := ih (s.erase i) (Finset.erase_ssubset hi) (a i) (ha i) (by
      intro j hj
      obtain ⟨hne, hj'⟩ := Finset.mem_erase.mp hj
      rcases hd j i hne with hji | hij
      · exact hji.le
      · exact False.elim ((hij.trans (hp j)).not_ge (hmax j hj')))
    rw [← Finset.add_sum_erase _ _ hi]
    linarith [hb i hi]

theorem lift_arcs {n : ℕ} (hn : 1 ≤ n) (t l : Fin n → ℝ)
    (hl : ∀ i, 0 < l i) (hs : ∑ i, l i < 2 * π)
    (hd : Pairwise (fun i j => Disjoint (arc (t i) (l i)) (arc (t j) (l j)))) :
    ∃ (c : ℝ) (s : Fin n → ℝ), (∀ i, pt (c + s i) = pt (t i)) ∧
      (∀ i, 0 ≤ s i) ∧ (∀ i, s i + l i < 2 * π) ∧
      (∀ i j, i ≠ j → s i + l i < s j ∨ s j + l j < s i) := by
  let k : Fin n := ⟨0, hn⟩
  let c := t k
  let s (i : Fin n) := t i - toIcoDiv Real.two_pi_pos c (t i) • (2 * π) - c
  have sm (i : Fin n) : s i ∈ Set.Ico 0 (2 * π) := by
    obtain ⟨h₁, h₂⟩ := sub_toIcoDiv_zsmul_mem_Ico Real.two_pi_pos c (t i)
    unfold s
    constructor <;> linarith
  have hp (i : Fin n) : pt (c + s i) = pt (t i) := by
    unfold s pt
    rw [add_sub_cancel, Complex.ofReal_sub, Complex.ofReal_zsmul, Complex.ofReal_mul,
      Complex.ofReal_ofNat, Complex.exp_mul_I_periodic.sub_zsmul_eq]
  have hm (i : Fin n) {x : ℝ} (h : x ∈ Set.Icc (s i) (s i + l i)) :
      pt (c + x) ∈ arc (t i) (l i) := by
    refine ⟨t i + (x - s i), ⟨by linarith [h.1], by linarith [h.2]⟩, ?_⟩
    change pt _ = pt _
    rw [show c + x = (c + s i) + (x - s i) by ring, pt_add, hp, ← pt_add]
  refine ⟨c, s, hp, fun i => (sm i).1, ?_, ?_⟩
  · intro i
    by_cases h : i = k
    · subst i
      have hk : s k = 0 := by
        simp [s, c]
      rw [hk, zero_add]
      exact lt_of_le_of_lt (Finset.single_le_sum (f := l) (fun i _ => (hl i).le)
        (Finset.mem_univ k)) hs
    by_contra! hle
    apply Set.disjoint_left.mp (hd h) (hm i ⟨(sm i).2.le, hle⟩)
    have hpt : pt (2 * π) = 1 := by simp [pt, Complex.exp_two_pi_mul_I]
    rw [pt_add, hpt, mul_one]
    exact ⟨t k, ⟨le_rfl, by linarith [hl k]⟩, rfl⟩
  · intro i j h
    by_contra! hbad
    have hh : max (s i) (s j) ≤ s i + l i := max_le (by linarith [hl i]) hbad.1
    have hh' : max (s i) (s j) ≤ s j + l j := max_le hbad.2 (by linarith [hl j])
    exact Set.disjoint_left.mp (hd h) (hm i ⟨le_max_left _ _, hh⟩)
      (hm j ⟨le_max_right _ _, hh'⟩)


theorem arg_prod_neg {ι : Type*} (f : ι → ℂ) (hf : ∀ i, f i ≠ 0)
    (hg : ∀ i, (f i).arg < 0) (s : Finset ι) (h : -π < ∑ i ∈ s, (f i).arg) :
    (∏ i ∈ s, f i).arg = ∑ i ∈ s, (f i).arg := by
  classical
  induction s using Finset.induction_on with
  | empty => simp
  | @insert a s ha ih =>
    rw [Finset.sum_insert ha] at h
    have hu : ∑ i ∈ s, (f i).arg ≤ 0 := Finset.sum_nonpos fun i _ => (hg i).le
    have hi := ih (by linarith [hg a])
    rw [Finset.prod_insert ha, Finset.sum_insert ha, Complex.arg_mul (hf a)
      (Finset.prod_ne_zero_iff.mpr (fun i _ => hf i)) (by
        rw [hi]
        exact ⟨h, by linarith [hg a, Real.pi_pos]⟩), hi]

end Angular
open Angular

/-- Each endpoint factor has negative argument in the disk. Its absolute
argument is the increase of a single strictly increasing phase on the lifted
arc. Disjointness bounds the sum of all the increases strictly below π. -/
theorem endpointRatio_interior {n : ℕ} (hn : 1 ≤ n) (t l : Fin n → ℝ)
    (hl : ∀ i, 0 < l i) (hs : ∑ i, l i < 2 * π)
    (hd : Pairwise (fun i j => Disjoint (arc (t i) (l i)) (arc (t j) (l j)))) :
    ∀ z : ℂ, ‖z‖ < 1 → (endpointRatio t l z).im < 0 := by
  intro z hz
  obtain ⟨c, s, hp, h0, h1, hdis⟩ := lift_arcs hn t l hl hs hd
  let a (i : Fin n) := phase z c (s i)
  let b (i : Fin n) := phase z c (s i + l i)
  have hsa (i : Fin n) : s i ∈ Set.Ico 0 (2 * π) := ⟨h0 i, by linarith [h1 i, hl i]⟩
  have hsb (i : Fin n) : s i + l i ∈ Set.Ico 0 (2 * π) :=
    ⟨add_nonneg (h0 i) (hl i).le, h1 i⟩
  have ha (i : Fin n) : 0 ≤ a i := (phase_mem hz c (hsa i)).1
  have hb (i : Fin n) : b i < π := (phase_mem hz c (hsb i)).2
  have hab (i : Fin n) : a i < b i :=
    phase_strict hz c (hsa i) (hsb i) (lt_add_of_pos_right _ (hl i))
  have hd' (i j : Fin n) (h : i ≠ j) : b i < a j ∨ b j < a i := by
    rcases hdis i j h with h | h
    · exact .inl (phase_strict hz c (hsb i) (hsa j) h)
    · exact .inr (phase_strict hz c (hsb j) (hsa i) h)
  let f (i : Fin n) := factor z (t i) (l i)
  have harg (i : Fin n) : b i - a i = -(f i).arg := by
    unfold b a f
    rw [phase_diff hz c (hsa i) (hsb i), add_sub_cancel_left]
    unfold factor
    rw [pt_add (c + s i), hp, ← pt_add]
  have hneg (i : Fin n) : (f i).arg < 0 := by linarith [hab i, harg i]
  let : Nonempty (Fin n) := ⟨⟨0, hn⟩⟩
  obtain ⟨i, _, hi⟩ := Finset.univ.exists_max_image b Finset.univ_nonempty
  have hsum := (span_le a b ha hab hd' Finset.univ (b i) ((ha i).trans (hab i).le) hi).trans_lt (hb i)
  simp_rw [harg, Finset.sum_neg_distrib] at hsum
  have he : endpointRatio t l z = ∏ i, f i := endpointRatio_prod t l z
  rw [he, ← Complex.arg_neg_iff, arg_prod_neg f (fun i => factor_ne hz _ _) hneg _ (by linarith)]
  exact Finset.sum_neg (fun i _ => hneg i) Finset.univ_nonempty

#print axioms endpointRatio_interior
end
end BoydClean.Reciprocal
