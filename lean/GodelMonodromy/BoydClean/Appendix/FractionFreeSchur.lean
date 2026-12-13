import GodelMonodromy.BoydClean.Schur.Algorithm
import GodelMonodromy.BoydClean.Reduction.SchurTriple

namespace BoydClean

open PowerSeries

noncomputable section

abbrev FracFreePair := (ℕ → ℝ) × (ℕ → ℝ) × ℝ

def fracFreeStep (t : FracFreePair) : FracFreePair :=
  (fun j => (t.2.1 0 * t.1 (j + 1) - t.1 0 * t.2.1 (j + 1)) / t.2.2,
   fun j => (t.2.1 0 * t.2.1 j - t.1 0 * t.1 j) / t.2.2,
   t.2.1 0)

def depthQuotientPair (u : ℕ → ℤ) (c : ℝ) : FracFreePair :=
  (fun j => c * u j - (if j = 0 then 0 else (u (j - 1) : ℝ)),
   fun j => if j = 0 then 1 else if j = 1 then -c else 0, 1)

def fracFreeSchur (u : ℕ → ℤ) (c : ℝ) : ℕ → FracFreePair
  | 0 => depthQuotientPair u c
  | k + 1 => fracFreeStep (fracFreeSchur u c k)

def ffNum (u : ℕ → ℤ) (c : ℝ) (k j : ℕ) : ℝ := (fracFreeSchur u c k).1 j

def ffDen (u : ℕ → ℤ) (c : ℝ) (k j : ℕ) : ℝ := (fracFreeSchur u c k).2.1 j

def ffPivot (u : ℕ → ℤ) (c : ℝ) (k : ℕ) : ℝ := (fracFreeSchur u c k).2.2

def LevelInside (u : ℕ → ℤ) (c : ℝ) (i : ℕ) : Prop := ffNum u c i 0 ^ 2 < ffDen u c i 0 ^ 2

def InsideThroughSeven (u : ℕ → ℤ) (c : ℝ) : Prop := ∀ i ≤ 7, LevelInside u c i

theorem ffNum_zero (u : ℕ → ℤ) (c : ℝ) (j : ℕ) :
    ffNum u c 0 j = c * u j - (if j = 0 then 0 else (u (j - 1) : ℝ)) := rfl

theorem ffDen_zero (u : ℕ → ℤ) (c : ℝ) (j : ℕ) :
    ffDen u c 0 j = if j = 0 then 1 else if j = 1 then -c else 0 := rfl

theorem ffPivot_zero (u : ℕ → ℤ) (c : ℝ) : ffPivot u c 0 = 1 := rfl

theorem ffNum_succ (u : ℕ → ℤ) (c : ℝ) (k j : ℕ) : ffNum u c (k + 1) j =
    (ffDen u c k 0 * ffNum u c k (j + 1) - ffNum u c k 0 * ffDen u c k (j + 1)) / ffPivot u c k :=
  rfl

theorem ffDen_succ (u : ℕ → ℤ) (c : ℝ) (k j : ℕ) : ffDen u c (k + 1) j =
    (ffDen u c k 0 * ffDen u c k j - ffNum u c k 0 * ffNum u c k j) / ffPivot u c k := rfl

theorem ffPivot_succ (u : ℕ → ℤ) (c : ℝ) (k : ℕ) : ffPivot u c (k + 1) = ffDen u c k 0 := rfl

theorem ffDen_pos (u : ℕ → ℤ) (c : ℝ) :
    ∀ k, (∀ i < k, LevelInside u c i) → 0 < ffDen u c k 0 ∧ 0 < ffPivot u c k
  | 0, _ => by simp [ffDen_zero, ffPivot_zero]
  | k + 1, h => by
    obtain ⟨h1, h2⟩ := ffDen_pos u c k (fun i hi => h i (by omega))
    have ht := h k (by omega)
    unfold LevelInside at ht
    refine ⟨?_, by rw [ffPivot_succ]; exact h1⟩
    rw [ffDen_succ]
    apply div_pos _ h2
    nlinarith

