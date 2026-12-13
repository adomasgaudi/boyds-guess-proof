import GodelMonodromy.BoydClean.Schur.Confinement
import GodelMonodromy.BoydClean.Schur.ParamFraction
import GodelMonodromy.BoydTeam.T4.ConfineA

namespace BoydClean

open Polynomial

noncomputable section

theorem schurCohnParam_C_mul {c : ℝ} (hc : c ≠ 0) (u : ℝ[X]) :
    schurCohnParam (C c * u) = schurCohnParam u := by
  rw [schurCohnParam, schurCohnParam, coeff_C_mul, leadingCoeff_mul, leadingCoeff_C,
    mul_div_mul_left _ _ hc]

theorem schurCohnStep_C_mul {c : ℝ} (hc : c ≠ 0) (u : ℝ[X]) :
    schurCohnStep (C c * u) = C c * schurCohnStep u := by
  rw [schurCohnStep, schurCohnStep, schurCohnParam_C_mul hc, reverse_mul_of_domain, reverse_C,
    ← divX_C_mul]
  congr 1
  ring

theorem schurCohnSeq_C_mul {c : ℝ} (hc : c ≠ 0) (u : ℝ[X]) (j : ℕ) :
    schurCohnSeq (C c * u) j = C c * schurCohnSeq u j := by
  induction j with
  | zero => rfl
  | succ j ih => rw [schurCohnSeq, schurCohnSeq, ih, schurCohnStep_C_mul hc]

theorem scStep_C_mul (c : ℝ) (N : ℕ) (Q : ℝ[X]) :
    BoydTeam.T4.scStep N (C c * Q) = C (c ^ 2) * BoydTeam.T4.scStep N Q := by
  rw [BoydTeam.T4.scStep, BoydTeam.T4.scStep, coeff_C_mul, coeff_C_mul, reflect_C_mul,
    ← divX_C_mul]
  congr 1
  simp only [map_mul, map_pow]
  ring

theorem scOK_C_mul_iff : ∀ (k : ℕ) {c : ℝ}, c ≠ 0 → ∀ Q : ℝ[X],
    BoydTeam.T4.scOK k (C c * Q) ↔ BoydTeam.T4.scOK k Q
  | 0, _, _, _ => Iff.rfl
  | k + 1, c, hc, Q => by
    have hc2 : 0 < c ^ 2 := by positivity
    simp only [BoydTeam.T4.scOK]
    rw [scStep_C_mul, scOK_C_mul_iff k (pow_ne_zero 2 hc), coeff_C_mul, coeff_C_mul, mul_pow,
      mul_pow, mul_lt_mul_iff_right₀ hc2]

theorem scStep_eq_C_mul_schurCohnStep {P : ℝ[X]} {k : ℕ} (hk : P.natDegree = k + 1) :
    BoydTeam.T4.scStep (k + 1) P = C P.leadingCoeff * schurCohnStep P := by
  have hP : P ≠ 0 := by intro h; rw [h, natDegree_zero] at hk; omega
  have hl : P.leadingCoeff ≠ 0 := leadingCoeff_ne_zero.mpr hP
  apply mul_left_cancel₀ (X_ne_zero (R := ℝ))
  rw [BoydTeam.T4.X_mul_scStep, ← mul_assoc, mul_comm X, mul_assoc, X_mul_schurCohnStep P hP,
    ← hk, ← Polynomial.reverse, schurCohnParam]
  have : P.coeff P.natDegree = P.leadingCoeff := rfl
  rw [this, mul_sub, ← mul_assoc, ← C_mul, mul_div_cancel₀ _ hl]

theorem passesSchurCohnTest_of_scOK : ∀ (k : ℕ) (P : ℝ[X]), P ≠ 0 → P.natDegree = k →
    BoydTeam.T4.scOK k P → PassesSchurCohnTest P
  | 0, P, hP, _, _ => ⟨hP, fun j hj => by omega⟩
  | k + 1, P, hP, hk, ⟨h1, h2⟩ => by
    have hl : P.leadingCoeff ≠ 0 := leadingCoeff_ne_zero.mpr hP
    have hlk : P.coeff (k + 1) = P.leadingCoeff := by rw [leadingCoeff, hk]
    have hγ : |schurCohnParam P| < 1 := by
      rw [schurCohnParam, abs_div, div_lt_one (abs_pos.mpr hl), ← sq_lt_sq, ← hlk]
      simpa [sq_abs] using h1
    have hdeg := natDegree_schurCohnStep_of_abs_lt hP hγ
    rw [hk] at hdeg
    have hs0 : schurCohnStep P ≠ 0 := by
      intro h
      rw [h, natDegree_zero] at hdeg
      have hrel := mul_one_sub_sq_schurCohnParam hP hγ (by omega)
      rw [h, mul_zero, reverse_zero, mul_zero, add_zero] at hrel
      have hc : (1 - schurCohnParam P ^ 2) ≠ 0 := by
        have : schurCohnParam P ^ 2 < 1 := by
          rw [← sq_abs]; nlinarith [abs_nonneg (schurCohnParam P)]
        linarith
      exact hP ((mul_eq_zero.mp hrel).resolve_left (fun h => hc (C_eq_zero.mp h)))
    rw [scStep_eq_C_mul_schurCohnStep hk] at h2
    have hrest := passesSchurCohnTest_of_scOK k (schurCohnStep P) hs0 (by rw [hdeg]; rfl)
      ((scOK_C_mul_iff k hl _).mp h2)
    refine ⟨hP, fun j hj => ?_⟩
    rcases j with _ | j
    · exact hγ
    · have := hrest.2 j (by rw [hdeg]; simp only [Nat.add_sub_cancel]; rw [hk] at hj; omega)
      rwa [schurCohnSeq_schurCohnStep] at this

