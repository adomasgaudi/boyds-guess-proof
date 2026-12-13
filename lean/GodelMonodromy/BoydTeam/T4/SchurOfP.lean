import Mathlib
import GodelMonodromy.BoydAssembly
import GodelMonodromy.BoydTeam.T2.SchurInterface
import GodelMonodromy.BoydTeam.T2.Choosers
import GodelMonodromy.BoydTeam.T3.Blaschke3
import GodelMonodromy.BoydTeam.T3.Row5
import GodelMonodromy.BoydTeam.T4.Reduction
import GodelMonodromy.BoydTeam.T4.InOut
import GodelMonodromy.BoydTeam.T4.Chains

/-!
# T4: the Schur chains of `c_in`, `c_out` for the actual polynomial `P` (AI-only, unrefereed)

Lean team member T4, 12-13 Dec 2026.  New file; edits nothing.

Combines T3's Lemma S (`BoydTeam.T3.Blaschke.toTrunc`: the truncated Schur chain of a real finite Blaschke
product `u/ũ`, `|γ_j| ≤ 1`, strict below the degree) with T4's description of `c_in`, `c_out`
(`InOut.lean`: real polynomials of degrees `k`, `d - k` with all roots in the open disc, `c(0) = e^{-x}`,
log-coefficients `I_n`, `-O_n`) and the series facts (`Reduction.lean`: `I_n = -O_n` below `m`, `m ≤ min(k, d-k)`).

