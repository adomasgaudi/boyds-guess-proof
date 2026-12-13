import GodelMonodromy.BoydTeam.T3.RemBound45

/-!
# T3: from `RemBound4/5` to the `hbb` alternative of `BoydF345Chain.Mode.bb` (AI-only, unrefereed, 12 Dec 2026)

m = 4, 5 analogues of T7's `hbb_of_rem3`.  If the remainder bound holds on an x-cell with the cell's I-box,
then at every configuration in the cell whose Schur data satisfy the box, either
`sig · I_m − 2 m sinh x < T` or `|S_m| < m`.  The second alternative: the cap `4 sinh x Π_{j≤m-2}(1-γj²) < 1`
and the product form of Lemma S0, `|S_m| ≤ 4 m sinh x Π_{j<m}(1-γj²)` (`BoydF345A.S0Index.lemma_S0`).
-/

namespace BoydTeam.T3

theorem one_sub_sq_mem {g : ℝ} (h : |g| ≤ 1) : 0 ≤ 1 - g ^ 2 ∧ 1 - g ^ 2 ≤ 1 := by
  constructor
  · have := sq_abs g; nlinarith [abs_nonneg g]
  · nlinarith [sq_nonneg g]

/-- **hbb_of_rem4.** -/
theorem hbb_of_rem4 {sig : ℤ} {x1 x2 lo1 hi1 lo2 hi2 lo3 hi3 T : ℚ}
    (hrem : RemBound4 sig x1 x2 lo1 hi1 lo2 hi2 lo3 hi3 T)
    {x Sm Im γ1 γ2 γ3 γ4 : ℝ} (hx1 : (x1 : ℝ) ≤ x) (hx2 : x ≤ (x2 : ℝ)) (hx0 : 0 ≤ x)
    (h1 : |γ1| ≤ 1) (h2 : |γ2| ≤ 1) (h3 : |γ3| ≤ 1) (h4 : |γ4| ≤ 1)
    (hl1 : (lo1 : ℝ) ≤ In1 x γ1) (hh1 : In1 x γ1 ≤ (hi1 : ℝ))
    (hl2 : (lo2 : ℝ) ≤ In2 x γ1 γ2) (hh2 : In2 x γ1 γ2 ≤ (hi2 : ℝ))
    (hl3 : (lo3 : ℝ) ≤ In3 x γ1 γ2 γ3) (hh3 : In3 x γ1 γ2 γ3 ≤ (hi3 : ℝ))
    (hI : Im = In4 x γ1 γ2 γ3 γ4)
    (hS0 : |Sm| ≤ 4 * 4 * Real.sinh x * ((1 - γ1 ^ 2) * (1 - γ2 ^ 2) * (1 - γ3 ^ 2))) :
    (sig : ℝ) * Im - 2 * 4 * Real.sinh x < (T : ℝ) ∨ |Sm| < 4 := by
  rcases hrem x γ1 γ2 γ3 γ4 hx1 hx2 h1 h2 h3 h4 hl1 hh1 hl2 hh2 hl3 hh3 with h | h
  · left; rw [hI]; exact h
  · right
    obtain ⟨a1, _⟩ := one_sub_sq_mem h1
    obtain ⟨a2, _⟩ := one_sub_sq_mem h2
    obtain ⟨a3, b3⟩ := one_sub_sq_mem h3
    have hsh : 0 ≤ Real.sinh x := Real.sinh_nonneg_iff.mpr hx0
    have hA : 0 ≤ 4 * Real.sinh x * (1 - γ1 ^ 2) * (1 - γ2 ^ 2) := by positivity
    have : 4 * Real.sinh x * (1 - γ1 ^ 2) * (1 - γ2 ^ 2) * (1 - γ3 ^ 2) ≤
        4 * Real.sinh x * (1 - γ1 ^ 2) * (1 - γ2 ^ 2) := by
      have := mul_le_mul_of_nonneg_left b3 hA; linarith
    nlinarith

/-- **hbb_of_rem5.** -/
theorem hbb_of_rem5 {sig : ℤ} {x1 x2 lo1 hi1 lo2 hi2 lo3 hi3 lo4 hi4 T : ℚ}
    (hrem : RemBound5 sig x1 x2 lo1 hi1 lo2 hi2 lo3 hi3 lo4 hi4 T)
    {x Sm Im γ1 γ2 γ3 γ4 γ5 : ℝ} (hx1 : (x1 : ℝ) ≤ x) (hx2 : x ≤ (x2 : ℝ)) (hx0 : 0 ≤ x)
    (h1 : |γ1| ≤ 1) (h2 : |γ2| ≤ 1) (h3 : |γ3| ≤ 1) (h4 : |γ4| ≤ 1) (h5 : |γ5| ≤ 1)
    (hl1 : (lo1 : ℝ) ≤ In1 x γ1) (hh1 : In1 x γ1 ≤ (hi1 : ℝ))
    (hl2 : (lo2 : ℝ) ≤ In2 x γ1 γ2) (hh2 : In2 x γ1 γ2 ≤ (hi2 : ℝ))
    (hl3 : (lo3 : ℝ) ≤ In3 x γ1 γ2 γ3) (hh3 : In3 x γ1 γ2 γ3 ≤ (hi3 : ℝ))
    (hl4 : (lo4 : ℝ) ≤ In4 x γ1 γ2 γ3 γ4) (hh4 : In4 x γ1 γ2 γ3 γ4 ≤ (hi4 : ℝ))
    (hI : Im = In5 x γ1 γ2 γ3 γ4 γ5)
    (hS0 : |Sm| ≤ 4 * 5 * Real.sinh x * ((1 - γ1 ^ 2) * (1 - γ2 ^ 2) * (1 - γ3 ^ 2) * (1 - γ4 ^ 2))) :
    (sig : ℝ) * Im - 2 * 5 * Real.sinh x < (T : ℝ) ∨ |Sm| < 5 := by
  rcases hrem x γ1 γ2 γ3 γ4 γ5 hx1 hx2 h1 h2 h3 h4 h5 hl1 hh1 hl2 hh2 hl3 hh3 hl4 hh4 with h | h
  · left; rw [hI]; exact h
  · right
    obtain ⟨a1, _⟩ := one_sub_sq_mem h1
    obtain ⟨a2, _⟩ := one_sub_sq_mem h2
    obtain ⟨a3, _⟩ := one_sub_sq_mem h3
    obtain ⟨a4, b4⟩ := one_sub_sq_mem h4
    have hsh : 0 ≤ Real.sinh x := Real.sinh_nonneg_iff.mpr hx0
    have hA : 0 ≤ 4 * Real.sinh x * (1 - γ1 ^ 2) * (1 - γ2 ^ 2) * (1 - γ3 ^ 2) := by positivity
    have : 4 * Real.sinh x * (1 - γ1 ^ 2) * (1 - γ2 ^ 2) * (1 - γ3 ^ 2) * (1 - γ4 ^ 2) ≤
        4 * Real.sinh x * (1 - γ1 ^ 2) * (1 - γ2 ^ 2) * (1 - γ3 ^ 2) := by
      have := mul_le_mul_of_nonneg_left b4 hA; linarith
    nlinarith

end BoydTeam.T3

#print axioms BoydTeam.T3.hbb_of_rem4
#print axioms BoydTeam.T3.hbb_of_rem5
