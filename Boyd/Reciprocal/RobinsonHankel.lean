import Vendor.MlgrahamDimitrov.PolyaEndgame

namespace BoydClean.Reciprocal

open Polynomial
noncomputable section

/-- Fill in the degrees between powers of one strict Chebyshev witness. -/
theorem monic_family {p : ℂ[X]} (hp : p.Monic) (hd : 0 < p.natDegree)
    {ρ M : ℝ} (hρ : 0 < ρ)  :
    ∃ (q : ℕ → ℂ[X]) (A : ℝ), 0 ≤ A ∧ (∀ i, (q i).Monic) ∧
      (∀ i, (q i).natDegree = i) ∧
      ∀ i (w : ℂ), ‖w‖ ≤ M → ‖p.eval w‖ ≤ ρ ^ p.natDegree → ‖(q i).eval w‖ ≤ A * ρ ^ i := by
  let d := p.natDegree
  let B := max 1 (M / ρ)
  have hB : 1 ≤ B := le_max_left _ _
  have hb : 0 ≤ B := zero_le_one.trans hB
  refine ⟨fun i => X ^ (i % d) * p ^ (i / d), B ^ d, by positivity,
    fun i => (monic_X.pow _).mul (hp.pow _), fun i => ?_, fun i w hw hw' => ?_⟩
  · rw [natDegree_mul (monic_X.pow _).ne_zero (hp.pow _).ne_zero, natDegree_X_pow,
      natDegree_pow, Nat.mul_comm, Nat.mod_add_div]
  · have hwB : ‖w‖ ≤ B * ρ := (div_le_iff₀ hρ).mp
      ((div_le_div_of_nonneg_right hw hρ.le).trans (le_max_right _ _))
    rw [eval_mul, eval_pow, eval_X, eval_pow, norm_mul, norm_pow, norm_pow]
    calc
      _ ≤ (B * ρ) ^ (i % d) * (ρ ^ d) ^ (i / d) :=
        mul_le_mul (pow_le_pow_left₀ (norm_nonneg _) hwB _)
          (pow_le_pow_left₀ (norm_nonneg _) hw' _) (by positivity) (by positivity)
      _ = B ^ (i % d) * ρ ^ i := by
        rw [mul_pow, mul_assoc, ← pow_mul, ← pow_add, Nat.mod_add_div]
      _ ≤ _ := mul_le_mul_of_nonneg_right
        (pow_le_pow_right₀ hB (Nat.mod_lt i hd).le) (by positivity)

private theorem pairing_eq_moment (L : (ℂ → ℂ) →ₗ[ℂ] ℂ) (u v : ℂ → ℂ)
    {q : ℂ[X]} {n : ℕ} (h : q.natDegree < n) :
    LeanEval.Pairing.pairing (fun i => L (fun z => u z * v z ^ i)) n q =
      L (fun z => u z * q.eval (v z)) := by
  have he : (fun z => u z * q.eval (v z)) =
      ∑ i ∈ Finset.range n, q.coeff i • (fun z => u z * v z ^ i) := by
    funext z
    rw [eval_eq_sum_range' h, Finset.mul_sum, Finset.sum_apply]
    exact Finset.sum_congr rfl fun i _ => by simp only [Pi.smul_apply, smul_eq_mul]; ring
  rw [he, map_sum]
  simp only [LeanEval.Pairing.pairing, map_smul, smul_eq_mul]

theorem recurrence_of_chebyshev {p : ℂ[X]} (hp : p.Monic) (hd : 0 < p.natDegree)
    {L : (ℂ → ℂ) →ₗ[ℂ] ℂ} {a : ℕ → ℤ} {u v : ℂ → ℂ}
    (hu : DifferentiableOn ℂ u {(0 : ℂ)}ᶜ) (hv : DifferentiableOn ℂ v {(0 : ℂ)}ᶜ)
    (ha : ∀ i, L (fun z => u z * v z ^ i) = (a i : ℂ))
    {C ρ : ℝ} {K : Set ℂ} (hC : 0 ≤ C) (hρ : 0 < ρ) (hlt : ρ < 1)
    (hK : IsCompact K) (h0 : 0 ∉ K) (hb : ∀ z ∈ K, ‖p.eval (v z)‖ ≤ ρ ^ p.natDegree)
    (hL : ∀ f : ℂ → ℂ, DifferentiableOn ℂ f {(0:ℂ)}ᶜ → ∀ B : ℝ, 0 ≤ B →
      (∀ z ∈ K, ‖f z‖ ≤ B) → ‖L f‖ ≤ C * B) :
    ∃ r, ∃ c : Fin r → ℚ, ∀ n, (a (n + r) : ℚ) = ∑ t : Fin r, c t * (a (n + t) : ℚ) := by
  have hsub : K ⊆ {(0 : ℂ)}ᶜ := fun z hz he => h0 ((show z = 0 from he) ▸ hz)
  obtain ⟨M, hM⟩ := hK.exists_bound_of_continuousOn (hv.continuousOn.mono hsub)
  obtain ⟨U, hU⟩ := hK.exists_bound_of_continuousOn (hu.continuousOn.mono hsub)
  obtain ⟨q, A, hA, hm, hdeg, hq⟩ := monic_family hp hd (M := |M|) hρ
  apply LeanEval.PolyaEndgame.exists_recurrence_of_decay hm hdeg
    (C := C * |U| * A ^ 2) (by positivity) hρ.le hlt
  intro i j
  have hdij : (q i * q j).natDegree < i + j + 1 := by
    rw [natDegree_mul (hm i).ne_zero (hm j).ne_zero, hdeg, hdeg]; omega
  rw [← funext ha, pairing_eq_moment L u v hdij]
  have hdiff : DifferentiableOn ℂ (fun z => u z * (q i * q j).eval (v z)) {(0:ℂ)}ᶜ :=
    by
      have hdv := (q i * q j).differentiable.comp_differentiableOn hv
      exact hu.mul hdv
  refine (hL _ hdiff (|U| * (A * ρ ^ i * (A * ρ ^ j))) (by positivity) ?_).trans
    (le_of_eq (by rw [pow_add]; ring))
  intro z hz
  have hvz := (hM z hz).trans (le_abs_self M)
  rw [eval_mul, norm_mul, norm_mul]
  exact mul_le_mul ((hU z hz).trans (le_abs_self U))
    (mul_le_mul (hq i _ hvz (hb z hz)) (hq j _ hvz (hb z hz)) (norm_nonneg _) (by positivity))
    (by positivity) (abs_nonneg _)


set_option maxHeartbeats 600000 in
/-- Multiplication by J corresponds to adding the two neighbouring Laurent shifts.
At zero this identity can fail, so use the support estimate to discard that point. -/
theorem integral_joukowski_moment {L : (ℂ → ℂ) →ₗ[ℂ] ℂ} {a : ℤ → ℤ}
    (ha : ∀ k : ℤ, L (fun z => z ^ k) = (a k : ℂ))
    {C : ℝ} {K : Set ℂ} (h0 : (0 : ℂ) ∉ K)
    (hL : ∀ f : ℂ → ℂ, DifferentiableOn ℂ f {(0:ℂ)}ᶜ → ∀ B : ℝ, 0 ≤ B →
      (∀ z ∈ K, ‖f z‖ ≤ B) → ‖L f‖ ≤ C * B) (k : ℤ) (n : ℕ) :
    ∃ b : ℤ, L (fun z => z ^ k * (z + z⁻¹) ^ n) = (b : ℂ) := by
  induction n generalizing k with
  | zero => exact ⟨a k, by simpa using ha k⟩
  | succ n ih =>
    obtain ⟨b, hb⟩ := ih (k + 1)
    obtain ⟨c, hc⟩ := ih (k - 1)
    let f := fun (i : ℤ) (m : ℕ) (z : ℂ) => z ^ i * (z + z⁻¹) ^ m
    have hf (i : ℤ) (m : ℕ) : DifferentiableOn ℂ (f i m) {(0:ℂ)}ᶜ := by
      have hI : DifferentiableOn ℂ (fun z : ℂ => z) {(0:ℂ)}ᶜ := differentiableOn_id
      have hn : ∀ z ∈ ({(0:ℂ)}ᶜ : Set ℂ), z ≠ 0 := fun _ hz => hz
      exact (hI.zpow (m := i) (Or.inl hn)).mul ((hI.add (hI.inv hn)).pow m)
    have h := hL _ ((hf k (n+1)).sub ((hf (k+1) n).add (hf (k-1) n))) 0 le_rfl (by
      intro z hz
      have hn : z ≠ 0 := fun h => h0 (h ▸ hz)
      simp only [Pi.sub_apply, Pi.add_apply, f, zpow_add₀ hn, zpow_sub₀ hn, zpow_one,
        div_eq_mul_inv, pow_succ]
      ring_nf
      simp)
    rw [mul_zero] at h
    have he := norm_eq_zero.mp (le_antisymm h (norm_nonneg _))
    rw [map_sub, map_add, sub_eq_zero] at he
    refine ⟨b + c, ?_⟩
    rw [Int.cast_add, ← hb, ← hc]
    exact he

#print axioms recurrence_of_chebyshev
#print axioms integral_joukowski_moment

end
end BoydClean.Reciprocal


