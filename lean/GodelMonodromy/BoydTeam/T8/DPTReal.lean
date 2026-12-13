import GodelMonodromy.BoydTeam.T8.DPTPoly
set_option linter.unusedSimpArgs false

/-!
# T8 / DPTree: the Schur algorithm in projective (fraction-free) form

AI-only (subagent of Lean team member T8, 13 Dec 2026), unrefereed.  New file, edits nothing.

A Schur function is carried as a pair of coefficient sequences `(N, D)` with `g · D = N` (`D(0) ≠ 0`), so
that `γ = g(0) = N(0)/D(0)`.  One Schur step is division-free:
`N' = (D(0) N − N(0) D)/z`,  `D' = D(0) D − N(0) N`  (`pair_step`), and any positive rescaling of the pair
is allowed.  We rescale by the previous pivot (Bareiss), which keeps the entries polynomial in `c` of small
degree.  `rs u c k = (N_k, D_k, P_k)` is this sequence for the data `u` (integer coefficients of `f`) and `c`.

* `rs_link`: for `g (1 − c z) = f (c − z)`, `schurSeq g k · D_k = N_k` as long as `γ_i² < 1` for `i < k`;
  then `γ_k² < 1 ↔ N_k(0)² < D_k(0)²`.
* `rs_pos`: if `N_i(0)² < D_i(0)²` for `i < k`, then `D_k(0) > 0` and `P_k > 0`.
* `rs_affine`: if `u`, `u'` agree below `K`, then levels `< K` agree and
  `N_K(0)[u] − N_K(0)[u'] = A (u_K − u'_K)` with `A > 0`, `D_K(0)[u] = D_K(0)[u']`.
-/

namespace BoydTeam.T8.DPT

open PowerSeries

noncomputable section

abbrev Tri := (ℕ → ℝ) × (ℕ → ℝ) × ℝ

def rsNext (t : Tri) : Tri :=
  (fun j => (t.2.1 0 * t.1 (j + 1) - t.1 0 * t.2.1 (j + 1)) / t.2.2,
   fun j => (t.2.1 0 * t.2.1 j - t.1 0 * t.1 j) / t.2.2,
   t.2.1 0)

/-- Initial pair: `N = f (c − z)`, `D = 1 − c z`, pivot `1`. -/
def rs0 (u : ℕ → ℤ) (c : ℝ) : Tri :=
  (fun j => c * u j - (if j = 0 then 0 else (u (j - 1) : ℝ)),
   fun j => if j = 0 then 1 else if j = 1 then -c else 0, 1)

def rs (u : ℕ → ℤ) (c : ℝ) : ℕ → Tri
  | 0 => rs0 u c
  | k + 1 => rsNext (rs u c k)

def RN (u : ℕ → ℤ) (c : ℝ) (k j : ℕ) : ℝ := (rs u c k).1 j
def RD (u : ℕ → ℤ) (c : ℝ) (k j : ℕ) : ℝ := (rs u c k).2.1 j
def RP (u : ℕ → ℤ) (c : ℝ) (k : ℕ) : ℝ := (rs u c k).2.2

theorem RN_zero (u : ℕ → ℤ) (c : ℝ) (j : ℕ) :
    RN u c 0 j = c * u j - (if j = 0 then 0 else (u (j - 1) : ℝ)) := rfl
theorem RD_zero (u : ℕ → ℤ) (c : ℝ) (j : ℕ) :
    RD u c 0 j = if j = 0 then 1 else if j = 1 then -c else 0 := rfl
theorem RP_zero (u : ℕ → ℤ) (c : ℝ) : RP u c 0 = 1 := rfl
theorem RN_succ (u : ℕ → ℤ) (c : ℝ) (k j : ℕ) :
    RN u c (k + 1) j = (RD u c k 0 * RN u c k (j + 1) - RN u c k 0 * RD u c k (j + 1)) / RP u c k := rfl
theorem RD_succ (u : ℕ → ℤ) (c : ℝ) (k j : ℕ) :
    RD u c (k + 1) j = (RD u c k 0 * RD u c k j - RN u c k 0 * RN u c k j) / RP u c k := rfl
theorem RP_succ (u : ℕ → ℤ) (c : ℝ) (k : ℕ) : RP u c (k + 1) = RD u c k 0 := rfl

/-- The level-`i` test `γ_i² < 1`, in projective form. -/
def Tst (u : ℕ → ℤ) (c : ℝ) (i : ℕ) : Prop := RN u c i 0 ^ 2 < RD u c i 0 ^ 2

/-- All of `γ_0, …, γ_7` strictly inside `(-1, 1)`. -/
def Alive (u : ℕ → ℤ) (c : ℝ) : Prop := ∀ i ≤ 7, Tst u c i

