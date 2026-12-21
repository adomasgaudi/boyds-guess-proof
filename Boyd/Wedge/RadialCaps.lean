import Mathlib.Algebra.Order.Star.Real
import Boyd.Wedge.Gamma
import Boyd.Wedge.Interfaces

open AnalyticTools CertCheck

namespace BoydClean.Below

open Polynomial
open scoped BigOperators

noncomputable section

private def weightDen (r : Row) : ℕ := ∏ j : Fin r.auxiliary.length, r.auxiliary[j.1].weight.den

private def weightExp (r : Row) (j : Fin r.auxiliary.length) : ℕ :=
  r.auxiliary[j.1].weight.num.toNat * (weightDen r / r.auxiliary[j.1].weight.den)

private def clearedProduct (r : Row) (z : ℂ) : ℂ :=
  Complex.exp (weightDen r * (z + ∑ j ∈ Finset.Icc 2 r.N, (r.gamma j : ℂ) * z ^ j)) *
    ∏ j, AnalyticTools.Trace.evalAux r.auxiliary[j.1].polynomial z ^ weightExp r j

private theorem one_sub_exp_div_anti {t T : ℝ} (ht : 0 < t) (htT : t ≤ T) :
    (1 - Real.exp (-T)) / T ≤ (1 - Real.exp (-t)) / t := by
  have hd (x : ℝ) (hx : 0 < x) : HasDerivAt (fun x => (1 - Real.exp (-x)) / x)
      ((Real.exp (-x) * (x + 1) - 1) / x ^ 2) x := by
    convert (((hasDerivAt_id x).neg.exp).const_sub 1).div (hasDerivAt_id x) hx.ne' using 1
    · rfl
    · simp only [id, Pi.neg_apply]
      ring
  refine antitoneOn_of_hasDerivAt (convex_Ioi 0) hd (fun x hx => ?_) ht (ht.trans_le htT) htT
  have h1 : Real.exp (-x) * Real.exp x = 1 := by rw [← Real.exp_add]; simp
  have h2 := mul_le_mul_of_nonneg_left (Real.add_one_le_exp x) (Real.exp_pos (-x)).le
  exact div_nonpos_of_nonpos_of_nonneg (by nlinarith) (sq_nonneg x)

