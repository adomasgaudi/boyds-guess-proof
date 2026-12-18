import GodelMonodromy.BoydClean.Statement
import Mathlib.Algebra.Polynomial.Degree.Lemmas

/-! Chebyshev upper bounds for logarithmic capacity. The definition uses monic
polynomials directly so a strict bound below one gives a usable witness. -/

namespace BoydClean.Reciprocal
open Polynomial
noncomputable section

def CapacityLE (K : Set ℂ) (r : ℝ) : Prop :=
  ∀ t : ℝ, r < t → ∃ p : ℂ[X], p.Monic ∧ 0 < p.natDegree ∧
    ∀ z ∈ K, ‖p.eval z‖ < t ^ p.natDegree

theorem CapacityLE.mono {K L : Set ℂ} {a b : ℝ} (h : CapacityLE L a)
    (hKL : K ⊆ L) (hab : a ≤ b) : CapacityLE K b := by
  intro t ht
  obtain ⟨p, hp, hn, hK⟩ := h t (hab.trans_lt ht)
  exact ⟨p, hp, hn, fun z hz => hK z (hKL hz)⟩

theorem capacityLE_preimage_monic {K : Set ℂ} {r : ℝ} {q : ℂ[X]}
    (h : CapacityLE K (r ^ q.natDegree)) (hr : 0 ≤ r) (hq : q.Monic)
    (hn : 0 < q.natDegree) : CapacityLE {z : ℂ | q.eval z ∈ K} r := by
  intro t ht
  obtain ⟨p, hp, hm, hK⟩ := h (t ^ q.natDegree) (pow_lt_pow_left₀ ht hr hn.ne')
  refine ⟨p.comp q, ?_, ?_, ?_⟩
  · rw [Monic, leadingCoeff_comp hn.ne', hp.leadingCoeff, hq.leadingCoeff, one_pow, mul_one]
  · rw [natDegree_comp]
    exact Nat.mul_pos hm hn
  · intro z hz
    rw [eval_comp, natDegree_comp, Nat.mul_comm, pow_mul]
    exact hK _ hz

theorem capacityLE_preimage_pow {K : Set ℂ} {r : ℝ} {J : ℕ}
    (h : CapacityLE K (r ^ J)) (hr : 0 ≤ r) (hJ : 0 < J) :
    CapacityLE {z : ℂ | z ^ J ∈ K} r := by
  simpa only [eval_pow, eval_X] using capacityLE_preimage_monic (q := (X : ℂ[X]) ^ J)
    (by simpa only [natDegree_X_pow] using h) hr (monic_X.pow J)
    (by simpa only [natDegree_X_pow] using hJ)

end
end BoydClean.Reciprocal
