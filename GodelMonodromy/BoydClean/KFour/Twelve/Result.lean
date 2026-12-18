import GodelMonodromy.BoydClean.KFour.Twelve.Stretch
import GodelMonodromy.BoydClean.KFive.Unified.Rows
import GodelMonodromy.BoydClean.KFour.Twelve.Tests

namespace BoydClean.Twelve
open PowerSeries Fifteen

private theorem discrete {r : ℝ} (hr : 1 ≤ r) {z k : ℤ} (hz : z ≠ 0)
    (h : (40/61 : ℝ)^2 + (40/61*r*z)^2 + (40/61*r^2*k)^2 ≤ 1.283) :
    |(z : ℝ)| = 1 ∧ k = 0 := by
  have hr₂ : 1 ≤ r^2 := by nlinarith
  have hz₁ : 1 ≤ |(z : ℝ)| := by exact_mod_cast Int.one_le_abs hz
  have hz₂ : 1 ≤ (z : ℝ)^2 := by nlinarith [sq_abs (z : ℝ)]
  have l₁ := mul_le_mul_of_nonneg_right hr₂ (sq_nonneg (z : ℝ))
  have l₂ := mul_le_mul_of_nonneg_right (show 1 ≤ (r^2)^2 by nlinarith) (sq_nonneg (k : ℝ))
  simp only [mul_pow] at h
  have bound : (z : ℝ)^2 + (k : ℝ)^2 < 2 := by linarith only [h,l₁,l₂]
  have hk : k = 0 := by
    by_contra hn
    have hk' : 1 ≤ |(k : ℝ)| := by exact_mod_cast Int.one_le_abs hn
    nlinarith [sq_abs (k : ℝ)]
  refine ⟨le_antisymm ?_ hz₁,hk⟩
  have hz' : |z| ≤ 1 := by
    by_contra h'
    have hz'' : 2 ≤ |(z : ℝ)| := by exact_mod_cast (show 2 ≤ |z| by omega)
    nlinarith [sq_abs (z : ℝ),sq_nonneg (k : ℝ)]
  exact_mod_cast hz'

private theorem separation {r u : ℝ} (hr : 1 + 0.42*u ≤ r) (hu : 12*u ≤ 1) :
    5.96 + 18.5*(0.81*u) <
      (40/61 : ℝ)^2 + (40/61*(r+2))^2 + (40/61*(2*r+0.5))^2 := by
  nlinarith only [hr,hu,sq_nonneg (r-1)]

