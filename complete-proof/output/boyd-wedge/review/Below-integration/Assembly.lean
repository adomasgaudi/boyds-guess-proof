import INTERFACES
import NineUnconditional

namespace BoydClean.Below

open scoped Classical Polynomial
open Finset

noncomputable section

private theorem C_pos : 0 < C := by norm_num [BoydNine.C]

private theorem d_pos {P : ℤ[X]} (hP : NonReciprocalUnit P) : 0 < d P := by
  exact_mod_cast hP.admissible.natDegree_pos

private theorem u_pos {P : ℤ[X]} (hP : NonReciprocalUnit P) : 0 < u P := by
  have hm : 0 < (m P : ℝ) := by exact_mod_cast hP.one_le_firstIndex
  exact div_pos hm (d_pos hP)

private theorem K_pos {u : ℝ} (hu : 0 < u) : 0 < K u := by
  exact div_pos (mul_pos (by norm_num) (Real.sinh_pos_iff.mpr (mul_pos C_pos hu))) hu

theorem smythMahler : SmythMahler := by
  intro P hP hnonrec
  exact BoydClean.smythLowerBound P hP hnonrec

theorem house_at_smyth_k_endpoint (smyth : SmythMahler) {P : ℤ[X]} (hP : NonReciprocalUnit P)
    (hk : P.natDegree ≤ 3 * kIn P) : plastic ^ ((3 : ℝ) / 2) ≤ house P ^ P.natDegree := by
  have hkd : d P ≤ 3 * (kIn P : ℝ) := by exact_mod_cast hk
  have hh := one_le_house hP.admissible
  have hlogh := Real.log_nonneg hh
  have hx := logMahler_le_mul_log_house hP.admissible
  have hlogθ : Real.log plastic ≤ logMahler P := by
    simpa only [Real.log_exp] using
      Real.log_le_log plastic_pos (smyth hP.admissible hP.notReciprocal)
  have h3 : 3 * (d P - kIn P) ≤ 2 * d P := by linarith
  have key : (3 / 2 : ℝ) * Real.log plastic ≤ d P * Real.log (house P) := by
    nlinarith [mul_le_mul_of_nonneg_right h3 hlogh]
  rw [Real.rpow_def_of_pos plastic_pos, ← Real.rpow_natCast,
    Real.rpow_def_of_pos (house_pos hP.admissible)]
  exact Real.exp_le_exp.mpr (by simpa only [mul_comm] using key)

theorem house_at_smyth_endpoint (smyth : SmythMahler) {P : ℤ[X]} (hP : NonReciprocalUnit P)
    (hd : P.natDegree ≤ 3 * m P) : plastic ^ ((3 : ℝ) / 2) ≤ house P ^ P.natDegree :=
  house_at_smyth_k_endpoint smyth hP (hd.trans (Nat.mul_le_mul_left 3 (index_bound hP).1))

theorem index_interval {P : ℤ[X]} (hP : NonReciprocalUnit P) :
    u P ≤ s P ∧ s P ≤ 1 - u P := by
  have h := index_bound hP
  have h₁ : (m P : ℝ) ≤ kIn P := by exact_mod_cast h.1
  have hn : kIn P + m P ≤ P.natDegree := by
    change kIn P + firstIndex P ≤ P.natDegree
    have := kIn_le hP.monic
    omega
  have h₂ : (kIn P : ℝ) + m P ≤ d P := by exact_mod_cast hn
  refine ⟨div_le_div_of_nonneg_right h₁ (d_pos hP).le, ?_⟩
  unfold s u
  rw [le_sub_iff_add_le, ← add_div, div_le_one (d_pos hP)]
  exact h₂

