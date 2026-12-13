import Mathlib
import GodelMonodromy.BoydAssembly
import GodelMonodromy.BoydTeam.T9.RecipT

/-!
# T9: Kronecker's theorem for admissible polynomials (discharges `KroneckerOff`)

AI-only (Lean team member T9, 12 Dec 2026), unrefereed.  New file; edits nothing.

If every complex root of a monic irreducible `P ∈ ℤ[X]` has modulus 1, then `P` is cyclotomic
(Kronecker 1857).  Proof: a root `α` generates the number field `K = ℚ(α)`; every embedding `K → ℂ` sends
`α` to a root of `P`, of modulus 1, so `α` is a root of unity (Mathlib's
`NumberField.Embeddings.pow_eq_one_of_norm_eq_one`); then `P` and `Φ_m` (`m` the order of `α`) are both the
minimal polynomial of `α` over `ℚ`, so `P = Φ_m`.  This contradicts `Admissible.noncyc`.
-/

namespace BoydTeam.T9

open Polynomial BoydAssembly IntermediateField

theorem kronecker_off : KroneckerOff := by
  intro P hP
  by_contra hall
  push Not at hall
  -- a root α
  have hne : rts P ≠ 0 := by
    intro h
    have h1 := card_rts hP.monic
    rw [h, Multiset.card_zero] at h1
    have := natDegree_pos hP
    omega
  obtain ⟨α, hα⟩ := Multiset.exists_mem_of_ne_zero hne
  have hαroot : aeval α P = 0 := (mem_aroots.mp hα).2
  have hintZ : IsIntegral ℤ α := ⟨P, hP.monic, by rw [← aeval_def]; exact hαroot⟩
  have hintQ : IsIntegral ℚ α := hintZ.tower_top
  let K := ℚ⟮α⟯
  have : FiniteDimensional ℚ K := adjoin.finiteDimensional hintQ
  have : NumberField K := ⟨⟩
  let x : K := AdjoinSimple.gen ℚ α
  have hx : algebraMap K ℂ x = α := AdjoinSimple.algebraMap_gen ℚ α
  have hxroot : aeval x P = 0 := by
    apply (algebraMap K ℂ).injective
    rw [map_zero, ← hαroot, ← hx]
    exact (aeval_algebraMap_apply ℂ x P).symm
  have hxint : IsIntegral ℤ x := ⟨P, hP.monic, by rw [← aeval_def]; exact hxroot⟩
  have hnorm : ∀ φ : K →+* ℂ, ‖φ x‖ = 1 := by
    intro φ
    apply hall
    rw [mem_aroots]
    refine ⟨hP.monic.ne_zero, ?_⟩
    have h := aeval_algHom_apply (φ.toIntAlgHom) x P
    rw [hxroot, map_zero] at h
    exact h
  obtain ⟨n, hn, hxn⟩ := NumberField.Embeddings.pow_eq_one_of_norm_eq_one K ℂ hxint hnorm
  have hαn : α ^ n = 1 := by
    rw [← hx, ← map_pow, hxn, map_one]
  have hfin : IsOfFinOrder α := isOfFinOrder_iff_pow_eq_one.mpr ⟨n, hn, hαn⟩
  have hprim := IsPrimitiveRoot.orderOf α
  have hpos : 0 < orderOf α := hfin.orderOf_pos
  have hcyc := cyclotomic_eq_minpoly_rat hprim hpos
  have hirrQ : Irreducible (P.map (algebraMap ℤ ℚ)) :=
    (hP.monic.irreducible_iff_irreducible_map_fraction_map).mp hP.irred
  have hPQ : P.map (algebraMap ℤ ℚ) = minpoly ℚ α :=
    minpoly.eq_of_irreducible_of_monic hirrQ (by rw [aeval_map_algebraMap]; exact hαroot)
      (hP.monic.map _)
  apply hP.noncyc (orderOf α)
  apply map_injective (algebraMap ℤ ℚ) (algebraMap ℤ ℚ).injective_int
  rw [hPQ, ← hcyc, map_cyclotomic]

/-- **The reciprocal row with Kronecker discharged**: given Theorem T alone. -/
theorem thmT_input' {θ : ℝ} (hθ : θ ^ 3 = θ + 1) (HT : TheoremT) :
    ∀ P : ℤ[X], Admissible P → Reciprocal P → BoydIneq θ P :=
  thmT_input hθ HT kronecker_off

/-- The reciprocal row from the capacity bookkeeping alone. -/
theorem thmT_input_of_cut' {θ : ℝ} (hθ : θ ^ 3 = θ + 1) (H : CutInput) :
    ∀ P : ℤ[X], Admissible P → Reciprocal P → BoydIneq θ P :=
  thmT_input hθ (theoremT_of_cut H) kronecker_off

end BoydTeam.T9

#print axioms BoydTeam.T9.kronecker_off
#print axioms BoydTeam.T9.thmT_input'
#print axioms BoydTeam.T9.thmT_input_of_cut'