theorem impossible {m : ℕ} (hm : 1 ≤ m) {r u : ℝ} (hu₀ : 0 ≤ u) (hu : 12*u ≤ 1)
    (hr : 1 + 0.42*u ≤ r) {z k : ℤ} (hz : z ≠ 0)
    {g E : ℝ⟦X⟧} (hg : IsSchur g)
    (h₀ : coeff 0 (g*E) = 40/61)
    (h₁ : coeff m (g*E) = 40/61*r*z)
    (h₂ : coeff (2*m) (g*E) = 40/61*r^2*k)
    (h : normSum m E ≤ 1.283)
    (h' : ∀ σ : ℝ, |σ| = 1 → normSum m (E * test m σ) ≤ 5.96 + 18.5*(0.81*u)) :
    False := by
  have lo := (lower hm (g*E)).trans ((hg _ E).trans h)
  rw [h₀,h₁,h₂] at lo
  obtain ⟨hs,rfl⟩ := discrete (by linarith) hz lo
  have hs' : (z : ℝ)^2 = 1 := by rw [← sq_abs,hs,one_pow]
  have b := (lower hm (g*(E * test m z))).trans ((hg _ _).trans (h' z hs))
  obtain ⟨b₀,b₁,b₂⟩ := test_main hm (z : ℝ) (g*E)
  rw [← mul_assoc g E, b₀,b₁,b₂,h₀,h₁,h₂, Int.cast_zero,mul_zero,zero_add] at b
  have t₁ : (40/61*r*z + 2*(z : ℝ)*(40/61))^2 = (40/61*(r+2))^2 := by
    rw [show (40/61*r*z + 2*(z : ℝ)*(40/61)) = 40/61*(r+2)*z by ring, mul_pow, hs', mul_one]
  have t₂ : 2*(z : ℝ)*(40/61*r*z) + 0.5*(40/61) = 40/61*(2*r+0.5) := by
    linear_combination (2*(40/61)*r)*hs'
  rw [t₁,t₂] at b
  exact (separation hr hu).not_ge b

end BoydClean.Twelve

namespace BoydClean
open scoped Polynomial
open PowerSeries Real

/-- Two Schur tests through twice the first asymmetric index. -/
theorem boyd_index_four_twelve {P : ℤ[X]} (hP : NonReciprocalUnit P)
    (hm : firstIndex P = 4)
    (hd₄ : 48 ≤ P.natDegree) : BoydIneq plastic P := by
  have hl : 12 * firstIndex P ≤ P.natDegree := by omega
  let d : ℝ := P.natDegree
  let m := firstIndex P
  have hd : 0 < d := by unfold d; exact_mod_cast hP.admissible.natDegree_pos
  have hu : 12 * ((m : ℝ) / d) ≤ 1 := by
    rw [← mul_div_assoc, div_le_iff₀ hd, one_mul]
    unfold m d; exact_mod_cast hl
  let R := exp (log (61/40) / d)
  have hR : 1 < R := Real.one_lt_exp_iff.mpr (div_pos (Real.log_pos (by norm_num)) hd)
  have hr0 : 0 < R := by linarith
  have hdR : R ^ P.natDegree = 61 / 40 := by
    change exp (log (61/40) / d) ^ P.natDegree = _
    rw [← Real.exp_nat_mul, show (P.natDegree : ℝ) = d from rfl, mul_div_cancel₀ _ hd.ne',
      Real.exp_log (by norm_num)]
  have hr : 1 + 0.42 * ((m : ℝ)/d) ≤ R^m := by
    unfold R
    rw [← Real.exp_nat_mul]
    refine le_trans ?_ (Real.add_one_le_exp _)
    have h := mul_le_mul_of_nonneg_right Twelve.log_floor (by positivity : 0 ≤ (m : ℝ) / d)
    rw [add_comm (1 : ℝ)]
    exact add_le_add (h.trans_eq (by ring)) le_rfl
  by_contra hb
  have h : ∀ a ∈ rts P, ‖a‖ < R := by
    intro a ha
    by_contra! hle
    exact hb ⟨a, ha, plastic_rpow_three_halves_lt.le.trans
      (hdR.ge.trans (pow_le_pow_left₀ hr0.le hle P.natDegree))⟩
  obtain ⟨g,E,a,hg,h₀,hc,hlg,he⟩ := Twelve.correction hP hR h hdR hl
  obtain ⟨h₁,h₂⟩ := Twelve.inputs hm h₀ hlg (by
    change 0.81 * ((m : ℝ) / d) ≤ 0.0675
    linarith only [hu]) he
  refine Twelve.impossible (m := m) hP.one_le_firstIndex (by positivity) hu hr
    (k := coeff (2*m) (recipRatio P)) (firstCoeff_ne_zero hP.monic hP.unit hP.notReciprocal)
    hg ?_ (hc m) ?_ h₁ h₂
  · rw [hc, coeff_zero_eq_constantCoeff_apply, constantCoeff_recipRatio hP.unit]
    norm_num
  rw [hc, show R ^ (2*m) = (R^m)^2 by rw [Nat.mul_comm 2 m, pow_mul]]

theorem boyd_k_four_twelve {P : ℤ[X]} (hP : Admissible P)
    (hn : ¬ Reciprocal P) (hk : kIn P = 4)
    (hd : 48 ≤ P.natDegree) : BoydIneq plastic P := by
  by_cases hu : IsUnit (P.coeff 0)
  · have H : NonReciprocalUnit P := ⟨hP,hu,hn⟩
    have hm := (index_bound H).1.trans_eq hk
    by_cases h3 : firstIndex P ≤ 3
    · exact Fifteen.index_le_three H h3
    exact boyd_index_four_twelve H (by omega) hd
  exact row_nonunit hP hu

end BoydClean
