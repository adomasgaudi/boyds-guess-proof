import GodelMonodromy.BoydClean.Reciprocal.Capacity

/-! A Chebyshev doubling construction. On an arc the phase is z^m, on a
real segment it is 1. Keeping the phase explicit avoids choosing branches. -/
namespace BoydClean.Reciprocal
open Polynomial
noncomputable section

private theorem double_step {K : Set ℂ} {r : ℝ} {p : ℂ[X]} {m : ℕ}
    (hp : p.Monic) (hm : m < p.natDegree)
    (hb : ∀ z ∈ K, ∃ x : ℝ, p.eval z = z ^ m * x ∧ |x| ≤ 2 * r ^ p.natDegree) :
    ∃ q : ℂ[X], q.Monic ∧ q.natDegree = p.natDegree * 2 ∧
      ∀ z ∈ K, ∃ x : ℝ, q.eval z = z ^ (m * 2) * x ∧ |x| ≤ 2 * r ^ q.natDegree := by
  let c := 2 * r ^ (p.natDegree * 2)
  let u : ℂ[X] := C (c : ℂ) * X ^ (m * 2)
  have hu : u.natDegree < (p ^ 2).natDegree := by
    rw [natDegree_pow]
    exact lt_of_le_of_lt (natDegree_C_mul_le _ _) (by rw [natDegree_X_pow]; omega)
  have hd : (p ^ 2 - u).natDegree = p.natDegree * 2 := by
    rw [natDegree_sub_eq_left_of_natDegree_lt hu, natDegree_pow]
    omega
  refine ⟨_, (hp.pow 2).sub_of_left (degree_lt_degree hu), hd, ?_⟩
  intro z hz
  obtain ⟨x, hx, hx'⟩ := hb z hz
  refine ⟨x ^ 2 - c, ?_, ?_⟩
  · simp only [u, eval_sub, eval_pow, eval_mul, eval_C, eval_X, hx, pow_mul,
      Complex.ofReal_sub, Complex.ofReal_pow]
    ring
  · rw [hd, abs_le]
    unfold c
    rw [pow_mul]
    constructor
    · nlinarith [sq_nonneg x]
    · have hsq := pow_le_pow_left₀ (abs_nonneg x) hx' 2
      rw [sq_abs] at hsq
      nlinarith


theorem capacityLE_of_phase {K : Set ℂ} {r : ℝ} {p : ℂ[X]} {m : ℕ}
    (hr : 0 ≤ r) (hp : p.Monic) (hm : m < p.natDegree)
    (hu : ∀ z ∈ K, ‖z ^ m‖ ≤ 1)
    (hb : ∀ z ∈ K, ∃ x : ℝ, p.eval z = z ^ m * x ∧ |x| ≤ 2 * r ^ p.natDegree) :
    CapacityLE K r := by
  have aux (n : ℕ) : ∃ q : ℂ[X], ∃ k : ℕ, q.Monic ∧ k < q.natDegree ∧
      n < q.natDegree ∧ (∀ z ∈ K, ‖z ^ k‖ ≤ 1) ∧
      ∀ z ∈ K, ∃ x : ℝ, q.eval z = z ^ k * x ∧ |x| ≤ 2 * r ^ q.natDegree := by
    induction n with
    | zero => exact ⟨p, m, hp, hm, by omega, hu, hb⟩
    | succ n ih =>
      obtain ⟨q, k, hq, hk, hn, hv, he⟩ := ih
      obtain ⟨Q, hQ, hd, he'⟩ := double_step hq hk he
      refine ⟨Q, k * 2, hQ, by omega, by omega, ?_, he'⟩
      intro z hz
      rw [pow_mul, norm_pow]
      exact pow_le_one₀ (norm_nonneg _) (hv z hz)
  intro t ht
  have ht0 := hr.trans_lt ht
  have hlt : r / t < 1 := (div_lt_one ht0).2 ht
  obtain ⟨n, hn⟩ := exists_pow_lt_of_lt_one (show (0 : ℝ) < 1 / 2 by norm_num) hlt
  obtain ⟨q, k, hq, hk, hd, hv, he⟩ := aux n
  have hs := (pow_le_pow_of_le_one (div_nonneg hr ht0.le) hlt.le hd.le).trans_lt hn
  rw [div_pow, div_lt_div_iff₀ (pow_pos ht0 _) (by norm_num : (0 : ℝ) < 2)] at hs
  refine ⟨q, hq, by omega, ?_⟩
  intro z hz
  obtain ⟨x, hx, hx'⟩ := he z hz
  rw [hx, norm_mul, Complex.norm_real, Real.norm_eq_abs]
  exact (mul_le_of_le_one_left (abs_nonneg _) (hv z hz)).trans_lt (hx'.trans_lt (by linarith))


theorem capacityLE_real_segment {K : Set ℂ} {c r : ℝ} (hr : 0 ≤ r)
    (hK : ∀ z ∈ K, ∃ x : ℝ, z = x ∧ |x - c| ≤ 2 * r) : CapacityLE K r := by
  apply capacityLE_of_phase (m := 0) hr (monic_X_sub_C (c : ℂ))
  · simp
  · intro z hz
    simp
  · intro z hz
    obtain ⟨x, rfl, hx⟩ := hK z hz
    exact ⟨x - c, by simp, by simpa using hx⟩

theorem joukowski_unit {z : ℂ} (hz : ‖z‖ = 1) :
    z + z⁻¹ = ((2 * z.re : ℝ) : ℂ) := by
  rw [Complex.inv_eq_conj hz]
  apply Complex.ext <;> simp; ring

/-- An arc centred at 1 of half-angle α has a Chebyshev bound sin(α/2). -/
theorem capacityLE_arc {a : ℝ} (ha : 0 ≤ a) :
    CapacityLE {z : ℂ | ‖z‖ = 1 ∧ 1 - 2 * a ^ 2 ≤ z.re} a := by
  let c := 2 - 2 * a ^ 2
  let q : ℂ[X] := C (c : ℂ) * X - 1
  have hd : q.natDegree < ((X : ℂ[X]) ^ 2).natDegree := by
    refine lt_of_le_of_lt (natDegree_sub_le _ _) ?_
    rw [natDegree_X_pow]
    exact max_lt (lt_of_le_of_lt (natDegree_C_mul_le _ _) (by simp)) (by simp)
  have he : ((X : ℂ[X]) ^ 2 - q).natDegree = 2 := by
    rw [natDegree_sub_eq_left_of_natDegree_lt hd, natDegree_X_pow]
  apply capacityLE_of_phase (m := 1) ha ((monic_X.pow 2).sub_of_left (degree_lt_degree hd))
  · omega
  · rintro z ⟨hz, _⟩
    simp [hz]
  · rintro z ⟨hz, hl⟩
    refine ⟨2 * z.re - c, ?_, ?_⟩
    · have h0 : z ≠ 0 := norm_ne_zero_iff.mp (by rw [hz]; norm_num)
      simp only [q, eval_sub, eval_pow, eval_X, eval_mul, eval_C, eval_one,
        pow_one, Complex.ofReal_sub, ← joukowski_unit hz]
      field_simp
      ring
    · rw [he, abs_le]
      have hu := (Complex.re_le_norm z).trans_eq hz
      unfold c
      constructor <;> linarith

end
end BoydClean.Reciprocal
