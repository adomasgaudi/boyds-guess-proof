import GodelMonodromy.BoydTeam.T8.DPGlue
import GodelMonodromy.BoydTeam.T8.DPTreeProof

/-!
# T8: the k = 1 row, fully proved for degree `d ≥ 9`

AI-only (Lean team member T8, 13 Dec 2026), unrefereed.  New file, edits nothing.

An admissible non-reciprocal `P` with `P(0) = ±1`, exactly one root inside the unit circle, no root on it, and
degree `d ≥ 9` satisfies `house(P)^d ≥ θ^{3/2}`.  This combines `boyd_k1_of_tree` (DPGlue.lean) with
`dpTree_proved` (DPTreeProof.lean: the Dufresnoy–Pisot tree below 61/40, checked by the Lean kernel).
`BoydAssembly` treats `d ≤ 31` by the search row before the k = 1 case, so this covers the k = 1 row there.
With T1's `noUnimodularInput`, the hypothesis `NoUnimodularRoot P` is also discharged.
-/

namespace BoydTeam.T8

open BoydAssembly

/-- **Row k = 1 (d ≥ 9), no hypothesis.** -/
theorem boyd_k1_proved {θ : ℝ} (hθ : θ ^ 3 = θ + 1) {P : Polynomial ℤ} (hP : Admissible P)
    (hu : IsUnit (P.coeff 0)) (hnr : ¬ Reciprocal P) (hk : kIn P = 1) (hnu : NoUnimodularRoot P)
    (hd : 9 ≤ P.natDegree) : BoydIneq θ P :=
  boyd_k1_of_tree hθ dpTree_proved hP hu hnr hk hnu hd

end BoydTeam.T8

#print axioms BoydTeam.T8.dpTree_proved
#print axioms BoydTeam.T8.boyd_k1_proved
