import GodelMonodromy.BoydClean.Schur.Affine
import GodelMonodromy.BoydTeam.T2.SchurInterface

namespace BoydClean.CrossCheck.R1

open PowerSeries Finset BoydClean BoydTeam.T2

noncomputable section

theorem coeff_succ_inverseSchurStep (γ : ℝ) (f : ℝ⟦X⟧) (n : ℕ) :
    coeff (n + 1) (inverseSchurStep γ f) +
        γ * ∑ i ∈ range (n + 1), coeff i (inverseSchurStep γ f) * coeff (n - i) f =
      coeff n f := by
  have h := congrArg (coeff (n + 1)) (inverseSchurStep_mul_den γ f)
  have e1 : inverseSchurStep γ f * (1 + C γ * X * f) =
      inverseSchurStep γ f + C γ * (X * (inverseSchurStep γ f * f)) := by ring
  rw [e1, map_add, coeff_C_mul, coeff_succ_X_mul, coeff_mul, map_add, coeff_C, coeff_succ_X_mul,
    Finset.Nat.sum_antidiagonal_eq_sum_range_succ_mk] at h
  simpa using h

def truncTail {N : ℕ} (D : SchurTrunc N) (k : ℕ) : ℝ⟦X⟧ :=
  schurOfParams (fun i => D.γ (N - k + i)) k (C (D.γ N))

theorem truncTail_succ {N : ℕ} (D : SchurTrunc N) {k : ℕ} (hk : k + 1 ≤ N) :
    truncTail D (k + 1) = inverseSchurStep (D.γ (N - (k + 1))) (truncTail D k) := by
  rw [truncTail, schurOfParams, truncTail, add_zero]
  congr 2
  funext i
  congr 1
  omega

theorem truncTail_coeff {N : ℕ} (D : SchurTrunc N) :
    ∀ k, k ≤ N → ∀ n, n ≤ k → D.f (N - k) n = coeff n (truncTail D k) := by
  intro k
  induction k with
  | zero =>
    intro _ n hn
    obtain rfl : n = 0 := by omega
    rw [Nat.sub_zero, D.hf0 N le_rfl, truncTail, schurOfParams, coeff_C]
    rfl
  | succ k ih =>
    intro hk n
    induction n using Nat.strong_induction_on with
    | _ n ihn =>
      intro hn
      rw [truncTail_succ D hk]
      rcases n with _ | n
      · rw [D.hf0 _ (by omega), coeff_zero_inverseSchurStep]
      · have hstep := D.hstep (N - (k + 1)) n (by omega)
        have hrec := coeff_succ_inverseSchurStep (D.γ (N - (k + 1))) (truncTail D k) n
        have hj : N - (k + 1) + 1 = N - k := by omega
        rw [hj] at hstep
        have hsum : ∑ i ∈ range (n + 1), D.f (N - (k + 1)) i * D.f (N - k) (n - i) =
            ∑ i ∈ range (n + 1), coeff i (inverseSchurStep (D.γ (N - (k + 1))) (truncTail D k)) *
              coeff (n - i) (truncTail D k) := by
          apply sum_congr rfl
          intro i hi
          rw [mem_range] at hi
          rw [ihn i (by omega) (by omega), ← truncTail_succ D hk, ih (by omega) (n - i) (by omega),
            truncTail_succ D hk]
        rw [hsum, ih (by omega) n (by omega)] at hstep
        linarith

theorem truncTail_f0 {N : ℕ} (D : SchurTrunc N) {n : ℕ} (hn : n ≤ N) :
    D.f 0 n = coeff n (truncTail D N) := by
  have := truncTail_coeff D N le_rfl n hn
  rwa [Nat.sub_self] at this

theorem truncTail_eq {N : ℕ} (D : SchurTrunc N) :
    truncTail D N = schurOfParams D.γ N (C (D.γ N)) := by
  rw [truncTail]
  congr 1
  funext i
  rw [Nat.sub_self, zero_add]

theorem truncTail_I {N : ℕ} (D : SchurTrunc N) (h0 : D.γ 0 ≠ 0) :
    ∀ n, 1 ≤ n → n ≤ N → D.I n = logDerivCoeff (truncTail D N) n := by
  have hc0 : constantCoeff (truncTail D N) ≠ 0 := by
    rcases Nat.eq_zero_or_pos N with hN | hN
    · subst hN
      rw [← coeff_zero_eq_constantCoeff_apply, ← truncTail_f0 D le_rfl, D.hf0 0 le_rfl]; exact h0
    · rw [← coeff_zero_eq_constantCoeff_apply, ← truncTail_f0 D (Nat.zero_le _), D.hf0 0 (by omega)]
      exact h0
  intro n
  induction n using Nat.strong_induction_on with
  | _ n ihn =>
    intro hn1 hnN
    obtain ⟨n, rfl⟩ : ∃ k, n = k + 1 := ⟨n - 1, by omega⟩
    have hlog := D.hlog n hnN
    have hrec := coeff_succ_eq_sum_logDerivCoeff hc0 n
    rw [truncTail_f0 D hnN] at hlog
    rw [sum_range_succ, Nat.sub_self] at hlog hrec
    have hsum : ∑ i ∈ range n, D.I (i + 1) * D.f 0 (n - i) =
        ∑ i ∈ range n, logDerivCoeff (truncTail D N) (i + 1) * coeff (n - i) (truncTail D N) := by
      apply sum_congr rfl
      intro i hi
      rw [mem_range] at hi
      rw [ihn (i + 1) (by omega) (by omega) (by omega), truncTail_f0 D (by omega)]
    rw [hsum, truncTail_f0 D (Nat.zero_le _)] at hlog
    have e : D.I (n + 1) * coeff 0 (truncTail D N) =
        logDerivCoeff (truncTail D N) (n + 1) * coeff 0 (truncTail D N) := by linarith
    exact mul_right_cancel₀ (by rwa [coeff_zero_eq_constantCoeff_apply]) e

def cleanCentre (N : ℕ) (S K : ℝ) (γ : ℕ → ℝ) : ℝ := logDerivCentre (Function.update γ 0 (K - S)) N

theorem sK_sub_sS (g : ℝ) : sK g - sS g = g := by
  rw [sK, sS]; ring

theorem cenLocal_cleanCentre (N : ℕ) : CenLocal N (cleanCentre N) := by
  intro S K g g' h
  apply logDerivCentre_congr
  intro j hj
  rcases Nat.eq_zero_or_pos j with rfl | hj0
  · simp
  · rw [Function.update_of_ne (by omega), Function.update_of_ne (by omega), h j hj0 hj]

theorem affineFormula_cleanCentre {N : ℕ} (hN : 1 ≤ N) : AffineFormula N (cleanCentre N) := by
  intro D h0
  have hupd : Function.update D.γ 0 (sK (D.γ 0) - sS (D.γ 0)) = D.γ := by
    rw [sK_sub_sS, Function.update_eq_self]
  rw [truncTail_I D h0 N hN le_rfl, truncTail_eq, logDerivCoeff_schurOfParams hN h0, cleanCentre,
    hupd, constantCoeff_C, sS, schurRadius_eq_mul_prod_Ico _ hN]
  field_simp

theorem affineUpTo_all (M : ℕ) : AffineUpTo M :=
  fun n hn _ => ⟨cleanCentre n, cenLocal_cleanCentre n, affineFormula_cleanCentre hn⟩

end

end BoydClean.CrossCheck.R1
