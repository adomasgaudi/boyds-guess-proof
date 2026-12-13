import GodelMonodromy.BoydClean.Certificate.CertBound

namespace BoydClean

theorem affine_le_max_ends {p q t t1 t2 : ℝ} (h1 : t1 ≤ t) (h2 : t ≤ t2) :
    p + q * t ≤ max (p + q * t1) (p + q * t2) := by
  rcases le_total 0 q with hq | hq
  · exact le_max_of_le_right (by nlinarith)
  · exact le_max_of_le_left (by nlinarith)

theorem max2_affine_le_max_ends {p1 q1 p2 q2 t t1 t2 : ℝ} (h1 : t1 ≤ t) (h2 : t ≤ t2) :
    max (p1 + q1 * t) (p2 + q2 * t) ≤
      max (max (p1 + q1 * t1) (p2 + q2 * t1)) (max (p1 + q1 * t2) (p2 + q2 * t2)) := by
  have a := affine_le_max_ends (p := p1) (q := q1) h1 h2
  have b := affine_le_max_ends (p := p2) (q := q2) h1 h2
  refine max_le ?_ ?_
  · refine le_trans a (max_le ?_ ?_)
    · exact le_max_of_le_left (le_max_left _ _)
    · exact le_max_of_le_right (le_max_left _ _)
  · refine le_trans b (max_le ?_ ?_)
    · exact le_max_of_le_left (le_max_right _ _)
    · exact le_max_of_le_right (le_max_right _ _)

theorem mul_max_zero {L0 y : ℝ} (hL : 0 ≤ L0) : L0 * max 0 y = max 0 (L0 * y) := by
  rcases le_total 0 y with hy | hy
  · rw [max_eq_right hy, max_eq_right (mul_nonneg hL hy)]
  · rw [max_eq_left hy, max_eq_left (mul_nonpos_of_nonneg_of_nonpos hL hy), mul_zero]

theorem certBound_le_max_ends_s (c : BudgetCoeffs) {L0 k s s1 s2 x : ℝ} (hL : 0 ≤ L0) (h1 : s1 ≤ s)
    (h2 : s ≤ s2) :
    certBound c L0 k s x ≤ max (certBound c L0 k s1 x) (certBound c L0 k s2 x) := by
  obtain ⟨a, lam, w0, w1⟩ := c
  simp only [certBound]

  have key : max 0 (a * (1 - k * s) + s * (k * w0 + w1 * x)) ≤
      max (max 0 (a * (1 - k * s1) + s1 * (k * w0 + w1 * x)))
          (max 0 (a * (1 - k * s2) + s2 * (k * w0 + w1 * x))) := by
    have e : ∀ t, a * (1 - k * t) + t * (k * w0 + w1 * x) = a + (k * w0 + w1 * x - a * k) * t := by
      intro t; ring
    rw [e s, e s1, e s2]
    have := affine_le_max_ends (p := a) (q := k * w0 + w1 * x - a * k) h1 h2
    refine max_le ?_ ?_
    · exact le_max_of_le_left (le_max_left _ _)
    · rcases le_total (a + (k * w0 + w1 * x - a * k) * s1) (a + (k * w0 + w1 * x - a * k) * s2)
      with h | h
      · rw [max_eq_right h] at this; exact le_max_of_le_right (le_trans this (le_max_right _ _))
      · rw [max_eq_left h] at this; exact le_max_of_le_left (le_trans this (le_max_right _ _))
  have := mul_le_mul_of_nonneg_left key hL
  rcases le_total (max 0 (a * (1 - k * s1) + s1 * (k * w0 + w1 * x)))
      (max 0 (a * (1 - k * s2) + s2 * (k * w0 + w1 * x))) with h | h
  · rw [max_eq_right h] at this
    exact le_max_of_le_right (by linarith)
  · rw [max_eq_left h] at this
    exact le_max_of_le_left (by linarith)

theorem certBound_le_max_ends_x (c : BudgetCoeffs) {L0 k s x x1 x2 : ℝ} (hL : 0 ≤ L0)
    (h1 : x1 ≤ x) (h2 : x ≤ x2) :
    certBound c L0 k s x ≤ max (certBound c L0 k s x1) (certBound c L0 k s x2) := by
  obtain ⟨a, lam, w0, w1⟩ := c
  have e : ∀ t, certBound ⟨a, lam, w0, w1⟩ L0 k s t =
      max (0 + lam * t) ((L0 * (a * (1 - k * s) + s * k * w0)) + (lam + L0 * s * w1) * t) := by
    intro t; unfold certBound; rw [mul_max_zero hL]
    rw [← max_add_add_left]; congr 1 <;> ring
  rw [e x, e x1, e x2]
  have := max2_affine_le_max_ends (p1 := 0) (q1 := lam) (p2 := L0 * (a * (1 - k * s) + s * k * w0))
    (q2 := lam + L0 * s * w1) h1 h2
  exact this

def cornerMax (f : ℝ → ℝ → ℝ) (s1 s2 x1 x2 : ℝ) : ℝ :=
  max (max (f s1 x1) (f s1 x2)) (max (f s2 x1) (f s2 x2))

theorem certBound_le_cornerMax (c : BudgetCoeffs) {L0 k s s1 s2 x x1 x2 : ℝ} (hL : 0 ≤ L0)
    (hs1 : s1 ≤ s) (hs2 : s ≤ s2) (hx1 : x1 ≤ x) (hx2 : x ≤ x2) :
    certBound c L0 k s x ≤ cornerMax (certBound c L0 k) s1 s2 x1 x2 := by
  unfold cornerMax
  have hs := certBound_le_max_ends_s c (k := k) (x := x) hL hs1 hs2
  have ha := certBound_le_max_ends_x c (k := k) (s := s1) hL hx1 hx2
  have hb := certBound_le_max_ends_x c (k := k) (s := s2) hL hx1 hx2
  refine le_trans hs (max_le ?_ ?_)
  · exact le_trans ha (le_max_left _ _)
  · exact le_trans hb (le_max_right _ _)

end BoydClean
