import GodelMonodromy.BoydClean.Reciprocal.Haliste
import GodelMonodromy.BoydClean.Reciprocal.HalisteEnergy
import Mathlib.Algebra.Order.BigOperators.Expect

/-!
A boundary transfer for compact subsets of the unit circle under a
normalized finite Blaschke quotient. We sample the image with replacement
at a fixed order witnessing the transfinite diameter bound. Compactness
makes the estimate uniform at radii near one. In the source the greedy
construction gives tuples of arbitrarily high order, so the diagonal
energy can be absorbed in the strict margin.
-/
namespace BoydClean.Reciprocal
open Filter Real
open scoped ComplexConjugate BigOperators Topology
noncomputable section

/-- All two-point interactions i < j, counted once. -/
def pairSum {ι : Type*} {k : ℕ} (H : ι → ι → ℝ) (x : Fin k → ι) : ℝ :=
  ∑ i, ∑ j, if i < j then H (x i) (x j) else 0

theorem pairSum_cons {ι : Type*} {k : ℕ} (H : ι → ι → ℝ) (x : Fin k → ι) (a : ι) :
    pairSum H (Fin.cons a x) = (∑ j, H a (x j)) + pairSum H x := by
  unfold pairSum
  rw [Fin.sum_univ_succ]
  simp [Fin.sum_univ_succ]

/-- Sampling with replacement. A pair statistic of some k-tuple is at most
its expected value. The auxiliary one-point potential absorbs the first draw. -/
theorem sample_pairSum {ι : Type*} [Fintype ι] [Nonempty ι] (H : ι → ι → ℝ) (k : ℕ)
    (V : ι → ℝ) :
    ∃ x : Fin k → ι, pairSum H x + (∑ i, V (x i)) ≤
      k * (𝔼 i, V i) + (k : ℝ) * (k - 1) / 2 * (𝔼 i, 𝔼 j, H i j) := by
  induction k generalizing V with
  | zero => exact ⟨Fin.elim0, by simp [pairSum]⟩
  | succ k ih =>
    obtain ⟨a, _, ha⟩ := Finset.exists_le_of_expect_le (f := fun i =>
      V i + (k : ℝ) * (𝔼 j, H i j)) Finset.univ_nonempty le_rfl
    obtain ⟨x, hx⟩ := ih (fun i => V i + H a i)
    rw [Finset.expect_add_distrib, ← Finset.mul_expect] at ha
    rw [Finset.expect_add_distrib, Finset.sum_add_distrib] at hx
    refine ⟨Fin.cons a x, ?_⟩
    rw [pairSum_cons, Fin.sum_univ_succ, Nat.cast_succ]
    simp only [Fin.cons_zero, Fin.cons_succ]
    linarith

theorem kernel_product_log {k : ℕ} (x : Fin k → ℂ) (hx : ∀ i, ‖x i‖ < 1) :
    Real.log (∏ i, ∏ j, if i < j then ‖1 - x i * conj (x j)‖ else 1) =
      -pairSum diskKernel x := by
  have hn (i j : Fin k) : (if i < j then ‖1 - x i * conj (x j)‖ else 1) ≠ 0 := by
    split
    · apply norm_ne_zero_iff.mpr
      apply sub_ne_zero.mpr
      intro h
      have hh : ‖x i * conj (x j)‖ < 1 := by
        rw [norm_mul, Complex.norm_conj]
        exact (mul_le_of_le_one_right (norm_nonneg _) (hx j).le).trans_lt (hx i)
      rw [← h, norm_one] at hh
      exact lt_irrefl _ hh
    · exact one_ne_zero
  rw [Real.log_prod (fun i _ => Finset.prod_ne_zero_iff.mpr fun j _ => hn i j)]
  unfold pairSum
  rw [← Finset.sum_neg_distrib]
  apply Finset.sum_congr rfl
  intro i _
  rw [Real.log_prod (fun j _ => hn i j), ← Finset.sum_neg_distrib]
  apply Finset.sum_congr rfl
  intro j _
  split <;> simp [diskKernel]

