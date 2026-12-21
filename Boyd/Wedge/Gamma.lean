import Boyd.Wedge.Basics
import AnalyticTools.RealAnalysis.Calculus
import Boyd.Wedge.Interfaces

open AnalyticTools CertCheck

open Set

namespace BoydClean.Below

noncomputable section

theorem fejerFactor_mono {L : ℕ} (hL : 0 < L) :
    MonotoneOn (fejerFactor L) (Set.Ioi 0) := by
  intro x hx y _ hxy
  have hL' : 0 < (L : ℝ) := by exact_mod_cast hL
  have hx' : 0 < x := hx
  have hdy : 0 < (L : ℝ) * y := mul_pos hL' (hx'.trans_le hxy)
  unfold fejerFactor
  apply sub_le_sub_left
  have he := Real.exp_le_exp.mpr (show -(L : ℝ) * y ≤ -(L : ℝ) * x by
    linarith [mul_le_mul_of_nonneg_left hxy hL'.le])
  calc
    _ ≤ (1 + Real.exp (-(L : ℝ) * x)) / ((L : ℝ) * y) :=
      div_le_div_of_nonneg_right (by linarith) hdy.le
    _ ≤ _ := div_le_div_of_nonneg_left (by positivity) (mul_pos hL' hx')
      (mul_le_mul_of_nonneg_left hxy hL'.le)

theorem gamma_one_le {L : ℕ} {h w : ℝ} (hs : Spectral L h) (hw : 0 < w) :
    1 ≤ Gamma L h w := by
  have hC := C_pos
  by_cases hwC : w ≤ C
  · simp [Gamma, hwC]
  · have hwC' := lt_of_not_ge hwC
    have ht0 : 0 < 2 * C / (w + C) := by positivity
    have ht1 : 2 * C / (w + C) < 1 := (div_lt_one (by positivity)).mpr (by linarith)
    have hF := hs.2.2.2.trans (fejerFactor_mono hs.1
      (show 0 < 3 * C by positivity) (show 0 < w + 3 * C by positivity) (le_add_of_nonneg_left hw.le))
    have hlog := Real.log_nonneg (show 1 ≤ 1 + 2 * C / (w + C) by linarith)
    have hden := neg_pos.mpr (Real.log_neg
      (show 0 < 1 - 2 * C / (w + C) by linarith) (show 1 - 2 * C / (w + C) < 1 by linarith))
    rw [Gamma, if_neg hwC]
    exact le_add_of_nonneg_right (div_nonneg
      (add_nonneg hlog (div_nonneg (mul_nonneg hs.2.1 hF) (by positivity))) hden.le)

def spanLog (w x : ℝ) : ℝ := Real.log (w + x) - Real.log (w - x)

theorem spanLog_eq {w x : ℝ} (hx : 0 < x) (hxw : x < w) :
    spanLog w x = -Real.log (1 - 2 * x / (w + x)) := by
  have hp : 0 < w + x := by linarith
  have hm : 0 < w - x := by linarith
  unfold spanLog
  rw [show 1 - 2 * x / (w + x) = (w - x) / (w + x) by
      field_simp
      ring,
    Real.log_div hm.ne' hp.ne']
  ring

theorem spanLog_pos {w x : ℝ} (hx : 0 < x) (hxw : x < w) : 0 < spanLog w x :=
  sub_pos.mpr (Real.log_lt_log (by linarith) (by linarith))

theorem span_height_mono {w c : ℝ} (hc : 0 < c) (hw : c < w) :
    MonotoneOn (fun x => (w + 4 * c - x) * spanLog w x) (Icc 0 c) := by
  have hd (x : ℝ) (hx : x ∈ Icc 0 c) :
      HasDerivAt (fun x => (w + 4 * c - x) * spanLog w x)
        ((w + 4 * c - x) * (2 * w / ((w - x) * (w + x))) - spanLog w x) x := by
    have hp : 0 < w + x := by linarith [hx.1]
    have hm : 0 < w - x := by linarith [hx.2]
    have h := ((hasDerivAt_id x).const_sub (w + 4 * c)).mul
      ((((hasDerivAt_id x).const_add w).log hp.ne').sub
        (((hasDerivAt_id x).const_sub w).log hm.ne'))
    convert h using 1
    · rfl
    · simp only [spanLog, Pi.sub_apply, id_eq]
      field_simp [hp.ne', hm.ne']
      <;> ring
  refine monotoneOn_of_hasDerivAt (convex_Icc _ _) hd fun x hx => ?_
  have hx' := interior_subset hx
  have hp : 0 < w + x := by linarith [hx'.1]
  have hm : 0 < w - x := by linarith [hx'.2]
  rw [sub_nonneg]
  have h := log_relative_upper hm hp
  have h1 : w + 4 * c - x ≥ 2 * x := by linarith [hx'.2]
  have h2 : w + x ≤ 2 * w := by linarith [hx'.2]
  refine h.trans ?_
  rw [← mul_div_assoc]
  apply (div_le_div_iff₀ hm (mul_pos hm hp)).mpr
  have hin : (w + x - (w - x)) * (w + x) ≤ (w + 4 * c - x) * (2 * w) := by
    calc
      _ = (2 * x) * (w + x) := by ring
      _ ≤ _ := mul_le_mul h1 h2 hp.le (by linarith)
  nlinarith [mul_le_mul_of_nonneg_left hin hm.le]

theorem span_depth_anti {c : ℝ} (hc : 0 < c) :
    AntitoneOn (fun w => (w + 3 * c) * spanLog w c) (Ioi c) := by
  have hd (w : ℝ) (hw : w ∈ Ioi c) :
      HasDerivAt (fun w => (w + 3 * c) * spanLog w c)
        (spanLog w c - (w + 3 * c) * (2 * c / ((w - c) * (w + c)))) w := by
    have hw' : c < w := hw
    have hp : 0 < w + c := by linarith
    have hm : 0 < w - c := by linarith
    have h := ((hasDerivAt_id w).add_const (3 * c)).mul
      ((((hasDerivAt_id w).add_const c).log hp.ne').sub
        (((hasDerivAt_id w).sub_const c).log hm.ne'))
    convert h using 1
    · rfl
    · simp only [spanLog, Pi.sub_apply, id_eq]
      field_simp [hp.ne', hm.ne']
      <;> ring
  refine antitoneOn_of_hasDerivAt (convex_Ioi _) hd fun w hw => ?_
  have hw' : c < w := interior_subset hw
  have hp : 0 < w + c := by linarith
  have hm : 0 < w - c := by linarith
  rw [sub_nonpos]
  refine (log_relative_upper hm hp).trans ?_
  rw [← mul_div_assoc]
  apply (div_le_div_iff₀ hm (mul_pos hm hp)).mpr
  have hh : (w + c - (w - c)) * (w + c) ≤ (w + 3 * c) * (2 * c) := by nlinarith
  nlinarith [mul_le_mul_of_nonneg_left hh hm.le]

theorem gamma_mono {L : ℕ} {h : ℝ} (hs : Spectral L h) :
    MonotoneOn (Gamma L h) (Ioi 0) := by
  have hC := C_pos
  intro a ha b hb hab
  by_cases haC : a ≤ C
  · rw [Gamma, if_pos haC]
    exact gamma_one_le hs hb
  · have ha' := lt_of_not_ge haC
    have hb' := ha'.trans_le hab
    let t := fun x => 2 * C / (x + C)
    have ht (x : ℝ) (hx : C < x) : t x ∈ Set.Ioo 0 1 := by
      have hx' : 0 < x + C := by linarith
      exact ⟨div_pos (by positivity) hx', (div_lt_one hx').mpr (by linarith)⟩
    have htba : t b ≤ t a :=
      div_le_div_of_nonneg_left (by positivity) (by linarith) (by linarith)
    have hh := log_ratio_antitone (ht b hb') (ht a ha') htba
    have hf := fejerFactor_mono hs.1
      (show 0 < a + 3 * C by linarith) (show 0 < b + 3 * C by linarith)
      (show a + 3 * C ≤ b + 3 * C from add_le_add hab le_rfl)
    have hf0 : 0 ≤ fejerFactor L (a + 3 * C) := hs.2.2.2.trans
      (fejerFactor_mono hs.1 (show 0 < 3 * C by positivity) (show 0 < a + 3 * C by linarith)
        (by linarith))
    have hx : 0 < (b + 3 * C) * spanLog b C := mul_pos (by linarith) (spanLog_pos hC hb')
    have hy := span_depth_anti hC ha' hb' hab
    have hz : fejerFactor L (a + 3 * C) / ((a + 3 * C) * spanLog a C) ≤
        fejerFactor L (b + 3 * C) / ((b + 3 * C) * spanLog b C) :=
      (div_le_div_of_nonneg_left hf0 hx hy).trans (div_le_div_of_nonneg_right hf hx.le)
    rw [Gamma, if_neg haC, Gamma, if_neg hb'.not_ge]
    change 1 + (Real.log (1 + t a) + h * fejerFactor L (a + 3 * C) / (a + 3 * C)) /
      (-Real.log (1 - t a)) ≤ 1 + (Real.log (1 + t b) +
        h * fejerFactor L (b + 3 * C) / (b + 3 * C)) / (-Real.log (1 - t b))
    rw [add_div, add_div, div_div, div_div, mul_div_assoc, mul_div_assoc]
    have he (x : ℝ) (hx : C < x) : -Real.log (1 - t x) = spanLog x C := (spanLog_eq hC hx).symm
    have hza := mul_le_mul_of_nonneg_left hz hs.2.1
    dsimp only at hh
    rw [he a ha', he b hb'] at hh ⊢
    linarith

end
end BoydClean.Below
