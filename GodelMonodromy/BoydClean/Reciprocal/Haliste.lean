import GodelMonodromy.BoydClean.Reciprocal.Capacity
import Mathlib.Analysis.Complex.Basic
import Mathlib.Algebra.Polynomial.Roots

/-!
The transfinite diameter formulation in BoydTeam/T9/RecipT.lean can be used
to obtain monic polynomial witnesses without requiring equilibrium measures.
We use the contrapositive: if every monic polynomial is large somewhere,
greedy insertion produces well-separated tuples at every order.
-/
namespace BoydClean.Reciprocal

open Polynomial Real
noncomputable section

def pairProduct {K : Set ℂ} {n : ℕ} (z : Fin n → K) : ℝ :=
  ∏ i : Fin n, ∏ j : Fin n, if i < j then ‖((z i : ℂ) - z j)‖ else 1

theorem pairProduct_cons {K : Set ℂ} {n : ℕ} (z : Fin n → K) (x : K) :
    pairProduct (Fin.cons x z) =
      (∏ j : Fin n, ‖(x : ℂ) - z j‖) * pairProduct z := by
  unfold pairProduct
  rw [Fin.prod_univ_succ]
  simp [Fin.prod_univ_succ]

theorem greedy_pairProduct {K : Set ℂ} (hK : K.Nonempty) {t : ℝ} (ht : 0 < t)
    (h : ∀ p : ℂ[X], p.Monic → 0 < p.natDegree →
      ∃ x ∈ K, t ^ p.natDegree ≤ ‖p.eval x‖) (n : ℕ) :
    ∃ z : Fin n → K, t ^ ((n : ℝ) * (n - 1) / 2) ≤ pairProduct z := by
  induction n with
  | zero => exact ⟨Fin.elim0, by simp [pairProduct]⟩
  | succ n ih =>
    obtain ⟨z, hz⟩ := ih
    obtain ⟨x, hx⟩ : ∃ x : K, t ^ n ≤ ∏ j : Fin n, ‖(x : ℂ) - z j‖ := by
      by_cases hn : n = 0
      · subst n
        exact ⟨hK.to_subtype.some, by simp⟩
      let p : ℂ[X] := ∏ j, (X - C (z j : ℂ))
      have hp : p.natDegree = n := by
        unfold p
        rw [natDegree_prod_of_monic _ _ (fun j _ => monic_X_sub_C _)]
        simp
      obtain ⟨x, hx, hpx⟩ := h p (monic_prod_X_sub_C _ _) (hp.symm ▸ Nat.pos_of_ne_zero hn)
      rw [hp] at hpx
      exact ⟨⟨x, hx⟩, by simpa [p, eval_prod, norm_prod] using hpx⟩
    refine ⟨Fin.cons x z, ?_⟩
    rw [pairProduct_cons, Nat.cast_succ, show ((n : ℝ) + 1) * (n + 1 - 1) / 2 =
      (n : ℝ) + n * (n - 1) / 2 by ring, Real.rpow_add ht, Real.rpow_natCast]
    exact mul_le_mul hx hz (by positivity) (le_trans (by positivity) hx)


def tdN (K : Set ℂ) (n : ℕ) : ℝ :=
  ⨆ z : Fin n → K, pairProduct z ^ ((2 : ℝ) / ((n : ℝ) * (n - 1)))