private theorem smallHouse_of_pow {P : ℤ[X]} (hP : NonReciprocalUnit P)
    (h : house P ^ P.natDegree ≤ Real.exp C) : SmallHouse P := by
  intro a ha
  by_contra! hgt
  have hp := pow_lt_pow_left₀ hgt (Real.exp_pos (C / d P)).le hP.admissible.natDegree_pos.ne'
  change Real.exp (C / d P) ^ P.natDegree < ‖a‖ ^ P.natDegree at hp
  rw [← Real.exp_nat_mul, mul_div_cancel₀ _ (d_pos hP).ne'] at hp
  exact h.not_gt (hp.trans_le (pow_le_pow_left₀ (norm_nonneg _) (norm_le_house ha) _))

private theorem rootAvg_add (P : ℤ[X]) (roots : Multiset ℂ) (f g : ℂ → ℝ) :
    rootAvg P roots (fun z => f z + g z) = rootAvg P roots f + rootAvg P roots g := by
  simp only [rootAvg, Multiset.sum_map_add, add_div]

private theorem rootAvg_sub (P : ℤ[X]) (roots : Multiset ℂ) (f g : ℂ → ℝ) :
    rootAvg P roots (fun z => f z - g z) = rootAvg P roots f - rootAvg P roots g := by
  simp only [rootAvg, Multiset.sum_map_sub, sub_div]

private theorem rootAvg_mul (P : ℤ[X]) (roots : Multiset ℂ) (k : ℝ) (f : ℂ → ℝ) :
    rootAvg P roots (fun z => k * f z) = k * rootAvg P roots f := by
  simp only [rootAvg, Multiset.sum_map_mul_left, mul_div_assoc]

private theorem rootAvg_const (P : ℤ[X]) (roots : Multiset ℂ) (k : ℝ) :
    rootAvg P roots (fun _ => k) = ((roots.card : ℝ) / d P) * k := by
  simp [rootAvg, Multiset.map_const', nsmul_eq_mul, div_mul_eq_mul_div₀]

private theorem rootAvg_mono {P : ℤ[X]} {roots : Multiset ℂ} {f g : ℂ → ℝ}
    (h : ∀ a ∈ roots, f a ≤ g a) : rootAvg P roots f ≤ rootAvg P roots g := by
  apply div_le_div_of_nonneg_right _ (Nat.cast_nonneg _)
  induction roots using Multiset.induction_on with
  | empty => simp
  | cons a roots ih =>
    simp only [Multiset.map_cons, Multiset.sum_cons]
    exact add_le_add (h a (by simp)) (ih fun b hb => h b (by simp [hb]))

private theorem avg_depth {P : ℤ[X]} (hP : NonReciprocalUnit P) :
    rootAvg P (insideRoots P) (depth P) = logMahler P := by
  have hpos : ∀ x ∈ (insideRoots P).map (fun b => ‖b‖), 0 < x := by
    intro x hx
    obtain ⟨b, hb, rfl⟩ := Multiset.mem_map.mp hx
    exact norm_pos_iff.mpr (root_ne_zero hP.admissible.coeff0 (Multiset.mem_of_mem_filter hb))
  have hs := sum_log_eq_log_prod _ hpos
  rw [prod_norm_insideRoots hP.monic hP.unit hP.toCircleFreeUnit.noCircle,
    Real.log_exp] at hs
  simp only [Multiset.map_map, Function.comp_def] at hs
  have heq : depth P = fun z => (-d P) * Real.log ‖z‖ := by
    funext z
    exact (neg_mul _ _).symm
  rw [heq, rootAvg_mul, rootAvg, hs]
  field_simp [(d_pos hP).ne']

private theorem avg_height {P : ℤ[X]} (hP : NonReciprocalUnit P) :
    rootAvg P (outsideRoots P) (height P) = logMahler P := by
  change rootAvg P (outsideRoots P) (fun z => d P * Real.log ‖z‖) = logMahler P
  rw [rootAvg_mul, rootAvg, ← logMahler]
  exact mul_div_cancel₀ _ (d_pos hP).ne'

private theorem outside_mass {P : ℤ[X]} (hP : NonReciprocalUnit P) :
    ((outsideRoots P).card : ℝ) / d P = 1 - s P := by
  simp only [card_outsideRoots hP.monic hP.toCircleFreeUnit.noCircle,
    Nat.cast_sub (kIn_le hP.monic), sub_div, div_self (d_pos hP).ne', s]

theorem logMahler_le_cap {P : ℤ[X]} (hP : NonReciprocalUnit P) (hs : SmallHouse P) :
    logMahler P ≤ C * (1 - s P) := by
  have hr := house_le (Real.exp_pos (C / d P)).le hs
  have hlog := Real.log_le_log (house_pos hP.admissible) hr
  change Real.log (house P) ≤ Real.log (Real.exp (C / d P)) at hlog
  rw [Real.log_exp] at hlog
  have hk : (kIn P : ℝ) ≤ d P := by exact_mod_cast kIn_le hP.monic
  calc
    logMahler P ≤ (d P - kIn P) * Real.log (house P) :=
      logMahler_le_mul_log_house hP.admissible
    _ ≤ (d P - kIn P) * (C / d P) := mul_le_mul_of_nonneg_left hlog (sub_nonneg.mpr hk)
    _ = _ := by unfold s; field_simp [(d_pos hP).ne']

private theorem depth_pos {P : ℤ[X]} (hP : NonReciprocalUnit P) {a : ℂ}
    (ha : a ∈ insideRoots P) : 0 < depth P a :=
  neg_pos.mpr (mul_neg_of_pos_of_neg (d_pos hP) (Real.log_neg
    (norm_pos_iff.mpr (root_ne_zero hP.admissible.coeff0 (Multiset.mem_filter.mp ha).1))
    (Multiset.mem_filter.mp ha).2))

private theorem height_range {P : ℤ[X]} (hP : NonReciprocalUnit P) (hs : SmallHouse P)
    {a : ℂ} (ha : a ∈ outsideRoots P) : 0 < height P a ∧ height P a ≤ C := by
  obtain ⟨hr, ho⟩ := Multiset.mem_filter.mp ha
  have hlog := Real.log_le_log (one_pos.trans ho) (hs a hr)
  change Real.log ‖a‖ ≤ Real.log (Real.exp (C / d P)) at hlog
  rw [Real.log_exp] at hlog
  exact ⟨mul_pos (d_pos hP) (Real.log_pos ho), by
    rw [height, mul_comm]
    exact (le_div_iff₀ (d_pos hP)).mp hlog⟩

private theorem beta_norm {P : ℤ[X]} (hP : NonReciprocalUnit P) {a : ℂ}
    (ha : a ∈ rts P) : ‖beta P a‖ = Real.exp (u P * height P a) := by
  have hd := d_pos hP
  have hz : 0 < ‖a‖ := norm_pos_iff.mpr (root_ne_zero hP.admissible.coeff0 ha)
  have hs : ‖(sign P : ℂ)‖ = 1 := by unfold sign; split <;> simp
  rw [beta, norm_mul, hs, one_mul, norm_pow]
  rw [show u P * height P a = (m P : ℝ) * Real.log ‖a‖ by
    unfold u height
    field_simp [hd.ne']]
  rw [Real.exp_nat_mul, Real.exp_log hz]

private theorem radial_average (E : Energy) (R : RadialCaps) {P : ℤ[X]} {r : Row}
    (hP : NonReciprocalUnit P) (hs : SmallHouse P) (hrow : r.Admits (u P)) (hr : RowCertificates r) :
    let t := u P
    rootAvg P (rts P) (fun a => r.V (beta P a)) -
      r.kappa t * rootAvg P (insideRoots P) (fun b => fIn r.width r.tilt (depth P b) t) -
      r.kappa t * rootAvg P (outsideRoots P) (fun a => fOut r.width r.tilt (height P a)) ≤
    s P * r.A t + (1 - s P) * r.outBase t + r.xPrice t * logMahler P := by
  let t := u P
  let VI (z : ℂ) := r.V (beta P z)
  let fi (z : ℂ) := fIn r.width r.tilt (depth P z) t
  let fo (z : ℂ) := fOut r.width r.tilt (height P z)
  let k := r.kappa t
  let o := r.outLogPrice t - k * r.derivUpper
  have hne := R.nonvanishing hP hs hrow hr.factors
  have hi : rootAvg P (insideRoots P) (fun z => VI z - k * fi z) ≤
      rootAvg P (insideRoots P) (fun z => r.A t + (r.b : ℝ) * depth P z) := by
    apply rootAvg_mono
    intro a ha
    have hrt := Multiset.mem_of_mem_filter ha
    have hrad : ‖beta P a‖ = Real.exp (-t * depth P a) := by
      rw [beta_norm hP hrt]
      congr 1
      dsimp only [t, depth, height]
      ring
    exact R.inside_cap E hrow.1 (depth_pos hP ha) hr hrad (hne a hrt)
  have ho : rootAvg P (outsideRoots P) (fun z => VI z - k * fo z) ≤
      rootAvg P (outsideRoots P) (fun z => r.outBase t + o * height P z) := by
    apply rootAvg_mono
    intro a ha
    have hrt := Multiset.mem_of_mem_filter ha
    obtain ⟨hpos, hle⟩ := height_range hP hs ha
    exact R.outside_cap hrow.1 hpos hle hr (beta_norm hP hrt) (hne a hrt)
  simp only [rootAvg_sub, rootAvg_mul, rootAvg_add, rootAvg_const, avg_depth hP, avg_height hP,
    outside_mass hP] at hi ho
  have hsplit : rootAvg P (rts P) VI =
      rootAvg P (insideRoots P) VI + rootAvg P (outsideRoots P) VI := by
    unfold rootAvg
    conv_lhs => rw [rts_eq_inside_add_outside hP.toCircleFreeUnit.noCircle]
    rw [Multiset.map_add, Multiset.sum_add, add_div]
  change rootAvg P (rts P) VI - k * rootAvg P (insideRoots P) fi -
    k * rootAvg P (outsideRoots P) fo ≤
      s P * r.A t + (1 - s P) * r.outBase t + r.xPrice t * logMahler P
  rw [hsplit]
  change rootAvg P (insideRoots P) VI - k * rootAvg P (insideRoots P) fi ≤
    s P * r.A t + (r.b : ℝ) * logMahler P at hi
  have hprice : r.xPrice t = (r.b : ℝ) + o := by unfold Row.xPrice o k; ring
  rw [hprice, add_mul]
  linarith only [hi, ho]

theorem complete_squares (E : Energy) {r : Row} {t : ℝ} (ht : 0 < t)
    (hr : ScalarCertificates r) (hrow : r.InClosed t) (T : ℕ → ℝ) :
    T 1 - r.p * K t * (∑ j ∈ Icc 1 r.N, r.modeWeight t j * T j ^ 2) ≤
      r.ell t * (T 1 + (∑ j ∈ Icc 2 r.N, r.gamma j * T j) + r.cost t) := by
  have hell := hr.ell_pos hrow
  have hp : 0 < r.p := by
    have hh : 0 < (r.head : ℝ) := (by norm_num : (0 : ℝ) < 1 / 8).trans hr.head.head_gt
    unfold Row.p
    positivity
  have hg : 0 < r.g0 t := div_pos (mul_pos hp (K_pos ht)) hell
  have hprod : r.ell t * r.g0 t = r.p * K t := by
    exact mul_div_cancel₀ _ hell.ne'
  have hW : 0 < r.W t := E.weight_pos hr.spectral ht.le
  have h1 : r.modeWeight t 1 = 1 := by simp [Row.modeWeight, hW.ne']
  have hN : 1 ≤ r.N := by unfold Row.N; omega
  have hsplit :
      (∑ j ∈ Icc 1 r.N, r.modeWeight t j * T j ^ 2) =
        T 1 ^ 2 + ∑ j ∈ Icc 2 r.N, r.modeWeight t j * T j ^ 2 := by
    have heq : insert 1 (Icc 2 r.N) = Icc 1 r.N := by
      ext j
      simp only [Finset.mem_insert, Finset.mem_Icc]
      omega
    rw [← heq, sum_insert (by simp), h1, one_mul]
  have hcross : ∀ j ∈ Icc 2 r.N,
      -(r.g0 t * (r.modeWeight t j * T j ^ 2)) ≤
        r.gamma j * T j + r.gamma j ^ 2 / (4 * r.g0 t * r.modeWeight t j) := by
    intro j hj
    have hj0 : 0 < (j : ℝ) := by exact_mod_cast (show 0 < j by have := (mem_Icc.mp hj).1; omega)
    have hWt : 0 < r.W (j * t) := E.weight_pos hr.spectral (mul_nonneg hj0.le ht.le)
    have ha : 0 < r.modeWeight t j :=
      div_pos (mul_pos (Real.exp_pos _) hWt) (mul_pos hj0 hW)
    let a := r.g0 t * r.modeWeight t j
    have ha' : 0 < a := mul_pos hg ha
    have hsq := sq_nonneg (2 * a * T j + r.gamma j)
    have h4 : 0 < 4 * a := by positivity
    have h' : -(a * T j ^ 2) ≤ r.gamma j * T j + r.gamma j ^ 2 / (4 * a) := by
      apply le_of_mul_le_mul_left _ h4
      rw [mul_add, mul_div_cancel₀ _ h4.ne']
      nlinarith only [hsq]
    convert h' using 1 <;> unfold a <;> ring
  have hsum :
      -(r.g0 t * ∑ j ∈ Icc 2 r.N, r.modeWeight t j * T j ^ 2) ≤
        (∑ j ∈ Icc 2 r.N, r.gamma j * T j) +
          ∑ j ∈ Icc 2 r.N, r.gamma j ^ 2 / (4 * r.g0 t * r.modeWeight t j) := by
    rw [Finset.mul_sum, ← Finset.sum_neg_distrib, ← Finset.sum_add_distrib]
    exact Finset.sum_le_sum hcross
  rw [hsplit]
  have htan : T 1 - r.p * K t * T 1 ^ 2 ≤
      r.ell t * (T 1 + r.g0 t * (r.anchor : ℝ) ^ 2) := by
    rw [mul_add, ← mul_assoc, hprod, Row.ell]
    nlinarith only [mul_nonneg (mul_pos hp (K_pos ht)).le (sq_nonneg (T 1 - (r.anchor : ℝ)))]
  have hscale := mul_le_mul_of_nonneg_left hsum hell.le
  rw [mul_neg, ← mul_assoc, hprod] at hscale
  unfold Row.cost
  calc
    _ = (T 1 - r.p * K t * T 1 ^ 2) +
        -(r.p * K t * (∑ j ∈ Icc 2 r.N, r.modeWeight t j * T j ^ 2)) := by ring
    _ ≤ _ := add_le_add htan hscale
    _ = _ := by ring

/-- Positivity at both endpoints of the affine function implies (7) throughout. -/
theorem affine_margin_positive {r : Row} {u s : ℝ} (hu : u < 1 / 2)
    (hs₁ : u ≤ s) (hs₂ : s ≤ 1 - u) (hleft : 0 < r.margin u u)
    (hright : 0 < r.margin u (1 - u)) : 0 < r.margin u s := by
  have hwidth : 0 < 1 - 2 * u := by linarith
  have hEq : (1 - 2 * u) * r.margin u s =
      (1 - u - s) * r.margin u u + (s - u) * r.margin u (1 - u) := by
    unfold Row.margin Row.affineValue
    ring
  have hA : 0 ≤ 1 - u - s := by linarith
  have hB : 0 ≤ s - u := sub_nonneg.mpr hs₁
  have hp : 0 < (1 - 2 * u) * r.margin u s := by
    rw [hEq]
    rcases eq_or_lt_of_le hs₁ with heq | hlt
    · have hA' : 0 < 1 - u - s := by linarith
      exact add_pos_of_pos_of_nonneg (mul_pos hA' hleft) (mul_nonneg hB hright.le)
    · exact add_pos_of_nonneg_of_pos (mul_nonneg hA hleft.le)
        (mul_pos (sub_pos.mpr hlt) hright)
  exact pos_of_mul_pos_right hp hwidth.le

theorem affine_at_mass_cap {r : Row} {u s x : ℝ} (hu : 0 < u)
    (hrow : r.InClosed u) (hp : 0 < r.xPrice u) (hx : x ≤ C * (1 - s)) :
    s * r.A u + (1 - s) * r.outBase u + r.xPrice u * x + r.cost u ≤
      r.affineValue u s := by
  have hU : 0 < (r.upper : ℝ) := hu.trans_le hrow.2
  have hlog : r.outLogPrice u * C = ((r.B : ℝ) - r.F) * u / r.upper := by
    unfold Row.outLogPrice
    field_simp [hU.ne', C_pos.ne']
  have hout : r.outBase u + r.xPrice u * C = r.outAtCap u := by
    calc
      _ = (r.F : ℝ) + r.outLogPrice u * C - r.kappa u * fOut r.width r.tilt C + (r.b : ℝ) * C := by
        unfold Row.outBase Row.xPrice
        ring
      _ = _ := by rw [hlog]; rfl
  calc
    _ ≤ s * r.A u + (1 - s) * r.outBase u + r.xPrice u * (C * (1 - s)) + r.cost u :=
      add_le_add (add_le_add le_rfl (mul_le_mul_of_nonneg_left hx hp.le)) le_rfl
    _ = _ := by unfold Row.affineValue; rw [← hout]; ring

theorem middle_contradiction (A : Proximity) (E : Energy) (H : Coefficients) (R : RadialCaps)
    {P : ℤ[X]} {r : Row} (hP : NonReciprocalUnit P) (hs : SmallHouse P)
    (hU : u P < 1 / 3) (hrow : r.Admits (u P)) (hr : RowCertificates r) : False := by
  let t := u P
  let a := rootAvg P (rts P) (fun z => r.V (beta P z))
  let I := rootAvg P (insideRoots P) (fun z => fIn r.width r.tilt (depth P z) t)
  let O := rootAvg P (outsideRoots P) (fun z => fOut r.width r.tilt (height P z))
  let M := K t * r.ell t
  have ht := u_pos hP
  have hK := K_pos ht
  have hM : 0 < M := mul_pos hK (hr.scalar.ell_pos hrow.1)
  have hD : M * r.kappa t = r.D t := by
    change M * (r.D t / M) = r.D t
    exact mul_div_cancel₀ _ hM.ne'
  have henergy := E.weighted_bound A hP hs hr.scalar.spectral
  have hcoef := H.inequality_four E hP hs hrow.1 hr.scalar.spectral hr.scalar.head henergy
  have hnonzero := R.nonvanishing hP hs hrow hr.factors
  have hlog := R.log_average hP hr.scalar.weights_pos hnonzero
  have hquad := complete_squares E ht hr.scalar hrow.1 (moment P)
  have hrad := radial_average E R hP hs hrow hr
  have hmass := affine_at_mass_cap ht hrow.1 (hr.scalar.x_price_pos hrow.1) (logMahler_le_cap hP hs)
  obtain ⟨hs₁, hs₂⟩ := index_interval hP
  have hhalf : t < 1 / 2 := hU.trans (by norm_num)
  have hmargin := affine_margin_positive hhalf hs₁ hs₂
    (hr.scalar.margin_left hrow.1) (hr.scalar.margin_right hrow.1)
  have hbudget :
      Real.exp (v t) ≤ 2 * Real.sinh C + r.D t * (2 * C + (r.tilt : ℝ) / 2) +
        M * r.affineValue t (s P) := by
    calc
      Real.exp (v t) ≤ 2 * Real.sinh C + r.D t * energyBudget P r.width r.tilt +
          K t * (moment P 1 - r.p * K t * ∑ j ∈ Icc 1 r.N, r.modeWeight t j * moment P j ^ 2) :=
        hcoef
      _ ≤ 2 * Real.sinh C + r.D t * energyBudget P r.width r.tilt +
          M * (a + r.cost t) := by
        apply add_le_add (le_refl _)
        simpa only [M, mul_assoc] using
          mul_le_mul_of_nonneg_left (hquad.trans
            (mul_le_mul_of_nonneg_left (add_le_add hlog le_rfl) (hr.scalar.ell_pos hrow.1).le)) hK.le
      _ = 2 * Real.sinh C + r.D t * (2 * C + (r.tilt : ℝ) / 2) +
          M * (a - r.kappa t * I - r.kappa t * O + r.cost t) := by
        change 2 * Real.sinh C + r.D t * (2 * C + (r.tilt : ℝ) / 2 - I - O) +
          M * (a + r.cost t) = _
        rw [← hD]
        ring
      _ ≤ _ := by
        apply add_le_add (le_refl _)
        exact mul_le_mul_of_nonneg_left ((add_le_add hrad le_rfl).trans hmass) hM.le
  change 0 < Real.exp (v t) - 2 * Real.sinh C - r.D t * (2 * C + (r.tilt : ℝ) / 2) -
    M * r.affineValue t (s P) at hmargin
  linarith only [hmargin, hbudget]

theorem nine_index_strict {P : ℤ[X]} (hP : NonReciprocalUnit P) (hd : 9 * m P ≤ P.natDegree) :
    Real.exp C < house P ^ P.natDegree := by
  obtain ⟨a, ha, ha'⟩ := Nine.row_nine_index_of_certificates hP hd
    (Nine.circles_of_log_caps Nine.logCircleCertificates)
    (Nine.exceptions_of_factors
      (Nine.factors_of_high (Nine.high_factors_of_remaining Nine.remainingFactorCertificates)))
  exact ha'.trans_le (pow_le_pow_left₀ (norm_nonneg _) (norm_le_house ha) _)

variable {rows : Fin 65 → Row}
variable (A : Proximity) (E : Energy) (H : Coefficients) (R : RadialCaps) (cert : Certificates rows)
include A E H R cert

theorem boyd_nonreciprocal_unit_strict (P : ℤ[X]) (hP : NonReciprocalUnit P)
    (hd : 3 * m P < P.natDegree) :
    plastic ^ ((3 : ℝ) / 2) < Real.exp C ∧ Real.exp C < house P ^ P.natDegree := by
  refine ⟨Nine.plastic_threshold_lt, ?_⟩
  by_cases hn : 9 * m P ≤ P.natDegree
  · exact nine_index_strict hP hn
  · have h₉ : (d P : ℝ) < 9 * (m P : ℝ) := by exact_mod_cast (lt_of_not_ge hn)
    have h₃ : (3 : ℝ) * (m P : ℝ) < d P := by exact_mod_cast hd
    have hl : 1 / 9 ≤ u P := by
      apply (le_div_iff₀ (d_pos hP)).mpr
      linarith
    have hu : u P < 1 / 3 := by
      apply (div_lt_iff₀ (d_pos hP)).mpr
      linarith
    obtain ⟨i, hi⟩ := cert.cover (u P) hl hu
    by_contra! hsmall
    exact middle_contradiction A E H R hP (smallHouse_of_pow hP hsmall) hu hi (cert.row i)

theorem boyd_nonreciprocal_unit_of_smyth (smyth : SmythMahler)
    (P : ℤ[X]) (hP : NonReciprocalUnit P) : BoydIneq plastic P := by
  rw [boydIneq_iff_house hP.admissible]
  by_cases hd : 3 * m P < P.natDegree
  · obtain ⟨h₁, h₂⟩ := boyd_nonreciprocal_unit_strict A E H R cert P hP hd
    exact (h₁.trans h₂).le
  · exact house_at_smyth_endpoint smyth hP (Nat.le_of_not_gt hd)

/-- Boyd's inequality for nonreciprocal units, given the certified middle strip. -/
theorem boyd_nonreciprocal_unit (P : ℤ[X]) (h : NonReciprocalUnit P) : BoydIneq plastic P :=
  boyd_nonreciprocal_unit_of_smyth A E H R cert smythMahler P h

end
end BoydClean.Below

