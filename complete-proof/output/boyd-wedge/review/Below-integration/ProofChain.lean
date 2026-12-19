import Assembly
import Proximity
import Energy
import Coefficient
import Final
import Smyth

namespace BoydClean

open scoped Polynomial

namespace Below

theorem verifiedSmythMahler : SmythMahler := @BelowSmyth.smythMahler

/-- The strict bound in the paper's full mismatch-index range. -/
theorem house_pow_gt_of_index_certificates {rows : Fin 65 → Row}
    (certs : Certificates rows) {P : ℤ[X]} (hP : NonReciprocalUnit P)
    (h₃ : 3 * firstIndex P < P.natDegree) :
    plastic ^ ((3 : ℝ) / 2) < Real.exp (421807 / 1000000) ∧
      Real.exp (421807 / 1000000) < house P ^ P.natDegree := by
  refine ⟨Nine.plastic_threshold_lt, ?_⟩
  change 3 * m P < P.natDegree at h₃
  by_cases hn : 9 * m P ≤ P.natDegree
  · exact nine_index_strict hP hn
  · have hd : 0 < (P.natDegree : ℝ) := by exact_mod_cast hP.admissible.natDegree_pos
    have h₉' : (P.natDegree : ℝ) < 9 * (m P : ℝ) := by exact_mod_cast lt_of_not_ge hn
    have h₃' : (3 : ℝ) * (m P : ℝ) < P.natDegree := by exact_mod_cast h₃
    have hu₉ : (1 / 9 : ℝ) ≤ u P := (le_div_iff₀ hd).mpr (by linarith)
    have hu₃ : u P < 1 / 3 := (div_lt_iff₀ hd).mpr (by linarith)
    exact BelowRadial.house_pow_gt_of_cover energy_proof coefficients proximity
      certs hP hu₉ hu₃

/-- Strict bound in the middle degree range. -/
theorem house_pow_gt_of_certificates {rows : Fin 65 → Row} (certs : Certificates rows) {P : ℤ[X]}
    (hP : NonReciprocalUnit P) (hlo : 3 * kIn P < P.natDegree)
    (_hhi : P.natDegree < 9 * kIn P) :
    Real.exp (421807 / 1000000) < house P ^ P.natDegree :=
  (house_pow_gt_of_index_certificates certs hP
    ((Nat.mul_le_mul_left 3 (index_bound hP).1).trans_lt hlo)).2

end Below

/-- Boyd's inequality in all degrees, given the proofs for the frozen numerical rows. -/
theorem boyd_nonreciprocal_units_of_certificates {rows : Fin 65 → Below.Row}
    (certs : Below.Certificates rows) (P : ℤ[X])
    (hP : NonReciprocalUnit P) : BoydIneq plastic P := by
  rw [boydIneq_iff_house hP.admissible]
  by_cases h₃ : P.natDegree ≤ 3 * kIn P
  · exact Below.house_at_smyth_k_endpoint Below.verifiedSmythMahler hP h₃
  · by_cases h₉ : 9 * kIn P ≤ P.natDegree
    · exact (Nine.plastic_threshold_lt.trans (Nine.house_pow_gt_of_nine_unconditional hP h₉)).le
    · exact (Nine.plastic_threshold_lt.trans
        (Below.house_pow_gt_of_certificates certs hP (lt_of_not_ge h₃) (lt_of_not_ge h₉))).le

end BoydClean

#print axioms BoydClean.Below.house_pow_gt_of_index_certificates
#print axioms BoydClean.Below.house_pow_gt_of_certificates
#print axioms BoydClean.boyd_nonreciprocal_units_of_certificates