def tdCap (K : Set ℂ) : ℝ :=
  ⨅ n : {n : ℕ // 2 ≤ n}, tdN K n

theorem pairProduct_nonneg {K : Set ℂ} {n : ℕ} (z : Fin n → K) : 0 ≤ pairProduct z := by
  unfold pairProduct
  apply Finset.prod_nonneg
  intro i _
  apply Finset.prod_nonneg
  intro j _
  split <;> positivity

theorem tdN_lower {K : Set ℂ} {D : ℝ} (hD : 1 ≤ D)
    (hb : ∀ x y : K, ‖(x : ℂ) - y‖ ≤ D) {n : ℕ} (hn : 2 ≤ n) (z : Fin n → K) :
    pairProduct z ^ ((2 : ℝ) / ((n : ℝ) * (n - 1))) ≤ tdN K n := by
  have hn' : 2 ≤ (n : ℝ) := by exact_mod_cast hn
  unfold tdN
  refine le_ciSup (f := fun w : Fin n → K => pairProduct w ^ ((2 : ℝ) / ((n : ℝ) * (n - 1)))) ?_ z
  refine ⟨((D ^ n) ^ n) ^ ((2 : ℝ) / ((n : ℝ) * (n - 1))), ?_⟩
  rintro _ ⟨w, rfl⟩
  have hsub : 0 ≤ (n : ℝ) - 1 := by linarith
  refine Real.rpow_le_rpow (pairProduct_nonneg w) ?_ (by positivity)
  have he : (D ^ n) ^ n = ∏ _i : Fin n, ∏ _j : Fin n, D := by simp
  rw [he]
  apply Finset.prod_le_prod₀
  · intro i _
    apply Finset.prod_nonneg
    intro j _
    split <;> positivity
  intro i _
  apply Finset.prod_le_prod₀
  · intro j _
    split <;> positivity
  intro j _
  split
  · exact hb _ _
  · exact hD


/-- The upper-bound direction of the Chebyshev–Fekete equivalence. -/
theorem capacityLE_of_tdCap_le_bounded {K : Set ℂ} {r D : ℝ} (hr : 0 ≤ r)
    (hD : 1 ≤ D) (hb : ∀ x y : K, ‖(x : ℂ) - y‖ ≤ D) (h : tdCap K ≤ r) :
    CapacityLE K r := by
  intro t ht
  by_cases hK : K.Nonempty
  · by_contra hbad
    push Not at hbad
    have ht' := hr.trans_lt ht
    apply (not_le_of_gt ht)
    refine le_trans ?_ h
    let : Nonempty {n : ℕ // 2 ≤ n} := ⟨⟨2, le_rfl⟩⟩
    apply le_ciInf
    rintro ⟨n, hn⟩
    obtain ⟨z, hz⟩ := greedy_pairProduct hK ht' hbad n
    refine le_trans ?_ (tdN_lower hD hb hn z)
    have hn' : 2 ≤ (n : ℝ) := by exact_mod_cast hn
    have h1 : 0 < (n : ℝ) - 1 := by linarith
    have h2 : 0 < (n : ℝ) := by linarith
    calc
      t = t ^ (((n : ℝ) * (n - 1) / 2) * (2 / ((n : ℝ) * (n - 1)))) := by
        rw [show ((n : ℝ) * (n - 1) / 2) * (2 / ((n : ℝ) * (n - 1))) = 1 by
          field_simp, Real.rpow_one]
      _ ≤ _ := by
        rw [Real.rpow_mul ht'.le]
        exact Real.rpow_le_rpow (by positivity) hz (by positivity)
  · exact ⟨X, monic_X, by simp, fun z hz => (hK ⟨z, hz⟩).elim⟩

theorem capacityLE_of_tdCap_le {K : Set ℂ} {r : ℝ} (hr : 0 ≤ r)
    (hb : ∀ x : K, ‖(x : ℂ)‖ = 1) (h : tdCap K ≤ r) : CapacityLE K r := by
  refine capacityLE_of_tdCap_le_bounded hr (D := 2) (by norm_num) ?_ h
  intro x y
  exact (norm_sub_le _ _).trans (by rw [hb x, hb y]; norm_num)

#print axioms capacityLE_of_tdCap_le
#print axioms tdN_lower


def arc (t ℓ : ℝ) : Set ℂ :=
  {z | ∃ u ∈ Set.Icc t (t + ℓ), z = Complex.exp (u * Complex.I)}

theorem arc_norm {t ℓ : ℝ} {z : ℂ} (hz : z ∈ arc t ℓ) : ‖z‖ = 1 := by
  obtain ⟨u, _, rfl⟩ := hz
  exact Complex.norm_exp_ofReal_mul_I u

/-- K. Haliste, On an extremal configuration for capacity (1989), Theorem 1.
This is the comparison to be proved for arbitrary placements of the arcs. -/
def HalisteStatement : Prop :=
  ∀ (n : ℕ), 1 ≤ n → ∀ t ℓ : Fin n → ℝ, (∀ k, 0 ≤ ℓ k) → ∑ k, ℓ k ≤ 2 * π →
    Pairwise (fun i j => Disjoint (arc (t i) (ℓ i)) (arc (t j) (ℓ j))) →
    tdCap (⋃ k, arc (t k) (ℓ k)) ≤ Real.sin ((∑ k, ℓ k) / 4) ^ ((1 : ℝ) / n)

theorem haliste_capacity (h : HalisteStatement) {J : ℕ} (hJ : 1 ≤ J) (t ℓ : Fin J → ℝ)
    (hl : ∀ i, 0 ≤ ℓ i)
    (hd : Pairwise (fun i j => Disjoint (arc (t i) (ℓ i)) (arc (t j) (ℓ j))))
    {a : ℝ} (ha : 0 ≤ a) (hs : ∑ i, ℓ i = 2 * π * (1 - a)) :
    ∃ r : ℝ, 0 ≤ r ∧ r ^ J = Real.cos (π * a / 2) ∧ CapacityLE (⋃ k, arc (t k) (ℓ k)) r := by
  have hL : ∑ i, ℓ i ≤ 2 * π := by rw [hs]; nlinarith [Real.pi_pos]
  have h0 : 0 ≤ ∑ i, ℓ i := Finset.sum_nonneg fun i _ => hl i
  have hp : 0 ≤ Real.sin ((∑ i, ℓ i) / 4) :=
    Real.sin_nonneg_of_nonneg_of_le_pi (by positivity) (by linarith [Real.pi_pos])
  refine ⟨_, Real.rpow_nonneg hp ((1 : ℝ) / J), ?_, capacityLE_of_tdCap_le
    (by positivity) ?_ (h J hJ t ℓ hl hL hd)⟩
  · have hJ' : (J : ℝ) ≠ 0 := by exact_mod_cast (show J ≠ 0 by omega)
    rw [← Real.rpow_mul_natCast hp, div_mul_cancel₀ _ hJ', Real.rpow_one, hs,
      show 2 * π * (1 - a) / 4 = π / 2 - π * a / 2 by ring, Real.sin_pi_div_two_sub]
  · intro x
    obtain ⟨i, hi⟩ := Set.mem_iUnion.mp x.property
    exact arc_norm hi

#print axioms haliste_capacity
end
end BoydClean.Reciprocal
