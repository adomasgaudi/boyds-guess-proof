import GodelMonodromy.BoydClean.Reciprocal.Conformal

/-! A direct weighted Chebyshev transfer for symmetric reciprocal cuts.
Trace z^(1-n) p(z)^2 under inversion. Shifting the exponent by one ensures
that only the leading monomial contributes to the highest Dickson term. -/
namespace BoydClean.Reciprocal
open Polynomial
noncomputable section

private def expDist (i n : ℕ) := (i + 1 - n) + (n - (i + 1))

private theorem trace_power {z : ℂ} (hz : z ≠ 0) (i n : ℕ) :
    (dickson 1 (1 : ℂ) (expDist i n)).eval (z + z⁻¹) =
      z * z ^ i / z ^ n + z⁻¹ * (z⁻¹) ^ i / (z⁻¹) ^ n := by
  rw [dickson_one_one_eval_add_inv z _ (mul_inv_cancel₀ hz)]
  unfold expDist
  rcases le_total n (i + 1) with h | h
  · rw [Nat.sub_eq_zero_of_le h, add_zero, pow_sub₀ _ hz h,
      pow_sub₀ _ (inv_ne_zero hz) h, pow_succ, pow_succ]
    ring
  · rw [Nat.sub_eq_zero_of_le h, zero_add, pow_sub₀ _ hz h,
      pow_sub₀ _ (inv_ne_zero hz) h, pow_succ, pow_succ]
    simp only [inv_pow]
    field_simp
    ring

private theorem trace_poly {n : ℕ} {p : ℂ[X]} (hp : p.Monic) (hd : p.natDegree = 2 * n) :
    ∃ q : ℂ[X], q.Monic ∧ q.natDegree = n + 1 ∧ ∀ z : ℂ, z ≠ 0 →
      q.eval (z + z⁻¹) = z * p.eval z / z ^ n + z⁻¹ * p.eval z⁻¹ / (z⁻¹) ^ n := by
  let f := fun i => C (p.coeff i) * dickson 1 (1 : ℂ) (expDist i n)
  refine ⟨∑ i ∈ Finset.range (2 * n + 1), f i, ?_⟩
  have ht : f (2 * n) = dickson 1 (1 : ℂ) (n + 1) := by
    have hc : p.coeff (2 * n) = 1 := hd ▸ hp.coeff_natDegree
    simp only [f, hc, C_1, one_mul, show expDist (2 * n) n = n + 1 by unfold expDist; omega]
  have hl : (∑ i ∈ Finset.range (2 * n), f i).natDegree ≤ n := by
    apply natDegree_sum_le_of_forall_le
    intro i hi
    have := Finset.mem_range.mp hi
    exact (natDegree_C_mul_le _ _).trans ((dickson_degree _).1.trans (by unfold expDist; omega))
  obtain ⟨_, hm, he⟩ := dickson_degree n
  have hh : (∑ i ∈ Finset.range (2 * n), f i).natDegree <
      (dickson 1 (1 : ℂ) (n + 1)).natDegree := hl.trans_lt (by omega)
  refine ⟨?_, ?_, ?_⟩
  · rw [Finset.sum_range_succ, ht, add_comm]
    exact hm.add_of_left (degree_lt_degree hh)
  · rw [Finset.sum_range_succ, ht, add_comm, natDegree_add_eq_left_of_natDegree_lt hh, he]
  · intro z hz
    rw [eval_finsetSum, eval_eq_sum_range (p := p) z, eval_eq_sum_range (p := p) z⁻¹, hd,
      Finset.mul_sum, Finset.mul_sum, Finset.sum_div, Finset.sum_div, ← Finset.sum_add_distrib]
    apply Finset.sum_congr rfl
    intro i _
    simp only [f, eval_mul, eval_C, trace_power hz]
    ring


