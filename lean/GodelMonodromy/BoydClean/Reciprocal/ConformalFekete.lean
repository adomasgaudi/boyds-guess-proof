import GodelMonodromy.BoydClean.Reciprocal.Capacity
import Mathlib.LinearAlgebra.Lagrange
import Mathlib.Analysis.Complex.AbsMax

/-! Fekete partial fractions. If no monic polynomial separates K at scale t,
each cardinal polynomial of an extremal tuple has leading coefficient at most
t^(-(n-1)). This controls the reciprocal nodal polynomial away from K. -/
namespace BoydClean.Reciprocal
open Polynomial Finset
noncomputable section

variable {n : ℕ}

private def vand (v : Fin n → ℂ) : ℝ :=
  ∏ i, ∏ j ∈ univ.erase i, ‖v i - v j‖

private def remVand (v : Fin n → ℂ) (i : Fin n) : ℝ :=
  ∏ j ∈ univ.erase i, ∏ k ∈ (univ.erase j).erase i, ‖v j - v k‖

private theorem vand_factor (v : Fin n → ℂ) (i : Fin n) :
    vand v = (∏ j ∈ univ.erase i, ‖v i - v j‖) ^ 2 * remVand v i := by
  unfold vand remVand
  rw [← mul_prod_erase _ _ (mem_univ i), sq, mul_assoc]
  congr 1
  rw [← prod_mul_distrib]
  apply prod_congr rfl
  intro j hj
  rw [norm_sub_rev (v i), mul_prod_erase _ (fun k => ‖v j - v k‖) (mem_erase.mpr
    ⟨(ne_of_mem_erase hj).symm, mem_univ _⟩)]

private theorem vand_pos {v : Fin n → ℂ} (hv : Function.Injective v) : 0 < vand v := by
  apply prod_pos
  intro i _
  exact prod_pos fun j hj => norm_pos_iff.mpr (sub_ne_zero.mpr (hv.ne (ne_of_mem_erase hj).symm))

private theorem vand_inj {v : Fin n → ℂ} (hv : 0 < vand v) : Function.Injective v := by
  intro i j hij
  by_contra hn
  have he : ∏ k ∈ univ.erase i, ‖v i - v k‖ = 0 :=
    prod_eq_zero (mem_erase.mpr ⟨Ne.symm hn, mem_univ _⟩) (by simp [hij])
  rw [vand_factor v i, he] at hv
  norm_num at hv

