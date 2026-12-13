import Mathlib
import GodelMonodromy.BoydAssembly
import GodelMonodromy.BoydF345.Logic
import GodelMonodromy.BoydTeam.T4.Series
import GodelMonodromy.BoydTeam.T4.Index
import GodelMonodromy.BoydTeam.T1.NoUnimodular
import GodelMonodromy.BoydTeam.T2.SchurInterface

/-!
# T4: the reduction data of `P`, proved from `P` (AI-only, unrefereed)

Lean team member T4, 12 Dec 2026.  New file; edits nothing.

Let `P ∈ ℤ[X]` be admissible (monic, irreducible, not cyclotomic, `P(0) ≠ 0`), a unit (`P(0) = ε = ±1`) and
not reciprocal (`P* ≠ ±P`).  Let `f = εP/P* = exp(Σ S_n z^n / n)`.  Proved here, from `P` alone:

1. `S_n` is an integer, `a_n` (the coefficients of `f`) are integers, `a_0 = 1` and
   `n a_n = Σ_{j=1}^n S_j a_{n-j}` (`Series.lean`).
2. `S_n = Σ_β (β^n - β^{-n})` over the complex roots (`Series.Scoef_eq_roots`), and
   `S_n = I_n + O_n` with `I_n = Re Σ_{|β|<1} (β^n - β^{-n})`, `O_n = Re Σ_{|β|>1} (β^n - β^{-n})`
   (`S_eq_I_add_O`; roots on the circle contribute a purely imaginary term, so no hypothesis is needed).
3. `m` := the first `n ≥ 1` with `S_n ≠ 0` exists, `|S_m| ≥ m` (`abs_Sm_ge`), `I_n = -O_n` for `1 ≤ n < m`
   (`I_eq_neg_O`): the two log-series `Σ I_n z^n/n` and `-Σ O_n z^n/n` of `c_in`, `c_out` agree below order `m`.
4. `m ≤ k` and `m ≤ d - k` (`index_bound'`, winding argument in `Index.lean`).

