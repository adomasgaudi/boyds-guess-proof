import GodelMonodromy.BoydClean.Reciprocal.HalisteSlit
import Mathlib.Analysis.Complex.RemovableSingularity

namespace BoydClean.Reciprocal
open Polynomial Set Metric
noncomputable section
variable {P : ℤ[X]} {f : ℂ → ℂ}

theorem slit_dslope_ne_zero (hb : BijOn f (slitDomain P) (ball 0 1))
    (h0 : f 0 = 0) (hd : deriv f 0 ≠ 0) {z : ℂ} (hz : z ∈ slitDomain P) :
    dslope f 0 z ≠ 0 := by
  by_cases hn : z = 0
  · simpa [hn] using hd
  rw [dslope_of_ne _ hn, slope_def_field, h0, sub_zero, sub_zero]
  exact div_ne_zero (fun he => hn (hb.injOn hz (zero_mem_slitDomain P)
    (he.trans h0.symm))) hn

/-- Cancel the pole at zero of the Joukowski transform of the slit map. -/
def slitTest (f : ℂ → ℂ) (z : ℂ) := z * f z + (dslope f 0 z)⁻¹

theorem slitTest_diff (hf : DifferentiableOn ℂ f (slitDomain P))
    (hb : BijOn f (slitDomain P) (ball 0 1)) (h0 : f 0 = 0) (hd : deriv f 0 ≠ 0) :
    DifferentiableOn ℂ (slitTest f) (slitDomain P) := by
  have hs := (Complex.differentiableOn_dslope
    ((isOpen_slitDomain P).mem_nhds (zero_mem_slitDomain P))).mpr hf
  exact (differentiableOn_id.mul hf).add (hs.inv (fun _ hz => slit_dslope_ne_zero hb h0 hd hz))

theorem slitTest_zero (f : ℂ → ℂ) : slitTest f 0 = (deriv f 0)⁻¹ := by
  simp [slitTest]

theorem slitTest_div (h0 : f 0 = 0) {z : ℂ} (hz : z ≠ 0) :
    slitTest f z / z = f z + (f z)⁻¹ := by
  rw [slitTest, dslope_of_ne _ hz, slope_def_field, h0, sub_zero, sub_zero, inv_div,
    add_div, mul_div_cancel_left₀ _ hz, div_eq_mul_inv z, mul_div_cancel_left₀ _ hz]

#print axioms slitTest_diff
#print axioms slitTest_div

end
end BoydClean.Reciprocal