theorem diskKernel_radial_le {z w : ℂ} (hz : ‖z‖ = 1) (hw : ‖w‖ = 1)
    (hne : 0 < ‖z - w‖) {ρ : ℝ} (hρ : 0 < ρ) :
    diskKernel (ρ * z) (ρ * w) ≤ -Real.log ρ - Real.log ‖z - w‖ := by
  let u := (ρ : ℂ) * z
  let v := (ρ : ℂ) * w
  have he : ‖u - v‖ = ρ * ‖z - w‖ := by
    unfold u v
    rw [← mul_sub, norm_mul, Complex.norm_real, Real.norm_of_nonneg hρ.le]
  have hu : ‖u‖ = ρ := by simp [u, hz, abs_of_pos hρ]
  have hv : ‖v‖ = ρ := by simp [v, hw, abs_of_pos hρ]
  have hsq : ‖u - v‖ ^ 2 ≤ ‖1 - u * conj v‖ ^ 2 := by
    rw [← Complex.normSq_eq_norm_sq, ← Complex.normSq_eq_norm_sq, Complex.normSq_sub,
      Complex.normSq_sub, one_mul, Complex.conj_re]
    simp only [Complex.normSq_eq_norm_sq, norm_mul, Complex.norm_conj, norm_one, hu, hv]
    nlinarith [sq_nonneg (1 - ρ ^ 2)]
  have hh : ρ * ‖z - w‖ ≤ ‖1 - u * conj v‖ := he ▸ le_of_sq_le_sq hsq (norm_nonneg _)
  have hl := Real.log_le_log (mul_pos hρ hne) hh
  rw [Real.log_mul hρ.ne' hne.ne'] at hl
  change -Real.log ‖1 - u * conj v‖ ≤ _
  linarith