theorem scOK_of_rootsInDisc : ∀ (k : ℕ) (P : ℝ[X]), P.natDegree = k → RootsInDisc P →
    BoydTeam.T4.scOK k P
  | 0, _, _, _ => trivial
  | k + 1, P, hk, hP => by
    have hn : 1 ≤ P.natDegree := by omega
    have hγ := abs_schurCohnParam_lt hP hn
    have hl : P.leadingCoeff ≠ 0 := leadingCoeff_ne_zero.mpr hP.ne_zero
    have hlk : P.coeff (k + 1) = P.leadingCoeff := by rw [leadingCoeff, hk]
    refine ⟨?_, ?_⟩
    · rw [schurCohnParam, abs_div, div_lt_one (abs_pos.mpr hl)] at hγ
      rw [hlk]
      exact sq_lt_sq.mpr hγ
    · rw [scStep_eq_C_mul_schurCohnStep hk, scOK_C_mul_iff k hl]
      exact scOK_of_rootsInDisc k _ (by rw [natDegree_schurCohnStep hP hn, hk]; rfl)
        (rootsInDisc_schurCohnStep hP hn)

theorem scOK_iff_rootsInDisc {k : ℕ} {P : ℝ[X]} (hk : 1 ≤ k) (hP : P.natDegree ≤ k) :
    BoydTeam.T4.scOK k P ↔ P.natDegree = k ∧ RootsInDisc P := by
  refine ⟨fun h => ?_, fun h => scOK_of_rootsInDisc k P h.1 h.2⟩
  obtain ⟨j, rfl⟩ : ∃ j, k = j + 1 := ⟨k - 1, by omega⟩
  have htop : P.coeff (j + 1) ≠ 0 := by
    intro h0
    have := h.1
    rw [h0] at this
    nlinarith [sq_nonneg (P.coeff 0)]
  have hdeg : P.natDegree = j + 1 := le_antisymm hP (le_natDegree_of_ne_zero htop)
  have hne : P ≠ 0 := fun h0 => htop (by rw [h0, coeff_zero])
  exact ⟨hdeg, (passesSchurCohnTest_of_scOK _ P hne hdeg h).rootsInDisc⟩

theorem scOK_iff_passesSchurCohnTest {k : ℕ} {P : ℝ[X]} (hk : 1 ≤ k) (hP : P.natDegree ≤ k) :
    BoydTeam.T4.scOK k P ↔ P.natDegree = k ∧ PassesSchurCohnTest P := by
  rw [scOK_iff_rootsInDisc hk hP, passesSchurCohnTest_iff_rootsInDisc]

theorem annulusTest_iff_rootsInAnnulus {p : ℝ[X]} {n : ℕ} (hn : 1 ≤ n) (hp : p.natDegree ≤ n)
    {ρo ρi : ℝ} (ho : 0 < ρo) (hi : 0 < ρi) :
    (BoydTeam.T4.scOK n (BoydTeam.T4.scale ρo p) ∧
        BoydTeam.T4.scOK n (reflect n (BoydTeam.T4.scale ρi p))) ↔
      p.natDegree = n ∧ RootsInAnnulus p ρi ρo := by
  have es : ∀ ρ, BoydTeam.T4.scale ρ p = dilate ρ p := fun _ => rfl
  have hr : (reflect n (dilate ρi p)).natDegree ≤ n :=
    natDegree_reflect_le.trans (max_le le_rfl (by rw [natDegree_dilate_eq hi.ne']; exact hp))
  rw [es, es, scOK_iff_rootsInDisc hn (by rw [natDegree_dilate_eq ho.ne']; exact hp),
    natDegree_dilate_eq ho.ne', scOK_iff_rootsInDisc hn hr]
  constructor
  · rintro ⟨⟨hd, hout⟩, hin⟩
    exact ⟨hd, (rootsInAnnulus_iff_dilates hd hi ho).mpr ⟨hout, hin⟩⟩
  · rintro ⟨hd, h⟩
    obtain ⟨hout, hin⟩ := (rootsInAnnulus_iff_dilates hd hi ho).mp h
    exact ⟨⟨hd, hout⟩, hin⟩

theorem PQ_eq_paramFraction (g : ℕ → ℝ) (s : ℝ) : ∀ n j,
    BoydTeam.T4.PQ g s n j = paramFraction (fun i => g (j + i)) s n
  | 0, _ => rfl
  | n + 1, j => by
    have e : (fun i => g (j + 1 + i)) = fun i => g (j + (i + 1)) :=
      funext fun i => by rw [show j + 1 + i = j + (i + 1) by omega]
    rw [BoydTeam.T4.PQ, PQ_eq_paramFraction g s n (j + 1), e]
    simp only [paramFraction, add_zero]

theorem PQ_fst_eq_paramNumerator (g : ℕ → ℝ) (s : ℝ) (n : ℕ) :
    (BoydTeam.T4.PQ g s n 0).1 = paramNumerator g s n := by
  rw [PQ_eq_paramFraction]
  simp only [zero_add, paramNumerator]

end

end BoydClean