/-- Weighted monic test on an inversion-stable set, with no topological
assumptions. Raising p to arbitrarily high powers absorbs the trace loss. -/
theorem capacityLE_of_weighted {E : Set ℂ} {B r : ℝ} {p : ℂ[X]}
    (h0 : 0 ∉ E) (hi : ∀ z ∈ E, z⁻¹ ∈ E)
    (hB : 0 < B) (hb : ∀ z ∈ E, ‖z‖ ≤ B)
    (hr : 0 ≤ r) (hp : p.Monic) (hd : 0 < p.natDegree)
    (hw : ∀ z ∈ E, ‖p.eval z‖ ^ 2 ≤ ‖z‖ ^ p.natDegree * r ^ p.natDegree) :
    CapacityLE ((fun z : ℂ => z + z⁻¹) '' E) r := by
  intro t ht
  have ht0 := hr.trans_lt ht
  have hlt : r / t < 1 := (div_lt_one ht0).2 ht
  obtain ⟨k, hk⟩ := exists_pow_lt_of_lt_one (show 0 < t / (2 * B) by positivity) hlt
  let n := k * p.natDegree
  have hkn : k ≤ n := Nat.le_mul_of_pos_right _ hd
  have hs := (pow_le_pow_of_le_one (div_nonneg hr ht0.le) hlt.le hkn).trans_lt hk
  rw [div_pow, div_lt_div_iff₀ (pow_pos ht0 _) (by positivity : 0 < 2 * B)] at hs
  have he : ((p ^ k) ^ 2).natDegree = 2 * n := by rw [natDegree_pow, natDegree_pow]
  obtain ⟨q, hq, hdeg, hqz⟩ := trace_poly ((hp.pow k).pow 2) he
  have bound (z : ℂ) (hz : z ∈ E) :
      ‖z * ((p ^ k) ^ 2).eval z / z ^ n‖ ≤ B * r ^ n := by
    have hz0 : z ≠ 0 := fun h => h0 (h ▸ hz)
    have hw' := pow_le_pow_left₀ (sq_nonneg _) (hw z hz) k
    rw [mul_pow, ← pow_mul, ← pow_mul, ← pow_mul, Nat.mul_comm p.natDegree k,
      Nat.mul_comm 2 k] at hw'
    rw [norm_div, norm_mul, norm_pow, eval_pow, eval_pow, norm_pow, norm_pow, ← pow_mul,
      div_le_iff₀ (pow_pos (norm_pos_iff.mpr hz0) _)]
    calc
      _ ≤ B * (‖z‖ ^ n * r ^ n) := mul_le_mul (hb z hz) hw' (by positivity) hB.le
      _ = _ := by ring
  refine ⟨q, hq, by omega, ?_⟩
  rintro _ ⟨z, hz, rfl⟩
  rw [hqz z (fun h => h0 (h ▸ hz)), hdeg, pow_succ t n]
  exact (norm_add_le _ _).trans_lt
    ((add_le_add (bound z hz) (bound _ (hi z hz))).trans_lt (by linarith))

/-- On a symmetric subset of the unit circle the unscaled Joukowski map
squares the Chebyshev bound. -/
theorem capacityLE_joukowski_unit {E : Set ℂ} {r : ℝ}
    (hu : ∀ z ∈ E, ‖z‖ = 1) (hi : ∀ z ∈ E, z⁻¹ ∈ E)
    (hr : 0 ≤ r) (h : CapacityLE E r) :
    CapacityLE ((fun z : ℂ => z + z⁻¹) '' E) (r ^ 2) := by
  intro t ht
  have ht0 := (sq_nonneg r).trans_lt ht
  have hs : r < Real.sqrt t := (Real.lt_sqrt hr).mpr ht
  obtain ⟨u, hu1, hu2⟩ := exists_between hs
  obtain ⟨p, hp, hn, hb⟩ := h u hu1
  have h0 : 0 ∉ E := by
    intro hz
    simpa using hu 0 hz
  have hut : u ^ 2 < t := by
    simpa only [Real.sq_sqrt ht0.le] using pow_lt_pow_left₀ hu2 (hr.trans hu1.le) (by decide : 2 ≠ 0)
  refine capacityLE_of_weighted h0 hi zero_lt_one (fun z hz => (hu z hz).le)
    (sq_nonneg u) hp hn ?_ t hut
  intro z hz
  rw [hu z hz, one_pow, one_mul, ← pow_mul, Nat.mul_comm, pow_mul]
  exact pow_le_pow_left₀ (norm_nonneg _) (hb z hz).le 2

end
end BoydClean.Reciprocal
