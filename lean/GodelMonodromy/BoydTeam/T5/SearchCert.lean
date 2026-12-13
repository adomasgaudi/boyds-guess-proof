import GodelMonodromy.BoydTeam.T5.Newton

/-!
# T5 / SearchCert: the search row `d ≤ 31` from a checkable certificate

AI-written (Lean team member T5, 12 Dec 2026), unrefereed.

`BoydAssembly.SearchOutput θ d ρ` says: every admissible `P` of degree `d` whose roots pass the
pruning inequalities satisfies Boyd's inequality.  Here it is derived from two pieces of data
about the search program, both stated without complex roots:

1. **`SearchComplete d ρ L`** (the one trusted statement: "this finite list is complete").
   Every monic `P ∈ ℤ[x]` of degree `d` with `a₁ ≥ 0`, `a_d = ±1`, whose integer power sums
   `s_k` (defined from the coefficients by Newton's recursion, `NewtonSeq`) pass every Toeplitz
   test `IntPrune ρ s`, has its coefficient vector in the list `L`.
   This is what `rigor_search.js d …` establishes: it discards a coefficient only when an
   exact BigInt instance of the test fails, so its survivor list `runs/boyd-<d>*.jsonl`
   (each line `[1, a₁, …, a_d]`, *reversed* to `[a_d, …, a₁, 1]` for `L`) is such an `L`.

2. **`CertOK d C = true`** (checked inside Lean, by evaluation): a tag for every entry of
   `L = C.map Prod.fst`, one of
   * `split f g`  : the entry is the product of two non-constant integer polynomials `f g`;
   * `cyc n q`    : `entry · q = xⁿ − 1` (so every root of the entry is a root of unity);
   * `fam k b`    : `d = 3k` and the entry is `x^{3k} + x^{2k} − 1` (`b = true`) or
                    `x^{3k} − x^{2k} + 1` (`b = false`).
   All three are exact integer-list identities (`lmul`, `==`), decidable by `decide`.

Between the two sits the compact statement **`SearchClass d ρ`**: every monic *irreducible*
`T` of degree `d` with `a₁ ≥ 0`, `a_d = ±1` passing the Toeplitz tests is cyclotomic or a
family member.  `searchClass_of_cert : CertOK → SearchComplete → SearchClass`.

Proved here (no sorry):
* `toPoly_lmul`, `toPoly_cand`: the list arithmetic is polynomial arithmetic.
* Normalisation (the program's reductions): for admissible unit `P`, either `P` or
  `(-1)^d P(-x)` has `a₁ ≥ 0`; this preserves monic, degree, irreducibility, root moduli, and
  divisibility of some `x^M − 1` (`exists_normal`).  `a_d = ±1` because `P(0)` is a unit
  (non-units are the row `boyd_of_not_unit`).
* Scaling `c_k = s_k ρ^k` (`pc_nsum`) and the reduction to the Boyd disc: under `¬ Boyd`, the
  integer power sums of the normalised polynomial pass `IntPrune` (`intPrune_of_disc`, from
  `BoydEngine.Toeplitz.search_prune` and `T5.Newton`).
* Classification: a `split` entry is not irreducible; a `cyc` entry is cyclotomic
  (`eq_cyclotomic_of_dvd`), impossible for admissible `P` (`not_dvd_X_pow_sub_one`); a family
  member has a root `β` with `|β|^d = θ^{3/2}` exactly (`fam_root`), so Boyd holds with equality.
* **`searchOutput_of_class`**, **`searchOutput_of_cert`**: `BoydAssembly.SearchOutput θ d ρ`
  from `SearchClass d ρ` (resp. `CertOK` + `SearchComplete`), given the start-up check on `ρ`
  (proved for the actual `ρ_d` in `T5/Rho.lean`).
-/

namespace BoydTeam.T5

open Polynomial Finset BoydAssembly BoydEngine.Toeplitz

/-! ## 1. Integer lists as polynomials (coefficients low to high; computable) -/

/-- `[c₀, c₁, …, c_n] ↦ c₀ + c₁ x + ⋯ + c_n xⁿ`. -/
noncomputable def toPoly : List ℤ → ℤ[X]
  | [] => 0
  | c :: l => C c + X * toPoly l

theorem coeff_toPoly : ∀ (l : List ℤ) (i : ℕ), (toPoly l).coeff i = l.getD i 0
  | [], i => by simp [toPoly]
  | c :: l, 0 => by simp [toPoly]
  | c :: l, i + 1 => by
    rw [toPoly, coeff_add, coeff_C, coeff_X_mul, coeff_toPoly l i]; simp

/-- Coefficientwise sum of two lists. -/
def ladd : List ℤ → List ℤ → List ℤ
  | [], m => m
  | a :: l, [] => a :: l
  | a :: l, b :: m => (a + b) :: ladd l m

/-- Product of two coefficient lists. -/
def lmul : List ℤ → List ℤ → List ℤ
  | [], _ => []
  | c :: f, g => ladd (g.map (c * ·)) (0 :: lmul f g)

/-- The list of `c xⁱ`. -/
def mono (i : ℕ) (c : ℤ) : List ℤ := List.replicate i 0 ++ [c]

theorem toPoly_ladd : ∀ l m : List ℤ, toPoly (ladd l m) = toPoly l + toPoly m
  | [], m => by simp [ladd, toPoly]
  | a :: l, [] => by simp [ladd, toPoly]
  | a :: l, b :: m => by
    simp only [ladd, toPoly, toPoly_ladd l m, C_add]; ring

theorem toPoly_smul (c : ℤ) : ∀ l : List ℤ, toPoly (l.map (c * ·)) = C c * toPoly l
  | [] => by simp [toPoly]
  | a :: l => by
    simp only [List.map_cons, toPoly, toPoly_smul c l, C_mul]; ring

theorem toPoly_lmul : ∀ f g : List ℤ, toPoly (lmul f g) = toPoly f * toPoly g
  | [], g => by simp [lmul, toPoly]
  | c :: f, g => by
    simp only [lmul, toPoly_ladd, toPoly_smul, toPoly, toPoly_lmul f g, C_0]; ring

theorem toPoly_mono : ∀ (i : ℕ) (c : ℤ), toPoly (mono i c) = C c * X ^ i
  | 0, c => by simp [mono, toPoly]
  | i + 1, c => by
    show toPoly (0 :: mono i c) = _
    simp only [toPoly, toPoly_mono i c, C_0]; ring

/-- The candidate vector of `P` in degree `d`: `[P₀, P₁, …, P_d]` (= a program line reversed). -/
noncomputable def cand (P : ℤ[X]) (d : ℕ) : List ℤ := (List.range (d + 1)).map P.coeff

theorem toPoly_cand {P : ℤ[X]} {d : ℕ} (hP : P.natDegree ≤ d) : toPoly (cand P d) = P := by
  ext i
  rw [coeff_toPoly, cand]
  by_cases hi : i < d + 1
  · simp [List.getD_eq_getElem?_getD, hi]
  · rw [List.getD_eq_default _ _ (by simp; omega)]
    exact (coeff_eq_zero_of_natDegree_lt (by omega)).symm

/-! ## 2. The certificate format -/

/-- Tag attached to one entry of the survivor list. -/
inductive Tag where
  /-- the entry is `f · g` with `f, g` non-constant -/
  | split (f g : List ℤ)
  /-- `entry · q = xⁿ − 1` -/
  | cyc (n : ℕ) (q : List ℤ)
  /-- `d = 3k`, entry `= x^{3k} + x^{2k} − 1` (`true`) or `x^{3k} − x^{2k} + 1` (`false`) -/
  | fam (k : ℕ) (pos : Bool)

/-- `true` if some coefficient of degree `≥ 1` is nonzero. -/
def nonconst : List ℤ → Bool
  | [] => false
  | _ :: l => l.any (fun c => c != 0)

/-- `xⁿ − 1` as a list. -/
def xpowSubOne (n : ℕ) : List ℤ := ladd (mono n 1) [-1]

/-- `x^{3k} + s x^{2k} − s`, `s = 1` (`pos = true`) or `s = −1`. -/
def famList (k : ℕ) (pos : Bool) : List ℤ :=
  ladd (mono (3 * k) 1) (ladd (mono (2 * k) (if pos then 1 else -1)) [-(if pos then 1 else -1)])

/-- The Lean-side check of one tag for the entry `e` (coefficients low to high) in degree `d`. -/
def checkTag (d : ℕ) (e : List ℤ) : Tag → Bool
  | .split f g => (lmul f g == e) && nonconst f && nonconst g
  | .cyc n q => decide (0 < n) && (lmul e q == xpowSubOne n)
  | .fam k pos => decide (3 * k = d) && decide (0 < k) && (e == famList k pos)

/-- A certificate: the survivor list with one tag per entry, all checks passing. -/
def CertOK (d : ℕ) (C : List (List ℤ × Tag)) : Bool := C.all (fun p => checkTag d p.1 p.2)

/-- The Toeplitz tests of `rigor_search.js` on an integer sequence `s` at scale `ρ`, for every
size `m` and every real test vector `U` (the program uses particular integer `U`, `m ≤ 3d`):
with `c_k = ρ^k s_k`, `Q_U = Σ_{i,j<m} U_i U_j c_{|i-j|} ≥ 0` and
`|Σ_{i,j<m} U_i U_j c_{|m-i-j|}| ≤ Q_U`. -/
def IntPrune (ρ : ℝ) (s : ℕ → ℤ) : Prop :=
  ∀ (m : ℕ) (U : Fin m → ℝ),
    0 ≤ TF (fun k => ρ ^ k * (s k : ℝ)) U U ∧
    |∑ i : Fin m, ∑ j : Fin m, U i * U j * (fun k => ρ ^ k * (s k : ℝ)) (nd m (i + j))|
      ≤ TF (fun k => ρ ^ k * (s k : ℝ)) U U

/-- **HYPOTHESIS (the search program's output): "this finite list is complete".**
Every monic `P ∈ ℤ[x]` of degree `d` with `a₁ = P.coeff (d-1) ≥ 0` and `a_d = P(0) = ±1`, whose
Newton power sums `s` pass all the Toeplitz tests at scale `ρ`, has its coefficient vector
`[P₀, …, P_d]` in `L`.  (No complex roots occur in this statement.)  Trusted program:
`node rigor_search.js d runs/boyd-d.jsonl …` (or the 3-worker split); its output lines, reversed,
form `L`; its state file(s) must say `done: true`, `numNegQ` arbitrary (a node with `Q < 0` is
discarded, which `IntPrune` allows). -/
def SearchComplete (d : ℕ) (ρ : ℝ) (L : List (List ℤ)) : Prop :=
  ∀ P : ℤ[X], P.Monic → P.natDegree = d → 0 ≤ P.coeff (d - 1) →
    (P.coeff 0 = 1 ∨ P.coeff 0 = -1) → ∀ s : ℕ → ℤ, NewtonSeq P d s → IntPrune ρ s → cand P d ∈ L

/-! ## 3. Classification lemmas -/

theorem not_isUnit_of_nonconst {f : List ℤ} (h : nonconst f = true) : ¬ IsUnit (toPoly f) := by
  intro hu
  have h0 := natDegree_eq_zero_of_isUnit hu
  cases f with
  | nil => simp [nonconst] at h
  | cons c l =>
    simp only [nonconst, List.any_eq_true, bne_iff_ne, ne_eq] at h
    obtain ⟨x, hx, hx0⟩ := h
    obtain ⟨i, hi, rfl⟩ := List.mem_iff_getElem.mp hx
    have hc := coeff_toPoly (c :: l) (i + 1)
    rw [coeff_eq_zero_of_natDegree_lt (by omega)] at hc
    simp only [List.getD_cons_succ, List.getD_eq_getElem _ _ hi] at hc
    exact hx0 hc.symm

/-- A monic irreducible `T ∈ ℤ[x]` dividing `x^M − 1` (`M > 0`) is a cyclotomic polynomial. -/
theorem eq_cyclotomic_of_dvd {T : ℤ[X]} (hm : T.Monic) (hirr : Irreducible T) {M : ℕ} (hM : 0 < M)
    (h : T ∣ X ^ M - 1) : ∃ i, T = cyclotomic i ℤ := by
  rw [← prod_cyclotomic_eq_X_pow_sub_one hM ℤ] at h
  obtain ⟨i, hi, hdi⟩ := (Prime.dvd_finsetProd_iff hirr.prime _).mp h
  have hi0 : 0 < i := Nat.pos_of_mem_divisors hi
  have hirr' := cyclotomic.irreducible hi0
  have hass : Associated T (cyclotomic i ℤ) :=
    associated_of_dvd_dvd hdi (hirr.dvd_symm hirr' hdi)
  exact ⟨i, eq_of_monic_of_associated hm (cyclotomic.monic i ℤ) hass⟩

/-- An admissible `P` divides no `x^M − 1` (else it would be a cyclotomic polynomial). -/
theorem not_dvd_X_pow_sub_one {P : ℤ[X]} (hP : Admissible P) {M : ℕ} (hM : 0 < M)
    (h : P ∣ X ^ M - 1) : False := by
  obtain ⟨i, hi⟩ := eq_cyclotomic_of_dvd hP.monic hP.irred hM h
  exact hP.noncyc i hi

/-- `θ³ = θ + 1` gives a root `α` of `x³ + x² − 1` with `|α|² = θ`. -/
theorem cubic_root {θ : ℝ} (hθ : θ ^ 3 = θ + 1) :
    ∃ α : ℂ, α ^ 3 + α ^ 2 - 1 = 0 ∧ ‖α‖ ^ 2 = θ := by
  have h1 := theta_gt_one hθ
  have h3 := theta_lt_three hθ
  have hD : 0 ≤ 4 * θ - θ ^ 4 := by nlinarith
  set w := Real.sqrt (4 * θ - θ ^ 4) with hw
  have hw2 : w ^ 2 = 4 * θ - θ ^ 4 := Real.sq_sqrt hD
  set α : ℂ := ⟨-θ ^ 2 / 2, w / 2⟩ with hα
  have hq : α ^ 2 + (θ : ℂ) ^ 2 * α + θ = 0 := by
    apply Complex.ext
    · simp only [hα, pow_two, Complex.add_re, Complex.mul_re, Complex.mul_im,
        Complex.ofReal_re, Complex.ofReal_im, Complex.zero_re]
      linear_combination (-1 / 4 : ℝ) * hw2
    · simp only [hα, pow_two, Complex.add_im, Complex.mul_re, Complex.mul_im,
        Complex.ofReal_re, Complex.ofReal_im, Complex.zero_im]
      ring
  have hθc : (θ : ℂ) ^ 3 = θ + 1 := by exact_mod_cast hθ
  refine ⟨α, ?_, ?_⟩
  · linear_combination (α + 1 - (θ : ℂ) ^ 2) * hq + ((θ : ℂ) * α + 1) * hθc
  · rw [← Complex.normSq_eq_norm_sq, Complex.normSq_apply]
    simp only [hα]
    nlinarith [hw2]

/-- **The family.**  For `k ≥ 1` and `s = ±1`, `x^{3k} + s x^{2k} − s` has a root `β` with
`|β|^{3k} = θ^{3/2}`. -/
theorem fam_root {θ : ℝ} (hθ : θ ^ 3 = θ + 1) {k : ℕ} (hk : 0 < k) {s : ℂ} (hs : s ^ 2 = 1) :
    ∃ β : ℂ, β ^ (3 * k) + s * β ^ (2 * k) - s = 0 ∧ ‖β‖ ^ (3 * k) = θ ^ ((3 : ℝ) / 2) := by
  obtain ⟨α, hα, hn⟩ := cubic_root hθ
  set β : ℂ := (s * α) ^ ((k : ℂ)⁻¹)
  have hβ : β ^ k = s * α := Complex.cpow_nat_inv_pow _ hk.ne'
  have hsn : ‖s‖ = 1 := by
    have : ‖s‖ ^ 2 = 1 := by rw [← norm_pow, hs, norm_one]
    nlinarith [norm_nonneg s]
  refine ⟨β, ?_, ?_⟩
  · rw [show 3 * k = k * 3 by ring, show 2 * k = k * 2 by ring, pow_mul, pow_mul, hβ]
    linear_combination s * hα + s * (α ^ 3 + α ^ 2) * hs
  · have hθ0 : (0 : ℝ) ≤ θ := by linarith [theta_gt_one hθ]
    have e : ‖β‖ ^ (3 * k) = ‖α‖ ^ 3 := by
      rw [show 3 * k = k * 3 by ring, pow_mul, ← norm_pow, hβ, norm_mul, hsn, one_mul]
    rw [e]
    have hsq : (‖α‖ ^ 3) ^ 2 = (θ ^ ((3 : ℝ) / 2)) ^ 2 := by
      rw [rpow32_sq hθ0, ← hn]; ring
    exact (pow_left_inj₀ (by positivity) (Real.rpow_nonneg hθ0 _) two_ne_zero).mp hsq

/-! ## 4. Normalisation `a₁ ≥ 0` -/

/-- What the program's reductions give: a polynomial `T` (either `P` or `(-1)^d P(-x)`) with
`a₁ ≥ 0`, `a_d = ±1`, and the properties of `P` that the classification needs. -/
structure Normal (P T : ℤ[X]) (d : ℕ) : Prop where
  monic : T.Monic
  deg : T.natDegree = d
  a1 : 0 ≤ T.coeff (d - 1)
  ad : T.coeff 0 = 1 ∨ T.coeff 0 = -1
  irred : Irreducible T
  roots : ∀ β ∈ rts T, ∃ γ ∈ rts P, ‖γ‖ = ‖β‖
  cyc : ∀ N, 0 < N → T ∣ X ^ N - 1 → ∃ M, 0 < M ∧ P ∣ X ^ M - 1

lemma coeff_comp_negX (P : ℤ[X]) (n : ℕ) : (P.comp (-X)).coeff n = (-1) ^ n * P.coeff n := by
  rw [show (-X : ℤ[X]) = C (-1) * X by simp, comp_C_mul_X_coeff]; ring

lemma neg_one_pow_sq (n : ℕ) : ((-1 : ℤ) ^ n) * (-1) ^ n = 1 := by
  rw [← mul_pow]; norm_num

theorem normal_self {P : ℤ[X]} (hP : Admissible P) (hu : IsUnit (P.coeff 0))
    (ha : 0 ≤ P.coeff (P.natDegree - 1)) : Normal P P P.natDegree where
  monic := hP.monic
  deg := rfl
  a1 := ha
  ad := Int.isUnit_iff.mp hu
  irred := hP.irred
  roots := fun β hβ => ⟨β, hβ, rfl⟩
  cyc := fun N hN h => ⟨N, hN, h⟩

theorem normal_flip {P : ℤ[X]} (hP : Admissible P) (hu : IsUnit (P.coeff 0))
    (ha : P.coeff (P.natDegree - 1) < 0) :
    Normal P (C ((-1) ^ P.natDegree) * P.comp (-X)) P.natDegree := by
  set d := P.natDegree with hd
  have hd1 : 0 < d := natDegree_pos hP
  set T := C ((-1 : ℤ) ^ d) * P.comp (-X) with hT
  have hcoeff : ∀ n, T.coeff n = (-1) ^ d * ((-1) ^ n * P.coeff n) := by
    intro n; rw [hT, coeff_C_mul, coeff_comp_negX]
  have hdegc : (P.comp (-X)).natDegree = d := by
    rw [natDegree_comp]; simp [hd]
  have hdeg : T.natDegree = d := by
    rw [hT, natDegree_C_mul (pow_ne_zero _ (by norm_num)), hdegc]
  have hne : ∀ β : ℂ, aeval β T = (-1) ^ d * aeval (-β) P := by
    intro β; simp [hT, aeval_comp]
  refine ⟨?_, hdeg, ?_, ?_, ?_, ?_, ?_⟩
  · have hc1 : P.coeff d = 1 := hP.monic.coeff_natDegree
    rw [Monic, leadingCoeff, hdeg, hcoeff, hc1, mul_one, neg_one_pow_sq]
  · rw [hcoeff]
    have : (-1 : ℤ) ^ d * (-1) ^ (d - 1) = -1 := by
      obtain ⟨e, he⟩ : ∃ e, d = e + 1 := ⟨d - 1, by omega⟩
      rw [he, Nat.add_sub_cancel, pow_succ]
      linear_combination (-1 : ℤ) * neg_one_pow_sq e
    rw [← mul_assoc, this]; linarith
  · rw [hcoeff, pow_zero, one_mul]
    rcases Int.isUnit_iff.mp hu with h | h <;> rw [h] <;>
      rcases neg_one_pow_eq_or ℤ d with h' | h' <;> rw [h'] <;> norm_num
  · rw [hT]
    refine (irreducible_isUnit_mul (isUnit_C.mpr ((isUnit_one.neg).pow d))).mpr ?_
    have e : P.comp (-X) = (algEquivAevalNegX : ℤ[X] ≃ₐ[ℤ] ℤ[X]) P := by
      simp [algEquivAevalNegX, comp_eq_aeval]
    rw [e]
    exact (MulEquiv.irreducible_iff _).mpr hP.irred
  · intro β hβ
    refine ⟨-β, ?_, norm_neg β⟩
    rw [mem_aroots] at hβ ⊢
    refine ⟨hP.monic.ne_zero, ?_⟩
    have h := hβ.2
    rw [hne] at h
    have hp : ((-1 : ℂ) ^ d) ≠ 0 := pow_ne_zero _ (by norm_num)
    exact (mul_eq_zero.mp h).resolve_left hp
  · intro N hN hdvd
    refine ⟨2 * N, by omega, ?_⟩
    obtain ⟨q, hq⟩ := hdvd
    have h2 := congrArg (fun p : ℤ[X] => p.comp (-X)) hq
    simp only [hT, mul_comp, C_comp, comp_neg_X_comp_neg_X, sub_comp, X_pow_comp, one_comp] at h2
    have hfac : (X : ℤ[X]) ^ (2 * N) - 1 = ((-X) ^ N - 1) * ((-X) ^ N + 1) := by
      have : ((-X : ℤ[X]) ^ N) * (-X) ^ N = X ^ (2 * N) := by
        rw [← mul_pow, neg_mul_neg, pow_mul, sq]
      linear_combination -this
    rw [hfac]
    refine Dvd.dvd.mul_right ?_ _
    exact ⟨C ((-1) ^ d) * q.comp (-X), by rw [h2]; ring⟩

theorem exists_normal {P : ℤ[X]} (hP : Admissible P) (hu : IsUnit (P.coeff 0)) :
    ∃ T, Normal P T P.natDegree := by
  by_cases ha : 0 ≤ P.coeff (P.natDegree - 1)
  · exact ⟨P, normal_self hP hu ha⟩
  · exact ⟨_, normal_flip hP hu (by omega)⟩

/-! ## 5. Scaling and the reduction to the Boyd disc -/

/-- `c_k = ρ^k s_k`: the program's sequence is the Toeplitz sequence of the scaled roots. -/
theorem pc_nsum (ρ : ℝ) {T : ℤ[X]} (hm : T.Monic) (k : ℕ) :
    pc ρ (rts T) k = ρ ^ k * (nsum T hm k : ℝ) := by
  rw [pc_eq, ← psumR, ← nsum_spec hm]
  simp

/-- **Reduction**: if every root of `T` lies in the Boyd disc `|β|^{2d} ≤ θ³` and the start-up
check on `ρ` passed, the integer power sums of `T` pass every Toeplitz test. -/
theorem intPrune_of_disc {θ ρ : ℝ} (hθ : θ ^ 3 = θ + 1) {T : ℤ[X]} (hm : T.Monic)
    (hd : 0 < T.natDegree) (hρ : 0 < ρ)
    (hy1 : 1 ≤ (1 / ρ) ^ (2 * T.natDegree) - 1)
    (hyc : 0 ≤ ((1 / ρ) ^ (2 * T.natDegree) - 1) ^ 3 - ((1 / ρ) ^ (2 * T.natDegree) - 1) - 1)
    (hz : ∀ β ∈ rts T, ‖β‖ ^ (2 * T.natDegree) ≤ θ ^ 3) : IntPrune ρ (nsum T hm) := by
  intro m U
  have hz' : ∀ r ∈ (rts T).toEnumFinset, ‖r.1‖ ^ (2 * T.natDegree) ≤ θ ^ 3 :=
    fun r hr => hz r.1 (Multiset.mem_of_mem_toEnumFinset hr)
  have h := search_prune (rts T).toEnumFinset (fun r => r.1) θ ρ T.natDegree hd hρ
    (theta_gt_one hθ).le hθ hy1 hyc hz' U
  have hc : ∀ k, ρ ^ k * (∑ r ∈ (rts T).toEnumFinset, r.1 ^ k).re
      = ρ ^ k * (nsum T hm k : ℝ) := by
    intro k; rw [← pc_nsum ρ hm k]; rfl
  simpa only [hc] using h

/-! ## 6. The search row -/

/-- `T` is a member of Boyd's family in degree `d`: `d = 3k` and `T = x^{3k} + s x^{2k} − s`
with `s = ±1`, i.e. `x^{3k} + x^{2k} − 1 = Q(x^k)` or `x^{3k} − x^{2k} + 1 = −Q(−x^k)`,
`Q = x³ + x² − 1`. -/
def FamilyMember (T : ℤ[X]) (d : ℕ) : Prop :=
  ∃ k : ℕ, ∃ s : ℤ, 3 * k = d ∧ 0 < k ∧ s ^ 2 = 1 ∧ T = X ^ (3 * k) + C s * X ^ (2 * k) - C s

/-- **HYPOTHESIS, compact form (search + classification of the survivors).**
Every monic irreducible `T ∈ ℤ[x]` of degree `d` with `a₁ ≥ 0`, `a_d = ±1`, whose Newton power
sums pass every Toeplitz test at scale `ρ`, is a cyclotomic polynomial or a member of Boyd's
family.  This is statement (b) of BOYD-SEARCH-RIGOR §1 restricted to irreducible polynomials,
with the disc replaced by the (weaker, root-free) Toeplitz condition.  It follows from
`SearchComplete` + a checked certificate (`searchClass_of_cert`). -/
def SearchClass (d : ℕ) (ρ : ℝ) : Prop :=
  ∀ T : ℤ[X], T.Monic → T.natDegree = d → 0 ≤ T.coeff (d - 1) → (T.coeff 0 = 1 ∨ T.coeff 0 = -1) →
    Irreducible T → ∀ s : ℕ → ℤ, NewtonSeq T d s → IntPrune ρ s →
      (∃ n, T = cyclotomic n ℤ) ∨ FamilyMember T d

/-- **A checked certificate and a complete list give the classification.**  The tags are checked
in Lean (`CertOK`); the only trusted input is `SearchComplete` (the search program). -/
theorem searchClass_of_cert {d : ℕ} {ρ : ℝ} (cert : List (List ℤ × Tag))
    (hC : CertOK d cert = true) (hL : SearchComplete d ρ (cert.map Prod.fst)) :
    SearchClass d ρ := by
  intro T hm hdT ha1 had hirr s hs hpr
  have hmem := hL T hm hdT ha1 had s hs hpr
  obtain ⟨⟨e, tag⟩, hmemC, he⟩ := List.mem_map.mp hmem
  simp only at he
  have hchk : checkTag d e tag = true := by
    have := List.all_eq_true.mp hC _ hmemC
    simpa using this
  have hTe : toPoly e = T := by rw [he]; exact toPoly_cand hdT.le
  cases tag with
  | split f g =>
    simp only [checkTag, Bool.and_eq_true, beq_iff_eq] at hchk
    obtain ⟨⟨hfg, hf⟩, hg⟩ := hchk
    have hTfg : T = toPoly f * toPoly g := by rw [← hTe, ← hfg, toPoly_lmul]
    exfalso
    rcases hirr.isUnit_or_isUnit hTfg with h | h
    · exact not_isUnit_of_nonconst hf h
    · exact not_isUnit_of_nonconst hg h
  | cyc n q =>
    simp only [checkTag, Bool.and_eq_true, decide_eq_true_eq, beq_iff_eq] at hchk
    obtain ⟨hn, hq⟩ := hchk
    have hdvd : T ∣ X ^ n - 1 := by
      refine ⟨toPoly q, ?_⟩
      rw [← hTe, ← toPoly_lmul, hq, xpowSubOne, toPoly_ladd, toPoly_mono]
      simp [toPoly]; ring
    exact Or.inl (eq_cyclotomic_of_dvd hm hirr hn hdvd)
  | fam k pos =>
    simp only [checkTag, Bool.and_eq_true, decide_eq_true_eq, beq_iff_eq] at hchk
    obtain ⟨⟨h3k, hk⟩, hfam⟩ := hchk
    right
    cases pos
    · refine ⟨k, -1, h3k, hk, by norm_num, ?_⟩
      rw [← hTe, hfam, famList, toPoly_ladd, toPoly_ladd, toPoly_mono, toPoly_mono]
      simp [toPoly]; ring
    · refine ⟨k, 1, h3k, hk, by norm_num, ?_⟩
      rw [← hTe, hfam, famList, toPoly_ladd, toPoly_ladd, toPoly_mono, toPoly_mono]
      simp [toPoly]; ring

/-- **The search row from the classification.**  Given the start-up check on `ρ` and
`SearchClass d ρ`, every admissible `P` of degree `d` satisfies Boyd's inequality. -/
theorem boyd_of_class {θ : ℝ} (hθ : θ ^ 3 = θ + 1) {d : ℕ} {ρ : ℝ} (hρ : 0 < ρ)
    (hy1 : 1 ≤ (1 / ρ) ^ (2 * d) - 1)
    (hyc : 0 ≤ ((1 / ρ) ^ (2 * d) - 1) ^ 3 - ((1 / ρ) ^ (2 * d) - 1) - 1)
    (hcl : SearchClass d ρ) {P : ℤ[X]} (hP : Admissible P) (hdeg : P.natDegree = d) :
    BoydIneq θ P := by
  by_cases hu : IsUnit (P.coeff 0)
  swap
  · exact boyd_of_not_unit hθ hP hu
  by_contra hB
  have hθ1 := theta_gt_one hθ
  -- `¬ Boyd`: every root of `P` lies in the Boyd disc
  have hdiscP : ∀ γ ∈ rts P, ‖γ‖ ^ (2 * d) ≤ θ ^ 3 := by
    intro γ hγ
    have hlt : ‖γ‖ ^ P.natDegree < θ ^ ((3 : ℝ) / 2) := by
      by_contra h; push Not at h; exact hB ⟨γ, hγ, h⟩
    rw [← hdeg, pow_mul', ← rpow32_sq (by linarith : (0 : ℝ) ≤ θ)]
    exact pow_le_pow_left₀ (pow_nonneg (norm_nonneg _) _) hlt.le 2
  -- normalise `a₁ ≥ 0`
  obtain ⟨T, hT⟩ := exists_normal hP hu
  rw [hdeg] at hT
  have hdT : T.natDegree = d := hT.deg
  have hd0 : 0 < d := hdeg ▸ natDegree_pos hP
  have hdiscT : ∀ β ∈ rts T, ‖β‖ ^ (2 * T.natDegree) ≤ θ ^ 3 := by
    intro β hβ
    obtain ⟨γ, hγ, hn⟩ := hT.roots β hβ
    rw [hdT, ← hn]; exact hdiscP γ hγ
  -- scaling + Toeplitz: the integer power sums pass every test
  have hpr := intPrune_of_disc hθ hT.monic (hdT ▸ hd0) hρ (hdT ▸ hy1) (hdT ▸ hyc) hdiscT
  have hns : NewtonSeq T d (nsum T hT.monic) := hdT ▸ newtonSeq_nsum hT.monic
  rcases hcl T hT.monic hdT hT.a1 hT.ad hT.irred _ hns hpr with ⟨n, hn⟩ | ⟨k, s, h3k, hk, hs, hTf⟩
  · -- cyclotomic: then `P` divides some `x^M − 1`, impossible for admissible `P`
    have hn0 : 0 < n := by
      rcases Nat.eq_zero_or_pos n with rfl | h
      · rw [cyclotomic_zero] at hn; rw [hn, natDegree_one] at hdT; omega
      · exact h
    have hdvd : T ∣ X ^ n - 1 := by
      rw [hn, ← prod_cyclotomic_eq_X_pow_sub_one hn0 ℤ]
      exact Finset.dvd_prod_of_mem _ (Nat.mem_divisors_self n hn0.ne')
    obtain ⟨M, hM, hPM⟩ := hT.cyc n hn0 hdvd
    exact not_dvd_X_pow_sub_one hP hM hPM
  · -- family member: a root with `|β|^d = θ^{3/2}` exactly
    have hs2 : ((s : ℂ)) ^ 2 = 1 := by exact_mod_cast hs
    obtain ⟨β, hβ, hβn⟩ := fam_root hθ hk hs2
    have hβT : β ∈ rts T := by
      rw [mem_aroots]
      refine ⟨hT.monic.ne_zero, ?_⟩
      rw [hTf]; simp; linear_combination hβ
    obtain ⟨γ, hγ, hγn⟩ := hT.roots β hβT
    apply hB
    refine ⟨γ, hγ, ?_⟩
    rw [hγn, hdeg, ← h3k, hβn]

/-- **Discharges `BoydAssembly.SearchOutput θ d ρ`** from the classification. -/
theorem searchOutput_of_class {θ : ℝ} (hθ : θ ^ 3 = θ + 1) {d : ℕ} {ρ : ℝ} (hρ : 0 < ρ)
    (hy1 : 1 ≤ (1 / ρ) ^ (2 * d) - 1)
    (hyc : 0 ≤ ((1 / ρ) ^ (2 * d) - 1) ^ 3 - ((1 / ρ) ^ (2 * d) - 1) - 1)
    (hcl : SearchClass d ρ) : SearchOutput θ d ρ :=
  fun _ hP hdeg _ => boyd_of_class hθ hρ hy1 hyc hcl hP hdeg

/-- **Discharges `BoydAssembly.SearchOutput θ d ρ`** from a checked certificate and the
completeness of its list. -/
theorem searchOutput_of_cert {θ : ℝ} (hθ : θ ^ 3 = θ + 1) {d : ℕ} {ρ : ℝ} (hρ : 0 < ρ)
    (hy1 : 1 ≤ (1 / ρ) ^ (2 * d) - 1)
    (hyc : 0 ≤ ((1 / ρ) ^ (2 * d) - 1) ^ 3 - ((1 / ρ) ^ (2 * d) - 1) - 1)
    (cert : List (List ℤ × Tag)) (hC : CertOK d cert = true)
    (hL : SearchComplete d ρ (cert.map Prod.fst)) : SearchOutput θ d ρ :=
  searchOutput_of_class hθ hρ hy1 hyc (searchClass_of_cert cert hC hL)

/-! ## 7. The format at work (kernel `decide`; small examples, not a search result) -/

/-- `x³ + x² − 1` is the family member of degree 3. -/
example : CertOK 3 [([-1, 0, 1, 1], .fam 1 true)] = true := by decide
/-- `x² + x + 1` divides `x³ − 1`. -/
example : CertOK 2 [([1, 1, 1], .cyc 3 [-1, 1])] = true := by decide
/-- `x³ + 2x² + 2x + 1 = (x + 1)(x² + x + 1)`. -/
example : CertOK 3 [([1, 2, 2, 1], .split [1, 1] [1, 1, 1])] = true := by decide
/-- A wrong tag is rejected. -/
example : CertOK 3 [([1, 2, 2, 1], .fam 1 true)] = false := by decide

end BoydTeam.T5

#print axioms BoydTeam.T5.newtonSeq_nsum
#print axioms BoydTeam.T5.newton_complex
#print axioms BoydTeam.T5.boyd_of_class
#print axioms BoydTeam.T5.searchClass_of_cert
#print axioms BoydTeam.T5.searchOutput_of_class
#print axioms BoydTeam.T5.searchOutput_of_cert