private theorem log_ratio_tangent {C ξ : ℝ} (hC : 0 < C) (hξ : 0 < ξ) (hξC : ξ ≤ C) :
    (-2 / C) * (ξ - C) ≤ Real.log ((2 * C - ξ) / ξ) := by
  let g : ℝ → ℝ := fun x => Real.log ((2 * C - x) / x) + (2 / C) * (x - C)
  have hd (x : ℝ) (hx : x ∈ Set.Ioc 0 C) :
      HasDerivAt g (-1 / (2 * C - x) - 1 / x + 2 / C) x := by
    have hcx : 0 < 2 * C - x := by linarith [hx.2]
    have hi := hasDerivAt_id x
    have hh := ((((hi.const_sub (2 * C)).div hi hx.1.ne').log
      (div_pos hcx hx.1).ne').add ((hi.sub_const C).const_mul (2 / C)))
    convert hh using 1
    · rfl
    · change -1 / (2 * C - x) - 1 / x + 2 / C =
        (-1 * x - (2 * C - x) * 1) / x ^ 2 / ((2 * C - x) / x) + 2 / C * 1
      field_simp [hC.ne', hcx.ne', hx.1.ne'] <;> ring
  have ha : AntitoneOn g (Set.Ioc 0 C) := by
    refine antitoneOn_of_hasDerivAt (convex_Ioc 0 C) hd fun x hx => ?_
    · have hxi : x ∈ Set.Ioc 0 C := interior_subset hx
      have hcx : 0 < 2 * C - x := by linarith [hxi.2]
      apply (mul_le_mul_iff_left₀ (mul_pos (mul_pos hC hxi.1) hcx)).mp
      rw [zero_mul]
      have he : (-1 / (2 * C - x) - 1 / x + 2 / C) * (C * x * (2 * C - x)) =
          -2 * (C - x) ^ 2 := by field_simp [hC.ne', hxi.1.ne', hcx.ne'] <;> ring
      rw [he]
      exact mul_nonpos_of_nonpos_of_nonneg (by norm_num) (sq_nonneg _)
  have hh := ha (show ξ ∈ Set.Ioc 0 C from ⟨hξ, hξC⟩)
    (show C ∈ Set.Ioc 0 C from ⟨hC, le_rfl⟩) hξC
  have hzero : g C = 0 := by
    simp [g, show 2 * C - C = C by ring, hC.ne']
  rw [hzero] at hh
  dsimp [g] at hh
  rw [neg_div, neg_mul]
  linarith only [hh]

theorem outside_tangent_row {L : ℕ} {h ξ : ℝ} (hs : Spectral L h) (hξ : 0 < ξ) (hξC : ξ ≤ C) :
    fOut L h C + (-2 / C + h / (2 * C ^ 2)) * (ξ - C) ≤ fOut L h ξ := by
  have hC := C_pos
  have hL : (0 : ℝ) < L := by exact_mod_cast hs.1
  have hJ (X : ℝ) (hX : 0 < X) :
      J L X = (1 - (1 - Real.exp (-(2 * L * X))) / (2 * L * X)) / X := by
    simp only [J]; field_simp; ring
  have hJC : J L C - J L (2 * C - ξ) ≤ (C - ξ) / C ^ 2 := by
    rw [hJ C hC, hJ _ (by linarith), div_sub_div _ _ hC.ne' (by linarith),
      div_le_div_iff₀ (mul_pos hC (by linarith)) (by positivity)]
    have hψ := one_sub_exp_div_anti (by positivity : 0 < 2 * L * C)
      (by nlinarith : 2 * L * C ≤ 2 * L * (2 * C - ξ))
    have hψ0 : 0 ≤ (1 - Real.exp (-(2 * L * C))) / (2 * L * C) :=
      div_nonneg (sub_nonneg.mpr (Real.exp_le_one_iff.mpr (by nlinarith))) (by positivity)
    nlinarith [mul_le_mul_of_nonneg_left hψ (pow_pos hC 3).le, mul_nonneg (mul_nonneg
      (sub_nonneg.mpr hξC) hψ0) (sq_nonneg C), mul_nonneg (mul_nonneg (sub_nonneg.mpr hξC) hC.le)
        (sub_nonneg.mpr hξC)]
  have e : h / 2 * ((C - ξ) / C ^ 2) = -(h / (2 * C ^ 2)) * (ξ - C) := by field_simp; ring
  simp only [fOut, show 2 * C - C = C by ring, div_self hC.ne', Real.log_one, zero_add]
  linarith [log_ratio_tangent hC hξ hξC, mul_le_mul_of_nonneg_left hJC (by linarith [hs.2.1] :
    0 ≤ h / 2)]

open Finset

private theorem den_pos (r : Row) : (0 : ℝ) < weightDen r := by
  exact_mod_cast Finset.prod_pos fun _ _ => Rat.pos _

private theorem expo_eq {r : Row} (hp : ∀ q ∈ r.auxiliary, 0 < q.weight)
    (j : Fin r.auxiliary.length) : (weightExp r j : ℝ) = r.auxiliary[j.1].weight * weightDen r := by
  have hw := hp _ (List.getElem_mem j.isLt)
  have hdvd : r.auxiliary[j.1].weight.den ∣ weightDen r :=
    Finset.dvd_prod_of_mem (fun j : Fin r.auxiliary.length => r.auxiliary[j.1].weight.den) (mem_univ j)
  rw [weightExp, Nat.cast_mul, Nat.cast_div hdvd (by exact_mod_cast (Rat.pos _).ne'), ← Int.cast_natCast,
    Int.toNat_of_nonneg (Rat.num_pos.mpr hw).le, Rat.cast_def]
  ring

private theorem log_clearedProduct {r : Row} (hp : ∀ q ∈ r.auxiliary, 0 < q.weight) {z : ℂ}
    (hz : r.AuxNonzero z) : clearedProduct r z ≠ 0 ∧ Real.log ‖clearedProduct r z‖ = weightDen r * r.V z := by
  have hne (j : Fin r.auxiliary.length) := hz _ (List.getElem_mem j.isLt)
  have hF : clearedProduct r z ≠ 0 :=
    mul_ne_zero (Complex.exp_ne_zero _) (Finset.prod_ne_zero_iff.mpr fun j _ => pow_ne_zero _ (hne j))
  refine ⟨hF, ?_⟩
  rw [clearedProduct, norm_mul, Complex.norm_exp, Real.log_mul (Real.exp_ne_zero _)
    (norm_ne_zero_iff.mpr (right_ne_zero_of_mul hF)), Real.log_exp, norm_prod,
    Real.log_prod fun j _ => norm_ne_zero_iff.mpr (pow_ne_zero _ (hne j))]
  simp only [norm_pow, Real.log_pow, expo_eq hp, Row.V, ← Complex.ofReal_natCast,
    Complex.re_ofReal_mul]
  rw [← Fin.sum_univ_fun_getElem r.auxiliary
    (fun q => (q.weight : ℝ) * Real.log ‖AnalyticTools.Trace.evalAux q.polynomial z‖), mul_add, mul_sum]
  exact congrArg _ (sum_congr rfl fun j _ => by ring)

private theorem clearedProduct_le {r : Row} (hp : ∀ q ∈ r.auxiliary, 0 < q.weight) {z : ℂ} {M : ℝ}
    (h : r.AuxNonzero z → r.V z ≤ M) : ‖clearedProduct r z‖ ≤ Real.exp (weightDen r * M) := by
  by_cases hz : r.AuxNonzero z
  · obtain ⟨hF, hlog⟩ := log_clearedProduct hp hz
    rw [← Real.exp_log (norm_pos_iff.mpr hF), hlog]
    exact Real.exp_le_exp.mpr (mul_le_mul_of_nonneg_left (h hz) (den_pos r).le)
  · simp only [Row.AuxNonzero, not_forall, not_not] at hz
    obtain ⟨q, hq, h0⟩ := hz
    obtain ⟨i, hi, rfl⟩ := List.mem_iff_getElem.mp hq
    have he : 0 < weightExp r ⟨i, hi⟩ := by
      exact_mod_cast (expo_eq hp ⟨i, hi⟩).symm ▸ mul_pos (by exact_mod_cast hp _ hq) (den_pos r)
    rw [clearedProduct, Finset.prod_eq_zero (mem_univ ⟨i, hi⟩) (by rw [h0, zero_pow he.ne']), mul_zero, norm_zero]
    positivity

private theorem differentiable_clearedProduct (r : Row) : Differentiable ℂ (clearedProduct r) :=
  (Complex.differentiable_exp.comp ((differentiable_id.add (Differentiable.fun_sum fun i _ =>
    (differentiable_id.pow i).const_mul _)).const_mul _)).mul
    (Differentiable.fun_finsetProd fun j _ => (Polynomial.differentiable _).pow _)

theorem row_circle_interp {r : Row} {l U A B : ℝ} (hp : ∀ q ∈ r.auxiliary, 0 < q.weight)
    (hLU : l < U) (hA : LogCircleCap r (Real.exp l) A) (hB : LogCircleCap r (Real.exp U) B)
    (z : ℂ) (hzl : Real.exp l ≤ ‖z‖) (hzU : ‖z‖ ≤ Real.exp U) (hne : r.AuxNonzero z) :
    r.V z ≤ linearBetween l U A B (Real.log ‖z‖) := by
  have hR := Real.exp_pos l
  have hs (w : ℂ) : ‖(Real.exp l : ℂ) * w‖ = Real.exp l * ‖w‖ := by
    rw [norm_mul, Complex.norm_real, Real.norm_of_nonneg hR.le]
  set w := ((Real.exp l : ℝ) : ℂ)⁻¹ * z
  have hw : (Real.exp l : ℂ) * w = z := by simp [w]
  have hw₀ : 1 ≤ ‖w‖ := by
    rw [← hw, hs] at hzl
    exact (le_mul_iff_one_le_right hR).mp (by simpa using hzl)
  have hw₁ : ‖w‖ ≤ Real.exp (U - l) := by
    rw [← hw, hs, ← mul_le_mul_iff_right₀ (Real.exp_pos (-l))] at hzU
    simpa [← Real.exp_add, ← mul_assoc, neg_add_eq_sub] using hzU
  have cap := AnalyticTools.Trace.norm_le_of_circle_caps ((differentiable_clearedProduct r).comp
    (differentiable_id.const_mul _)) (sub_pos.mpr hLU)
    (fun v hv => by
      simp only [Function.comp_apply, id]
      exact clearedProduct_le hp fun hne => hA _ (by rw [hs, hv, mul_one]) hne)
    (fun v hv => by
      simp only [Function.comp_apply, id]
      exact clearedProduct_le hp fun hne => hB _ (by rw [hs, hv, ← Real.exp_add, add_sub_cancel]) hne) hw₁
  simp only [Function.comp_apply, id] at cap
  rw [hw, max_eq_right (Real.log_nonneg hw₀)] at cap
  have hlog : Real.log ‖w‖ = Real.log ‖z‖ - l := by
    rw [← hw, hs, Real.log_mul hR.ne' (one_pos.trans_le hw₀).ne', Real.log_exp]
    ring
  obtain ⟨hF, hV⟩ := log_clearedProduct hp hne
  have h := Real.log_le_log (norm_pos_iff.mpr hF) cap
  rw [Real.log_exp, hV, hlog] at h
  refine le_of_mul_le_mul_left (h.trans_eq ?_) (den_pos r)
  unfold linearBetween
  field_simp

theorem row_disc_cap {r : Row} {radius cap : ℝ} (hp : ∀ q ∈ r.auxiliary, 0 < q.weight)
    (hR : 0 < radius) (hcap : LogCircleCap r radius cap)
    (z : ℂ) (hz : ‖z‖ ≤ radius) (hne : r.AuxNonzero z) : r.V z ≤ cap := by
  obtain ⟨hF, hV⟩ := log_clearedProduct hp hne
  have h := Complex.norm_le_of_forall_mem_frontier_norm_le (Metric.isBounded_ball (x := (0 : ℂ)))
    (differentiable_clearedProduct r).diffContOnCl (fun w hw => clearedProduct_le hp fun h => hcap w (by
      rw [frontier_ball 0 hR.ne'] at hw; simpa using hw) h) (by
      rw [closure_ball 0 hR.ne']; simpa using hz)
  have := Real.log_le_log (norm_pos_iff.mpr hF) h
  rw [Real.log_exp, hV] at this
  exact le_of_mul_le_mul_left this (den_pos r)

private theorem row_kappa_nonneg {r : Row} {t : ℝ}
    (hu : r.InClosed t) (cert : ScalarCertificates r) : 0 ≤ r.kappa t := by
  have ht := cert.head.left_pos.trans_le hu.1
  have hW : 0 < r.W t := spectralWeight_pos cert.spectral
  have hK : 0 < K t := div_pos (mul_pos (by norm_num)
    (Real.sinh_pos_iff.mpr (mul_pos C_pos ht))) ht
  have hh : 0 < (r.head : ℝ) := (by norm_num : (0 : ℝ) < 1 / 8).trans cert.head.head_gt
  have hell := cert.ell_pos hu
  unfold Row.kappa Row.D Row.p
  positivity

theorem row_outside_cap {r : Row} {t ξ : ℝ} {z : ℂ}
    (hu : r.InClosed t) (hξ : 0 < ξ) (hξC : ξ ≤ C) (cert : RowCertificates r)
    (hz : ‖z‖ = Real.exp (t * ξ)) (hne : r.AuxNonzero z) :
    r.V z - r.kappa t * fOut r.width r.tilt ξ ≤
      r.outBase t + (r.outLogPrice t - r.kappa t * r.derivUpper) * ξ := by
  have ht := cert.scalar.head.left_pos.trans_le hu.1
  have hU := ht.trans_le hu.2
  have hT := mul_pos C_pos hU
  have hF := cert.circles.inward (0, r.F) (by simp [Row.grid])
  have hlarge : ‖z‖ ≤ Real.exp (C * (r.upper : ℝ)) := by
    rw [hz]
    exact Real.exp_le_exp.mpr ((mul_le_mul_of_nonneg_left hξC ht.le).trans
      (by rw [mul_comm t C]; exact mul_le_mul_of_nonneg_left hu.2 C_pos.le))
  have hV := row_circle_interp cert.scalar.weights_pos (l := 0) hT (by simpa using hF)
    cert.circles.outer z
    (by rw [Real.exp_zero, hz]; exact Real.one_le_exp (mul_nonneg ht.le hξ.le)) hlarge hne
  rw [hz, Real.log_exp] at hV
  have hc := mul_le_mul_of_nonneg_left (outside_tangent_row cert.scalar.spectral hξ hξC)
    (row_kappa_nonneg hu cert.scalar)
  change r.kappa t * (fOut r.width r.tilt C + r.derivUpper * (ξ - C)) ≤ _ at hc
  unfold linearBetween at hV
  rw [sub_zero, sub_zero] at hV
  have hb : ((r.B : ℝ) - r.F) * (t * ξ) / (C * r.upper) = r.outLogPrice t * ξ := by
    unfold Row.outLogPrice
    ring
  rw [hb] at hV
  unfold Row.outBase
  nlinarith only [hV, hc]

private theorem j_nonneg {L : ℕ} (hL : 0 < L) (X : ℝ) : 0 ≤ J L X := by
  have hk : (0 : ℝ) ≤ 2 * (L : ℝ) := by positivity
  have hs := Real.add_one_le_exp (-(2 * (L : ℝ) * X))
  exact div_nonneg (mul_nonneg hk (by linarith)) (sq_nonneg _)

private theorem row_tail_lower {r : Row} {t w₀ w : ℝ}
    (cert : ScalarCertificates r) (hw₀ : 0 < w₀) (hw : w₀ ≤ w) :
    2 * Gamma r.width r.tilt w₀ * (t * w - Real.log 2) ≤ fIn r.width r.tilt w t := by
  have hw' := hw₀.trans_le hw
  have hG := gamma_mono cert.spectral hw₀ hw' hw
  have hG₀ := gamma_one_le cert.spectral hw₀
  have hdiag : 0 ≤ diagonalIn r.width r.tilt w := by
    unfold diagonalIn
    exact add_nonneg
      (Real.log_nonneg (le_add_of_nonneg_right
        (div_nonneg (mul_nonneg (by norm_num) C_pos.le) hw'.le)))
      (mul_nonneg (div_nonneg cert.spectral.2.1 (by norm_num))
        (j_nonneg cert.spectral.1 _))
  have hcosh : t * w - Real.log 2 ≤ Real.log (Real.cosh (t * w)) := by
    rw [show t * w - Real.log 2 = Real.log (Real.exp (t * w) / 2) by
      rw [Real.log_div (Real.exp_pos _).ne' (by norm_num), Real.log_exp]]
    apply Real.log_le_log (by positivity)
    rw [Real.cosh_eq]
    linarith [Real.exp_pos (-(t * w))]
  calc
    _ ≤ 2 * Gamma r.width r.tilt w₀ * Real.log (Real.cosh (t * w)) :=
      mul_le_mul_of_nonneg_left hcosh (by positivity [hG₀])
    _ ≤ 2 * Gamma r.width r.tilt w * Real.log (Real.cosh (t * w)) :=
      mul_le_mul_of_nonneg_right (by gcongr) (Real.log_nonneg (Real.one_le_cosh _))
    _ ≤ _ := by unfold fIn; linarith

theorem row_inside_cap {r : Row} {t w : ℝ} {z : ℂ}
    (hu : r.InClosed t) (hw : 0 < w) (cert : RowCertificates r)
    (hz : ‖z‖ = Real.exp (-t * w)) (hne : r.AuxNonzero z) :
    r.V z - r.kappa t * fIn r.width r.tilt w t ≤ r.A t + (r.b : ℝ) * w := by
  classical
  let g := r.grid
  let ent (i : ℕ) := g[i]?.getD (0, r.F)
  let y := t * w
  have ht := cert.scalar.head.left_pos.trans_le hu.1
  have hy : 0 < y := mul_pos ht hw
  have hz' : ‖z‖ = Real.exp (-y) := by simpa [y, neg_mul] using hz
  have hg1 : 1 < g.length := by
    have hlen := List.length_pos_iff.mpr cert.inward.nonempty
    simp [g, Row.grid]
    omega
  let k := g.length - 1
  have hk : k < g.length := by dsimp [k]; omega
  have hk0 : 0 < k := by dsimp [k]; omega
  have hent (i : ℕ) (hi : i < g.length) : ent i = g[i] := by
    simp [ent, getElem?_pos g i hi]
  have hlast : g.getLast?.getD (0, r.F) = ent k := by
    simp [ent, k, List.getLast?_eq_getElem?]
  have hzero : (ent 0).1 = 0 := by simp [ent, g, Row.grid]
  have horder {i j : ℕ} (hi : i < g.length) (hj : j < g.length) (hij : i < j) :
      ((ent i).1 : ℝ) < ((ent j).1 : ℝ) := by
    rw [hent i hi, hent j hj]
    exact_mod_cast (List.pairwise_iff_getElem.mp cert.inward.ordered) i j hi hj hij
  have hstar : 0 < ((ent k).1 : ℝ) := by
    have hh := horder (show 0 < g.length by omega) hk hk0
    simpa [hzero] using hh
  have circle (i : ℕ) (hi : i < g.length) :
      LogCircleCap r (Real.exp (-((ent i).1 : ℝ))) (ent i).2 :=
    cert.circles.inward _ (hent i hi ▸ List.getElem_mem hi)

  by_cases hyk : ((ent k).1 : ℝ) ≤ y
  · let w₀ := ((ent k).1 : ℝ) / t
    have hw₀ : 0 < w₀ := div_pos hstar ht
    have hw₀w : w₀ ≤ w := (div_le_iff₀ ht).mpr (by simpa [y, mul_comm] using hyk)
    have hV := row_disc_cap cert.scalar.weights_pos (Real.exp_pos _) (circle k hk) z
      (by rw [hz']; exact Real.exp_le_exp.mpr (neg_le_neg hyk)) hne
    have hκ := row_kappa_nonneg hu cert.scalar
    have hcost := mul_le_mul_of_nonneg_left (row_tail_lower (t := t) cert.scalar hw₀ hw₀w) hκ
    have htail := cert.inward.tail hu
    dsimp only at htail
    rw [show r.grid = g from rfl, hlast] at htail
    change (ent k).2 ≤ r.A t + (r.b : ℝ) * w₀ +
      r.kappa t * (2 * Gamma r.width r.tilt w₀) * (((ent k).1 : ℝ) - Real.log 2) ∧
      0 ≤ (r.b : ℝ) + r.kappa t * (2 * Gamma r.width r.tilt w₀) * t at htail
    have hl := mul_nonneg htail.2 (sub_nonneg.mpr hw₀w)
    have he : t * w₀ = ((ent k).1 : ℝ) := by dsimp [w₀]; field_simp
    nlinarith only [hV, hcost, htail.1, hl,
      congrArg (fun x : ℝ => r.kappa t * (2 * Gamma r.width r.tilt w₀) * x) he]
  ·
    have hex : ∃ i, i < g.length ∧ y ≤ ((ent i).1 : ℝ) := ⟨k, hk, le_of_not_ge hyk⟩
    let j := Nat.find hex
    have hj := Nat.find_spec hex
    have hj0 : 0 < j := by
      by_contra! h
      have he : j = 0 := by omega
      have hh : y ≤ ((ent j).1 : ℝ) := hj.2
      rw [he, hzero, Rat.cast_zero] at hh
      exact hy.not_ge hh
    let i := j - 1
    have hij : i + 1 = j := by dsimp [i]; omega
    have hi : i < g.length := by omega
    have hi' : i < j := by omega
    have hlo : ((ent i).1 : ℝ) ≤ y := by
      by_contra! h
      exact Nat.find_min hex hi' ⟨hi, h.le⟩
    have hhi : y ≤ ((ent (i + 1)).1 : ℝ) := by rw [hij]; exact hj.2
    have hbound : i + 1 < g.length := by omega
    have hlt := horder hi hbound (Nat.lt_succ_self i)
    have hV := row_circle_interp cert.scalar.weights_pos (neg_lt_neg hlt)
      (circle (i + 1) hbound) (circle i hi) z
      (by rw [hz']; exact Real.exp_le_exp.mpr (neg_le_neg hhi))
      (by rw [hz']; exact Real.exp_le_exp.mpr (neg_le_neg hlo)) hne
    rw [hz', Real.log_exp] at hV
    have hchord : linearBetween (-((ent (i + 1)).1 : ℝ)) (-((ent i).1 : ℝ))
        (ent (i + 1)).2 (ent i).2 (-y) =
        linearBetween (ent i).1 (ent (i + 1)).1 (ent i).2 (ent (i + 1)).2 y := by
      unfold linearBetween
      rw [show -((ent i).1 : ℝ) - -((ent (i + 1)).1 : ℝ) =
        ((ent (i + 1)).1 : ℝ) - (ent i).1 by ring]
      field_simp [sub_ne_zero.mpr hlt.ne']
      <;> ring
    rw [hchord] at hV
    have hnum := cert.inward.strips hu i hbound y hlo hhi hy
    change linearBetween (ent i).1 (ent (i + 1)).1 (ent i).2 (ent (i + 1)).2 y ≤
      r.A t + (r.b : ℝ) * (y / t) + r.kappa t * fIn r.width r.tilt (y / t) t at hnum
    rw [show y / t = w by dsimp [y]; exact mul_div_cancel_left₀ w ht.ne'] at hnum
    linarith only [hV, hnum]

theorem row_log_average {P : ℤ[X]} {r : Row} (hP : NonReciprocalUnit P)
    (hw : ∀ q ∈ r.auxiliary, 0 < q.weight)
    (hne : ∀ a ∈ rts P, r.AuxNonzero (beta P a)) :
    moment P 1 + (∑ j ∈ Icc 2 r.N, r.gamma j * moment P j) ≤
      rootAvg P (rts P) (fun a => r.V (beta P a)) := by
  let l := (rts P).toList
  let z (i : Fin l.length) := beta P l[i.1]
  have hz (i : Fin l.length) : l[i.1] ∈ rts P := Multiset.mem_toList.mp (List.getElem_mem i.isLt)
  have hsum (f : ℂ → ℝ) : ∑ i, f (z i) =
      ((rts P).map (fun a => f (beta P a))).sum := by
    unfold z
    rw [Fin.sum_univ_fun_getElem l (fun a => f (beta P a))]
    simp [l]
  have haux : 0 ≤ ∑ j : Fin r.auxiliary.length, ∑ i : Fin l.length,
      (r.auxiliary[j.1].weight : ℝ) * Real.log ‖AnalyticTools.Trace.evalAux r.auxiliary[j.1].polynomial (z i)‖ := by
    apply Finset.sum_nonneg
    intro j _
    rw [← Finset.mul_sum, hsum (fun b => Real.log ‖AnalyticTools.Trace.evalAux r.auxiliary[j.1].polynomial b‖)]
    exact mul_nonneg (by exact_mod_cast (hw _ (List.getElem_mem j.isLt)).le)
      (AnalyticTools.Trace.sum_log_signed_eval_nonneg hP.admissible.monic (sign P) (m P)
        (fun a ha => hne a ha _ (List.getElem_mem j.isLt)))
  have hd := d_pos hP
  have hv := hsum r.V
  have hpoint (b : ℂ) : r.V b = b.re +
      (∑ j ∈ Icc 2 r.N, r.gamma j * (b ^ j).re) +
      ∑ j : Fin r.auxiliary.length,
        (r.auxiliary[j.1].weight : ℝ) * Real.log ‖AnalyticTools.Trace.evalAux r.auxiliary[j.1].polynomial b‖ := by
    unfold Row.V
    rw [Fin.sum_univ_fun_getElem r.auxiliary
      (fun q => (q.weight : ℝ) * Real.log ‖AnalyticTools.Trace.evalAux q.polynomial b‖)]
    simp [Complex.add_re, Complex.re_sum, Complex.mul_re]
  conv_lhs at hv =>
    simp only [hpoint, sum_add_distrib]
  rw [sum_comm (t := Icc 2 r.N),
    sum_comm (s := (univ : Finset (Fin l.length))) (t := (univ : Finset (Fin r.auxiliary.length)))] at hv
  have hm₁ : ∑ i, (z i).re = (moment P 1) * d P := by
    rw [hsum (fun b => b.re)]
    simp [moment, rootAvg, hd.ne']
  have hmj (j : ℕ) : (∑ i, r.gamma j * ((z i) ^ j).re) = (r.gamma j * moment P j) * d P := by
    rw [← Finset.mul_sum, hsum (fun b => (b ^ j).re)]
    simp [moment, rootAvg, mul_assoc, hd.ne']
  rw [hm₁] at hv
  simp_rw [hmj] at hv
  change _ ≤ ((rts P).map (fun a => r.V (beta P a))).sum / d P
  refine (le_div_iff₀ hd).mpr ?_
  rw [add_mul, Finset.sum_mul, ← hv]
  linarith only [haux]

end
end BoydClean.Below