theorem radial_pairSum {K : Set ℂ} (hb : ∀ x : K, ‖(x : ℂ)‖ = 1) {ρ : ℝ} (hρ : 0 < ρ)
    {k : ℕ} (x : Fin k → K) (hx : 0 < pairProduct x) :
    pairSum diskKernel (fun i => (ρ : ℂ) * (x i : ℂ)) ≤
      -(k : ℝ) * (k - 1) / 2 * Real.log ρ - Real.log (pairProduct x) := by
  induction k with
  | zero => simp [pairProduct, pairSum]
  | succ k ih =>
    let a := x 0
    let y := fun i : Fin k => x i.succ
    have e : x = Fin.cons a y := by ext i; cases i using Fin.cases <;> simp [a, y]
    have ep : pairProduct x = (∏ j, ‖(a : ℂ) - y j‖) * pairProduct y := by
      exact (congrArg pairProduct e).trans (pairProduct_cons y a)
    rw [ep] at hx ⊢
    have hp := pos_of_mul_pos_left hx (pairProduct_nonneg y)
    have hq := pos_of_mul_pos_right hx hp.le
    have hi (j : Fin k) : 0 < ‖(a : ℂ) - y j‖ :=
      lt_of_le_of_ne (norm_nonneg _) (Ne.symm (Finset.prod_ne_zero_iff.mp hp.ne' _ (Finset.mem_univ j)))
    have hh := Finset.sum_le_sum (s := Finset.univ)
      (fun j _ => diskKernel_radial_le (hb a) (hb (y j)) (hi j) hρ)
    rw [Finset.sum_sub_distrib, Finset.sum_const, Finset.card_univ, Fintype.card_fin,
      nsmul_eq_mul] at hh
    have he : (fun i => (ρ : ℂ) * (x i : ℂ)) =
        Fin.cons ((ρ : ℂ) * (a : ℂ)) (fun j => (ρ : ℂ) * (y j : ℂ)) := by
      funext i
      cases i using Fin.cases <;> simp [a, y]
    rw [he, pairSum_cons, Real.log_mul hp.ne' hq.ne', Real.log_prod (fun j _ => (hi j).ne'),
      Nat.cast_succ]
    linarith [ih y hq]


theorem kernel_energy_eq {k : ℕ} (x : Fin k → ℂ) :
    (∑ i, ∑ j, diskKernel (x i) (x j)) =
      2 * pairSum diskKernel x + ∑ i, diskKernel (x i) (x i) := by
  induction k with
  | zero => simp [pairSum]
  | succ k ih =>
    let y := fun i : Fin k => x i.succ
    have e : x = Fin.cons (x 0) y := by funext i; cases i using Fin.cases <;> simp [y]
    rw [e, pairSum_cons]
    simp only [Fin.sum_univ_succ, Fin.cons_zero, Fin.cons_succ, Finset.sum_add_distrib,
      ih y, diskKernel_symm _ (x 0)]
    ring

theorem upper_energy {K : Set ℂ} (hb : ∀ x : K, ‖(x : ℂ)‖ = 1) {ρ t : ℝ} (hρ : 0 < ρ)
    (ht : 0 < t) {k : ℕ} (x : Fin k → K)
    (hx : t ^ ((k : ℝ) * (k - 1) / 2) ≤ pairProduct x) :
    (∑ i, ∑ j, diskKernel (ρ * (x i : ℂ)) (ρ * (x j : ℂ))) ≤
      -(k : ℝ) * (k - 1) * Real.log (ρ * t) + k * (-Real.log ‖(1 : ℂ) - (ρ : ℂ) ^ 2‖) := by
  have hd (i : Fin k) : diskKernel (ρ * (x i : ℂ)) (ρ * (x i : ℂ)) =
      -Real.log ‖(1 : ℂ) - (ρ : ℂ) ^ 2‖ := by
    unfold diskKernel
    rw [map_mul, Complex.conj_ofReal, mul_mul_mul_comm, Complex.mul_conj', hb, Complex.ofReal_one,
      one_pow, mul_one, sq]
  have h := radial_pairSum hb hρ x ((Real.rpow_pos_of_pos ht _).trans_le hx)
  have hl := Real.log_le_log (Real.rpow_pos_of_pos ht _) hx
  rw [Real.log_rpow ht] at hl
  rw [kernel_energy_eq (fun i => (ρ : ℂ) * (x i : ℂ)), Real.log_mul hρ.ne' ht.ne']
  simp_rw [hd, Finset.sum_const, Finset.card_univ, Fintype.card_fin, nsmul_eq_mul]
  linarith

def kernelProduct {k : ℕ} (x : Fin k → ℂ) : ℝ :=
  ∏ i, ∏ j, if i < j then ‖1 - x i * conj (x j)‖ else 1

theorem kernelProduct_pos {k : ℕ} (x : Fin k → ℂ) (hx : ∀ i, ‖x i‖ < 1) :
    0 < kernelProduct x := by
  apply Finset.prod_pos
  intro i _
  apply Finset.prod_pos
  intro j _
  split
  · apply norm_pos_iff.mpr
    apply sub_ne_zero.mpr
    intro h
    have hh : ‖x i * conj (x j)‖ < 1 := by
      rw [norm_mul, Complex.norm_conj]
      exact (mul_le_of_le_one_right (norm_nonneg _) (hx j).le).trans_lt (hx i)
    rw [← h, norm_one] at hh
    exact lt_irrefl _ hh
  · exact one_pos

theorem lower_energy {m k : ℕ} (hm : 0 < m) (hk : 2 ≤ k) {b : ℝ} (hb : 0 < b)
    (x : Fin m → ℂ) (hx : ∀ i, ‖x i‖ < 1)
    (h : ∀ f : Fin k → Fin m, kernelProduct (x ∘ f) < b ^ ((k : ℝ) * (k - 1) / 2)) :
    -(m : ℝ) ^ 2 * Real.log b < ∑ i, ∑ j, diskKernel (x i) (x j) := by
  let : Nonempty (Fin m) := ⟨⟨0, hm⟩⟩
  obtain ⟨f, hf⟩ := sample_pairSum (fun i j => diskKernel (x i) (x j)) k (fun _ => 0)
  have hl := Real.log_lt_log (kernelProduct_pos (x ∘ f) (fun i => hx _)) (h f)
  unfold kernelProduct at hl
  rw [kernel_product_log (x ∘ f) (fun i => hx (f i)), Real.log_rpow hb] at hl
  simp only [Finset.sum_const_zero, Finset.expect_const_zero, mul_zero, add_zero, zero_add] at hf
  have hk' : (2 : ℝ) ≤ k := by exact_mod_cast hk
  have hpos : 0 < (k : ℝ) * (k - 1) / 2 :=
    div_pos (mul_pos (by linarith) (by linarith)) (by norm_num)
  have hs : -Real.log b < 𝔼 i, 𝔼 j, diskKernel (x i) (x j) := by
    apply lt_of_mul_lt_mul_left _ hpos.le
    change -pairSum (fun i j => diskKernel (x i) (x j)) f < _ at hl
    linarith
  simp_rw [Fintype.expect_eq_sum_div_card, Fintype.card_fin, ← Finset.sum_div] at hs
  rw [lt_div_iff₀ (by positivity), lt_div_iff₀ (by positivity)] at hs
  linarith

namespace DiskQuotient
variable {n : ℕ} (Q : DiskQuotient n)

theorem eventually_kernelProduct_lt {K L : Set ℂ} (hc : IsCompact K)
    (hu : ∀ x : L, ‖(x : ℂ)‖ = 1)
    (hd : ∀ z ∈ K, Q.D.eval z ≠ 0) (hmap : ∀ z ∈ K, Q.map z ∈ L)
    {k : ℕ} (hk : 2 ≤ k) {b : ℝ} (_hb : 0 < b) (ht : tdN L k < b) :
    ∀ᶠ ρ : ℝ in 𝓝 1, ∀ x : Fin k → K,
      kernelProduct (fun i => Q.map (ρ * (x i : ℂ))) < b ^ ((k : ℝ) * (k - 1) / 2) := by
  let : CompactSpace K := isCompact_iff_compactSpace.mp hc
  suffices hh : ∀ᶠ ρ : ℝ in 𝓝 1, ∀ x ∈ (Set.univ : Set (Fin k → K)),
      kernelProduct (fun i => Q.map (ρ * (x i : ℂ))) < b ^ ((k : ℝ) * (k - 1) / 2) by
    simpa using hh
  apply isCompact_univ.eventually_forall_of_forall_eventually
  intro x _
  let f (z : ℝ × (Fin k → K)) (i : Fin k) := Q.map (z.1 * (z.2 i : ℂ))
  have hf (i : Fin k) : ContinuousAt (fun z => f z i) (1, x) := by
    unfold f map
    apply ContinuousAt.div
    · fun_prop
    · fun_prop
    · simpa using hd _ (x i).property
  have hh : ContinuousAt (fun z => kernelProduct (f z)) (1, x) := by
    unfold kernelProduct
    unfold ContinuousAt
    refine tendsto_finsetProd _ fun i _ => ?_
    refine tendsto_finsetProd _ fun j _ => ?_
    by_cases h : i < j
    · simp only [ite_eq_left h]
      exact (tendsto_const_nhds.sub ((hf i).mul ((hf j).star))).norm
    · simp only [ite_eq_right h]
      exact tendsto_const_nhds
  apply hh.eventually (gt_mem_nhds _)
  let y (i : Fin k) : L := ⟨Q.map (x i), hmap _ (x i).property⟩
  have e : kernelProduct (f (1, x)) = pairProduct y := by
    unfold kernelProduct pairProduct
    apply Finset.prod_congr rfl
    intro i _
    apply Finset.prod_congr rfl
    intro j _
    split
    · simp only [f, Complex.ofReal_one, one_mul]
      change ‖1 - (y i : ℂ) * conj (y j : ℂ)‖ = ‖(y i : ℂ) - y j‖
      rw [← mul_one ‖1 - _‖, ← hu (y j), ← norm_mul, sub_mul, one_mul,
        mul_assoc, Complex.conj_mul', hu, Complex.ofReal_one, one_pow, mul_one, norm_sub_rev]
    · rfl
  change kernelProduct (f (1, x)) < _
  rw [e]
  have hx := (tdN_lower (D := 2) (by norm_num) (fun u v : L =>
    (norm_sub_le _ _).trans (by rw [hu u, hu v]; norm_num)) hk y).trans_lt ht
  have hk' : (2 : ℝ) ≤ k := by exact_mod_cast hk
  have hk1 : 0 < (k : ℝ) - 1 := by linarith
  have hk2 : 0 < (k : ℝ) := by linarith
  have hpow := Real.rpow_lt_rpow (by exact Real.rpow_nonneg (pairProduct_nonneg y) _)
    hx (show 0 < (k : ℝ) * (k - 1) / 2 by positivity)
  rw [← Real.rpow_mul (pairProduct_nonneg y), show (2 : ℝ) / (k * (k - 1)) *
    (k * (k - 1) / 2) = 1 by field_simp, Real.rpow_one] at hpow
  exact hpow

end DiskQuotient


theorem DiskQuotient.capacityLE {n : ℕ} (Q : DiskQuotient n)
    {K L : Set ℂ} (hc : IsCompact K) (hK : ∀ x : K, ‖(x : ℂ)‖ = 1)
    (hu : ∀ x : L, ‖(x : ℂ)‖ = 1)
    (hd : ∀ z ∈ K, Q.D.eval z ≠ 0) (hmap : ∀ z ∈ K, Q.map z ∈ L)
    {r : ℝ} (hr : 0 ≤ r) (ht : tdCap L ≤ r ^ n) : CapacityLE K r := by
  intro t ht'
  by_cases hne : K.Nonempty
  swap
  · exact ⟨Polynomial.X, Polynomial.monic_X, by simp, fun z hz => (hne ⟨z, hz⟩).elim⟩
  by_contra hbad
  push Not at hbad
  obtain ⟨b, hb, hbt⟩ := exists_between ht'
  have hb0 := hr.trans_lt hb
  have ht0 := hb0.trans hbt
  have hn := (Nat.zero_le _).trans_lt Q.lower
  have hnn : 0 < (n : ℝ) := by exact_mod_cast hn
  have hh : tdCap L < b ^ n := ht.trans_lt (pow_lt_pow_left₀ hb hr hn.ne')
  let : Nonempty {k : ℕ // 2 ≤ k} := ⟨⟨2, le_rfl⟩⟩
  obtain ⟨⟨k, hk⟩, hkt⟩ := exists_lt_of_ciInf_lt hh
  have hev := Q.eventually_kernelProduct_lt hc hu hd hmap hk (pow_pos hb0 n) hkt
  have hev' : ∀ᶠ ρ : ℝ in 𝓝[<] 1, b / t < ρ ∧ ρ < 1 ∧ ∀ x : Fin k → K,
      kernelProduct (fun i => Q.map (ρ * (x i : ℂ))) <
        (b ^ n) ^ ((k : ℝ) * (k - 1) / 2) :=
    ((lt_mem_nhds ((div_lt_one ht0).mpr hbt)).filter_mono nhdsWithin_le_nhds).and
      ((show ∀ᶠ ρ : ℝ in 𝓝[<] 1, ρ < 1 from self_mem_nhdsWithin).and (hev.filter_mono nhdsWithin_le_nhds))
  obtain ⟨ρ, hρb, hρ1, hρx⟩ := hev'.exists
  have hρ := (div_pos hb0 ht0).trans hρb
  have hgap := Real.log_lt_log hb0 ((div_lt_iff₀ ht0).mp hρb)
  let A := Real.log (ρ * t)
  let C := -Real.log ‖(1 : ℂ) - (ρ : ℂ) ^ 2‖
  have ha : 0 < A - Real.log b := sub_pos.mpr hgap
  obtain ⟨j, hj⟩ := exists_nat_gt ((A + C) / (A - Real.log b))
  let m := j + 1
  have hm : 0 < m := Nat.succ_pos _
  have hm' : 0 < (m : ℝ) := by positivity
  have hlarge : A + C < (m : ℝ) * (A - Real.log b) :=
    (div_lt_iff₀ ha).mp (hj.trans (by unfold m; push_cast; linarith))
  obtain ⟨x, hx⟩ := greedy_pairProduct hne ht0 hbad m
  let z (i : Fin m) : ℂ := ρ * (x i : ℂ)
  have hz (i : Fin m) : ‖z i‖ < 1 := by simpa [z, hK, abs_of_pos hρ] using hρ1
  have hlow := lower_energy hm hk (pow_pos hb0 n) (Q.map ∘ z)
    (fun i => Q.maps (hz i)) (fun f => hρx (x ∘ f))
  rw [Real.log_pow] at hlow
  have hup := (hlow.trans_le (Q.energy_le z hz)).trans_le
    (mul_le_mul_of_nonneg_left (upper_energy hK hρ ht0 x hx) hnn.le)
  change -(m : ℝ) ^ 2 * (n * Real.log b) <
    n * (-(m : ℝ) * (m - 1) * A + m * C) at hup
  linarith [mul_lt_mul_of_pos_left hlarge (mul_pos hnn hm')]

#check DiskQuotient.capacityLE
#print axioms DiskQuotient.capacityLE
#print axioms lower_energy
#print axioms DiskQuotient.eventually_kernelProduct_lt
#print axioms sample_pairSum
end
end BoydClean.Reciprocal
