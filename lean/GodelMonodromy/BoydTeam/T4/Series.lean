import Mathlib

/-!
# T4: the series `f = εP/P* = exp(Σ S_n z^n / n)` of a monic integer polynomial (AI-only, unrefereed)

Lean team member T4, 12 Dec 2026.  New file; edits nothing.

For a monic `P ∈ ℤ[X]` with `ε := P(0) = ±1`, write `P* = X^d P(1/X)` (`Polynomial.reverse`).  Since `P` is
monic, `P*(0) = 1`, so `P*` is a unit of `ℤ⟦X⟧` and

* `fser P := ε P · (P*)⁻¹ ∈ ℤ⟦X⟧`, with coefficients `a n` (integers, `a 0 = 1`);
* `Sser P := (z f') · f⁻¹ ∈ ℤ⟦X⟧`, with coefficients `S n` (**integers**, `S 0 = 0`),
  so that `n a_n = Σ_{j=1}^n S_j a_{n-j}` (this is `log f = Σ S_n z^n/n`);
* over `ℂ`: `S n = Σ_β (β^n - β^{-n})`, the sum over the complex roots `β` of `P` with multiplicity
  (`S_n = s_n - s_{-n}` in the paper's notation).
-/

namespace BoydTeam.T4

open Polynomial PowerSeries Finset

noncomputable section

/-! ## 1. The Euler operator `D = z d/dz` on power series -/

/-- `D φ = z φ'`, coefficientwise `n φ_n`. -/
def D {R : Type*} [CommRing R] (φ : PowerSeries R) : PowerSeries R :=
  PowerSeries.mk fun n => (n : R) * PowerSeries.coeff n φ

theorem coeff_D {R : Type*} [CommRing R] (φ : PowerSeries R) (n : ℕ) :
    PowerSeries.coeff n (D φ) = (n : R) * PowerSeries.coeff n φ := by
  simp [D]

theorem D_mul {R : Type*} [CommRing R] (φ ψ : PowerSeries R) : D (φ * ψ) = D φ * ψ + φ * D ψ := by
  ext n
  simp only [coeff_D, map_add, PowerSeries.coeff_mul, Finset.mul_sum]
  rw [← Finset.sum_add_distrib]
  apply Finset.sum_congr rfl
  intro p hp
  have hp' : p.1 + p.2 = n := by simpa using hp
  rw [← hp']
  push_cast
  ring

theorem D_add {R : Type*} [CommRing R] (φ ψ : PowerSeries R) : D (φ + ψ) = D φ + D ψ := by
  ext n; simp [coeff_D, mul_add]

theorem D_sub {R : Type*} [CommRing R] (φ ψ : PowerSeries R) : D (φ - ψ) = D φ - D ψ := by
  ext n; simp [coeff_D, mul_sub]

theorem D_smul {R : Type*} [CommRing R] (c : R) (φ : PowerSeries R) : D (c • φ) = c • D φ := by
  ext n; simp [coeff_D]; ring

theorem D_C {R : Type*} [CommRing R] (c : R) : D (PowerSeries.C c) = 0 := by
  ext n; rcases n with _ | n <;> simp [coeff_D, PowerSeries.coeff_C]

theorem D_map {R S : Type*} [CommRing R] [CommRing S] (f : R →+* S) (φ : PowerSeries R) :
    D (PowerSeries.map f φ) = PowerSeries.map f (D φ) := by
  ext n; simp [coeff_D]

theorem constantCoeff_D {R : Type*} [CommRing R] (φ : PowerSeries R) :
    PowerSeries.constantCoeff (D φ) = 0 := by
  rw [← PowerSeries.coeff_zero_eq_constantCoeff_apply, coeff_D]; simp

/-! ## 2. Log-derivatives: `D φ = L φ` -/

/-- `φ` has logarithmic `D`-derivative `L`. -/
def HasLD {R : Type*} [CommRing R] (φ L : PowerSeries R) : Prop := D φ = L * φ

theorem HasLD.mul {R : Type*} [CommRing R] {φ ψ L M : PowerSeries R} (h1 : HasLD φ L) (h2 : HasLD ψ M) :
    HasLD (φ * ψ) (L + M) := by
  unfold HasLD at *
  rw [D_mul, h1, h2]; ring

theorem HasLD.prod {R : Type*} [CommRing R] {ι : Type*} (s : Multiset ι) (g L : ι → PowerSeries R)
    (h : ∀ i ∈ s, HasLD (g i) (L i)) : HasLD (s.map g).prod (s.map L).sum := by
  induction s using Multiset.induction_on with
  | empty =>
    simp only [HasLD, Multiset.map_zero, Multiset.prod_zero, Multiset.sum_zero, zero_mul]
    ext n; simp [coeff_D, PowerSeries.coeff_one]; intro h; simp [h]
  | cons a s ih =>
    simp only [Multiset.map_cons, Multiset.prod_cons, Multiset.sum_cons]
    exact (h a (Multiset.mem_cons_self a s)).mul (ih fun i hi => h i (Multiset.mem_cons_of_mem hi))

/-- The log-derivative of `X - c` (`c ≠ 0`): `-Σ_{n≥1} c^{-n} X^n`. -/
def LDroot (c : ℂ) : PowerSeries ℂ := PowerSeries.mk fun n => if n = 0 then 0 else -(c⁻¹) ^ n

/-- The log-derivative of `1 - c X`: `-Σ_{n≥1} c^n X^n`. -/
def LDrev (c : ℂ) : PowerSeries ℂ := PowerSeries.mk fun n => if n = 0 then 0 else -c ^ n

theorem hasLD_root {c : ℂ} (hc : c ≠ 0) :
    HasLD (PowerSeries.X - PowerSeries.C c) (LDroot c) := by
  unfold HasLD
  rw [mul_sub, mul_comm (LDroot c) (PowerSeries.C c)]
  ext n
  rcases n with _ | _ | n
  · simp [coeff_D, LDroot, PowerSeries.coeff_C_mul]
  · simp [coeff_D, LDroot, PowerSeries.coeff_C_mul, PowerSeries.coeff_succ_mul_X]
    field_simp
  · simp only [coeff_D, map_sub, PowerSeries.coeff_C_mul, PowerSeries.coeff_succ_mul_X, PowerSeries.coeff_X,
      PowerSeries.coeff_C, LDroot, PowerSeries.coeff_mk]
    simp only [show n + 1 + 1 ≠ 1 by omega, show n + 1 + 1 ≠ 0 by omega, show n + 1 ≠ 0 by omega,
      ite_false]
    rw [pow_succ (c⁻¹) (n + 1)]
    field_simp
    ring

theorem hasLD_rev (c : ℂ) :
    HasLD (1 - PowerSeries.C c * PowerSeries.X) (LDrev c) := by
  unfold HasLD
  rw [mul_sub, mul_one, mul_comm (PowerSeries.C c) PowerSeries.X, ← mul_assoc, mul_comm (LDrev c * _)]
  ext n
  rcases n with _ | _ | n
  · simp [coeff_D, LDrev, PowerSeries.coeff_C_mul]
  · simp [coeff_D, LDrev, PowerSeries.coeff_C_mul, PowerSeries.coeff_succ_mul_X]
  · simp only [coeff_D, map_sub, PowerSeries.coeff_C_mul, PowerSeries.coeff_succ_mul_X, PowerSeries.coeff_X,
      PowerSeries.coeff_one, LDrev, PowerSeries.coeff_mk]
    simp only [show n + 1 + 1 ≠ 1 by omega, show n + 1 + 1 ≠ 0 by omega, show n + 1 ≠ 0 by omega,
      ite_false]
    rw [mul_comm PowerSeries.X, PowerSeries.coeff_C_mul, PowerSeries.coeff_X]
    simp only [show n + 1 + 1 ≠ 1 by omega, ite_false]
    ring


/-! ## 3. The series of `P` -/

/-- `ε = P(0)`. -/
def eps (P : ℤ[X]) : ℤ := P.coeff 0

/-- `f = ε P / P*` in `ℤ⟦X⟧` (`P* = reverse P`, invertible since `P*(0) = 1` for monic `P`). -/
def fser (P : ℤ[X]) : PowerSeries ℤ :=
  PowerSeries.C (eps P) * (P : PowerSeries ℤ) * PowerSeries.invOfUnit (P.reverse : PowerSeries ℤ) 1

/-- The integer coefficients `a_n` of `f`. -/
def acoef (P : ℤ[X]) (n : ℕ) : ℤ := PowerSeries.coeff n (fser P)

/-- `Σ S_n z^n = z f'/f` in `ℤ⟦X⟧`. -/
def Sser (P : ℤ[X]) : PowerSeries ℤ := D (fser P) * PowerSeries.invOfUnit (fser P) 1

/-- **`S_n`, an integer by construction.** -/
def Scoef (P : ℤ[X]) (n : ℕ) : ℤ := PowerSeries.coeff n (Sser P)

theorem constantCoeff_rev {P : ℤ[X]} (hm : P.Monic) :
    PowerSeries.constantCoeff (P.reverse : PowerSeries ℤ) = ((1 : ℤˣ) : ℤ) := by
  rw [Polynomial.constantCoeff_coe, coeff_zero_reverse, hm.leadingCoeff]; rfl

theorem fser_mul_rev {P : ℤ[X]} (hm : P.Monic) :
    fser P * (P.reverse : PowerSeries ℤ) = PowerSeries.C (eps P) * (P : PowerSeries ℤ) := by
  rw [fser, mul_assoc, PowerSeries.invOfUnit_mul _ _ (constantCoeff_rev hm), mul_one]

theorem eps_sq {P : ℤ[X]} (hu : IsUnit (P.coeff 0)) : eps P * eps P = 1 := by
  rcases Int.isUnit_iff.mp hu with h | h <;> simp [eps, h]

theorem constantCoeff_fser {P : ℤ[X]} (hm : P.Monic) (hu : IsUnit (P.coeff 0)) :
    PowerSeries.constantCoeff (fser P) = ((1 : ℤˣ) : ℤ) := by
  rw [fser, map_mul, map_mul, PowerSeries.constantCoeff_invOfUnit, PowerSeries.constantCoeff_C,
    Polynomial.constantCoeff_coe]
  simp only [inv_one, Units.val_one, mul_one]
  exact eps_sq hu

theorem acoef_zero {P : ℤ[X]} (hm : P.Monic) (hu : IsUnit (P.coeff 0)) : acoef P 0 = 1 := by
  rw [acoef, PowerSeries.coeff_zero_eq_constantCoeff_apply, constantCoeff_fser hm hu]; rfl

theorem D_fser {P : ℤ[X]} (hm : P.Monic) (hu : IsUnit (P.coeff 0)) : D (fser P) = Sser P * fser P := by
  rw [Sser, mul_assoc, PowerSeries.invOfUnit_mul _ _ (constantCoeff_fser hm hu), mul_one]

theorem Scoef_zero {P : ℤ[X]} : Scoef P 0 = 0 := by
  rw [Scoef, Sser, PowerSeries.coeff_zero_eq_constantCoeff_apply, map_mul, constantCoeff_D, zero_mul]

/-- **The recursion `n a_n = Σ_{j=1}^n S_j a_{n-j}`** (i.e. `log f = Σ S_n z^n / n`), over `ℤ`. -/
theorem rec_int {P : ℤ[X]} (hm : P.Monic) (hu : IsUnit (P.coeff 0)) (n : ℕ) :
    (n : ℤ) * acoef P n = ∑ j ∈ Finset.range (n + 1), Scoef P j * acoef P (n - j) := by
  have h := congrArg (PowerSeries.coeff n) (D_fser hm hu)
  rw [coeff_D, PowerSeries.coeff_mul, Finset.Nat.sum_antidiagonal_eq_sum_range_succ_mk] at h
  exact h

/-- The same recursion, in the exact form of `BoydAssembly.ReductionData.hrec`. -/
theorem rec_Icc {P : ℤ[X]} (hm : P.Monic) (hu : IsUnit (P.coeff 0)) (n : ℕ) (_hn : 1 ≤ n) :
    (n : ℚ) * (acoef P n : ℚ) = ∑ j ∈ Finset.Icc 1 n, ((Scoef P j : ℤ) : ℚ) * (acoef P (n - j) : ℚ) := by
  have h := rec_int hm hu n
  have h2 : ∑ j ∈ Finset.range (n + 1), Scoef P j * acoef P (n - j)
      = ∑ j ∈ Finset.Icc 1 n, Scoef P j * acoef P (n - j) := by
    rw [Finset.range_eq_Ico, Finset.sum_eq_sum_Ico_succ_bot (by omega), Scoef_zero, zero_mul, zero_add]
    rfl
  rw [h2] at h
  exact_mod_cast h


/-! ## 4. Over `ℂ`: `S_n = Σ_β (β^n - β^{-n})` -/

/-- The complex roots of `P`, with multiplicity (same as `BoydAssembly.rts`). -/
abbrev rts (P : ℤ[X]) : Multiset ℂ := P.aroots ℂ

theorem map_eq_prod {P : ℤ[X]} (hm : P.Monic) :
    P.map (algebraMap ℤ ℂ) = ((rts P).map (fun β => Polynomial.X - Polynomial.C β)).prod := by
  have hs : (P.map (algebraMap ℤ ℂ)).Splits := IsAlgClosed.splits _
  rw [rts, aroots_def]
  exact (prod_multiset_X_sub_C_of_monic_of_roots_card_eq (hm.map _)
    hs.natDegree_eq_card_roots.symm).symm

theorem reverse_map_eq {P : ℤ[X]} (hm : P.Monic) :
    (P.reverse).map (algebraMap ℤ ℂ) = (P.map (algebraMap ℤ ℂ)).reverse := by
  ext n
  rw [Polynomial.coeff_map, coeff_reverse, coeff_reverse, Polynomial.coeff_map, hm.natDegree_map]

theorem reverse_prod_X_sub_C (s : Multiset ℂ) :
    ((s.map (fun β => Polynomial.X - Polynomial.C β)).prod).reverse
      = (s.map (fun β => 1 - Polynomial.C β * Polynomial.X)).prod := by
  induction s using Multiset.induction_on with
  | empty => simp only [Multiset.map_zero, Multiset.prod_zero]; rw [← Polynomial.C_1, reverse_C]
  | cons a s ih =>
    simp only [Multiset.map_cons, Multiset.prod_cons]
    rw [reverse_mul_of_domain, ih]
    congr 1
    rw [sub_eq_add_neg, ← Polynomial.C_neg, reverse_add_C]
    simp only [Polynomial.natDegree_X, pow_one, Polynomial.C_neg]
    have : (Polynomial.X : ℂ[X]).reverse = 1 := by
      have h := reverse_mul_X (1 : ℂ[X])
      rw [one_mul] at h
      rw [h, ← Polynomial.C_1, reverse_C]
    rw [this]; ring

theorem coe_multiset_prod (s : Multiset ℂ[X]) :
    ((s.prod : ℂ[X]) : PowerSeries ℂ) = (s.map (fun p : ℂ[X] => (p : PowerSeries ℂ))).prod := by
  induction s using Multiset.induction_on with
  | empty => simp
  | cons a s ih => simp [Polynomial.coe_mul, ih]

theorem root_ne_zero {P : ℤ[X]} (h0 : P.coeff 0 ≠ 0) {β : ℂ} (hβ : β ∈ rts P) : β ≠ 0 := by
  rintro rfl
  rw [rts, mem_aroots] at hβ
  obtain ⟨_, hr⟩ := hβ
  rw [aeval_def, eval₂_at_zero] at hr
  have : (P.coeff 0 : ℂ) = 0 := by simpa using hr
  exact h0 (by exact_mod_cast this)

/-- `Pc = P` as a power series over `ℂ`; `Prc = P*`. -/
def Pc (P : ℤ[X]) : PowerSeries ℂ := ((P.map (algebraMap ℤ ℂ) : ℂ[X]) : PowerSeries ℂ)
def Prc (P : ℤ[X]) : PowerSeries ℂ := (((P.reverse).map (algebraMap ℤ ℂ) : ℂ[X]) : PowerSeries ℂ)
/-- `f` over `ℂ`. -/
def Ac (P : ℤ[X]) : PowerSeries ℂ := PowerSeries.map (algebraMap ℤ ℂ) (fser P)

/-- `V = Σ_β LDroot β` and `U = Σ_β LDrev β`. -/
def Vs (P : ℤ[X]) : PowerSeries ℂ := ((rts P).map LDroot).sum
def Us (P : ℤ[X]) : PowerSeries ℂ := ((rts P).map LDrev).sum

theorem hasLD_Pc {P : ℤ[X]} (hm : P.Monic) (h0 : P.coeff 0 ≠ 0) : HasLD (Pc P) (Vs P) := by
  have e : Pc P = ((rts P).map (fun β => PowerSeries.X - PowerSeries.C β)).prod := by
    rw [Pc, map_eq_prod hm, coe_multiset_prod, Multiset.map_map]
    congr 1; apply Multiset.map_congr rfl; intro β _
    simp [Polynomial.coe_sub, Polynomial.coe_X, Polynomial.coe_C]
  rw [e, Vs]
  exact HasLD.prod _ _ _ (fun β hβ => hasLD_root (root_ne_zero h0 hβ))

theorem hasLD_Prc {P : ℤ[X]} (hm : P.Monic) : HasLD (Prc P) (Us P) := by
  have e : Prc P = ((rts P).map (fun β => 1 - PowerSeries.C β * PowerSeries.X)).prod := by
    rw [Prc, reverse_map_eq hm, map_eq_prod hm, reverse_prod_X_sub_C, coe_multiset_prod, Multiset.map_map]
    congr 1; apply Multiset.map_congr rfl; intro β _
    simp [Polynomial.coe_sub, Polynomial.coe_X, Polynomial.coe_C, Polynomial.coe_mul]
  rw [e, Us]
  exact HasLD.prod _ _ _ (fun β _ => hasLD_rev β)

theorem ne_zero_of_cc {φ : PowerSeries ℂ} (h : PowerSeries.constantCoeff φ = 1) : φ ≠ 0 := by
  rintro rfl; simp at h

theorem Ac_mul_Prc {P : ℤ[X]} (hm : P.Monic) :
    Ac P * Prc P = PowerSeries.C (eps P : ℂ) * Pc P := by
  have h := congrArg (PowerSeries.map (algebraMap ℤ ℂ)) (fser_mul_rev hm)
  rw [map_mul, map_mul, PowerSeries.map_C] at h
  rw [Ac, Prc, Pc, Polynomial.polynomial_map_coe, Polynomial.polynomial_map_coe, h]
  simp

theorem D_Ac {P : ℤ[X]} (hm : P.Monic) (h0 : P.coeff 0 ≠ 0) :
    D (Ac P) = (Vs P - Us P) * Ac P := by
  have e1 := Ac_mul_Prc hm
  have hV := hasLD_Pc hm h0
  have hU := hasLD_Prc hm
  unfold HasLD at hV hU
  have e2 : D (Ac P * Prc P) = D (PowerSeries.C (eps P : ℂ) * Pc P) := by rw [e1]
  rw [D_mul, D_mul, D_C, hU, hV] at e2
  have key : (D (Ac P) - (Vs P - Us P) * Ac P) * Prc P = 0 := by
    linear_combination e2 - Vs P * e1
  have hne : Prc P ≠ 0 := by
    apply ne_zero_of_cc
    rw [Prc, Polynomial.constantCoeff_coe, reverse_map_eq hm, coeff_zero_reverse, (hm.map _).leadingCoeff]
  have := (mul_eq_zero.mp key).resolve_right hne
  exact sub_eq_zero.mp this

theorem map_Sser {P : ℤ[X]} (hm : P.Monic) (hu : IsUnit (P.coeff 0)) :
    PowerSeries.map (algebraMap ℤ ℂ) (Sser P) = Vs P - Us P := by
  have h0 : P.coeff 0 ≠ 0 := fun h => by rw [h] at hu; exact not_isUnit_zero hu
  have e1 := D_Ac hm h0
  have e2 : D (Ac P) = PowerSeries.map (algebraMap ℤ ℂ) (Sser P) * Ac P := by
    rw [Ac, D_map, D_fser hm hu, map_mul]
  have hne : Ac P ≠ 0 := by
    apply ne_zero_of_cc
    rw [Ac, ← PowerSeries.coeff_zero_eq_constantCoeff_apply, PowerSeries.coeff_map,
      PowerSeries.coeff_zero_eq_constantCoeff_apply, constantCoeff_fser hm hu]; simp
  have key : (PowerSeries.map (algebraMap ℤ ℂ) (Sser P) - (Vs P - Us P)) * Ac P = 0 := by
    linear_combination e2.symm.trans e1
  exact sub_eq_zero.mp ((mul_eq_zero.mp key).resolve_right hne)

/-- **`S_n = Σ_β (β^n - β^{-n})`** (sum over the complex roots of `P` with multiplicity):
`S_n = s_n - s_{-n}` in the paper's notation. -/
theorem Scoef_eq_roots {P : ℤ[X]} (hm : P.Monic) (hu : IsUnit (P.coeff 0)) (n : ℕ) :
    ((Scoef P n : ℤ) : ℂ) = ((rts P).map (fun β => β ^ n - β⁻¹ ^ n)).sum := by
  rcases Nat.eq_zero_or_pos n with rfl | hn
  · simp [Scoef_zero]
  have h := congrArg (PowerSeries.coeff n) (map_Sser hm hu)
  rw [PowerSeries.coeff_map, Vs, Us, map_sub, map_multiset_sum, map_multiset_sum, Multiset.map_map,
    Multiset.map_map, ← Multiset.sum_map_sub] at h
  rw [Scoef, ← eq_intCast (algebraMap ℤ ℂ), h]
  congr 1
  apply Multiset.map_congr rfl
  intro β _
  simp [LDroot, LDrev, hn.ne']
  ring


/-! ## 5. The first nonzero index `m` and the vanishing of `Q = εP - P*` below `m` -/

/-- If every `S_n` (`n ≥ 1`) vanishes, then `f = 1`. -/
theorem fser_eq_one_of {P : ℤ[X]} (hm : P.Monic) (hu : IsUnit (P.coeff 0))
    (h : ∀ n, 1 ≤ n → Scoef P n = 0) : fser P = 1 := by
  ext n
  rw [PowerSeries.coeff_one]
  rcases Nat.eq_zero_or_pos n with rfl | hn
  · simp only [if_true]; exact acoef_zero hm hu
  · rw [if_neg hn.ne']
    have hr := rec_int hm hu n
    have hs : ∑ j ∈ Finset.range (n + 1), Scoef P j * acoef P (n - j) = 0 := by
      apply Finset.sum_eq_zero
      intro j _
      rcases Nat.eq_zero_or_pos j with rfl | hj
      · rw [Scoef_zero, zero_mul]
      · rw [h j hj, zero_mul]
    rw [hs] at hr
    have hn0 : (n : ℤ) ≠ 0 := by exact_mod_cast hn.ne'
    exact (mul_eq_zero.mp hr).resolve_left hn0

/-- `f = 1` forces `P* = ε P`, i.e. `P` is reciprocal or anti-reciprocal. -/
theorem recip_of_fser_eq_one {P : ℤ[X]} (hm : P.Monic) (hu : IsUnit (P.coeff 0)) (h : fser P = 1) :
    P.reverse = P ∨ P.reverse = -P := by
  have e := fser_mul_rev hm
  rw [h, one_mul, ← Polynomial.coe_C, ← Polynomial.coe_mul, Polynomial.coe_inj] at e
  rcases Int.isUnit_iff.mp hu with h1 | h1
  · left; rw [e, eps, h1, Polynomial.C_1, one_mul]
  · right; rw [e, eps, h1, Polynomial.C_neg, Polynomial.C_1, neg_one_mul]

theorem exists_S_ne {P : ℤ[X]} (hm : P.Monic) (hu : IsUnit (P.coeff 0))
    (hnr : ¬ (P.reverse = P ∨ P.reverse = -P)) : ∃ n, 1 ≤ n ∧ Scoef P n ≠ 0 := by
  by_contra h
  push Not at h
  exact hnr (recip_of_fser_eq_one hm hu (fser_eq_one_of hm hu h))

/-- **`m`: the first index `n ≥ 1` with `S_n ≠ 0`** (exists for non-reciprocal `P`). -/
def mIdx (P : ℤ[X]) (hm : P.Monic) (hu : IsUnit (P.coeff 0))
    (hnr : ¬ (P.reverse = P ∨ P.reverse = -P)) : ℕ :=
  Nat.find (exists_S_ne hm hu hnr)

theorem mIdx_spec {P : ℤ[X]} (hm : P.Monic) (hu : IsUnit (P.coeff 0))
    (hnr : ¬ (P.reverse = P ∨ P.reverse = -P)) :
    1 ≤ mIdx P hm hu hnr ∧ Scoef P (mIdx P hm hu hnr) ≠ 0 ∧
      ∀ j, 1 ≤ j → j < mIdx P hm hu hnr → Scoef P j = 0 := by
  have hs := Nat.find_spec (exists_S_ne hm hu hnr)
  refine ⟨hs.1, hs.2, fun j hj hjm => ?_⟩
  have := Nat.find_min (exists_S_ne hm hu hnr) hjm
  push Not at this
  exact this hj

/-- `a_j = 0` for `1 ≤ j < m`. -/
theorem acoef_vanish {P : ℤ[X]} (hm : P.Monic) (hu : IsUnit (P.coeff 0)) {m : ℕ}
    (hz : ∀ j, 1 ≤ j → j < m → Scoef P j = 0) : ∀ n, 1 ≤ n → n < m → acoef P n = 0 := by
  intro n hn hnm
  have hr := rec_int hm hu n
  have hs : ∑ j ∈ Finset.range (n + 1), Scoef P j * acoef P (n - j) = 0 := by
    apply Finset.sum_eq_zero
    intro j hj
    rw [Finset.mem_range] at hj
    rcases Nat.eq_zero_or_pos j with rfl | hj0
    · rw [Scoef_zero, zero_mul]
    · rw [hz j hj0 (by omega), zero_mul]
  rw [hs] at hr
  have hn0 : (n : ℤ) ≠ 0 := by exact_mod_cast (show n ≠ 0 by omega)
  exact (mul_eq_zero.mp hr).resolve_left hn0

/-- **`Q = εP - P*` vanishes to order `m`**: `ε p_j - p*_j = 0` for `j < m`. -/
theorem q_vanish {P : ℤ[X]} (hm : P.Monic) (hu : IsUnit (P.coeff 0)) {m : ℕ}
    (hz : ∀ j, 1 ≤ j → j < m → Scoef P j = 0) :
    ∀ j, j < m → eps P * P.coeff j - P.reverse.coeff j = 0 := by
  intro j hj
  have e : PowerSeries.C (eps P) * (P : PowerSeries ℤ) - (P.reverse : PowerSeries ℤ)
      = (fser P - 1) * (P.reverse : PowerSeries ℤ) := by
    rw [sub_mul, fser_mul_rev hm, one_mul]
  have h := congrArg (PowerSeries.coeff j) e
  rw [map_sub, PowerSeries.coeff_C_mul, Polynomial.coeff_coe, Polynomial.coeff_coe,
    PowerSeries.coeff_mul] at h
  rw [h]
  apply Finset.sum_eq_zero
  intro p hp
  have hp' : p.1 + p.2 = j := by simpa using hp
  have : PowerSeries.coeff p.1 (fser P - 1) = 0 := by
    rw [map_sub, PowerSeries.coeff_one]
    rcases Nat.eq_zero_or_pos p.1 with h0 | h0
    · rw [h0, if_pos rfl]; have := acoef_zero hm hu; rw [acoef] at this; rw [this]; simp
    · rw [if_neg h0.ne']
      have := acoef_vanish hm hu hz p.1 h0 (by omega)
      rw [acoef] at this; rw [this, sub_zero]
  rw [this, zero_mul]

end

end BoydTeam.T4
