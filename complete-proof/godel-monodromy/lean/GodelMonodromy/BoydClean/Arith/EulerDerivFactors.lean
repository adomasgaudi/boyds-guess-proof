import GodelMonodromy.BoydClean.Basic.EulerDeriv
import Mathlib.Analysis.Complex.Basic

namespace BoydClean

open PowerSeries Finset

noncomputable section

def geomTail (ρ : ℂ) : ℂ⟦X⟧ := PowerSeries.mk fun n => if n = 0 then 0 else ρ ^ n

theorem coeff_geomTail (ρ : ℂ) {n : ℕ} (hn : 1 ≤ n) : coeff n (geomTail ρ) = ρ ^ n := by
  simp [geomTail, show n ≠ 0 by omega]

theorem geomTail_mul (ρ : ℂ) : geomTail ρ * (1 - C ρ * X) = C ρ * X := by
  ext n
  rcases n with _ | k
  · simp [geomTail]
  · rw [show geomTail ρ * (1 - C ρ * X) = geomTail ρ - C ρ * (geomTail ρ * X) by ring, map_sub,
      coeff_C_mul, coeff_succ_mul_X, mul_comm (C ρ) X, coeff_succ_X_mul, coeff_C]
    rcases k with _ | k
    · simp [geomTail]
    · simp [geomTail, pow_succ]
      ring

theorem eulerDeriv_one_sub_C_mul_X (ρ : ℂ) :
    eulerDeriv (1 - C ρ * X : ℂ⟦X⟧) = -geomTail ρ * (1 - C ρ * X) := by
  have hsub : eulerDeriv (1 - C ρ * X : ℂ⟦X⟧) = -(C ρ * X) := by
    ext n
    rcases n with _ | _ | n <;> simp [coeff_eulerDeriv, coeff_one, coeff_X, coeff_C_mul]
  rw [hsub, neg_mul, geomTail_mul]

theorem eulerDeriv_X_sub_C (ρ : ℂ) (hρ : ρ ≠ 0) :
    eulerDeriv (X - C ρ : ℂ⟦X⟧) = -geomTail ρ⁻¹ * (X - C ρ) := by
  have hc : (-ρ) * ρ⁻¹ = -1 := by field_simp
  have e : (X - C ρ : ℂ⟦X⟧) = C (-ρ) * (1 - C ρ⁻¹ * X) := by
    rw [mul_sub, mul_one, ← mul_assoc, ← map_mul, hc, map_neg, map_neg, map_one]
    ring
  rw [e, eulerDeriv_mul, eulerDeriv_C, eulerDeriv_one_sub_C_mul_X]
  ring

theorem eulerDeriv_multiset_prod {ι : Type*} (s : Multiset ι) (g L : ι → ℂ⟦X⟧)
    (h : ∀ i ∈ s, eulerDeriv (g i) = L i * g i) :
    eulerDeriv (s.map g).prod = (s.map L).sum * (s.map g).prod := by
  induction s using Multiset.induction_on with
  | empty => simpa using eulerDeriv_C (1 : ℂ)
  | cons a s ih =>
    simp only [Multiset.map_cons, Multiset.prod_cons, Multiset.sum_cons]
    rw [eulerDeriv_mul, h a (Multiset.mem_cons_self a s),
      ih (fun i hi => h i (Multiset.mem_cons_of_mem hi))]
    ring

theorem eulerDeriv_map (φ : ℝ⟦X⟧) :
    eulerDeriv (map (algebraMap ℝ ℂ) φ) = map (algebraMap ℝ ℂ) (eulerDeriv φ) := by
  ext n
  simp [coeff_eulerDeriv]

end

end BoydClean