private theorem extremal {K : Set ℂ} (hc : IsCompact K) (hi : K.Infinite) (n : ℕ) :
    ∃ v : Fin n → ℂ, Function.Injective v ∧ (∀ i, v i ∈ K) ∧
      ∀ i, ∀ z ∈ K, (∏ j ∈ univ.erase i, ‖z - v j‖) ≤ ∏ j ∈ univ.erase i, ‖v i - v j‖ := by
  let e := Fin.valEmbedding (n := n) |>.trans hi.natEmbedding
  let w := fun i : Fin n => (e i : ℂ)
  have hw : w ∈ Set.pi Set.univ (fun _ => K) := fun i _ => (e i).property
  have hp := vand_pos (v := w) fun i j h => e.injective (Subtype.ext h)
  have hcont : Continuous (vand (n := n)) := by unfold vand; fun_prop
  obtain ⟨v, hv, hmax⟩ := (isCompact_univ_pi fun _ : Fin n => hc).exists_isMaxOn
    ⟨w, hw⟩ hcont.continuousOn
  have hvi := vand_inj (hp.trans_le (hmax hw))
  refine ⟨v, hvi, fun i => hv i trivial, ?_⟩
  intro i z hz
  let u := Function.update v i z
  have hu : u ∈ Set.pi Set.univ (fun _ => K) := by
    intro j _
    by_cases h : j = i
    · simpa [u, h] using hz
    · simpa [u, h] using hv j trivial
  have hm : vand u ≤ vand v := hmax hu
  have he : remVand u i = remVand v i := by
    unfold remVand
    apply prod_congr rfl
    intro j hj
    apply prod_congr rfl
    intro k hk
    simp [u, ne_of_mem_erase hj, ne_of_mem_erase hk]
  have hr : 0 < remVand v i := by
    apply prod_pos
    intro j _
    exact prod_pos fun k hk => norm_pos_iff.mpr (sub_ne_zero.mpr
      (hvi.ne (ne_of_mem_erase (mem_of_mem_erase hk)).symm))
  have hu' : (∏ j ∈ univ.erase i, ‖u i - u j‖) = ∏ j ∈ univ.erase i, ‖z - v j‖ := by
    apply prod_congr rfl
    intro j hj
    simp [u, ne_of_mem_erase hj]
  rw [vand_factor u i, vand_factor v i, he, hu'] at hm
  exact le_of_sq_le_sq (le_of_mul_le_mul_right hm hr)
    (prod_nonneg fun _ _ => norm_nonneg _)


theorem fekete_bound {K : Set ℂ} (hc : IsCompact K) (hi : K.Infinite)
    {t : ℝ} (ht : 0 < t)
    (hbad : ∀ p : ℂ[X], p.Monic → 0 < p.natDegree →
      ∃ z ∈ K, t ^ p.natDegree ≤ ‖p.eval z‖) (hn : 2 ≤ n) :
    ∃ v : Fin n → ℂ, (∀ i, v i ∈ K) ∧ ∀ (x : ℂ) (δ : ℝ), 0 < δ →
      (∀ y ∈ K, δ ≤ ‖x - y‖) → δ * t ^ (n - 1) ≤ n * ∏ i, ‖x - v i‖ := by
  obtain ⟨v, hvi, hv, he⟩ := extremal hc hi n
  have hd (i : Fin n) : t ^ (n - 1) ≤ ∏ j ∈ univ.erase i, ‖v i - v j‖ := by
    let q : ℂ[X] := ∏ j ∈ univ.erase i, (X - C (v j))
    have hq : q.natDegree = n - 1 := by
      unfold q
      rw [natDegree_prod_of_monic _ _ (fun j _ => monic_X_sub_C _)]
      simp
    obtain ⟨z, hz, hh⟩ := hbad q (monic_prod_X_sub_C _ _) (by omega)
    rw [hq] at hh
    exact le_trans (by simpa [q, eval_prod, norm_prod] using hh) (he i z hz)
  refine ⟨v, hv, ?_⟩
  intro x δ hδ hx
  have hvx (i : Fin n) : x ≠ v i := sub_ne_zero.mp
    (norm_pos_iff.mp (hδ.trans_le (hx _ (hv i))))
  have hb (i : Fin n) : ‖(Lagrange.basis univ v i).eval x‖ * (δ * t ^ (n - 1)) ≤
      ∏ j, ‖x - v j‖ := by
    rw [Lagrange.eval_basis_not_at_node (mem_univ i) (hvx i), Lagrange.eval_nodal,
      Lagrange.nodalWeight, norm_mul, norm_mul, norm_inv, norm_prod, norm_prod]
    simp only [norm_inv, prod_inv_distrib]
    rw [mul_assoc]
    apply mul_le_of_le_one_right (prod_nonneg fun _ _ => norm_nonneg _)
    rw [← mul_inv, inv_mul_le_iff₀ (mul_pos ((pow_pos ht _).trans_le (hd i))
      (hδ.trans_le (hx _ (hv i)))), mul_one, mul_comm δ]
    exact mul_le_mul (hd i) (hx _ (hv i)) hδ.le ((pow_pos ht _).trans_le (hd i)).le
  have : Nonempty (Fin n) := ⟨⟨0, by omega⟩⟩
  have heval := congrArg (eval x) (Lagrange.sum_basis hvi.injOn
    (univ_nonempty : (univ : Finset (Fin n)).Nonempty))
  rw [eval_finsetSum, eval_one] at heval
  have hs := norm_sum_le univ (fun i => (Lagrange.basis univ v i).eval x)
  rw [heval, norm_one] at hs
  calc
    _ ≤ (∑ i, ‖(Lagrange.basis univ v i).eval x‖) * (δ * t ^ (n - 1)) :=
      le_mul_of_one_le_left (by positivity) hs
    _ ≤ _ := by
      rw [Finset.sum_mul]
      simpa using sum_le_sum (s := univ) (fun i _ => hb i)

end
end BoydClean.Reciprocal

#print axioms BoydClean.Reciprocal.fekete_bound
