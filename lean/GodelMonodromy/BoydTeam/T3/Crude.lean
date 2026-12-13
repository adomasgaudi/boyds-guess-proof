import GodelMonodromy.BoydTeam.T2.SchurInterface
import GodelMonodromy.BoydTeam.T3.Contr

/-!
# T3: BOYD-F Lemmas 3 and 4, the crude Schur remainder (AI-only, unrefereed, 12 Dec 2026)

For a depth-`N` truncated Schur chain (T2's `SchurTrunc N`) with all `|γ_j| ≤ 1` and `γ_0 = e^{-x}`, `x > 0`:
* `chain_contr`: multiplication by `c = f_0` is a contraction on the first `N + 1` coefficients;
* `coeff_le`: `|c_m| ≤ 1 - γ_0²` for `1 ≤ m ≤ N` (Lemma 3);
* `crude_remainder` (Lemma 4): if `|I_n| ≤ B_n` for `1 ≤ n < m ≤ N`, then
  `|I_m| ≤ 2 m sinh x + qrem B m`, where `qrem B m = m q_m^+ = m [z^m] exp(Σ_{n<m} B_n z^n / n)` is computed
  exactly as `pipe.py qplus_m` does (`eplus` = its list `e`).
So `sig I_m ≤ 2 m sinh x + qrem B m` (`crude_hvalid`) is the `hvalid` of `BoydF345Chain.Mode.direct` for every
`m ≥ 1` (for m = 1 it says |I_1| ≤ 2 sinh x).
-/

namespace BoydTeam.T3

open PowerSeries BoydTeam.T2

/-- The series `f_j` of a truncated chain (coefficients beyond the truncation are never used). -/
noncomputable def serOf {N : ℕ} (D : SchurTrunc N) (j : ℕ) : ℝ⟦X⟧ := PowerSeries.mk fun n => D.f j n

theorem contr_mono {c : ℝ⟦X⟧} {n n' : ℕ} (h : Contr c n) (hn : n' ≤ n) : Contr c n' := by
  intro φ
  set φ' : ℝ⟦X⟧ := PowerSeries.mk fun i => if i < n' then coeff i φ else 0
  have hφ : EqUpTo φ' φ n' := by intro i hi; simp [φ', hi]
  have hcφ : EqUpTo (c * φ') (c * φ) n' := by
    intro i hi; rw [mul_comm c, mul_comm c]; exact hφ.mul_right c i hi
  have h1 := h φ'
  have hsplit : ∀ (g : ℕ → ℝ), (∀ i, 0 ≤ g i) →
      ∑ i ∈ Finset.range n', g i ≤ ∑ i ∈ Finset.range n, g i := fun g hg =>
    Finset.sum_le_sum_of_subset_of_nonneg (Finset.range_mono hn) (fun i _ _ => hg i)
  have hR : ∑ i ∈ Finset.range n, (coeff i φ') ^ 2 = ∑ i ∈ Finset.range n', (coeff i φ) ^ 2 := by
    rw [← Finset.sum_range_add_sum_Ico _ hn]
    have : ∑ i ∈ Finset.Ico n' n, (coeff i φ') ^ 2 = 0 := by
      apply Finset.sum_eq_zero; intro i hi; rw [Finset.mem_Ico] at hi
      simp [φ', show ¬ i < n' by omega]
    rw [this, add_zero]
    apply Finset.sum_congr rfl; intro i hi; rw [hφ i (Finset.mem_range.mp hi)]
  have hL : ∑ i ∈ Finset.range n', (coeff i (c * φ)) ^ 2 = ∑ i ∈ Finset.range n', (coeff i (c * φ')) ^ 2 := by
    apply Finset.sum_congr rfl; intro i hi; rw [hcφ i (Finset.mem_range.mp hi)]
  rw [hL]
  calc _ ≤ ∑ i ∈ Finset.range n, (coeff i (c * φ')) ^ 2 := hsplit _ (fun i => sq_nonneg _)
    _ ≤ _ := h1
    _ = _ := hR

theorem serOf_rel {N : ℕ} (D : SchurTrunc N) (j k : ℕ) (hjk : j + k + 1 = N) :
    EqUpTo (serOf D j * (1 + C (D.γ j) * X * serOf D (j + 1))) (C (D.γ j) + X * serOf D (j + 1)) (k + 2) := by
  intro i hi
  have e1 : serOf D j * (1 + C (D.γ j) * X * serOf D (j + 1)) =
      serOf D j + C (D.γ j) * (X * (serOf D j * serOf D (j + 1))) := by ring
  rw [e1]
  rcases i with _ | n
  · simp [serOf, D.hf0 j (by omega)]
  · rw [map_add, coeff_C_mul, coeff_succ_X_mul, coeff_mul, map_add, coeff_C, coeff_succ_X_mul,
      Finset.Nat.sum_antidiagonal_eq_sum_range_succ_mk]
    simp only [serOf, coeff_mk, Nat.add_one_ne_zero, ite_false, zero_add]
    exact D.hstep j n (by omega)

/-- **Schur chain ⟹ truncated Toeplitz contraction.** -/
theorem chain_contr {N : ℕ} (D : SchurTrunc N) (hγ : ∀ j, j ≤ N → D.γ j ^ 2 ≤ 1) :
    ∀ k, k ≤ N → Contr (serOf D (N - k)) (k + 1) := by
  intro k
  induction k with
  | zero =>
    intro _
    apply contr_base
    show (coeff 0 (PowerSeries.mk fun n => D.f (N - 0) n)) ^ 2 ≤ 1
    rw [coeff_mk, Nat.sub_zero, D.hf0 N le_rfl]
    exact hγ N le_rfl
  | succ k ih =>
    intro hk
    have h1 := ih (by omega)
    have hj : N - k = N - (k + 1) + 1 := by omega
    rw [hj] at h1
    have h1' : Contr (serOf D (N - (k + 1) + 1)) (k + 2 - 1) := by
      rw [show k + 2 - 1 = k + 1 by omega]; exact h1
    exact contr_mobius (c := serOf D (N - (k + 1))) (c₁ := serOf D (N - (k + 1) + 1))
      (γ := D.γ (N - (k + 1))) (n := k + 2) (hγ _ (by omega)) h1' (serOf_rel D (N - (k + 1)) k (by omega))

/-- **BOYD-F Lemma 3 for a Schur chain:** `|c_m| ≤ 1 - γ_0²`. -/
theorem coeff_le {N : ℕ} (D : SchurTrunc N) (hγ : ∀ j, j ≤ N → D.γ j ^ 2 ≤ 1) (h0 : D.γ 0 ^ 2 < 1)
    {m : ℕ} (hm1 : 1 ≤ m) (hmN : m ≤ N) : |D.f 0 m| ≤ 1 - D.γ 0 ^ 2 := by
  have hc := chain_contr D hγ N le_rfl
  rw [Nat.sub_self] at hc
  have hc' := contr_mono hc (show m + 1 ≤ N + 1 by omega)
  have hb := coeff_bound hm1 hc' (by simpa [serOf, D.hf0 0 (by omega)] using h0)
  simpa [serOf, D.hf0 0 (by omega)] using hb

/-- `e^+_n`: coefficients of `exp(Σ B_n z^n / n)`, by the recursion `n e_n = Σ_{j ≤ n} B_j e_{n-j}`
(`pipe.py qplus_m`, list `e`). -/
noncomputable def eplus (B : ℕ → ℝ) : ℕ → ℝ
  | 0 => 1
  | n + 1 => (∑ i : Fin (n + 1), B (i + 1) * eplus B (n - i)) / (n + 1)
decreasing_by omega

theorem eplus_succ (B : ℕ → ℝ) (n : ℕ) :
    eplus B (n + 1) = (∑ i ∈ Finset.range (n + 1), B (i + 1) * eplus B (n - i)) / (n + 1) := by
  rw [eplus, Fin.sum_univ_eq_sum_range (fun i => B (i + 1) * eplus B (n - i))]

/-- The crude remainder `m q_m^+ = Σ_{j=1}^{m-1} B_j e^+_{m-j}` (`pipe.py qplus_m(m, B)`). -/
noncomputable def qrem (B : ℕ → ℝ) (m : ℕ) : ℝ :=
  ∑ i ∈ Finset.range (m - 1), B (i + 1) * eplus B (m - 1 - i)

theorem eplus_nonneg (B : ℕ → ℝ) (m : ℕ) (hB : ∀ n, 1 ≤ n → n < m → 0 ≤ B n) :
    ∀ n, n < m → 0 ≤ eplus B n := by
  intro n
  induction n using Nat.strong_induction_on with
  | _ n ih =>
    intro hn
    rcases n with _ | n
    · simp [eplus]
    · rw [eplus_succ]
      apply div_nonneg _ (by positivity)
      apply Finset.sum_nonneg
      intro i hi
      rw [Finset.mem_range] at hi
      exact mul_nonneg (hB _ (by omega) (by omega)) (ih _ (by omega) (by omega))

/-- **BOYD-F Lemma 4 (crude remainder) for a Schur chain.** -/
theorem crude_remainder {N : ℕ} (D : SchurTrunc N) (hγ : ∀ j, j ≤ N → D.γ j ^ 2 ≤ 1) {x : ℝ} (hx : 0 < x)
    (h0 : D.γ 0 = Real.exp (-x)) {m : ℕ} (hm1 : 1 ≤ m) (hmN : m ≤ N) (B : ℕ → ℝ)
    (hB : ∀ n, 1 ≤ n → n < m → |D.I n| ≤ B n) :
    |D.I m| ≤ 2 * m * Real.sinh x + qrem B m := by
  set g := D.γ 0 with hg
  have hgpos : 0 < g := by rw [h0]; exact Real.exp_pos _
  have hglt : g < 1 := by rw [h0, ← Real.exp_zero]; exact Real.exp_lt_exp.mpr (by linarith)
  have hB0 : ∀ n, 1 ≤ n → n < m → 0 ≤ B n := fun n h1 h2 => (abs_nonneg _).trans (hB n h1 h2)
  have hep := eplus_nonneg B m hB0
  have hf00 : D.f 0 0 = g := D.hf0 0 (by omega)
  -- e_n := f_0,n / g
  -- |e_n| ≤ e^+_n for n < m
  have he : ∀ n, n < m → |D.f 0 n / g| ≤ eplus B n := by
    intro n
    induction n using Nat.strong_induction_on with
    | _ n ih =>
      intro hn
      rcases n with _ | n
      · rw [hf00, div_self hgpos.ne']; simp [eplus]
      · have hl := D.hlog n (by omega)
        have hl' : D.f 0 (n + 1) / g =
            (∑ i ∈ Finset.range (n + 1), D.I (i + 1) * (D.f 0 (n - i) / g)) / (n + 1) := by
          rw [eq_div_iff (by positivity)]
          simp_rw [← mul_div_assoc]
          rw [← Finset.sum_div, ← hl]
          field_simp
        rw [hl', eplus_succ, abs_div, abs_of_pos (by positivity : (0 : ℝ) < n + 1)]
        apply div_le_div_of_nonneg_right _ (by positivity)
        apply (Finset.abs_sum_le_sum_abs _ _).trans
        apply Finset.sum_le_sum
        intro i hi
        rw [Finset.mem_range] at hi
        rw [abs_mul]
        exact mul_le_mul (hB _ (by omega) (by omega)) (ih _ (by omega) (by omega)) (abs_nonneg _)
          (hB0 _ (by omega) (by omega))
  -- Lemma 3
  have hcm := coeff_le D hγ (by nlinarith) hm1 hmN
  have hsinh : (1 - g ^ 2) / g = 2 * Real.sinh x := by
    rw [Real.sinh_eq, h0, Real.exp_neg]
    field_simp
  have hem : |D.f 0 m / g| ≤ 2 * Real.sinh x := by
    rw [abs_div, abs_of_pos hgpos, ← hsinh]
    exact div_le_div_of_nonneg_right hcm hgpos.le
  -- the log recursion at m
  obtain ⟨k, rfl⟩ : ∃ k, m = k + 1 := ⟨m - 1, by omega⟩
  have hl := D.hlog k (by omega)
  rw [Finset.sum_range_succ, Nat.sub_self, hf00] at hl
  have hIm : D.I (k + 1) = ((k : ℝ) + 1) * (D.f 0 (k + 1) / g)
      - ∑ i ∈ Finset.range k, D.I (i + 1) * (D.f 0 (k - i) / g) := by
    simp_rw [← mul_div_assoc]
    rw [← Finset.sum_div, ← sub_div, eq_div_iff hgpos.ne']
    linear_combination -hl
  have hsum : |∑ i ∈ Finset.range k, D.I (i + 1) * (D.f 0 (k - i) / g)| ≤ qrem B (k + 1) := by
    rw [qrem, Nat.add_sub_cancel]
    apply (Finset.abs_sum_le_sum_abs _ _).trans
    apply Finset.sum_le_sum
    intro i hi
    rw [Finset.mem_range] at hi
    rw [abs_mul]
    exact mul_le_mul (hB _ (by omega) (by omega)) (he _ (by omega)) (abs_nonneg _) (hB0 _ (by omega) (by omega))
  rw [hIm]
  have hk : (0 : ℝ) ≤ (k : ℝ) + 1 := by positivity
  calc |((k : ℝ) + 1) * (D.f 0 (k + 1) / g) - ∑ i ∈ Finset.range k, D.I (i + 1) * (D.f 0 (k - i) / g)|
      ≤ |((k : ℝ) + 1) * (D.f 0 (k + 1) / g)| + |∑ i ∈ Finset.range k, D.I (i + 1) * (D.f 0 (k - i) / g)| :=
        abs_sub _ _
    _ ≤ ((k : ℝ) + 1) * (2 * Real.sinh x) + qrem B (k + 1) := by
        rw [abs_mul, abs_of_nonneg hk]
        exact add_le_add (mul_le_mul_of_nonneg_left hem hk) hsum
    _ = 2 * ((k + 1 : ℕ) : ℝ) * Real.sinh x + qrem B (k + 1) := by push_cast; ring

/-- The `hvalid` of `BoydF345Chain.Mode.direct` with `rem = qrem B m`, for either sign. -/
theorem crude_hvalid {N : ℕ} (D : SchurTrunc N) (hγ : ∀ j, j ≤ N → D.γ j ^ 2 ≤ 1) {x : ℝ} (hx : 0 < x)
    (h0 : D.γ 0 = Real.exp (-x)) {m : ℕ} (hm1 : 1 ≤ m) (hmN : m ≤ N) (B : ℕ → ℝ)
    (hB : ∀ n, 1 ≤ n → n < m → |D.I n| ≤ B n) {sig : ℝ} (hsig : sig = 1 ∨ sig = -1) :
    sig * D.I m ≤ 2 * m * Real.sinh x + qrem B m := by
  have h := crude_remainder D hγ hx h0 hm1 hmN B hB
  rcases hsig with rfl | rfl
  · linarith [le_abs_self (D.I m)]
  · linarith [neg_abs_le (D.I m)]

end BoydTeam.T3

#print axioms BoydTeam.T3.crude_remainder
#print axioms BoydTeam.T3.crude_hvalid