theorem fracFree_agree_below (u u' : ℕ → ℤ) (c : ℝ) (hc : 0 < c) (K : ℕ)
    (hag : ∀ i < K, u i = u' i) (ht : ∀ i < K, LevelInside u c i) : ∀ i m, i + m = K →
    (∀ j < m, ffNum u c i j = ffNum u' c i j) ∧ (∀ j ≤ m, ffDen u c i j = ffDen u' c i j) ∧
    ffPivot u c i = ffPivot u' c i ∧
    ∃ π : ℝ, 0 < π ∧ ffNum u c i m - ffNum u' c i m = π * c * ((u K : ℝ) - u' K)
  | 0, m, h => by
    subst h
    refine ⟨?_, fun j _ => rfl, rfl, 1, one_pos, ?_⟩
    · intro j hj
      rw [ffNum_zero, ffNum_zero, hag j (by omega)]
      split_ifs with h0
      · rfl
      · rw [hag (j - 1) (by omega)]
    · rw [ffNum_zero, ffNum_zero, zero_add]
      split_ifs with h0
      · ring
      · rw [hag (m - 1) (by omega)]; ring
  | i + 1, m, h => by
    obtain ⟨hN, hD, hP, π, hπ, hdiff⟩ := fracFree_agree_below u u' c hc K hag ht i (m + 1)
      (by omega)
    obtain ⟨hD0, hP0⟩ := ffDen_pos u c i (fun i' hi' => ht i' (by omega))
    have eN0 := hN 0 (by omega)
    have eD0 := hD 0 (by omega)
    refine ⟨?_, ?_, ?_, π * ffDen u c i 0 / ffPivot u c i, by positivity, ?_⟩
    · intro j hj
      rw [ffNum_succ, ffNum_succ, hN (j + 1) (by omega), hD (j + 1) (by omega), eN0, eD0, hP]
    · intro j hj
      rw [ffDen_succ, ffDen_succ, hN j (by omega), hD j (by omega), eN0, eD0, hP]
    · rw [ffPivot_succ, ffPivot_succ, eD0]
    · rw [ffNum_succ, ffNum_succ, ← eN0, ← eD0, ← hP, ← hD (m + 1) le_rfl]
      have hp : ffPivot u c i ≠ 0 := hP0.ne'
      field_simp
      linear_combination ffDen u c i 0 * hdiff

theorem ffNum_affine_in_last (u u' : ℕ → ℤ) (c : ℝ) (hc : 0 < c) (K : ℕ)
    (hag : ∀ i < K, u i = u' i) (ht : ∀ i < K, LevelInside u c i) :
    (∀ i < K, ffNum u c i 0 = ffNum u' c i 0 ∧ ffDen u c i 0 = ffDen u' c i 0) ∧
    ffDen u c K 0 = ffDen u' c K 0 ∧
    ∃ A : ℝ, 0 < A ∧ ffNum u c K 0 - ffNum u' c K 0 = A * ((u K : ℝ) - u' K) := by
  refine ⟨?_, ?_, ?_⟩
  · intro i hi
    obtain ⟨hN, hD, -⟩ := fracFree_agree_below u u' c hc K hag ht i (K - i) (by omega)
    exact ⟨hN 0 (by omega), hD 0 (by omega)⟩
  · exact (fracFree_agree_below u u' c hc K hag ht K 0 (by omega)).2.1 0 le_rfl
  · obtain ⟨-, -, -, π, hπ, hd⟩ := fracFree_agree_below u u' c hc K hag ht K 0 (by omega)
    exact ⟨π * c, by positivity, by rw [hd]⟩

theorem levelInside_of_agree {u u' : ℕ → ℤ} {c : ℝ} (hc : 0 < c) {K : ℕ}
    (hag : ∀ i < K, u i = u' i) (ht : ∀ i < K, LevelInside u c i) :
    ∀ i < K, LevelInside u' c i := by
  intro i hi
  obtain ⟨h1, h2⟩ := (ffNum_affine_in_last u u' c hc K hag ht).1 i hi
  have := ht i hi
  unfold LevelInside at *
  rwa [← h1, ← h2]

theorem schurStep_mul_fracFree {G : ℝ⟦X⟧} {N D : ℕ → ℝ} (h : G * mk D = mk N)
    (hγ : (coeff 0 G) ^ 2 < 1) :
    schurStep G * mk (fun j => D 0 * D j - N 0 * N j) =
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
  have hsr := schurStep_mul_den hγ.ne
  apply mul_left_cancel₀ (X_ne_zero (R := ℝ))
  rw [e2, ← mul_assoc, e1, ← h, ← h0, map_mul]
  linear_combination (-(C (D 0) * mk D)) * hsr

theorem mk_div_const (F : ℕ → ℝ) (p : ℝ) : mk (fun j => F j / p) = C p⁻¹ * mk F := by
  ext j; simp [div_eq_mul_inv, mul_comm]

theorem schurSeq_mul_ffDen (f : ℤ⟦X⟧) (c : ℝ) (g : ℝ⟦X⟧)
    (hrel : g * (1 - C c * X) = toReal f * (C c - X)) :
    ∀ k, (∀ i < k, schurParam g i ^ 2 < 1) →
      schurSeq g k * mk (ffDen (fun j => coeff j f) c k) = mk (ffNum (fun j => coeff j f) c k) ∧
      ∀ i < k, LevelInside (fun j => coeff j f) c i
  | 0, _ => by
    refine ⟨?_, fun i hi => absurd hi (by omega)⟩
    have e1 : mk (ffDen (fun j => coeff j f) c 0) = 1 - C c * X := by
      ext j
      rcases j with _ | _ | j <;> simp [ffDen_zero, coeff_one, coeff_C_mul, coeff_X]
    have e2 : mk (ffNum (fun j => coeff j f) c 0) = toReal f * (C c - X) := by
      ext j
      rcases j with _ | j
      · rw [coeff_mk, ffNum_zero, mul_sub, map_sub, coeff_zero_mul_X, coeff_mul_C, coeff_toReal]
        simp [mul_comm]
      · rw [mul_sub, map_sub, coeff_succ_mul_X]
        simp [ffNum_zero, coeff_toReal, coeff_mul_C, mul_comm]
    simp only [schurSeq]
    rw [e1, e2]; exact hrel
  | k + 1, h => by
    obtain ⟨hs, ht⟩ := schurSeq_mul_ffDen f c g hrel k (fun i hi => h i (by omega))
    set u : ℕ → ℤ := fun j => coeff j f
    obtain ⟨hD0, hP0⟩ := ffDen_pos u c k ht
    have hk := h k (by omega)
    have h0 : schurParam g k * ffDen u c k 0 = ffNum u c k 0 := by
      have := congrArg (coeff 0) hs
      rwa [coeff_zero_eq_constantCoeff_apply, map_mul, ← coeff_zero_eq_constantCoeff_apply,
        ← coeff_zero_eq_constantCoeff_apply, coeff_mk, coeff_mk] at this
    have htk : LevelInside u c k := by
      unfold LevelInside
      rw [← h0, mul_pow]
      have : 0 < ffDen u c k 0 ^ 2 := by positivity
      nlinarith
    refine ⟨?_, fun i hi => ?_⟩
    · have := schurStep_mul_fracFree hs hk
      have eD : mk (ffDen u c (k + 1)) = C (ffPivot u c k)⁻¹ *
          mk (fun j => ffDen u c k 0 * ffDen u c k j - ffNum u c k 0 * ffNum u c k j) := by
        rw [← mk_div_const]; rfl
      have eN : mk (ffNum u c (k + 1)) = C (ffPivot u c k)⁻¹ * mk (fun j =>
          ffDen u c k 0 * ffNum u c k (j + 1) - ffNum u c k 0 * ffDen u c k (j + 1)) := by
        rw [← mk_div_const]; rfl
      show schurStep (schurSeq g k) * mk (ffDen u c (k + 1)) = mk (ffNum u c (k + 1))
      rw [eD, eN, ← this]; ring
    · rcases Nat.lt_succ_iff_lt_or_eq.mp hi with hi | hi
      · exact ht i hi
      · rw [hi]; exact htk

theorem insideThroughSeven_of_schurParams (f : ℤ⟦X⟧) (c : ℝ) (g : ℝ⟦X⟧)
    (hrel : g * (1 - C c * X) = toReal f * (C c - X)) (h : ∀ i ≤ 7, schurParam g i ^ 2 < 1) :
    InsideThroughSeven (fun j => coeff j f) c := by
  have := (schurSeq_mul_ffDen f c g hrel 8 (fun i hi => h i (by omega))).2
  exact fun i hi => this i (by omega)

end

end BoydClean