What is NOT proved here (the analytic Schur facts) is isolated in `SchurHyp` (for `BoydAssembly.ReductionData`)
and in `SchurChains` (for T2's `SchurReductionData`): the Schur parameters of the inside/outside Blaschke
products `c_in`, `c_out` lie in `[-1, 1]`, are shared below `m`, and their log-coefficients at `m` are `I_m`, `-O_m`.
-/

namespace BoydTeam.T4

open Polynomial BoydAssembly

noncomputable section

/-! ## 1. `S_n = I_n + O_n` -/

/-- `I_n = Re Σ_{|β|<1} (β^n - β^{-n})` (inside roots). -/
def Iin (P : ℤ[X]) (n : ℕ) : ℝ := (((rts P).filter (fun β => ‖β‖ < 1)).map (fun β => β ^ n - β⁻¹ ^ n)).sum.re

/-- `O_n = Re Σ_{|β|>1} (β^n - β^{-n})` (outside roots). -/
def Oout (P : ℤ[X]) (n : ℕ) : ℝ := (((rts P).filter (fun β => 1 < ‖β‖)).map (fun β => β ^ n - β⁻¹ ^ n)).sum.re

theorem re_split (s : Multiset ℂ) (f : ℂ → ℂ) (hf : ∀ β, ‖β‖ = 1 → (f β).re = 0) :
    ((s.map f).sum).re = (((s.filter (fun β => ‖β‖ < 1)).map f).sum).re
      + (((s.filter (fun β => 1 < ‖β‖)).map f).sum).re := by
  induction s using Multiset.induction_on with
  | empty => simp
  | cons a s ih =>
    rw [Multiset.map_cons, Multiset.sum_cons, Complex.add_re, ih]
    rcases lt_trichotomy ‖a‖ 1 with h | h | h
    · rw [Multiset.filter_cons_of_pos (p := fun β : ℂ => ‖β‖ < 1) s h,
        Multiset.filter_cons_of_neg (p := fun β : ℂ => 1 < ‖β‖) s (by linarith)]
      simp only [Multiset.map_cons, Multiset.sum_cons, Complex.add_re]; ring
    · rw [Multiset.filter_cons_of_neg (p := fun β : ℂ => ‖β‖ < 1) s (by linarith),
        Multiset.filter_cons_of_neg (p := fun β : ℂ => 1 < ‖β‖) s (by linarith), hf a h]
      ring
    · rw [Multiset.filter_cons_of_neg (p := fun β : ℂ => ‖β‖ < 1) s (by linarith),
        Multiset.filter_cons_of_pos (p := fun β : ℂ => 1 < ‖β‖) s h]
      simp only [Multiset.map_cons, Multiset.sum_cons, Complex.add_re]; ring

theorem re_unimodular (n : ℕ) {β : ℂ} (h : ‖β‖ = 1) : (β ^ n - β⁻¹ ^ n).re = 0 := by
  have hb : β⁻¹ = (starRingEnd ℂ) β := by
    rw [Complex.inv_def, Complex.normSq_eq_norm_sq, h]; simp
  rw [hb, ← map_pow, Complex.sub_re, Complex.conj_re, sub_self]

/-- **`S_n = I_n + O_n`** (any monic unit `P`). -/
theorem S_eq_I_add_O {P : ℤ[X]} (hm : P.Monic) (hu : IsUnit (P.coeff 0)) (n : ℕ) :
    ((Scoef P n : ℤ) : ℝ) = Iin P n + Oout P n := by
  have h := congrArg Complex.re (Scoef_eq_roots hm hu n)
  rw [Complex.intCast_re] at h
  rw [h, re_split _ _ (fun β hβ => re_unimodular n hβ)]
  rfl

/-! ## 2. The first index `m`, `|S_m| ≥ m`, `I_n = -O_n` below `m`, `m ≤ min(k, d-k)` -/

theorem rec_Q {P : ℤ[X]} (hm : P.Monic) (hu : IsUnit (P.coeff 0)) :
    ∀ n : ℕ, 1 ≤ n → (n : ℚ) * (acoef P n : ℚ) =
      ∑ j ∈ Finset.Icc 1 n, ((Scoef P j : ℤ) : ℚ) * (acoef P (n - j) : ℚ) :=
  fun n hn => rec_Icc hm hu n hn

/-- **`|S_m| ≥ m`** for the first nonzero `S_m`. -/
theorem abs_Sm_ge {P : ℤ[X]} (hm : P.Monic) (hu : IsUnit (P.coeff 0))
    (hnr : ¬ (P.reverse = P ∨ P.reverse = -P)) :
    (mIdx P hm hu hnr : ℤ) ≤ |Scoef P (mIdx P hm hu hnr)| := by
  obtain ⟨h1, hne, hz⟩ := mIdx_spec hm hu hnr
  have := BoydF345.Logic.abs_first_nonzero_ge (acoef P) (fun n => ((Scoef P n : ℤ) : ℚ)) _ h1
    (acoef_zero hm hu) (rec_Q hm hu) (fun j h1 h2 => by simp [hz j h1 h2]) (by exact_mod_cast hne)
  exact_mod_cast this

/-- **`I_n = -O_n` for `1 ≤ n < m`**: the log-series of `c_in` and `c_out` agree below order `m`. -/
theorem I_eq_neg_O {P : ℤ[X]} (hm : P.Monic) (hu : IsUnit (P.coeff 0))
    (hnr : ¬ (P.reverse = P ∨ P.reverse = -P)) :
    ∀ n, 1 ≤ n → n < mIdx P hm hu hnr → Iin P n = -Oout P n := by
  intro n h1 h2
  have h := S_eq_I_add_O hm hu n
  rw [(mIdx_spec hm hu hnr).2.2 n h1 h2] at h
  push_cast at h; linarith

/-- **Index bound for admissible `P`** (uses T1's `noUnimodularRoot_of_not_reciprocal`). -/
theorem index_bound' {P : ℤ[X]} (hP : Admissible P) (hu : IsUnit (P.coeff 0)) (hnr : ¬ Reciprocal P) :
    mIdx P hP.monic hu hnr ≤ kIn P ∧ mIdx P hP.monic hu hnr ≤ P.natDegree - kIn P :=
  index_bound hP.monic hu hnr (BoydTeam.T1.noUnimodularRoot_of_not_reciprocal hP hnr)
    (mIdx_spec hP.monic hu hnr).2.2

/-! ## 3. Plugging into `BoydAssembly.ReductionData` -/

/-- HYPOTHESIS `SchurHyp P m` (the analytic part of `ReductionData`, Schur's theorem; BOYD-F345 (2.1), (2.2)):
the inside Schur function `c_in` (`γ0 = e^{-x}`) has log-coefficient `I_m = C + Sl γ_m` and the outside one
`c_out` has `-O_m = C + Sl γ'_m`, with the shared parameters `γ_1..γ_{m-1}` and `γ_m, γ'_m` in `[-1, 1]`,
`Sl = 2 m sinh(x) ∏_{1≤j<m} (1 - γ_j²)`, `x = log M(P)`. -/
structure SchurHyp (P : ℤ[X]) (m : ℕ) where
  C : ℝ
  Im' : ℝ
  γ : ℕ → ℝ
  γm : ℝ
  γm' : ℝ
  hγ : ∀ j, |γ j| ≤ 1
  hγm : |γm| ≤ 1
  hγm' : |γm'| ≤ 1
  hI : Iin P m = C + 2 * m * Real.sinh (xOut P) * (∏ j ∈ Finset.Ico 1 m, (1 - γ j ^ 2)) * γm
  hI' : Im' = C + 2 * m * Real.sinh (xOut P) * (∏ j ∈ Finset.Ico 1 m, (1 - γ j ^ 2)) * γm'
  hO : Oout P m = -Im'

/-- **`ReductionData P` from `P` and the Schur hypothesis.**  The fields `m, hm1, a, S, ha0, hrec, hz, hne,
I, O, hS` are proved from `P` (here `I = Iin P`, `O = Oout P`, `S = Scoef P`, `m = mIdx P`). -/
def toReductionData {P : ℤ[X]} (hP : Admissible P) (hu : IsUnit (P.coeff 0)) (hnr : ¬ Reciprocal P)
    (H : SchurHyp P (mIdx P hP.monic hu hnr)) : ReductionData P where
  m := mIdx P hP.monic hu hnr
  hm1 := (mIdx_spec hP.monic hu hnr).1
  a := acoef P
  S := fun n => ((Scoef P n : ℤ) : ℚ)
  ha0 := acoef_zero hP.monic hu
  hrec := rec_Q hP.monic hu
  hz := fun j h1 h2 => by simp [(mIdx_spec hP.monic hu hnr).2.2 j h1 h2]
  hne := by exact_mod_cast (mIdx_spec hP.monic hu hnr).2.1
  I := Iin P
  O := Oout P
  hS := by
    rw [Rat.cast_intCast]; exact S_eq_I_add_O hP.monic hu _
  C := H.C
  Im' := H.Im'
  γ := H.γ
  γm := H.γm
  γm' := H.γm'
  hγ := H.hγ
  hγm := H.hγm
  hγm' := H.hγm'
  hI := H.hI
  hI' := H.hI'
  hO := H.hO

/-- `BoydAssembly.ReductionInput` reduced to the Schur hypothesis alone. -/
theorem reductionInput_of_schurHyp
    (H : ∀ P (hP : Admissible P) (hu : IsUnit (P.coeff 0)) (hnr : ¬ Reciprocal P),
      Nonempty (SchurHyp P (mIdx P hP.monic hu hnr))) : ReductionInput := by
  intro P hP hu hnr
  obtain ⟨S⟩ := H P hP hu hnr
  exact ⟨toReductionData hP hu hnr S⟩

/-! ## 4. Plugging into T2's `SchurReductionData` -/

/-- HYPOTHESIS `SchurChains P m` (Schur's theorem for the two Blaschke products, BOYD-F345 §2.1–2.2):
depth-`m` truncated Schur chains `cin`, `cout` of `c_in`, `c_out` with `γ0 = e^{-x}`, shared `γ_1..γ_{m-1}`,
parameters in `[-1, 1]`, and log-coefficients at `m` equal to `I_m` (inside) and `-O_m` (outside). -/
structure SchurChains (P : ℤ[X]) (m : ℕ) where
  cin : BoydTeam.T2.SchurTrunc m
  cout : BoydTeam.T2.SchurTrunc m
  hγ0in : cin.γ 0 = Real.exp (-xOut P)
  hγ0out : cout.γ 0 = Real.exp (-xOut P)
  hshare : ∀ j, 1 ≤ j → j < m → cin.γ j = cout.γ j
  hγin : ∀ j, 1 ≤ j → j ≤ m → |cin.γ j| ≤ 1
  hγout : |cout.γ m| ≤ 1
  hIin : cin.I m = Iin P m
  hIout : cout.I m = -Oout P m

/-- **T2's `SchurReductionData P`** with `m, hm1, hmk, a, S, ha0, hrec, hz, hne, hS` proved from `P`. -/
def toSchurRD {P : ℤ[X]} (hP : Admissible P) (hu : IsUnit (P.coeff 0)) (hnr : ¬ Reciprocal P)
    (H : SchurChains P (mIdx P hP.monic hu hnr)) : BoydTeam.T2.SchurReductionData P where
  m := mIdx P hP.monic hu hnr
  hm1 := (mIdx_spec hP.monic hu hnr).1
  hmk := (index_bound' hP hu hnr).1
  a := acoef P
  S := fun n => ((Scoef P n : ℤ) : ℚ)
  ha0 := acoef_zero hP.monic hu
  hrec := rec_Q hP.monic hu
  hz := fun j h1 h2 => by simp [(mIdx_spec hP.monic hu hnr).2.2 j h1 h2]
  hne := by exact_mod_cast (mIdx_spec hP.monic hu hnr).2.1
  cin := H.cin
  cout := H.cout
  hγ0in := H.hγ0in
  hγ0out := H.hγ0out
  hshare := H.hshare
  hγin := H.hγin
  hγout := H.hγout
  hS := by
    rw [Rat.cast_intCast, S_eq_I_add_O hP.monic hu, H.hIin, H.hIout]; ring

/-- T2's `SchurInputK k` reduced to the Schur chains alone. -/
theorem schurInputK_of_chains (k : ℕ)
    (H : ∀ P (hP : Admissible P) (hu : IsUnit (P.coeff 0)) (hnr : ¬ Reciprocal P), kIn P = k →
      Nonempty (SchurChains P (mIdx P hP.monic hu hnr))) : BoydTeam.T2.SchurInputK k := by
  intro P hP hu hnr hk
  obtain ⟨S⟩ := H P hP hu hnr hk
  exact ⟨toSchurRD hP hu hnr S⟩

end

end BoydTeam.T4

#print axioms BoydTeam.T4.S_eq_I_add_O
#print axioms BoydTeam.T4.abs_Sm_ge
#print axioms BoydTeam.T4.I_eq_neg_O
#print axioms BoydTeam.T4.index_bound'
#print axioms BoydTeam.T4.toReductionData
#print axioms BoydTeam.T4.reductionInput_of_schurHyp
#print axioms BoydTeam.T4.toSchurRD
#print axioms BoydTeam.T4.schurInputK_of_chains
