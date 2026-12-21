import Boyd.Wedge.Interfaces
import Boyd.Wedge.InequalityFour
import Boyd.Wedge.Nonvanishing
import Boyd.Wedge.RadialCaps

open AnalyticTools CertCheck

namespace BoydClean.Below

open Finset
open scoped BigOperators Polynomial

noncomputable section

private theorem beta_norm (P : ℤ[X]) (a : ℂ) : ‖beta P a‖ = ‖a‖ ^ m P := by
  rcases sign_cases P with h | h <;> simp [beta, h, norm_pow]

private theorem rootAvg_mono {P : ℤ[X]} {t : Multiset ℂ} {f g : ℂ → ℝ}
    (h : ∀ a ∈ t, f a ≤ g a) : rootAvg P t f ≤ rootAvg P t g :=
  div_le_div_of_nonneg_right (Multiset.sum_map_le_sum_map _ _ h) (Nat.cast_nonneg _)

private theorem rootAvg_affine (P : ℤ[X]) (t : Multiset ℂ)
    (A B : ℝ) (f : ℂ → ℝ) :
    rootAvg P t (fun a => A + B * f a) =
      (t.card / d P : ℝ) * A + B * rootAvg P t f := by
  rw [rootAvg, rootAvg, Multiset.sum_map_add, Multiset.sum_map_mul_left]
  simp only [Multiset.map_const', Multiset.sum_replicate, nsmul_eq_mul]
  ring

private theorem rootAvg_sub (P : ℤ[X]) (t : Multiset ℂ)
    (f g : ℂ → ℝ) (κ : ℝ) :
    rootAvg P t (fun a => f a - κ * g a) =
      rootAvg P t f - κ * rootAvg P t g := by
  simp only [rootAvg, Multiset.sum_map_sub, Multiset.sum_map_mul_left]
  ring

private theorem rootAvg_split {P : ℤ[X]} (hc : NoCircleRoot P) (f : ℂ → ℝ) :
    rootAvg P (rts P) f = rootAvg P (insideRoots P) f + rootAvg P (outsideRoots P) f := by
  conv_lhs => rw [rts_eq_inside_add_outside hc]
  simp only [rootAvg, Multiset.map_add, Multiset.sum_add, add_div]

theorem rootAvg_depth_eq_logMahler {P : ℤ[X]} (hP : NonReciprocalUnit P) :
    rootAvg P (insideRoots P) (depth P) = logMahler P := by
  have hd := d_pos hP
  have hpos : ∀ x ∈ (insideRoots P).map (fun b => ‖b‖), 0 < x := by
    intro x hx
    obtain ⟨a, ha, rfl⟩ := Multiset.mem_map.mp hx
    exact norm_pos_iff.mpr (root_ne_zero hP.unit.ne_zero (Multiset.mem_of_mem_filter ha))
  have hlogs := sum_log_eq_log_prod _ hpos
  rw [prod_norm_insideRoots hP.admissible.monic hP.unit hP.toCircleFreeUnit.noCircle,
    Real.log_exp] at hlogs
  simp only [Multiset.map_map, Function.comp_def] at hlogs
  change ((insideRoots P).map (fun a => -(d P * Real.log ‖a‖))).sum / d P = _
  simp only [← neg_mul, Multiset.sum_map_mul_left, hlogs]
  field_simp [hd.ne'] <;> ring

theorem rootAvg_height_eq_logMahler {P : ℤ[X]} (hP : Admissible P) :
    rootAvg P (outsideRoots P) (height P) = logMahler P := by
  have hd : (0 : ℝ) < d P := by exact_mod_cast hP.natDegree_pos
  change ((outsideRoots P).map (fun a => d P * Real.log ‖a‖)).sum / d P = _
  rw [Multiset.sum_map_mul_left, ← logMahler]
  field_simp [hd.ne'] <;> ring

private theorem u_pos {P : ℤ[X]} (hP : NonReciprocalUnit P) : 0 < u P := by
  have hm : (0 : ℝ) < m P := by exact_mod_cast hP.one_le_firstIndex
  have hd := d_pos hP
  exact div_pos hm hd

theorem index_interval {P : ℤ[X]} (hP : NonReciprocalUnit P) :
    u P ≤ s P ∧ s P ≤ 1 - u P := by
  have hd := d_pos hP
  obtain ⟨hi, ho⟩ := index_bound hP
  have hk := kIn_le hP.admissible.monic
  have hi' : (m P : ℝ) ≤ kIn P := by exact_mod_cast hi
  have ho' : (m P : ℝ) ≤ ((P.natDegree - kIn P : ℕ) : ℝ) := by exact_mod_cast ho
  rw [Nat.cast_sub hk] at ho'
  constructor
  · exact div_le_div_of_nonneg_right hi' hd.le
  · apply (div_le_iff₀ hd).mpr
    rw [sub_mul, one_mul, u, div_mul_cancel₀ _ hd.ne']
    linarith

private theorem height_range {P : ℤ[X]} (hP : NonReciprocalUnit P) (hr : SmallHouse P)
    {a : ℂ} (ha : a ∈ outsideRoots P) : 0 < height P a ∧ height P a ≤ C := by
  have hd := d_pos hP
  have ha1 : 1 < ‖a‖ := (Multiset.mem_filter.mp ha).2
  have hlog := (Real.log_le_iff_le_exp (one_pos.trans ha1)).mpr
    (hr a (Multiset.mem_of_mem_filter ha))
  exact ⟨mul_pos hd (Real.log_pos ha1), by
    rw [height, mul_comm]
    exact (le_div_iff₀ hd).mp hlog⟩

private theorem powered_inside {P : ℤ[X]} (hP : NonReciprocalUnit P) {a : ℂ}
    (ha : a ∈ insideRoots P) :
    0 < depth P a ∧ ‖beta P a‖ = Real.exp (-(u P * depth P a)) := by
  have hd := d_pos hP
  have ha0 := norm_pos_iff.mpr (root_ne_zero hP.unit.ne_zero (Multiset.mem_of_mem_filter ha))
  have ha1 : ‖a‖ < 1 := (Multiset.mem_filter.mp ha).2
  refine ⟨neg_pos.mpr (mul_neg_of_pos_of_neg hd (Real.log_neg ha0 ha1)), ?_⟩
  rw [beta_norm, ← Real.exp_log ha0, ← Real.exp_nat_mul]
  congr 1
  unfold u depth
  field_simp
  <;> ring

private theorem powered_outside {P : ℤ[X]} (hP : Admissible P) {a : ℂ}
    (ha : a ∈ outsideRoots P) : ‖beta P a‖ = Real.exp (u P * height P a) := by
  have hd : (0 : ℝ) < d P := by exact_mod_cast hP.natDegree_pos
  have ha0 : 0 < ‖a‖ := one_pos.trans (Multiset.mem_filter.mp ha).2
  rw [beta_norm, ← Real.exp_log ha0, ← Real.exp_nat_mul]
  congr 1
  unfold u height
  field_simp

theorem root_average_bound {P : ℤ[X]} (hP : NonReciprocalUnit P) (hr : SmallHouse P)
    {r : Row} (hu : r.Admits (u P)) (cert : RowCertificates r) :
    rootAvg P (rts P) (fun a => r.V (beta P a)) -
      r.kappa (u P) *
        (rootAvg P (insideRoots P) (fun a => fIn r.width r.tilt (depth P a) (u P)) +
          rootAvg P (outsideRoots P) (fun a => fOut r.width r.tilt (height P a))) ≤
      s P * r.A (u P) + (1 - s P) * r.outBase (u P) + r.xPrice (u P) * logMahler P := by
  have hd := d_pos hP
  have hc := hP.toCircleFreeUnit.noCircle
  have hne := row_nonvanishing hP hr hu cert.factors
  have hi := rootAvg_mono (P := P) (t := insideRoots P) (fun a ha =>
    let ⟨ha0, haR⟩ := powered_inside hP ha
    row_inside_cap hu.1 ha0 cert (by simpa [neg_mul] using haR)
      (hne a (Multiset.mem_of_mem_filter ha)))
  have ho := rootAvg_mono (P := P) (t := outsideRoots P) (fun a ha =>
    let ⟨ha0, haC⟩ := height_range hP hr ha
    row_outside_cap hu.1 ha0 haC cert (powered_outside hP.admissible ha)
      (hne a (Multiset.mem_of_mem_filter ha)))
  rw [rootAvg_sub, rootAvg_affine, rootAvg_depth_eq_logMahler hP] at hi
  rw [rootAvg_sub, rootAvg_affine, rootAvg_height_eq_logMahler hP.admissible] at ho
  have hoCard : ((outsideRoots P).card : ℝ) / d P = 1 - s P := by
    rw [card_outsideRoots hP.admissible.monic hc, Nat.cast_sub (kIn_le hP.admissible.monic),
      sub_div, div_self hd.ne', s]
  rw [hoCard] at ho
  change s P * r.A (u P) + (r.b : ℝ) * logMahler P ≥ _ at hi
  rw [rootAvg_split hc]
  unfold Row.xPrice
  linarith only [hi, ho, mul_add (r.kappa (u P))]

private theorem logMahler_le_cap {P : ℤ[X]} (hP : NonReciprocalUnit P) (hr : SmallHouse P) :
    logMahler P ≤ C * (1 - s P) := by
  have hd := d_pos hP
  have h := logMahler_le_mul_log_house hP.admissible
  have hh : Real.log (house P) ≤ C / d P :=
    (Real.log_le_iff_le_exp (house_pos hP.admissible)).mpr
      (house_le (Real.exp_pos (C / d P)).le hr)
  have hk : (kIn P : ℝ) ≤ d P := by exact_mod_cast kIn_le hP.admissible.monic
  calc
    _ ≤ _ := h
    _ ≤ (d P - kIn P) * (C / d P) := mul_le_mul_of_nonneg_left hh (sub_nonneg.mpr hk)
    _ = _ := by unfold s; field_simp [hd.ne'] <;> ring

private theorem moment_completion {P : ℤ[X]} (hP : NonReciprocalUnit P)
    {r : Row} (hu : r.InClosed (u P)) (cert : ScalarCertificates r) :
    K (u P) * (moment P 1 - r.p * K (u P) *
      ∑ j ∈ Icc 1 r.N, r.modeWeight (u P) j * moment P j ^ 2) ≤
    K (u P) * r.ell (u P) *
      (moment P 1 + (∑ j ∈ Icc 2 r.N, r.gamma j * moment P j) + r.cost (u P)) := by
  let t := u P
  have ht := u_pos hP
  have hK : 0 < K t := div_pos (mul_pos (by norm_num)
    (Real.sinh_pos_iff.mpr (mul_pos C_pos ht))) ht
  have hp : 0 < r.p := by
    have : 0 < (r.head : ℝ) := (by norm_num : (0 : ℝ) < 1 / 8).trans cert.head.head_gt
    unfold Row.p
    positivity
  have hell := cert.ell_pos hu
  have hg : 0 < r.g0 t := div_pos (mul_pos hp hK) hell
  have hW : 0 < r.W t := spectralWeight_pos cert.spectral
  have hmode (j : ℕ) (hj : 0 < j) : 0 < r.modeWeight t j := by
    have hj' : (0 : ℝ) < j := by exact_mod_cast hj
    have hWj : 0 < r.W ((j : ℝ) * t) := spectralWeight_pos cert.spectral
    unfold Row.modeWeight
    positivity
  have hmode1 : r.modeWeight t 1 = 1 := by
    simp [Row.modeWeight, hW.ne']
  have hset : Icc 1 r.N = insert 1 (Icc 2 r.N) := by
    have hN : 1 ≤ r.N := by unfold Row.N; omega
    ext j
    simp only [mem_Icc, mem_insert]
    omega
  have h1 : moment P 1 - r.p * K t * moment P 1 ^ 2 ≤
      r.ell t * moment P 1 + r.p * K t * (r.anchor : ℝ) ^ 2 := by
    unfold Row.ell
    nlinarith only [mul_nonneg (mul_pos hp hK).le (sq_nonneg (moment P 1 - r.anchor))]
  have hhigher : (∑ j ∈ Icc 2 r.N, -(r.g0 t * r.modeWeight t j) * moment P j ^ 2) ≤
      ∑ j ∈ Icc 2 r.N, (r.gamma j * moment P j +
        r.gamma j ^ 2 / (4 * r.g0 t * r.modeWeight t j)) := by
    apply Finset.sum_le_sum
    intro j hj
    have hj' : 0 < j := by have := (mem_Icc.mp hj).1; omega
    let a := r.g0 t * r.modeWeight t j
    have ha : 0 < a := mul_pos hg (hmode j hj')
    rw [mul_assoc (4 : ℝ) (r.g0 t) (r.modeWeight t j)]
    change -a * moment P j ^ 2 ≤ r.gamma j * moment P j + r.gamma j ^ 2 / (4 * a)
    apply (mul_le_mul_iff_right₀ (show 0 < 4 * a by positivity)).mp
    rw [mul_add, mul_div_cancel₀ _ (by positivity : 4 * a ≠ 0)]
    nlinarith only [sq_nonneg (2 * a * moment P j + r.gamma j)]
  have he : r.ell t * r.g0 t = r.p * K t := by
    rw [Row.g0, mul_div_cancel₀ _ hell.ne']
  have hh := mul_le_mul_of_nonneg_left hhigher (show 0 ≤ r.ell t from hell.le)
  rw [Finset.sum_add_distrib] at hh
  have hsum : (∑ j ∈ Icc 2 r.N, -(r.g0 t * r.modeWeight t j) * moment P j ^ 2) =
      -r.g0 t * ∑ j ∈ Icc 2 r.N, r.modeWeight t j * moment P j ^ 2 := by
    rw [Finset.mul_sum]
    exact Finset.sum_congr rfl fun j _ => by ring
  rw [hsum] at hh
  change K t * _ ≤ K t * r.ell t * _
  rw [mul_assoc (K t)]
  apply (mul_le_mul_iff_right₀ hK).mpr
  have hh' : -(r.p * K t * ∑ j ∈ Icc 2 r.N, r.modeWeight t j * moment P j ^ 2) ≤
      r.ell t * ((∑ j ∈ Icc 2 r.N, r.gamma j * moment P j) +
        ∑ j ∈ Icc 2 r.N, r.gamma j ^ 2 / (4 * r.g0 t * r.modeWeight t j)) := by
    convert hh using 1
    rw [← mul_assoc, mul_neg, he]
    ring
  change moment P 1 - r.p * K t * (∑ j ∈ Icc 1 r.N, r.modeWeight t j * moment P j ^ 2) ≤
    r.ell t * (moment P 1 + (∑ j ∈ Icc 2 r.N, r.gamma j * moment P j) + r.cost t)
  rw [hset, sum_insert (by simp), hmode1, one_mul, Row.cost]
  nlinarith only [h1, hh', he,
    congrArg (fun x : ℝ => x * (r.anchor : ℝ) ^ 2) he]

theorem margin_pos_between {r : Row} {t s : ℝ}
    (h₁ : t ≤ s) (h₂ : s ≤ 1 - t)
    (hleft : 0 < r.margin t t) (hright : 0 < r.margin t (1 - t)) :
    0 < r.margin t s := by
  rcases eq_or_lt_of_le (h₁.trans h₂) with he | hne
  · rwa [le_antisymm (h₂.trans_eq he.symm) h₁]
  · let weight := (s - t) / (1 - t - t)
    have hd : 0 < 1 - t - t := sub_pos.mpr hne
    have hw0 : 0 ≤ weight := div_nonneg (sub_nonneg.mpr h₁) hd.le
    have hw1 : weight ≤ 1 := (div_le_one hd).mpr (sub_le_sub_right h₂ t)
    have hweights : s = (1 - weight) * t + weight * (1 - t) := by
      dsimp [weight]
      field_simp [hd.ne']
      <;> ring
    have hm : r.margin t s = (1 - weight) * r.margin t t + weight * r.margin t (1 - t) := by
      conv_lhs => rw [hweights]
      unfold Row.margin Row.affineValue
      ring
    rw [hm]
    rcases hw0.lt_or_eq with hpos | hzero
    · exact add_pos_of_nonneg_of_pos (mul_nonneg (sub_nonneg.mpr hw1) hleft.le)
        (mul_pos hpos hright)
    · simpa [← hzero] using hleft

theorem house_pow_gt_of_row
    {P : ℤ[X]} (hP : NonReciprocalUnit P)
    {r : Row} (hu : r.Admits (u P)) (cert : RowCertificates r) :
    Real.exp C < house P ^ P.natDegree := by
  by_contra! hsmall
  have hd := d_pos hP

  have hr : SmallHouse P := by
    intro a ha
    by_contra! h
    have hp := pow_lt_pow_left₀ h (Real.exp_pos (C / d P)).le hP.admissible.natDegree_pos.ne'
    rw [rho, ← Real.exp_nat_mul, mul_div_cancel₀ _ hd.ne'] at hp
    exact hp.not_ge ((pow_le_pow_left₀ (norm_nonneg _) (norm_le_house ha) _).trans hsmall)
  let t := u P
  let x := logMahler P
  let kin := rootAvg P (insideRoots P) (fun a => fIn r.width r.tilt (depth P a) t)
  let kout := rootAvg P (outsideRoots P) (fun a => fOut r.width r.tilt (height P a))
  have hK : 0 < K t := div_pos (mul_pos (by norm_num)
    (Real.sinh_pos_iff.mpr (mul_pos C_pos (u_pos hP)))) (u_pos hP)
  have hmul := mul_pos hK (cert.scalar.ell_pos hu.1)

  have e4 := inequality_four hP hr hu.1 cert.scalar.spectral cert.scalar.head
    (weighted_bound hP hr cert.scalar.spectral)

  have hcomp := moment_completion hP hu.1 cert.scalar
  have hlogs := row_log_average hP cert.scalar.weights_pos
    (row_nonvanishing hP hr hu cert.factors)

  have havg := root_average_bound hP hr hu cert
  have hx := mul_le_mul_of_nonneg_left (logMahler_le_cap hP hr) (cert.scalar.x_price_pos hu.1).le
  have hU : 0 < (r.upper : ℝ) := (u_pos hP).trans_le hu.1.2
  have he : (1 - s P) * r.outBase t + r.xPrice t * (C * (1 - s P)) =
      (1 - s P) * r.outAtCap t := by
    unfold Row.outBase Row.xPrice Row.outAtCap Row.outLogPrice
    field_simp [C_pos.ne', hU.ne']
    <;> ring
  have hvalue : rootAvg P (rts P) (fun a => r.V (beta P a)) -
      r.kappa t * (kin + kout) + r.cost t ≤ r.affineValue t (s P) := by
    unfold Row.affineValue
    change _ ≤ s P * r.A t + (1 - s P) * r.outAtCap t + r.cost t
    linarith only [havg, hx, he]
  have hκ : K t * r.ell t * r.kappa t = r.D t := by
    rw [Row.kappa, mul_div_cancel₀ _ hmul.ne']
  let avg := rootAvg P (rts P) (fun a => r.V (beta P a))
  let scale := K t * r.ell t
  have hbudget : Real.exp (v t) ≤ 2 * Real.sinh C + r.D t * (2 * C + (r.tilt : ℝ) / 2) +
      scale * r.affineValue t (s P) := calc
    _ ≤ 2 * Real.sinh C + r.D t * (2 * C + (r.tilt : ℝ) / 2 - kin - kout) +
        K t * (moment P 1 - r.p * K t *
          ∑ j ∈ Icc 1 r.N, r.modeWeight t j * moment P j ^ 2) := e4
    _ ≤ 2 * Real.sinh C + r.D t * (2 * C + (r.tilt : ℝ) / 2 - kin - kout) +
        scale * (avg + r.cost t) := add_le_add (le_refl _) (hcomp.trans
          (mul_le_mul_of_nonneg_left (add_le_add hlogs (le_refl _)) hmul.le))
    _ = 2 * Real.sinh C + r.D t * (2 * C + (r.tilt : ℝ) / 2) +
        scale * (avg - r.kappa t * (kin + kout) + r.cost t) := by
      have hscale : scale * r.kappa t = r.D t := hκ
      linear_combination (kin + kout) * hscale
    _ ≤ _ := add_le_add (le_refl _) (mul_le_mul_of_nonneg_left hvalue hmul.le)

  have hmargin := margin_pos_between (index_interval hP).1 (index_interval hP).2
    (cert.scalar.margin_left hu.1) (cert.scalar.margin_right hu.1)
  unfold Row.margin at hmargin
  exact (not_lt_of_ge hbudget) (by linarith only [hmargin])

theorem house_pow_gt_of_cover  {rows : Fin 65 → Row} (certs : Certificates rows) {P : ℤ[X]} (hP : NonReciprocalUnit P)
    (hlo : (1 / 9 : ℝ) ≤ u P) (hhi : u P < 1 / 3) :
    Real.exp C < house P ^ P.natDegree := by
  obtain ⟨i, hi⟩ := certs.cover (u P) hlo hhi
  exact house_pow_gt_of_row hP hi (certs.row i)

end
end BoydClean.Below