theorem rs_pos (u : ℕ → ℤ) (c : ℝ) : ∀ k, (∀ i < k, Tst u c i) → 0 < RD u c k 0 ∧ 0 < RP u c k
  | 0, _ => by simp [RD_zero, RP_zero]
  | k + 1, h => by
    obtain ⟨h1, h2⟩ := rs_pos u c k (fun i hi => h i (by omega))
    have ht := h k (by omega)
    unfold Tst at ht
    refine ⟨?_, by rw [RP_succ]; exact h1⟩
    rw [RD_succ]
    apply div_pos _ h2
    nlinarith

/-! ## Dependence on the last coefficient -/

theorem rs_inv (u u' : ℕ → ℤ) (c : ℝ) (hc : 0 < c) (K : ℕ) (hag : ∀ i < K, u i = u' i)
    (ht : ∀ i < K, Tst u c i) : ∀ i m, i + m = K →
    (∀ j < m, RN u c i j = RN u' c i j) ∧ (∀ j ≤ m, RD u c i j = RD u' c i j) ∧
    RP u c i = RP u' c i ∧
    ∃ π : ℝ, 0 < π ∧ RN u c i m - RN u' c i m = π * c * ((u K : ℝ) - u' K)
  | 0, m, h => by
    subst h
    refine ⟨?_, fun j _ => rfl, rfl, 1, one_pos, ?_⟩
    · intro j hj
      rw [RN_zero, RN_zero, hag j (by omega)]
      split_ifs with h0
      · rfl
      · rw [hag (j - 1) (by omega)]
    · rw [RN_zero, RN_zero, zero_add]
      split_ifs with h0
      · ring
      · rw [hag (m - 1) (by omega)]; ring
  | i + 1, m, h => by
    obtain ⟨hN, hD, hP, π, hπ, hdiff⟩ := rs_inv u u' c hc K hag ht i (m + 1) (by omega)
    obtain ⟨hD0, hP0⟩ := rs_pos u c i (fun i' hi' => ht i' (by omega))
    have eN0 := hN 0 (by omega)
    have eD0 := hD 0 (by omega)
    refine ⟨?_, ?_, ?_, π * RD u c i 0 / RP u c i, by positivity, ?_⟩
    · intro j hj
      rw [RN_succ, RN_succ, hN (j + 1) (by omega), hD (j + 1) (by omega), eN0, eD0, hP]
    · intro j hj
      rw [RD_succ, RD_succ, hN j (by omega), hD j (by omega), eN0, eD0, hP]
    · rw [RP_succ, RP_succ, eD0]
    · rw [RN_succ, RN_succ, ← eN0, ← eD0, ← hP, ← hD (m + 1) le_rfl]
      have hp : RP u c i ≠ 0 := hP0.ne'
      field_simp
      linear_combination RD u c i 0 * hdiff

theorem rs_affine (u u' : ℕ → ℤ) (c : ℝ) (hc : 0 < c) (K : ℕ) (hag : ∀ i < K, u i = u' i)
    (ht : ∀ i < K, Tst u c i) :
    (∀ i < K, RN u c i 0 = RN u' c i 0 ∧ RD u c i 0 = RD u' c i 0) ∧ RD u c K 0 = RD u' c K 0 ∧
    ∃ A : ℝ, 0 < A ∧ RN u c K 0 - RN u' c K 0 = A * ((u K : ℝ) - u' K) := by
  refine ⟨?_, ?_, ?_⟩
  · intro i hi
    obtain ⟨hN, hD, -⟩ := rs_inv u u' c hc K hag ht i (K - i) (by omega)
    exact ⟨hN 0 (by omega), hD 0 (by omega)⟩
  · exact (rs_inv u u' c hc K hag ht K 0 (by omega)).2.1 0 le_rfl
  · obtain ⟨-, -, -, π, hπ, hd⟩ := rs_inv u u' c hc K hag ht K 0 (by omega)
    exact ⟨π * c, by positivity, by rw [hd]⟩

theorem tst_of_agree {u u' : ℕ → ℤ} {c : ℝ} (hc : 0 < c) {K : ℕ} (hag : ∀ i < K, u i = u' i)
    (ht : ∀ i < K, Tst u c i) : ∀ i < K, Tst u' c i := by
  intro i hi
  obtain ⟨h1, h2⟩ := (rs_affine u u' c hc K hag ht).1 i hi
  have := ht i hi
  unfold Tst at *
  rwa [← h1, ← h2]

/-! ## Link with the Schur algorithm on power series -/

theorem pair_step {G : ℝ⟦X⟧} {N D : ℕ → ℝ} (h : G * mk D = mk N) (hγ : (coeff 0 G) ^ 2 < 1) :
    sstep G * mk (fun j => D 0 * D j - N 0 * N j) =
      mk (fun j => D 0 * N (j + 1) - N 0 * D (j + 1)) := by
  set γ := coeff 0 G with hγdef
  have h0 : γ * D 0 = N 0 := by
    have := congrArg (coeff 0) h
    rwa [coeff_zero_eq_constantCoeff_apply, map_mul, ← coeff_zero_eq_constantCoeff_apply,
      ← coeff_zero_eq_constantCoeff_apply, coeff_mk, coeff_mk] at this
  have e1 : mk (fun j => D 0 * D j - N 0 * N j) = C (D 0) * mk D - C (N 0) * mk N := by
    ext j; simp [coeff_C_mul]
  have e2 : X * mk (fun j => D 0 * N (j + 1) - N 0 * D (j + 1)) =
      C (D 0) * mk N - C (N 0) * mk D := by
    ext j
    rcases j with _ | j
    · simp; ring
    · rw [coeff_succ_X_mul]; simp [coeff_C_mul]
  have hsr := sstep_rel hγ
  apply mul_left_cancel₀ (X_ne_zero (R := ℝ))
  rw [e2, ← mul_assoc, e1, ← h, ← h0, map_mul]
  linear_combination (-(C (D 0) * mk D)) * hsr

theorem mk_div (F : ℕ → ℝ) (p : ℝ) : mk (fun j => F j / p) = C p⁻¹ * mk F := by
  ext j; simp [coeff_C_mul, div_eq_mul_inv, mul_comm]

theorem rs_link (f : PowerSeries ℤ) (c : ℝ) (g : ℝ⟦X⟧)
    (hrel : g * (1 - C c * X) = toR f * (C c - X)) :
    ∀ k, (∀ i < k, (schurPar g i) ^ 2 < 1) →
      schurSeq g k * mk (RD (fun j => coeff j f) c k) = mk (RN (fun j => coeff j f) c k) ∧
      ∀ i < k, Tst (fun j => coeff j f) c i
  | 0, _ => by
    refine ⟨?_, fun i hi => absurd hi (by omega)⟩
    have e1 : mk (RD (fun j => coeff j f) c 0) = 1 - C c * X := by
      ext j
      rcases j with _ | _ | j <;> simp [RD_zero, coeff_one, coeff_C_mul, coeff_X]
    have e2 : mk (RN (fun j => coeff j f) c 0) = toR f * (C c - X) := by
      ext j
      rcases j with _ | j
      · rw [coeff_mk, RN_zero, mul_sub, map_sub, coeff_zero_mul_X, coeff_mul_C, coeff_toR]
        simp [mul_comm]
      · rw [mul_sub, map_sub, coeff_succ_mul_X]
        simp [RN_zero, coeff_toR, coeff_mul_C, mul_comm]
    simp only [schurSeq]
    rw [e1, e2]; exact hrel
  | k + 1, h => by
    obtain ⟨hs, ht⟩ := rs_link f c g hrel k (fun i hi => h i (by omega))
    set u : ℕ → ℤ := fun j => coeff j f
    obtain ⟨hD0, hP0⟩ := rs_pos u c k ht
    have hk := h k (by omega)
    have h0 : schurPar g k * RD u c k 0 = RN u c k 0 := by
      have := congrArg (coeff 0) hs
      rwa [coeff_zero_eq_constantCoeff_apply, map_mul, ← coeff_zero_eq_constantCoeff_apply,
        ← coeff_zero_eq_constantCoeff_apply, coeff_mk, coeff_mk] at this
    have htk : Tst u c k := by
      unfold Tst
      rw [← h0, mul_pow]
      have : 0 < RD u c k 0 ^ 2 := by positivity
      nlinarith
    refine ⟨?_, fun i hi => ?_⟩
    · have := pair_step hs hk
      have eD : mk (RD u c (k + 1)) =
          C (RP u c k)⁻¹ * mk (fun j => RD u c k 0 * RD u c k j - RN u c k 0 * RN u c k j) := by
        rw [← mk_div]; rfl
      have eN : mk (RN u c (k + 1)) =
          C (RP u c k)⁻¹ * mk (fun j => RD u c k 0 * RN u c k (j + 1) - RN u c k 0 * RD u c k (j + 1)) := by
        rw [← mk_div]; rfl
      show sstep (schurSeq g k) * mk (RD u c (k + 1)) = mk (RN u c (k + 1))
      rw [eD, eN, ← this]; ring
    · rcases Nat.lt_succ_iff_lt_or_eq.mp hi with hi | hi
      · exact ht i hi
      · rw [hi]; exact htk

theorem alive_of_schur (f : PowerSeries ℤ) (c : ℝ) (g : ℝ⟦X⟧)
    (hrel : g * (1 - C c * X) = toR f * (C c - X)) (h : ∀ i ≤ 7, (schurPar g i) ^ 2 < 1) :
    Alive (fun j => coeff j f) c := by
  have := (rs_link f c g hrel 8 (fun i hi => h i (by omega))).2
  exact fun i hi => this i (by omega)

end

end BoydTeam.T8.DPT
