import GodelMonodromy.BoydClean.Reciprocal.Basic
import GodelMonodromy.BoydClean.Reciprocal.Robinson
import GodelMonodromy.BoydClean.Reciprocal.Capacity

namespace BoydClean.Reciprocal
open Polynomial
open scoped ComplexConjugate
noncomputable section

/-- Robinson restricted to reciprocal square roots and symmetric Laurent
polynomials p(z + 1/z). The extreme powers are ±deg p, both monic. -/
def RobinsonCriterion : Prop :=
  ∀ {D : ℤ[X]} {d : ℕ} {g : PowerSeries ℤ} {E : Set ℂ} {F : ℂ → ℂ} {p : ℂ[X]},
    D.reverse = D → D.natDegree = 2 * d →
    g ^ 2 = ↑D → PowerSeries.constantCoeff g = 1 →
    IsCompact E → 0 ∉ E → (∀ z ∈ E, star z ∈ E) → IsConnected Eᶜ →
    DifferentiableOn ℂ F Eᶜ → (∀ z ∈ Eᶜ, F z ^ 2 = aeval z D) →
    p.Monic → 0 < p.natDegree → (∀ z ∈ E, ‖p.eval (z + z⁻¹)‖ < 1) → SqrtIsRational D

structure Cut (P : ℤ[X]) where
  E : Set ℂ
  compact : IsCompact E
  zero : 0 ∉ E
  symmetric : ∀ z ∈ E, star z ∈ E
  connected : IsConnected Eᶜ
  pairs : CirclePairs P E
  needles : ∀ w ∈ needleTips P, pairCut w (conj w)⁻¹ 1 ⊆ E

variable {P : ℤ[X]}

def Cut.image (c : Cut P) : Set ℂ := (fun z : ℂ => z + z⁻¹) '' c.E

/-- The arithmetic obstruction at radius one. No Chebyshev polynomial for
the Joukowski image can be strictly small on a cut carrying all the pairs. -/
theorem Cut.lower (c : Cut P) (hP : Admissible P) (hr : Reciprocal P)
    (hne : P.comp (-X) ≠ P) (hRob : RobinsonCriterion)
    (hs : tips (rts P) = circleTips P + needleTips P +
      (needleTips P).map (fun w => (conj w)⁻¹))
    {r : ℝ} (hcap : CapacityLE c.image r) : 1 ≤ r := by
  by_contra! h
  obtain ⟨p, hp, hn, hsmall⟩ := hcap 1 h
  obtain ⟨Q, R, hQ, hR, mq, mr, dq, dr, rq, rr, tq, tr, g, hg, hg2⟩ :=
    exists_integral_graeffe hP hr
  obtain ⟨pairs⟩ := pair_actual_tips mq mr tq tr hs c.pairs c.needles
  obtain ⟨F, hF, hsq⟩ := pairs.branch
  have rev : (Q * R).reverse = Q * R := by rw [reverse_mul_of_domain, rq, rr]
  have deg : (Q * R).natDegree = 2 * P.natDegree := by
    rw [natDegree_mul mq.ne_zero mr.ne_zero, dq, dr, two_mul]
  apply not_dimitrovSqrtRational hP hne
  refine ⟨Q, R, hQ, hR, hRob rev deg hg2 hg c.compact c.zero c.symmetric c.connected
    hF hsq hp hn ?_⟩
  intro z hz
  simpa only [one_pow] using hsmall _ ⟨z, hz, rfl⟩

end
end BoydClean.Reciprocal

#print axioms BoydClean.Reciprocal.Cut.lower