Result: **`schurChooser k : BoydTeam.T2.SchurChooser k`** for every `k`, and
**`reductionInputK k : BoydTeam.T2.ReductionInputK k`** for `k ≤ 5` (with T3's affine formula up to depth 5).
No hypothesis remains in the reduction data: everything is proved from `P` (admissible, unit, non-reciprocal).
-/

namespace BoydTeam.T4

open Polynomial BoydAssembly BoydTeam.T2

noncomputable section

theorem rootsIn_of {P : ℤ[X]} {deg : ℕ} {L : ℕ → ℝ} (B : BSeries P deg L) :
    BoydTeam.T3.Blaschke.RootsIn B.p := by
  intro z hz
  apply B.hroots
  rw [mem_roots (Polynomial.map_ne_zero B.hpm.ne_zero), IsRoot, eval_map]
  rw [aeval_def] at hz
  exact hz

theorem coeff0_ne_of {P : ℤ[X]} {deg : ℕ} {L : ℕ → ℝ} (B : BSeries P deg L) : B.p.coeff 0 ≠ 0 := by
  intro h; apply B.h0; rw [h, mul_zero]

theorem ser_eq_cser {p : ℝ[X]} (hp : p.Monic) : BoydTeam.T3.Blaschke.ser p = cser p 1 := by
  have hc : PowerSeries.constantCoeff (p.reverse : PowerSeries ℝ) ≠ 0 := by
    rw [rev_coeff_zero hp]; simp
  have hinv : ((p.reverse : ℝ[X]) : PowerSeries ℝ)⁻¹ = PowerSeries.invOfUnit (p.reverse : PowerSeries ℝ) 1 := by
    have h1 := PowerSeries.inv_mul_cancel _ hc
    have h2 := PowerSeries.invOfUnit_mul (p.reverse : PowerSeries ℝ) 1 (rev_coeff_zero hp)
    have hne : (p.reverse : PowerSeries ℝ) ≠ 0 := by intro h; rw [h] at hc; simp at hc
    exact mul_right_cancel₀ hne (h1.trans h2.symm)
  rw [BoydTeam.T3.Blaschke.ser, cser, map_one, one_mul]
  show (p : PowerSeries ℝ) * ((p.reverse : ℝ[X]) : PowerSeries ℝ)⁻¹ = _
  rw [hinv]

/-- The raw chain of `σ p/p*` (T3's chain of `p/p̃`, negated when `σ = -1`). -/
def rawChain {P : ℤ[X]} {deg : ℕ} {L : ℕ → ℝ} (B : BSeries P deg L) (m : ℕ) (hm : m ≤ deg) : SchurTrunc m :=
  if B.σ = 1 then BoydTeam.T3.Blaschke.toTrunc B.p (rootsIn_of B) (coeff0_ne_of B) m (le_of_le_of_eq hm B.hdeg.symm)
  else (BoydTeam.T3.Blaschke.toTrunc B.p (rootsIn_of B) (coeff0_ne_of B) m (le_of_le_of_eq hm B.hdeg.symm)) |> BoydTeam.T4.SchurTrunc.neg

theorem rawChain_f0 {P : ℤ[X]} {deg : ℕ} {L : ℕ → ℝ} (B : BSeries P deg L) (m : ℕ) (hm : m ≤ deg) (n : ℕ) :
    (rawChain B m hm).f 0 n = PowerSeries.coeff n (cser B.p B.σ) := by
  have e : cser B.p B.σ = PowerSeries.C B.σ * cser B.p 1 := by
    simp only [cser, map_one, one_mul]; ring
  rw [e, PowerSeries.coeff_C_mul, ← ser_eq_cser B.hpm]
  unfold rawChain
  split_ifs with h
  · rw [h, one_mul]; rfl
  · have : B.σ = -1 := B.hσ.resolve_left h
    rw [this, neg_one_mul]; rfl

theorem rawChain_abs {P : ℤ[X]} {deg : ℕ} {L : ℕ → ℝ} (B : BSeries P deg L) (m : ℕ) (hm : m ≤ deg) (j : ℕ) :
    |(rawChain B m hm).γ j| = |(BoydTeam.T3.Blaschke.toTrunc B.p (rootsIn_of B) (coeff0_ne_of B) m
      (le_of_le_of_eq hm B.hdeg.symm)).γ j| := by
  unfold rawChain
  split_ifs
  · rfl
  · exact abs_neg _

/-- **The chain of `c = σ p/p*`, with log-coefficients `L`.** -/
def bChain {P : ℤ[X]} {deg : ℕ} {L : ℕ → ℝ} (B : BSeries P deg L) (m : ℕ) (hm : m ≤ deg) : SchurTrunc m :=
  BoydTeam.T4.SchurTrunc.withI (rawChain B m hm) L (fun n _ => by
    simp only [rawChain_f0]
    exact hlog_of B.hlogd (Iser_coeff_zero _ _) L B.hL n)

theorem bChain_f0 {P : ℤ[X]} {deg : ℕ} {L : ℕ → ℝ} (B : BSeries P deg L) (m : ℕ) (hm : m ≤ deg) (n : ℕ) :
    (bChain B m hm).f 0 n = PowerSeries.coeff n (cser B.p B.σ) := rawChain_f0 B m hm n

theorem bChain_γ0 {P : ℤ[X]} {deg : ℕ} {L : ℕ → ℝ} (B : BSeries P deg L) (m : ℕ) (hm : m ≤ deg) :
    (bChain B m hm).γ 0 = Real.exp (-xOut P) := by
  rw [← (bChain B m hm).hf0 0 (Nat.zero_le _), bChain_f0, PowerSeries.coeff_zero_eq_constantCoeff_apply,
    B.hc0]

theorem bChain_le {P : ℤ[X]} {deg : ℕ} {L : ℕ → ℝ} (B : BSeries P deg L) (m : ℕ) (hm : m ≤ deg) (j : ℕ)
    (hj : j ≤ deg) : |(bChain B m hm).γ j| ≤ 1 := by
  show |(rawChain B m hm).γ j| ≤ 1
  rw [rawChain_abs]
  exact BoydTeam.T3.Blaschke.toTrunc_abs_le _ _ _ _ _ j (le_of_le_of_eq hj B.hdeg.symm)

theorem bChain_lt {P : ℤ[X]} {deg : ℕ} {L : ℕ → ℝ} (B : BSeries P deg L) (m : ℕ) (hm : m ≤ deg) (j : ℕ)
    (hj : j < deg) : |(bChain B m hm).γ j| < 1 := by
  show |(rawChain B m hm).γ j| < 1
  rw [rawChain_abs]
  exact BoydTeam.T3.Blaschke.toTrunc_abs_lt _ _ _ _ _ j (lt_of_lt_of_eq hj B.hdeg.symm)

/-- The log recursion for the coefficients of `cser`, in the form used by `coeff_agree`. -/
theorem cser_rec {P : ℤ[X]} {deg : ℕ} {L : ℕ → ℝ} (B : BSeries P deg L) (n : ℕ) :
    ((n : ℝ) + 1) * PowerSeries.coeff (n + 1) (cser B.p B.σ) =
      ∑ i ∈ Finset.range (n + 1), L (i + 1) * PowerSeries.coeff (n - i) (cser B.p B.σ) :=
  hlog_of B.hlogd (Iser_coeff_zero _ _) L B.hL n

/-- **The Schur chains of `c_in` and `c_out` of `P`: all of `SchurChains` proved.** -/
def schurChains {P : ℤ[X]} (hP : Admissible P) (hu : IsUnit (P.coeff 0)) (hnr : ¬ Reciprocal P) :
    SchurChains P (mIdx P hP.monic hu hnr) :=
  let hnu := BoydTeam.T1.noUnimodularRoot_of_not_reciprocal hP hnr
  let Bi := cIn hP.monic hu hnu
  let Bo := cOut hP.monic hu hnu
  let m := mIdx P hP.monic hu hnr
  have hmk := index_bound' hP hu hnr
  { cin := bChain Bi m hmk.1
    cout := bChain Bo m hmk.2
    hγ0in := bChain_γ0 Bi m hmk.1
    hγ0out := bChain_γ0 Bo m hmk.2
    hshare := by
      intro j h1 h2
      have hagree : ∀ n, n < m → PowerSeries.coeff n (cser Bi.p Bi.σ) = PowerSeries.coeff n (cser Bo.p Bo.σ) :=
        coeff_agree _ _ (Iin P) (fun n => -Oout P n) m
          (by rw [PowerSeries.coeff_zero_eq_constantCoeff_apply, PowerSeries.coeff_zero_eq_constantCoeff_apply,
            Bi.hc0, Bo.hc0])
          (fun n _ => cser_rec Bi n) (fun n _ => cser_rec Bo n)
          (fun n hn1 hn2 => I_eq_neg_O hP.monic hu hnr n hn1 hn2)
      exact BoydTeam.T4.SchurTrunc.share (bChain Bi m hmk.1) (bChain Bo m hmk.2) m (mIdx_spec hP.monic hu hnr).1 le_rfl
        (fun n hn => by rw [bChain_f0, bChain_f0]; exact hagree n hn)
        (fun j hj => bChain_lt Bi m hmk.1 j (by omega)) j h2
    hγin := fun j _ hj => bChain_le Bi m hmk.1 j (le_trans hj hmk.1)
    hγout := bChain_le Bo m hmk.2 m hmk.2
    hIin := rfl
    hIout := rfl }

/-- **T2's `SchurChooser k`, proved for every `k`.** -/
def schurChooser (k : ℕ) : SchurChooser k :=
  fun P hP hu hr _ => toSchurRD hP hu hr (schurChains hP hu hr)

/-- **T2's `SchurInputK k`, proved for every `k`.** -/
theorem schurInputK (k : ℕ) : SchurInputK k :=
  fun P hP hu hr hk => ⟨schurChooser k P hP hu hr hk⟩

/-- **`ReductionInputK k` (the reduction data of rows `k ≤ 5`), proved** (affine formula up to depth 5: T2, T3). -/
theorem reductionInputK {k : ℕ} (hk : k ≤ 5) : ReductionInputK k :=
  reductionInputK_of_schur BoydTeam.T3.affineUpTo5 hk (schurInputK k)

end

end BoydTeam.T4

#print axioms BoydTeam.T4.schurChains
#print axioms BoydTeam.T4.schurChooser
#print axioms BoydTeam.T4.schurInputK
#print axioms BoydTeam.T4.reductionInputK
