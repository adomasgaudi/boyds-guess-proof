import GodelMonodromy.BoydClean.Reciprocal.HalisteSlit
import Mathlib.Analysis.Convex.Contractible
import Mathlib.AlgebraicTopology.FundamentalGroupoid.SimplyConnected

namespace BoydClean.Reciprocal
open Polynomial Metric
noncomputable section

theorem slitDomain_star (P : ℤ[X]) : StarConvex ℝ (0 : ℂ) (slitDomain P) := by
  intro z hz a b ha hb hab
  refine ⟨(convex_ball (0 : ℂ) 1) (mem_ball_self zero_lt_one) hz.1 ha hb hab, ?_⟩
  rw [smul_zero, zero_add]
  by_cases hb0 : b = 0
  · simpa [hb0] using radialCuts_zero P
  have hb' := lt_of_le_of_ne hb (Ne.symm hb0)
  intro h
  obtain ⟨w, hw, t, ht, he⟩ := Set.mem_iUnion₂.mp h
  have hw1 := norm_needleTip hw
  have ht0 : 0 ≤ t := le_trans (by positivity) ht.1
  have hz1 : ‖z‖ < 1 := by simpa [mem_ball] using hz.1
  have he' : ((t / b : ℝ) : ℂ) * w = z := by
    simp only [Complex.real_smul] at he
    rw [Complex.ofReal_div, div_mul_eq_mul_div, he, mul_div_cancel_left₀ _
      (Complex.ofReal_ne_zero.mpr hb0)]
  refine hz.2 (Set.mem_iUnion₂.mpr ⟨w, hw, t / b, ⟨?_, ?_⟩, he'⟩)
  · exact ht.1.trans ((le_div_iff₀ hb').mpr (mul_le_of_le_one_right ht0 (by linarith)))
  · rw [← he', norm_mul, Complex.norm_real, Real.norm_eq_abs, abs_of_nonneg
      (div_nonneg ht0 hb)] at hz1
    exact (le_mul_of_one_le_right (div_nonneg ht0 hb) hw1.le).trans hz1.le

theorem slitDomain_simplyConnected (P : ℤ[X]) : IsSimplyConnected (slitDomain P) := by
  have := (slitDomain_star P).contractibleSpace ⟨0, zero_mem_slitDomain P⟩
  exact inferInstanceAs (SimplyConnectedSpace (slitDomain P))

theorem slitDomain_conj {P : ℤ[X]} {z : ℂ} (hz : z ∈ slitDomain P) :
    star z ∈ slitDomain P := by
  refine ⟨by simpa [mem_ball] using hz.1, fun h => hz.2 ?_⟩
  have hc := radialCuts_conj h
  simpa using hc

end
end BoydClean.Reciprocal
