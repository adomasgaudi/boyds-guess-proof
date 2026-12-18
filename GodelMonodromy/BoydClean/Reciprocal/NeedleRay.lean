import GodelMonodromy.BoydClean.Reciprocal.AlternativeLabels
import Mathlib.Analysis.SpecialFunctions.Complex.Arg
namespace BoydClean.Reciprocal
open Real
open scoped ComplexConjugate
noncomputable section

def rayPoint (t : ℝ) : ℂ := Complex.exp (((2 * Real.pi * t : ℝ) : ℂ) * Complex.I)
theorem rayPoint_norm (t : ℝ) : ‖rayPoint t‖ = 1 := Complex.norm_exp_ofReal_mul_I _
theorem rayPoint_cont : Continuous rayPoint := by unfold rayPoint; fun_prop
theorem rayPoint_add (s t : ℝ) : rayPoint (s+t) = rayPoint s * rayPoint t := by
  simp only [rayPoint, mul_add, Complex.ofReal_add, add_mul, Complex.exp_add]
theorem rayPoint_neg (t : ℝ) : rayPoint (-t) = conj (rayPoint t) := by
  simp only [rayPoint, mul_neg, Complex.ofReal_neg, neg_mul, ← Complex.exp_conj, map_mul,
    Complex.conj_ofReal, Complex.conj_I]
theorem rayPoint_shift (t : ℝ) : rayPoint (t+1) = rayPoint t := by
  rw [rayPoint_add, show rayPoint 1 = 1 by simp [rayPoint], mul_one]
end
end BoydClean.Reciprocal