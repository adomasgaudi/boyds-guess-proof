Status: v1 COMPLETE (architect 1, AI-only, read-only design; machine clock 12 Dec 2026 23:58). All six sections are written. Based on BoydAssembly2 v9, STATUS.md (23:14), AUDIT.md (up to §23, 23:38) and the T1–T10 reports as of 23:45. Phase 1 is still running (T6 certificate checks, T7 m = 3..5 boxes, T8 Dufresnoy–Pisot tree). Later phase-1 changes add entries to the "replaces" lists but do not change the design. No Lean file was touched.

# Phase 2 architecture: from working Lean to explainable Lean

Conventions:
- **working** = phase-1 code (`BoydAssembly*.lean`, `BoydTeam/*`, `BoydF345*`, `BoydEngine/*`).
- **clean** = the proposed tree `lean/GodelMonodromy/BoydClean/`.
- Lean signatures are given without proofs.
- `d = P.natDegree`; `k = kIn P` (roots strictly **inside** the unit circle); `x = log M(P)` (`xOut P`); `s = 1/d`.

---

## 1. The story of the proof (one page; the paper's outline)

**Main theorem (conditional, on the proved rows).** Let θ ≈ 1.3247 be the real root of x³ = x + 1. Let α be a non-zero algebraic integer, not a root of unity, with minimal polynomial P of degree d. If P lies in one of the rows below, some conjugate β has |β|^d ≥ θ^{3/2}, i.e. house(α)^d ≥ θ^{3/2}.

The hypotheses are of three kinds only:
- two cited theorems: Theorem T for reciprocal P, and Dufresnoy–Pisot (or its Schur-tree form) for k = 1;
- program outputs, stated as closed statements about integers, rationals and explicit certificates, never about the unknown P;
- nothing else: no axiom, no `sorry`.

**The rows.** The proof splits P by reciprocity, constant term, degree d, and the number k of roots inside the circle.
1. *Reciprocal P* (P* = ±P): Theorem T, a potential-theory inequality in the share s of roots off the circle. Kronecker removes s = 0.
2. *Non-units* (|P(0)| ≥ 2): house^d ≥ |P(0)| ≥ 2 > θ^{3/2}.
3. *Small degree* (d ≤ 31): exact search. If house^d < θ^{3/2}, every root lies in the disc |z| ≤ θ^{3/(2d)}.
   - Power sums of points in a disc form a positive Toeplitz sequence (Carathéodory–Toeplitz).
   - With Newton's identities, this leaves a finite list of integer polynomials.
   - Each survivor is cyclotomic or in the extremal family x^{3k} ± x^{2k} ∓ 1.
4. *Many inside roots* (d ≤ 3k): Smyth's M(P) ≥ θ gives house^{d−k} ≥ M ≥ θ, and d − k ≤ 2d/3.
5. *One inside root* (k = 1): the reversed polynomial defines a Pisot number γ with γ ≤ house^{d−1}. The Pisot numbers below θ^{3/2} are the five Dufresnoy–Pisot numbers, all of degree ≤ 6, so the search row has already handled them.
6. *Certificate rows* (k = 2, 3; k = 4 with d ≥ 44; k = 5 with d ≥ 75; always d ≥ 32): the heart of the paper.

**The certificate argument (row 6) in six lemmas.** Assume house^d < θ^{3/2}. Then L = d·log house < L0 := 0.421807 > (3/2) log θ, and 0 < x ≤ L(1 − k/d). So (s, x) lies in the triangle 0 < x ≤ L0(1 − ks).
- **L1 Quantisation.** f = εP/P* has integer coefficients, f = 1 + a_m z^m + ….
  - log f = Σ S_n z^n/n, with S_n = Σ_β (β^n − β^{−n}).
  - Let m be the first index with S_m ≠ 0. Then S_m = m·a_m, so |S_m| ≥ m.
- **L2 Splitting.** S_n = I_n + O_n, the contributions of the inside and the outside roots.
- **L3 Two scatterers.**
  - c_in = Blaschke product of the k inside roots; c_out = Blaschke product of the d − k inverted outside roots.
  - Both have c(0) = e^{−x}, and c_in = f·c_out.
  - Their Schur (reflection) parameters lie in [−1, 1].
  - Since f ≡ 1 mod z^m, they share their first m layers γ_0 = e^{−x}, γ_1, …, γ_{m−1}.
  - A Blaschke product of degree n has exactly n layers, hence the **index bound m ≤ min(k, d − k)**.
- **L4 Affine law and Lemma S0.**
  - The m-th log-coefficient is affine in the m-th layer: I_m = centre(γ_<m) + 2m·sinh x·∏_{1≤j<m}(1 − γ_j²)·γ_m.
  - Likewise −O_m = centre(γ_<m) + 2m·sinh x·∏_{1≤j<m}(1 − γ_j²)·γ'_m.
  - So S_m = 2m·sinh x·∏(1 − γ_j²)·(γ_m − γ'_m), and |S_m| ≤ 4m·sinh x.
  - With L1 this alone gives sinh x ≥ 1/4, i.e. M ≥ (1 + √17)/4.
- **L5 Certificate lemma (weak duality).** Let F = ∏ Φ_q^{c_q} (roots on the circle) satisfy three explicit pointwise bounds (C0)–(C2). Then sig·O_n ≤ λx + L0·max(0, a(1 − ks) + s(k·w0 + w1·x)). The proof is the maximum principle on each root's circle plus |Res(P, Φ_q)| ≥ 1, a second integrality.
- **L6 Remainder.** sig·I_m ≤ 2m·sinh x + rem, where:
  - rem = 0 for m = 1;
  - a closed form for m = 2;
  - a crude bound for every m, from the contraction property (|g_n| ≤ 1 − g_0²);
  - otherwise, branch and bound over the shared layers.

**Contradiction on each cell.** Cover the triangle by finitely many rectangles. On each one:

m ≤ sig·S_m = sig·I_m + sig·O_m ≤ (2m·sh + rem) + B < m.

The acceptance tests are finite rational computations, plus verified interval computations for the m ≥ 3 cells in branch-and-bound mode.

**The single principle.** *Integer data cannot fit inside a Schur ball.*
- Smyth (row 4): an integer series h/g, with g and h contractions.
- Search (row 3): integer power sums, with a positive Toeplitz form.
- Rows 6: the integer S_m, against the Schur bounds L4 and L6.

The Lean tree should show one Schur chapter, used three times.

---

## 2. The clean module tree `lean/GodelMonodromy/BoydClean/`

**Layering.** Maths folders (`Basic`, `Schur`, `Arith`, `Reduction`, `Certificate`, `Rows`) never import `Appendix`. Bookkeeping (`Appendix`) may import maths. Only `CrossCheck/` imports working files. Every file stays under 300 lines and opens with its statements and a "why it is true" paragraph.

```
BoydClean/
  Statement.lean
  Basic/       Theta  Roots  Reverse
  Schur/       Contraction  Algorithm  Blaschke  LogCoeff  Affine  Toeplitz
  Arith/       LogSeries  Splitting  Resultant
  Reduction/   InsideOutside  Layers  IndexBound  LemmaS0  Remainder
  Certificate/ MaxPrinciple  WeakDuality  CertLemma  Corner  CellBound  Annulus
  Rows/        NonUnit  Smyth/{Bounds,Regular,Irregular,Factorisation,Row}  Pisot  Reciprocal
               Search/{Newton,Normalise,Prune,Classify,Row}  CertRow/{Region,Cell,Row}
  Appendix/    Grid  Accept  Centres  RemBound  Inputs
               Data/{Stages,SearchRadii,CertsK2,CertsK3,CertsK4,CertsK5}
               Kernel/{Interval,Trig,Log,CircleCheck,BoxCheck,Instances/...}
  MainTheorem.lean
  CrossCheck/{R1..R5}.lean  CrossCheck.lean
```

### 2.0 `Statement.lean` (top; bookkeeping)
Defines the objects of the theorem and nothing else. It is the page a referee reads first.
```lean
abbrev rts (P : ℤ[X]) : Multiset ℂ := P.aroots ℂ
def BoydIneq (θ : ℝ) (P : ℤ[X]) : Prop := ∃ β ∈ rts P, θ ^ ((3:ℝ)/2) ≤ ‖β‖ ^ P.natDegree
structure Admissible (P : ℤ[X]) : Prop   -- monic, irreducible, P(0) ≠ 0, ∀ n, P ≠ cyclotomic n ℤ
def Reciprocal (P : ℤ[X]) : Prop := P.reverse = P ∨ P.reverse = -P
def kIn (P : ℤ[X]) : ℕ                 -- roots strictly inside the unit circle
def logMahler (P : ℤ[X]) : ℝ           -- Σ_{|β|>1} log|β|   (= xOut)
def ProvedRow (P : ℤ[X]) : Prop        -- verbatim BoydAssembly.ProvedRow
```
Replaces: BoydAssembly §0 and `ProvedRow`; the duplicate `rts` in T4/Series (D13).

### 2.1 `Basic/` (maths)
- **Theta.lean.** Facts about θ and the program constants. This is the only place L0 = 4218070/10^7 and p2 = 13247180/10^7 appear.
  ```lean
  theorem theta_gt_one (hθ : θ^3 = θ+1) : 1 < θ
  theorem theta32_lt_two (hθ : θ^3 = θ+1) : θ ^ ((3:ℝ)/2) < 2
  def L0 : ℚ := 4218070 / 10^7
  theorem log_lt_L0 (hθ) (hG : 0 < G) (hGθ : G < θ^((3:ℝ)/2)) : Real.log G < L0
  ```
  Replaces: BoydAssembly §1; Chain.lean `theta_lt`, `L0_gt`, `logG_lt`; T2/Numerics `L0q`, `p2q`, `p2_cubic`, `exp_L0_gt`; T9 `theta_lt'`.
- **Roots.lean.** Roots of a monic integer polynomial:
  - their number and product, and the maximal root (house);
  - house ≥ 1 for units;
  - x ≤ (d − k)·log house, and x > 0;
  - closure under conjugation;
  - no root on the circle if P is not reciprocal.
  ```lean
  theorem card_rts (hm : P.Monic) : card (rts P) = P.natDegree
  theorem exists_house (hP : Admissible P) : ∃ β0 ∈ rts P, ∀ β ∈ rts P, ‖β‖ ≤ ‖β0‖
  theorem logMahler_le (hP) (hmax) (h1 : 1 ≤ ‖β0‖) : logMahler P ≤ (d - k) * Real.log ‖β0‖
  theorem logMahler_pos (hP) (hu : IsUnit (P.coeff 0)) (hr : ¬Reciprocal P) : 0 < logMahler P
  theorem rts_conj (hm) : (rts P).map conj = rts P
  theorem no_root_on_circle (hP : Admissible P) (hr : ¬ Reciprocal P) : ∀ β ∈ rts P, ‖β‖ ≠ 1
  ```
  Replaces: BoydAssembly §2 and §4 (`one_le_max`, `xOut_le`, `xOut_pos`, `kIn_le`); T1/NoUnimodular; T4/InOut `rts_conj`, `rts_split`, `prod_in_eq`; T3/DatumCrude `xOut_pos_of` (D22).
- **Reverse.lean.** Reversal and reflection, stated once:
  - reverse of ∏(X − β);
  - P*(z) = z^d·conj P(z) on the circle;
  - irreducibility of the reverse.

  Replaces the copies in T8/SmythProof, T4/Series, T1/CircleRoots, T3/Blaschke1 and T9/PisotK1 (D14).

### 2.2 `Schur/` (maths; Mathlib only): the textbook chapter "Schur functions as scatterers"
The intended reading:
- A real series g is **Schur class** when multiplication by g is a contraction on every truncation (lower-triangular Toeplitz matrices of norm ≤ 1).
- The Schur algorithm peels off one layer at a time, with reflection coefficient γ_j = g_j(0). Layers never amplify.
- A finite Blaschke product (an all-pass filter, unitary on the circle) of degree n has exactly n layers.

No analysis is needed: every step is the identity (a − γb)² − (b − γa)² = (1 − γ²)(a² − b²).

- **Contraction.lean.**
  ```lean
  def IsSchur (g : ℝ⟦X⟧) : Prop :=
    ∀ (N : ℕ) (p : ℝ⟦X⟧), ∑ j ∈ range N, (coeff j (g*p))^2 ≤ ∑ j ∈ range N, (coeff j p)^2
  def IsSchurC (f : ℂ⟦X⟧) : Prop
  theorem layer_identity (a b γ : ℝ) : (a - γ*b)^2 - (b - γ*a)^2 = (1 - γ^2)*(a^2 - b^2)
  theorem IsSchur.mul ; theorem IsSchurC.mul ; theorem isSchur_const (h : |κ| ≤ 1) : IsSchur (C κ)
  theorem isSchurC_factor_in  (h : ‖β‖ ≤ 1) : IsSchurC ((X - C β) * (1 - C (conj β) * X)⁻¹)
  theorem isSchurC_factor_out (h : 1 ≤ ‖α‖) : IsSchurC ((1 - C (conj α) * X) * (X - C α)⁻¹)
  theorem IsSchurC.rePart : IsSchurC f → IsSchur (rePart f)
  theorem IsSchur.coeff_le (hg : IsSchur g) (hn : 1 ≤ n) : |coeff n g| ≤ 1 - (coeff 0 g)^2
  ```
  Replaces: T8/SmythCore §1 (`ContrR`, `contr_restrict`, `first_order`); T8/SmythBlaschke (`ContrC`, factors, `contrR_re`); T3/Contr (`Contr c n` = IsSchur at one level, D6); `contr_mobius`, `tele_identity` (D7).
- **Algorithm.lean.**
  ```lean
  def schurStep (g : ℝ⟦X⟧) : ℝ⟦X⟧            -- (g - γ)/(z(1 - γ g)), γ = g(0)
  def schurParam (g : ℝ⟦X⟧) (j : ℕ) : ℝ      -- γ_j
  theorem IsSchur.schurStep (hg : IsSchur g) (h : (coeff 0 g)^2 < 1) : IsSchur (schurStep g)
  theorem IsSchur.abs_param_le (hg : IsSchur g) (j : ℕ) : |schurParam g j| ≤ 1
  theorem IsSchur.rigid (hg : IsSchur g) (h : (coeff 0 g)^2 = 1) : g = C (coeff 0 g)
  theorem schurParam_eq_of_dvd (h : X^N ∣ g - g') (hj : j < N) : schurParam g j = schurParam g' j
  theorem eq_of_params_eq (hg : IsSchur g) (hg' : IsSchur g') (hn : |schurParam g n| = 1)
      (h : ∀ j ≤ n, schurParam g j = schurParam g' j) : g = g'
  ```
  Replaces: T8/DPSchur; T1/SchurChain (`step`, `iter`, `gam`, `gam_eq_of_dvd`); T3/SchurShare; T4/Chains `share`, `coeff_agree`, `step_agree`, `neg`, `withI`; T1 `toTrunc_share`; T3/Blaschke4 (D4, D5).
- **Blaschke.lean.** Real Blaschke products σ·p/p*, with p of degree n and its roots in the open disc. Schur–Cohn: |p*(z)| ≤ |p(z)| for |z| ≥ 1.
  ```lean
  def RootsInDisc (p : ℝ[X]) : Prop
  def blaschke (p : ℝ[X]) (σ : ℝ) : ℝ⟦X⟧
  theorem norm_reflect_le (hp : RootsInDisc p) (hz : 1 ≤ ‖z‖) : ‖aeval z (reflect n p)‖ ≤ ‖aeval z p‖
  theorem blaschke_isSchur (hp : RootsInDisc p) (hσ : σ = 1 ∨ σ = -1) : IsSchur (blaschke p σ)
  theorem blaschke_param_lt (hj : j < p.natDegree) : |schurParam (blaschke p σ) j| < 1
  theorem blaschke_param_top : |schurParam (blaschke p σ) p.natDegree| = 1          -- "n layers"
  ```
  Replaces: T3/Blaschke1–3 (main source); T1/SchurCohn (D15); T4/SchurOfP `rawChain`, `bChain`.
- **LogCoeff.lean.** ℓ_n(g) = [z^n] z·g′/g. It is additive under products, and the recursion holds.
  ```lean
  def logCoeff (g : ℝ⟦X⟧) (n : ℕ) : ℝ
  theorem logCoeff_mul (hg : coeff 0 g ≠ 0) (hh : coeff 0 h ≠ 0) : logCoeff (g*h) n = logCoeff g n + logCoeff h n
  theorem logCoeff_recursion : (n+1) * coeff (n+1) g = ∑ i ∈ range (n+1), logCoeff g (i+1) * coeff (n-i) g
  ```
  Replaces: T4/Series `D`, `HasLD` (generic part); T1 `Dz`, `Ico`, `chain_log`, `Ico_mul`; T4/InOut `Iser`, `hlog_of`.
- **Affine.lean.** The affine law **for every m** (new general proof, §4.2). The centre is the log-coefficient of the Schur function with the same first m layers and γ_m := 0, built by the inverse algorithm.
  ```lean
  def fromLayers (γ : ℕ → ℝ) (m : ℕ) : ℝ⟦X⟧       -- inverse Schur algorithm, f_m = C (γ m)
  def centre (m : ℕ) (γ : ℕ → ℝ) : ℝ := logCoeff (fromLayers (Function.update γ m 0) m) m
  theorem centre_local (h : ∀ j < m, γ j = γ' j) : centre m γ = centre m γ'
  theorem coeff_affine (hg : IsSchur g) (hγ : ∀ j < m, (schurParam g j)^2 < 1) :
    coeff m g = coeff m (fromLayers (Function.update (schurParam g) m 0) m)
      + (∏ j ∈ range m, (1 - schurParam g j ^ 2)) * schurParam g m
  theorem logCoeff_affine (hg : IsSchur g) (hγ : ∀ j < m, (schurParam g j)^2 < 1)
      (h0 : 0 < schurParam g 0) (hm : 1 ≤ m) :
    logCoeff g m = centre m (schurParam g)
      + m * (1 / schurParam g 0 - schurParam g 0) * (∏ j ∈ Ico 1 m, (1 - schurParam g j ^ 2)) * schurParam g m
  ```
  Replaces, as mathematics: T2/SchurInterface (`SchurTrunc`, `AffineFormula`, `CenLocal`, `AffineUpTo`), T2/Affine4, T3/Affine5, and the generated algebra. The explicit centres survive only in `Appendix/Centres`.
- **Toeplitz.lean.** Carathéodory–Toeplitz: power sums of points in the closed disc give a positive semidefinite Toeplitz form, plus the corner Cauchy–Schwarz test. This is the third Schur-class fact, used by the search.
  ```lean
  theorem toeplitz_psd (hz : ∀ r ∈ s, ‖(ρ:ℂ) * z r‖ ≤ 1) (U : Fin M → ℝ) : 0 ≤ TF (c s z ρ) U U
  theorem toeplitz_corner … : |∑ i, ∑ j, U i * U j * c (nd m (i+j))| ≤ TF c U U
  ```
  Replaces: BoydEngine/Toeplitz.

### 2.3 `Arith/` (maths: integrality)
- **LogSeries.lean.** f = εP/P* lies in ℤ⟦X⟧; its log-coefficients S_n are integers; m is the first index with S_m ≠ 0. **Quantisation:** S_m = m·a_m.
  ```lean
  def fser (P : ℤ[X]) : ℤ⟦X⟧ ;  def S (P : ℤ[X]) (n : ℕ) : ℤ ;  def firstIndex (P) (hm hu hr) : ℕ
  theorem S_eq_roots (hm hu n) : ((S P n : ℤ) : ℂ) = ((rts P).map (fun β => β^n - β⁻¹^n)).sum
  theorem firstIndex_spec : 1 ≤ m ∧ S P m ≠ 0 ∧ ∀ j, 1 ≤ j → j < m → S P j = 0
  theorem S_first_eq : S P m = m * coeff m (fser P)
  theorem quantisation : (m : ℝ) ≤ |(S P m : ℝ)|
  theorem fser_eq_one_iff (hm hu) : fser P = 1 ↔ Reciprocal P
  ```
  Replaces: T4/Series; BoydF345/Logic `first_nonzero`, `abs_first_nonzero_ge` (§4.7); T4/Reduction `abs_Sm_ge`, `rec_Q`.
- **Splitting.lean.**
  ```lean
  def I (P : ℤ[X]) (n : ℕ) : ℝ ;  def O (P : ℤ[X]) (n : ℕ) : ℝ
  theorem S_eq_I_add_O : (S P n : ℝ) = I P n + O P n          -- no hypothesis on unimodular roots
  theorem I_eq_neg_O (h1 : 1 ≤ n) (h2 : n < m) : I P n = - O P n
  ```
  Replaces: T4/Reduction §1–2.
- **Resultant.lean.**
  ```lean
  theorem sum_log_abs_eval_nonneg (hP : Admissible P) (hr : ¬Reciprocal P)
      (hF : ∀ z ∈ F.aroots ℂ, ‖z‖ = 1) (hF0 : F ≠ 0) :
    0 ≤ ((rts P).map (fun β => Real.log ‖aeval β F‖)).sum
  ```
  Replaces: T4/CertLemma `sum_log_F_nonneg` and T4/ConfineP `sum_log_F_nonneg'` (duplicate).

### 2.4 `Reduction/` (maths: the configuration of P, the core of the paper)
All hypothesis bags become **definitions from P** plus theorems (§4.1).
- **InsideOutside.lean.** The two Blaschke products of P.
  ```lean
  def pIn (P) : ℝ[X] ;  def qOut (P) : ℝ[X]        -- inside roots (degree k); inverted outside roots (degree d - k)
  def cIn (P) : ℝ⟦X⟧ ;  def cOut (P) : ℝ⟦X⟧        -- blaschke … with sign normalised so c(0) > 0
  theorem cIn_zero : coeff 0 (cIn P) = Real.exp (-logMahler P)        -- same for cOut
  theorem logCoeff_cIn : logCoeff (cIn P) n = I P n
  theorem logCoeff_cOut : logCoeff (cOut P) n = - O P n
  theorem cIn_eq_mul : cIn P = (fser P : ℝ⟦X⟧) * cOut P                -- up to the sign normalisation
  ```
  Replaces: T4/InOut (`pin`, `qout`, `cser`, `BSeries`, `cIn`, `cOut`).
- **Layers.lean.** γ P j := schurParam (cIn P) j and γ' P j := schurParam (cOut P) j.
  ```lean
  theorem layers_shared (hj : j < m) : γ P j = γ' P j
  theorem layer_zero : γ P 0 = Real.exp (-logMahler P)
  theorem abs_layer_le : |γ P j| ≤ 1 ;  theorem abs_layer'_le : |γ' P j| ≤ 1
  ```
  Replaces: T4/SchurOfP `schurChains`; T4 `SchurChains`, `SchurHyp`; T2 `SchurReductionData`.
- **IndexBound.lean.**
  ```lean
  theorem index_bound (hP : Admissible P) (hu) (hr) : m ≤ kIn P ∧ m ≤ d - kIn P
  ```
  New proof by "n layers" (§4.3); the fallback is T1's circle root count.

  Replaces: T1/CircleRoots and IndexBound, T4/Winding and Index, BoydF345A/S0Index `index_lemma` (D2, D18, D19).
- **LemmaS0.lean.** The two scatterers differ only in layer m.
  ```lean
  theorem I_affine    : I P m = centre m (γ P) + 2*m*Real.sinh x * (∏ j ∈ Ico 1 m, (1 - γ P j^2)) * γ P m
  theorem negO_affine : -O P m = centre m (γ P) + 2*m*Real.sinh x * (∏ j ∈ Ico 1 m, (1 - γ P j^2)) * γ' P m
  theorem S_eq_layer_difference : (S P m : ℝ) = 2*m*Real.sinh x * (∏ j ∈ Ico 1 m, (1 - γ P j^2)) * (γ P m - γ' P m)
  theorem lemma_S0 : |(S P m : ℝ)| ≤ 4 * m * Real.sinh x
  theorem sinh_logMahler_ge : 1/4 ≤ Real.sinh (logMahler P)       -- L1 + S0 (paper remark, §4.6)
  ```
  Replaces: BoydF345A/S0Index `lemma_S0`; BoydAssembly `S0_of_data`; T3/DatumBB `datum_S0`, `datum_In*`; T3/DatumAffine.
- **Remainder.lean.** sig·I_m − 2m·sinh x ≤ rem, in all its forms, one named theorem each.
  ```lean
  theorem rem_one       (hm : m = 1) (hsig) : sig * I P 1 ≤ 2 * Real.sinh x
  theorem rem_two_plus  (hm : m = 2) : I P 2 ≤ 4 * Real.sinh x
  theorem rem_two_minus (hm : m = 2) (hx2 : x ≤ x2) (hB : |O P 1| ≤ B1) : -I P 2 ≤ 4*Real.sinh x + x2/2 * B1^2
  theorem rem_crude (hB : ∀ n, 1 ≤ n → n < m → |O P n| ≤ B n) : sig * I P m ≤ 2*m*Real.sinh x + qrem B m
  ```
  Replaces: T3/Crude, CrudeMode, DatumCrude; BoydF345/Logic `m2_closed_forms`; Chain `m2_minus_rem`; T10/K2Glue `half_tanh` and the maths of `mode_k2`; BoydF345A/Elementary `tanh_le_self`.

### 2.5 `Certificate/` (maths: the outside bound L5)
- **MaxPrinciple.lean.** The maximum principle in a vertical strip for 2πi-periodic bounded holomorphic functions, specialised to circles outside and inside the unit circle.

  Replaces: BoydF345A/StripMax, CertOutside, CertInside (`outside_max`, `inside_max`).
- **WeakDuality.lean.** A pointwise bound per root, summed, together with Σ log|F(β)| ≥ 0 from the resultant, bounds the statistic. This is LP weak duality (§4.9).
  ```lean
  theorem weak_duality (hpt : ∀ β ∈ R, Real.log ‖F β‖ ≤ φ β - w * stat β)
      (hsum : 0 ≤ (R.map (fun β => Real.log ‖F β‖)).sum) (hw : 0 < w) :
    (R.map stat).sum ≤ (R.map φ).sum / w
  ```
  Replaces: BoydF345A/CertInside `cert_sum`.
- **CertLemma.lean.**
  ```lean
  structure CertData ;  structure CertValid (L0 : ℝ) (C : CertData) : Prop        -- (C0)–(C2), multiplicative form
  theorem cert_lemma (hP) (hu) (hr) (hC : CertValid L0 C) (hd : C.d0 ≤ d) (hL : d * Real.log house < L0) :
    C.sig * O P C.n ≤ certBound C.lam L0 C.a C.w0 C.w1 (kIn P) (1/d) (logMahler P)
  theorem trivial_bound (hn : 1 ≤ n) (hy : n * Real.log house ≤ y) (hy0 : 0 < y) :
    |O P n| ≤ 2 * n * logMahler P * (Real.sinh y / y)
  ```
  Replaces: T4/CertLemma; T4/OBound `trivial_bound`; T6/CertGlue `circle_bound`, `norm_Fc_mono` (keep T4's `norm_eval_mono`, D12); Chain `Cert`, `CertBound`.
- **Corner.lean.** certBound is separately convex in s and in x, so its maximum over a cell is at a corner.

  Replaces: Chain.lean §A.
- **CellBound.lean.** Soundness of the programs' `cell_B`. **This removes `obound` from the hypotheses (§4.5).**
  ```lean
  theorem cellB_sound (hcerts : ∀ C ∈ certs, C.isStd → CertValid L0 C.toData) (hcell : (sOf P, x) ∈ c) … :
    sig * O P n ≤ cellBQ (stdCerts certs) k c n sig
  ```
  Replaces: Chain `cellB_sound`, `fold_min_attained`; T4 `obound_of_cell`; T7/Region3 and Region3Std soundness; T10 `k2_obound_iff`.
- **Annulus.lean.** Confinement (fc_NOTE Lemmas A and B) for k = 4, d = 44..48: the Schur–Cohn tests put the inside roots in an annulus, and `CertValidAnn` then gives the bound.

  Replaces: T4/ConfineA, ConfineP, ConfineMode.

### 2.6 `Rows/` (maths: one file per row)
- **NonUnit.lean**: `theorem row_nonunit (hθ) (hP) (hu : ¬ IsUnit (P.coeff 0)) : BoydIneq θ P`. Replaces BoydAssembly §3.
- **Smyth/** (SmythCore is 607 lines today; split into five files):
  - `Bounds`: first- and second-order Schur bounds;
  - `Regular`;
  - `Irregular`;
  - `Factorisation`: F·G = H, |G(0)|·M = 1;
  - `Row`.
  ```lean
  theorem smyth_core (A : ℤ⟦X⟧) (hA0 : coeff 0 A = 1) (hA : A ≠ 1) (hg : IsSchur g) (hh : IsSchur h)
      (hgh : h = toR A * g) (hc : 0 < coeff 0 g) : (coeff 0 g)^3 + (coeff 0 g)^2 ≤ 1
  theorem smyth (hm : P.Monic) (hu) (hr : ¬Reciprocal P) : mahlerMeasure P + 1 ≤ mahlerMeasure P ^ 3
  theorem row_many_inside (hθ) (hP) (hr) (hu) (h : d ≤ 3 * kIn P) : BoydIneq θ P
  ```
  Replaces: T8/SmythCore, SmythBlaschke (the Schur parts move to `Schur/`), SmythProof, Row.
- **Pisot.lean.** The k = 1 row from one hypothesis.
  - Preferred: T8's `DPTree`, a P-free statement about integer series in Schur form, checkable by a finite tree.
  - Alternative: T9's `DufresnoyPisot θ`.
  ```lean
  theorem row_one_inside (hθ) (hDP : DPTree) (hP) (hr) (hu) (hk : kIn P = 1) (hd : 9 ≤ d) : BoydIneq θ P
  ```
  Replaces: T9/PisotK1, T8/DPGlue.
- **Reciprocal.lean.** Kronecker + Theorem T ⟹ row. The cited statements are labelled at the end of the file. The proved fragments (T9/DimitrovCongr) go to `Rows/ReciprocalPieces.lean`, off the main path.

  Replaces: T9/RecipT, Kronecker, DimitrovCongr.
- **Search/**:
  - `Newton`: Newton's identities;
  - `Normalise`: ±P(±x), so that a₁ ≥ 0 and a_d = ±1;
  - `Prune`: ¬Boyd ⟹ roots in a disc ⟹ `IntPrune` (via `Schur/Toeplitz`);
  - `Classify`: tags ⟹ cyclotomic or family member, and the family has |β|^d = θ^{3/2};
  - `Row`.
  ```lean
  def SearchComplete (d : ℕ) (ρ : ℝ) (L : List (List ℤ)) : Prop
  theorem row_small_degree (hθ) (hS : ∀ d ∈ Finset.Icc 1 31, SearchCertificate d) (hP) (hd : d ≤ 31) : BoydIneq θ P
  ```
  Replaces: T5/Newton, SearchCert (506 lines, split), Rho; T2/SearchStart (D3); BoydAssembly §6. T5/Enum* move to `Appendix/Kernel/Instances` (optional kernel enumeration for d ≤ 6).
- **CertRow/**:
  - `Region`: ¬Boyd ⟹ 0 < x ≤ L0(1 − k/d) and d·log house < L0.
  - `Cell`: `cell_contradiction`.
  - `Row`: the row from P-free inputs. This is the only maths file that uses Appendix predicates.
  ```lean
  theorem cell_contradiction (hm1 : 1 ≤ m) (hsig) (hS : Sm = Im + Om) (hSm : m ≤ sig*Sm) (hsh : Real.sinh x ≤ sh)
      (hB : sig*Om ≤ B) (hS0 : |Sm| ≤ 4*m*Real.sinh x) (hmode : Mode m x sh B Sm Im sig) : False
  theorem row_certificate (hθ) (hk : k ∈ ({2,3,4,5} : Finset ℕ)) (H : TrustedInputs θ) (hP) (hu) (hr)
      (hkP : kIn P = k) (hd : dmin k ≤ d) : BoydIneq θ P
  ```
  Replaces:
  - Chain.lean §B, E–H (`cell_of_point`, `Mode`, `cell_contradiction`, `Config`, `chain`);
  - BoydAssembly §4–5 (`ReductionData`, `sigOf`, `Stage`, `StageNumerics`, `CellsValid`, `boyd_of_stage`, `FRowInputs`, `boyd_of_FRow`);
  - T2/Adaptive `boyd_of_astage`, `AFRowInputs`;
  - T10/K2Glue, FRowG, Rows, RowsA, RowsS, RowsQ, Chains;
  - T2/SchurInterface (row glue), Choosers;
  - T3/Row5, DatumBB, Wire45;
  - T7/Wire3.
- **MainTheorem.lean**: the case split of §1, about 40 lines, with one theorem per row.
  ```lean
  theorem boyd_on_proved_rows {θ : ℝ} (hθ : θ^3 = θ+1) (H : TrustedInputs θ) {P : ℤ[X]}
      (hP : Admissible P) (hrow : ProvedRow P) : BoydIneq θ P
  ```

### 2.7 `Appendix/` (bookkeeping: computation, data, kernel checks)
- **Grid.lean.** `StageSpec`, `CellQ`, `SplitTree`, `progCells`, and the cover theorem. One stage type for every k (§4.8).
  ```lean
  def progCells (k : ℕ) (sp : StageSpec) (T : ℕ → ℕ → SplitTree) : List CellQ
  theorem progCells_cover (hwf : sp.wfB k = true) :
    ∀ s x : ℝ, sp.slo ≤ s → s ≤ sp.shi → 0 < x → x ≤ L0*(1-k*s) → ∃ c ∈ progCells k sp T, c.contains s x
  ```
  Replaces: Chain `sCell`, `xCell`, `xTop`, `cover_index`, `cell_of_point`; T2/Adaptive (grid part), StageData (types), Numerics `shCode`, `padSh`; T10 `PStage` (a 6-tuple: delete).
- **Accept.lean.** One computable acceptance predicate for **all** k; k = 2 is not special (§4.4).
  ```lean
  def cellBQ (certs : List CertRaw) (k : ℕ) (c : CellQ) (n : ℕ) (sg : ℤ) : ℚ
  def remCode (m : ℕ) (sg : ℤ) (c : CellQ) (Bmax : ℕ → ℚ) : ℚ
  def CellAccept (k : ℕ) (certs : List CertRaw) (c : CellQ) : Prop    -- skip ∨ ∀ m ∈ [1,k], ∀ sg, direct ∨ bb
  theorem cellAccept_mode (h : CellAccept k certs c) (hB : …) : ∀ m ≤ k, ∀ sig, Mode m x sh (cellBQ … m sig) Sm Im sig
  ```
  Replaces: T10 `K2Accept`, `K2AcceptF`, `acceptF_imp`; T7/Region3, Region3Std, Tasks3 (definitions); T3 `eplus`, `qrem` (definitions).
- **Centres.lean.** One table of the explicit C_1..C_5 (`schur_poly.py`), with `centre_eq_table : n ≤ 5 → centre n γ = Cn …`. It is used only by the box checker.

  Replaces (D11): BoydF345/SchurAlgebra3, 4, 5; BoydF345A/SchurAlgebra3, 5, Sch5Defs, Sch5*; T3/SchurAlgebra5, Sch5Data, Sch5Log, Sch5Cheb, Sch5F1, Sch5Fin1..5; T2 `Cen1..4`, T3 `Cen5`, T10 `CenAll5`, T2 `CenAll`. T1/ExC45 (Horner forms) moves to Kernel/BoxCheck.
- **RemBound.lean.** `RemBound3/4/5` (closed statements proved by the box checker) and their wiring into `Mode.bb`.

  Replaces: T7/Rem3 (statement), T3/RemBound45, Wire45, T7/Wire3, T3/DatumBB.
- **Inputs.lean.** `TrustedInputs θ` (§4.5). Every program field is P-free and its docstring names the program, the command and the log line.
  ```lean
  structure TrustedInputs (θ : ℝ) where
    reciprocal : TheoremT              -- cited: BOYD-RECIP3 (Haliste, Robinson, Dimitrov); project theorem, AI-refereed
    pisot      : DPTree                -- Dufresnoy–Pisot 1955 in Schur form (or DufresnoyPisot θ)
    search     : ∀ d ∈ Finset.Icc 1 31, ∃ cert, CertOK d cert = true ∧ SearchComplete d (ρ d) (cert.map Prod.fst)
    trees      : ℕ → StageSpec → ℕ → ℕ → SplitTree    -- program data; unlogged for k3 d32–34, k4 d49–53 (C5)
    certsValid : ∀ k ∈ [2,3,4,5], ∀ sp ∈ specs k, ∀ C ∈ certs k sp, C.isStd → CertValid L0 C.toData   -- Arb (fverify); T6 kernel
    accepted   : ∀ k ∈ [2,3,4,5], ∀ sp ∈ specs k, ∀ c ∈ progCells k sp (trees k sp), CellAccept k (certs k sp) c   -- region.log; T7 kernel
    annulus    : AnnulusStages         -- k = 4, d 44–48 only (fc_region.py + fc_NOTE, unrefereed)
  ```
- **Data/** (generated; each header names the generator and says "transcription, no arithmetic"):
  - `Stages`: from T2/StageData;
  - `SearchRadii`: from T5 `pTab`;
  - `CertsK2..K5`: from T2/CertFormat and CertData*.
- **Kernel/**: verified computation, moved mostly as-is, renamed, and split under 300 lines.
  - `Interval` (one library, D17), `Trig`, `Log`.
  - `CircleCheck`: T6/CellCheck and CellSound, giving (C0)–(C2) ⟹ `CertValid`.
  - `BoxCheck`: T7/Itv, Slope, SinhCosh and the Rem3 checker, giving `RemBound_m`.
  - `Instances/`: T6/CertK2D22*, T7/Inst3, K3S10, Acc3, Gen3*, T5/EnumRun*.

### 2.8 `CrossCheck/` (the only place that imports working code)
One file per rewriter task (§5), plus:
```lean
theorem statement_defs_agree : BoydClean.BoydIneq = BoydAssembly.BoydIneq ∧ BoydClean.ProvedRow = BoydAssembly.ProvedRow ∧ …
theorem clean_inputs_give_working (H : BoydClean.TrustedInputs θ) : BoydAssembly2.RowInputs2 θ
```
**Direction.** The clean inputs are P-free program claims. As hypotheses they are stronger than the working, P-guarded fields. So the faithful cross-check is: clean inputs ⟹ working inputs, together with the same conclusion. A rewriter who keeps a P-guarded field must prove the converse for that field, or flag it.

---

## 3. Duplicates to merge

| # | What | Versions | Keep | Why |
|---|---|---|---|---|
| D1 | Schur algorithm / parameters | T1/SchurCohn+SchurChain+SchurTrunc (not used by the assembly); T3/Blaschke1–3 (used via T4); T8/DPSchur (on contractions, with rigidity); T2 `SchurTrunc` (truncated data) | **T8/DPSchur's** algorithm on `IsSchur` series; **T3/Blaschke1–3** for finite Blaschke products; **T1's** `gam_eq_of_dvd` statement for sharing | T8's version is analysis-free, works for any Schur-class series and gives rigidity, which Smyth, Dufresnoy–Pisot and the new index bound need. T3's is wired in, with short proofs of "degree drops, \|γ\| < 1, terminal ±1". T1's `X^N ∣ g − g' → γ_j = γ'_j` is the cleanest sharing statement. `SchurTrunc` leaves the maths. |
| D2 | Circle root count / winding | T1/CircleRoots (293, Mathlib only) + IndexBound; T4/Winding (223) + Index (181) | **neither if §4.3 works**, else **T1** | T1's is self-contained and the clearer statement. T4's is the one currently wired. |
| D3 | Search radii and start-up check | T2/SearchStart (`searchP`, `checkRho`, `rhoD`); T5/Rho (`pTab`, `rhoOK`, `rhoTab`) | **T5** | Used by the assembly; sharpness is checked (p_31 + 2 is rejected). |
| D4 | Shared parameters | T1 `gam_eq_of_dvd`, `toTrunc_share`; T3/SchurShare; T4/Chains `share`, `coeff_agree` | **T1 statement**, on series | One line, no truncated data. |
| D5 | Chain negation / I-replacement | T3/Blaschke4 `negTrunc`, `truncWithI`; T4/Chains `neg`, `withI` | **neither** | Bookkeeping for `SchurTrunc`. With series, the sign is `blaschke p (−σ)` and I is `logCoeff`. |
| D6 | Truncation contraction | T3/Contr `Contr c n`; T8 `ContrR`; T8 `ContrC` | **T8**, renamed `IsSchur` / `IsSchurC` | `Contr c n` is `ContrR` at one level; `coeff_bound` restates on `IsSchur`. |
| D7 | Layer identity (a − γb)² − (b − γa)² = (1 − γ²)(a² − b²) | T3 `contr_mobius`; T8 `contr_mob`; T8 `tele_identity` (complex) | one `layer_identity` (+ complex twin) | It is the single algebraic fact of the Schur chapter. |
| D8 | Stage → contradiction glue | BoydAssembly `boyd_of_stage`; T2 `boyd_of_astage`; T10 `boyd_of_K2stage`, `boyd_of_FRowG` | **T2 `boyd_of_astage`** | Most general (any cover); the uniform grid is `SplitTree.leaf`. |
| D9 | Row-input structures | `FRowInputs`, `FRowGInputs`, `AFRowInputs`, `FRowRest`, `AFRowRest`, `K2RowInputs`, `K2Rest`, `K2ARest`, `CellsK`, `CellsK2`, `CellsKQ`, `CellsK2Q` (12) | **one** `TrustedInputs` + `row_certificate` | They are historical layers of partial discharge. |
| D10 | Reduction-data structures | `ReductionData` (22 fields), `SchurReductionData`, `SchurHyp`, `SchurChains`, `SchurChooser`, `K2Chooser`, `chooserRD`, `chooserRD5`, `toRD`, `toRD4`, `toRD5`, `datum`, `CenAll`, `CenAll5` | **none**; definitions from P (§4.1) | Every field is now a theorem about canonical quantities of P. |
| D11 | Explicit centres C_n | BoydF345/SchurAlgebra3, 4, 5; BoydF345A/SchurAlgebra3, 5, Sch5Defs; T3/Sch5*; T2 `Cen2..4`; T3 `Cen5`; T1/ExC45 | **one table** (polynomials of BoydF345A/Sch5Defs, the verbatim copy of `schur_poly.py`), proved by T3's fast method; ExC45 → Kernel | C2 and C3 are currently defined in at least four files, in 5-, 6- and 7-argument variants. T3's route checks in seconds; the old route timed out. |
| D12 | \|F(re^{iθ})\| increasing in r ≥ 1 | T4 `norm_factor_mono`, `norm_eval_mono`; T6 `norm_Fc_mono` | **T4** | General (any F with roots on the circle). |
| D13 | `rts` | BoydAssembly; T4/Series | one, in `Statement` | Defeq but not syntactically equal; caused `rw` failures (T4 lessons). |
| D14 | Reversal of ∏(X − β), `aeval_reflect`, `reverse_reverse` | T8/SmythProof; T4/Series; T1; T3; T9 | `Basic/Reverse` | |
| D15 | Schur–Cohn \|p*(z)\| ≤ \|p(z)\| | T1 `blaschke_le`; T3 `norm_reflect_le` | **T3** | Also used by T4/ConfineA. |
| D16 | sinh bounds | BoydF345A/Elementary; T2 `sinhUpQ`; T7 `shcUpQ`, SinhCosh; T4 `sinh_div_mono` | one real fact each (Basic) + one rational code each (Accept) + one interval enclosure (Kernel) | |
| D17 | Verified interval arithmetic | T6/FixedPoint (Nat pairs, 2⁻⁵⁰); T7/Itv (Int mantissa, 2⁻⁴⁰) | **T6's representation**, with T7's `Slope` evaluator on top | T7's own lesson: kernel Nat arithmetic is fastest. If the port is costly, keep both under Kernel/ and justify it in the header. |
| D18, D19 | `qco`, `ivt_count` | T1 and T4 each | gone with §4.3 (fallback: T1) | |
| D20 | Certificate types | Chain `Cert`; T4 `CertData`; T2 `CertRaw` | `CertRaw` (data) + `CertData` (maths) + one `CertRaw.toData` | `Cert` is subsumed. |
| D21 | k = 1 hypothesis | T9 `DufresnoyPisot θ` (list of 5 polynomials); T8 `DPTree` (finite Schur tree, d ≥ 9) | **T8 `DPTree`** if it lands, else T9 | P-free, finite, in the paper's Schur language. Keep T9's list as a remark. |
| D22 | x > 0 | BoydAssembly `xOut_pos`; T3 `xOut_pos_of` | `Basic/Roots.logMahler_pos` | |
| D23 | Two m = 3 centre modules | BoydF345/SchurAlgebra3 and BoydF345A/SchurAlgebra3, both imported by BoydAssembly | one (D11) | |

---

## 4. Unintuitive or over-complicated places, with simpler routes

### 4.1 The datum/chooser stack → canonical quantities of P (largest win; decomplection)
**Now.**
- `ReductionData` is a 22-field hypothesis bag, left over from the time when nothing was proved.
- Each later discharge wrapped it once more: `SchurReductionData` → `SchurChains` → `SchurChooser` → `chooserRD`/`chooserRD5` → `datum k hk P hP hu hr hkP`.
- Audit bug B1 came straight from this: a `Classical.choice` field not tied to P. `datum_O`/`datum_I` exist only to show the wrapping kept the tie.

**Proposed.** There is no data structure.
- `S P n`, `I P n`, `O P n`, `firstIndex P`, `γ P j := schurParam (cIn P) j`, `γ' P j := schurParam (cOut P) j` are definitions.
- All the facts are theorems (`Reduction/*`).
- `sigOf R` becomes `Int.sign (S P m)`.
- B1 becomes impossible by construction.

### 4.2 The affine formula: one proof for every m; explicit centres only for computation
**Now.** The formula is proved separately for m = 1..4 (T2, with BoydF345 generated algebra) and m = 5 (T3, eleven generated files). The explicit polynomial C_m sits inside the statement (`AffineFormula N Cn`).

**Proposed.** Induction on the number of layers, with the centre defined as "the value at γ_m = 0".
1. *Taylor coefficient.*
   - c = (γ_0 + z f_1)/(1 + γ_0 z f_1) = γ_0 + (1 − γ_0²)·z f_1·(1 + γ_0 z f_1)^{−1}.
   - So [z^m] c = (1 − γ_0²)·[z^{m−1}] f_1 + (terms in [z^{<m−1}] f_1).
   - By induction, [z^{m−1}] f_1 = centre + ∏_{1≤j<m}(1 − γ_j²)·γ_m, and the lower coefficients of f_1 depend only on γ_1..γ_{m−1}.
   - This is `coeff_affine`, the classical Schur parametrisation: c_m ranges over a disc of radius ∏(1 − γ_j²).
2. *Log-coefficient.*
   - ℓ_m = m·c_m/c_0 + (a polynomial in c_1..c_{m−1}, c_0^{−1}).
   - So ℓ_m is affine in γ_m, with slope m·(1 − γ_0²)/γ_0·∏_{1≤j<m}(1 − γ_j²).
   - With γ_0 = e^{−x}, (1 − γ_0²)/γ_0 = 2 sinh x.

Consequences:
- Every generated file leaves the mathematics.
- Lemma S0 holds for all m; the paper should not need "m ≤ 5" there.
- The explicit C_n (n ≤ 5) are still needed by the box checker, so they move to `Appendix/Centres` with `centre n γ = Cn`. That identity follows from the general law plus the existing explicit formulas on `fromLayers γ`, which realises every γ with \|γ_j\| < 1.

Risk: the induction needs the inverse step to commute with truncation. That is power-series algebra already present in T1 `iter_identity` and T8 `sstep_rel`. Estimate: 150–250 lines, against about 1500 lines of generated algebra.

### 4.3 The index bound via "a degree-n all-pass filter has exactly n layers" (scattering; shortens the Lean)
**Now.** About 700 lines in 4–5 files: the algebraic `index_lemma` (symmetry of q = εP − P*) plus a count of the roots of εP = P* on the circle (continuous argument + IVT: T1/CircleRoots or T4/Winding + Index).

**Proposed.** Let r = min(k, d − k) and suppose m > r.
1. γ_0..γ_r are shared, since c_in ≡ c_out mod z^m (`schurParam_eq_of_dvd`). WLOG r = k ≤ d − k.
2. c_in is a degree-k Blaschke product, so \|γ_k(c_in)\| = 1 (`blaschke_param_top`).
3. If k < d − k: \|γ_k(c_out)\| < 1 (`blaschke_param_lt`), which contradicts the sharing.
4. If k = d − k: both chains reach a unimodular parameter with equal layers, so c_in = c_out (`eq_of_params_eq`, via `rigid`). Then f = 1 and P is reciprocal (`fser_eq_one_iff`), a contradiction.
5. k = 0 (constant c_in, \|γ_0\| = 1) is excluded by x > 0.

All the ingredients exist: T3 `gam_chain_top`, `abs_gam_chain_lt`; T8 `rigid`; T1 `gam_eq_of_dvd`; T4 `recip_of_fser_eq_one`. Estimate: 80–120 lines.

Physical picture: two layered media that agree in their first m layers. A medium of degree n has n layers, the last one totally reflecting.

### 4.4 k = 2 is not a special row
**Now.** k = 2 has its own path: `K2Accept`, `K2AcceptF`, `K2Stage`, `K2Schur`, `K2Chooser`, `K2Rest`, `K2ARest`, `CellsK2`, `CellsK2Q`, `mode_k2`, `datum_k2schur`, and the fields `accepted` + `obound`. Rows k ≥ 3 use `cells` instead.

**Proposed.** One predicate `CellAccept k certs c`: skip, or for every m ≤ k and every sign, a direct test with `remCode m sig` or a box certificate. The remainder table:

| m, sign | remCode |
|---|---|
| m = 1 | 0 |
| m = 2, sign +1 | 0 |
| m = 2, sign −1 | x2/2·Bmax1² |
| m ≥ 3 | `qrem Bmax m` |

The programs' k = 2 test (`K2Accept`) is `CellAccept 2` with this table. This is one decidable equivalence to prove, in Appendix/Accept. Rewriters must check by reading pipe.py that k ≥ 3 uses the same m ≤ 2 remainders.

### 4.5 Hypotheses must not mention the unknown P (trusted-computation interface)
**Now.**
- `RowInputs2.F2..F5` quantify over all P, guarded by `¬ BoydIneq θ P`, and ask e.g. `sg * (datum …).O n ≤ B c n sg`.
- The audit had to argue in prose that these are dischargeable by programs (§3 correction, §18).
- A reader cannot see from the types what is maths and what is computation.

**Proposed.** `TrustedInputs` contains only:
- cited theorems;
- claims about integers, rationals and certificates (`SearchComplete`, `CertValid L0 C`, `CellAccept`, `RemBound_m`).

The per-P facts become theorems:
- `cellB_sound` (cert_lemma + trivial_bound + Corner) replaces `obound`;
- `cellAccept_mode` + `Reduction/Remainder` replace `cells`.

Every input is then dischargeable field by field by a kernel check (T6 → `CertValid`, T7 → `RemBound_m`). Cost: `CertRaw.toData` (F = ∏ Φ_q^{N·c_q}, N a common denominator) and `cellBQ` soundness; T7's NEXT (a) and T4/OBound do most of it.

### 4.6 Lemma S0 as "difference of two reflection coefficients"; skip mode is a global bound
**Now.** `lemma_S0` takes 13 arguments about an abstract configuration.

**Proposed.**
- `S_eq_layer_difference` is the main statement, and `lemma_S0` is a two-line corollary.
- The skip test 4·sh < 1 then reflects a theorem about P: L1 + S0 give sinh x ≥ 1/4, i.e. **M(P) ≥ (1 + √17)/4 ≈ 1.2808 for every non-reciprocal unit**.
- This is a one-layer Smyth-type bound: it reaches about 97 % of Smyth's θ. It makes a good paper remark, and in Lean it makes the skip cells vacuous.
- Keep the program's skip test anyway, for faithfulness to the logs.

### 4.7 Quantisation over ℤ, not ℚ
**Now.** `ReductionData.S : ℕ → ℚ`, `hrec` over ℚ, and `abs_first_nonzero_ge` over ℚ. T4 casts its integers into ℚ to fit.

**Proposed.** S_n ∈ ℤ by construction. The recursion at n = m, with S_{<m} = 0 and a_0 = 1, gives S_m = m·a_m, with a_m ≠ 0. Three lines.

### 4.8 One stage type, one cell type
**Now.** `Stage` (index-based, one bound per cell), `StageG`, `K2Stage`, `AStage`, `PStage` (a 6-tuple abbrev) and `StageSpec`.

**Proposed.** `StageSpec` + `progCells : List CellQ` + `progCells_cover`, and `sOf P := 1/d`. The expression `1 / (P.natDegree : ℝ)` appears about 40 times today.

### 4.9 The certificate lemma as weak duality (variational intuition; readability, not length)
The picture:
- F is a positive charge μ = Σ c_q·(uniform measure on the primitive q-th roots of unity), with potential log|F|.
- Integrality: the energy of P's roots in this field is ≥ 0 (resultant).
- Analysis: on each root's circle, the potential is bounded affinely in the root's statistics (maximum principle).
- Summation: O_n is bounded (weak LP duality). The best certificate is the dual optimum, a "ground-state" charge.

This does not shorten the Lean (`cert_sum` is already one lemma). It does make the statement readable, so `CertLemma` should visibly be three named steps: MaxPrinciple + Resultant ⟹ WeakDuality. Use the variational words in docstrings and in the paper only.

### 4.10 Analogies tested and dropped
- **Pull-back z ↦ z^m as a covering map / symmetry sectors.** No step uses a pull-back; m is just the first non-zero log-coefficient. Dropped.
- **Smyth's contraction as norm-preserving evolution.** True (Blaschke factors are H² isometries), but the Lean already proves exactly this by telescoping. One sentence in the paper.
- **Langlands, functoriality, local–global.** No base change occurs. The only "local–global" element is the resultant (a global integer controlling local values), already named in §4.9. Dropped.

### 4.11 Smaller items
- Use `sig : ℤ` with sig ∈ {1, −1} everywhere (today: ℝ in Chain and ReductionData, ℤ in RemBound).
- Delete `Config` (Chain.lean). `cell_contradiction` takes the five inequalities directly.
- Files over 300 lines, to split by idea (generated data exempt): T8/SmythCore 607, T5/SearchCert 506, T4/CertLemma 473, T9/RecipT 456, T6/CellSound 449, T5/Enum 422, T4/Series 413, T6/FixedPoint 402, T4/InOut 401, T9/PisotK1 379, T4/ConfineP 378, T7/Rem3 370.
- Concern C8 (annulus certificates inside `cellBQ`) disappears by construction: `cellB_sound` filters `isStd`, and the annulus stages have their own input.
- Concern C5 (unlogged split trees) stays honest: `trees` is an explicit data field with a docstring naming the stages without logs.

---

## 5. Work split: five rewriter tasks, in build order

Build order: **R1 → R2 → (R3 ∥ R4) → R5.**
- R4 needs only R1 and R2's `Statement` + `Basic/`.
- R2 must deliver those first, within its first hour.
- Each task owns its folders exclusively, reports in `phase2/REWRITER-<n>.md`, and puts its cross-checks in `BoydClean/CrossCheck/R<n>.lean`.

### R1. The Schur chapter (maths, Mathlib only)
- **Owns:** `Schur/*`, `Basic/Reverse`.
- **Replaces:** T1/SchurCohn, SchurChain, SchurTrunc; T3/Blaschke1–4, Contr, SchurShare; T4/Chains; T8/DPSchur and the Schur parts of SmythCore and SmythBlaschke; T2/SchurInterface (maths); BoydEngine/Toeplitz.
- **New proof:** `coeff_affine`, `logCoeff_affine` for all m (§4.2).
- **Cross-checks:**
  ```lean
  theorem xc_isSchur : BoydClean.IsSchur g ↔ BoydTeam.T8.ContrR g                          -- Iff.rfl
  theorem xc_param   : BoydClean.schurParam g j = BoydTeam.T8.schurPar g j
  theorem xc_blaschke (hu : BoydTeam.T3.Blaschke.RootsIn u) (hj : j ≤ u.natDegree) :
    BoydClean.schurParam (BoydClean.blaschke u 1) j = BoydTeam.T3.Blaschke.gam (BoydTeam.T3.Blaschke.chain u j)
  theorem xc_affine (hN : N ≤ 5) : the clean law on `fromLayers D.γ` gives BoydTeam.T2.AffineFormula N (Cen_N)
  theorem xc_toeplitz : the statement of BoydClean.toeplitz_psd = that of BoydEngine.Toeplitz.toeplitz_psd
  ```

### R2. The configuration of P (maths)
- **Owns:** `Statement`, `Basic/Theta`, `Basic/Roots`, `Arith/LogSeries`, `Arith/Splitting`, `Reduction/*`.
- **Replaces:** BoydAssembly §0–4; BoydF345/Logic; BoydF345A/S0Index; T1/NoUnimodular, CircleRoots, IndexBound; T4/Series, Reduction, InOut, Index, Winding, SchurOfP; T3/Crude, CrudeMode, DatumCrude, DatumAffine; T2/Choosers; T10/Chains and the chooser part of T10/Rows.
- **New proof:** the index bound by layers (§4.3; fallback T1/CircleRoots).
- **Cross-checks:**
  ```lean
  theorem xc_defs : BoydClean.kIn = BoydAssembly.kIn ∧ BoydClean.logMahler = BoydAssembly.xOut ∧
                    BoydClean.I = BoydTeam.T4.Iin ∧ BoydClean.O = BoydTeam.T4.Oout
  theorem xc_firstIndex : BoydClean.firstIndex P hm hu hr = BoydTeam.T4.mIdx P hm hu hr
  def xc_schurHyp (hP hu hr) : BoydTeam.T4.SchurHyp P (BoydTeam.T4.mIdx P hP.monic hu hr)   -- built from clean theorems
     -- so T4.toReductionData recovers the working BoydAssembly.ReductionData with I = Iin, O = Oout
  theorem xc_index : BoydClean.index_bound hP hu hr  -- same Prop as BoydTeam.T4.index_bound' hP hu hr
  ```

### R3. Certificate lemma and cell bound (maths + kernel side of certificates)
- **Owns:** `Arith/Resultant` (R2 imports it), `Certificate/*`, `Appendix/Kernel/{Interval,Trig,Log,CircleCheck}`, T6 instances.
- **Replaces:** BoydF345A/StripMax, CertOutside, CertInside; T4/CertLemma, OBound, ConfineA, ConfineP, ConfineMode; Chain.lean §A, D; T6/*; T7/Region3 and Region3Std (soundness).
- **Cross-checks:**
  ```lean
  theorem xc_certValid : BoydClean.CertValid L0 C ↔ BoydTeam.T4.CertValid L0 C
  example : <type of BoydClean.cert_lemma> := BoydTeam.T4.cert_lemma          -- same statement
  theorem xc_cellB : BoydClean.cellB_sound … gives the conclusion of BoydF345Chain.cellB_sound on the same cell
  example : <type of BoydClean.confined_certBound> := BoydTeam.T4.confined_certBound
  theorem xc_k2d22 : BoydClean.CertValid L0 (certsK2 stage 22–24, entry 1).toData      -- one certificate end to end
  ```

### R4. The other rows (maths)
- **Owns:** `Rows/NonUnit`, `Rows/Smyth/*`, `Rows/Pisot`, `Rows/Reciprocal*`, `Rows/Search/*`, `Appendix/Data/SearchRadii`, search kernel instances.
- **Replaces:** T8/SmythCore, SmythBlaschke, SmythProof, Row, DPGlue; T9/*; T5/*; T2/SearchStart; BoydAssembly §3, §6.
- **Cross-checks:**
  ```lean
  example : <type of BoydClean.row_nonunit hθ> := BoydAssembly.boyd_of_not_unit hθ
  example : <type of BoydClean.row_many_inside hθ> := BoydTeam.T8.thmA_proved hθ
  theorem xc_k1 : BoydTeam.T9.DufresnoyPisot θ → (conclusion of BoydClean.row_one_inside)   -- if T9's form is kept; else DPTree is T8's def
  example : <type of BoydClean.row_reciprocal hθ HT> := BoydTeam.T9.thmT_input' hθ HT
  theorem xc_search : BoydClean search input ↔ the `search` field of BoydAssembly2.RowInputs2
  ```

### R5. Certificate rows, appendix and assembly (bookkeeping + the main theorem)
- **Owns:** `Rows/CertRow/*`; `Appendix/{Grid,Accept,Centres,RemBound,Inputs}`; `Appendix/Data/{Stages,CertsK2..K5}`; `Appendix/Kernel/BoxCheck` and the T7 instances; `MainTheorem`; `CrossCheck.lean`.
- **Replaces:**
  - BoydAssembly §5, §7; BoydF345Chain/Chain §B, C, E–H;
  - BoydF345/SchurAlgebra3–5; BoydF345A/SchurAlgebra3, 5, Sch5*;
  - BoydEngine/Engine, MeanValue (delete if unused after the move; check imports);
  - T2/Adaptive, StageData, Numerics, CertFormat, CertData*, Affine4;
  - T3/Affine5, Sch5*, SchurAlgebra5, RemBound45, Wire45, DatumBB, Row5;
  - T7/*; T1/ExC45; T10/*; BoydAssembly2.
- **New proofs:** `cellAccept_mode` (§4.4); the decidable equivalence `K2Accept ↔ CellAccept 2`; `clean_inputs_give_working`.
- **Cross-checks:**
  ```lean
  theorem xc_k2accept : BoydTeam.T10.K2Accept sh x2 B ↔ (CellAccept for k = 2 with the same B, sh)
  theorem xc_grid : ∀ c, c ∈ BoydClean.progCells k sp T ↔ BoydTeam.T2.progMem k sp.slo sp.shi sp.ns sp.nx T c
  theorem xc_centres : ∀ n ≤ 5, BoydClean.centre n γ = BoydF345A.Sch5Defs.C_n (sinh x) (cosh x) γ1 … 0   (γ_0 = e^{-x})
  theorem clean_inputs_give_working (H : BoydClean.TrustedInputs θ) : BoydAssembly2.RowInputs2 θ
  theorem final_xc : BoydClean.boyd_on_proved_rows hθ H hP hrow and BoydAssembly2.boyd_on_proved_rows2 hθ (clean_inputs_give_working H) hP hrow prove the same Prop
  ```

**Coordination rules** (in addition to PHASE2-BRIEF):
- Claim each file in your REWRITER report before creating it.
- No clean file imports `BoydTeam.*`, `BoydAssembly*`, `BoydF345*` or `BoydEngine.*`, except `CrossCheck/`. Copying a working proof and cleaning it is expected; importing is not.
- Generated data: copy the generators (T2_gen, T3_gen) to `lean-team/phase2/gen/`. Transcription only; never re-run any number crunching.

---

## 6. Grading checklist specific to this project

Score each module 0–5 on the six rubric axes of PHASE2-BRIEF, and tick these items. A module with an unticked **[hard]** item cannot get ≥ 4 on Faithfulness or Decomplection.

**Statement and faithfulness**
1. **[hard]** `CrossCheck/R<n>.lean` builds, and each cross-check has the direction of §5: the clean statement equals or implies the working one; for inputs, clean ⟹ working.
2. **[hard]** `#print axioms` gives [propext, Classical.choice, Quot.sound] for every top theorem. A grep finds no `sorry`, `admit`, `axiom` or `native_decide`.
3. **[hard]** `BoydIneq`, `Admissible`, `Reciprocal`, `kIn`, `ProvedRow` are `rfl`-equal to BoydAssembly's. "k counts roots **inside**" is stated once (in `Statement`), with the remark that BOYD-REDUCTION.md counts outside roots.
4. **[hard]** Every field of `TrustedInputs` is one of:
   - a cited theorem (docstring: author, year, and how it was read, e.g. second hand);
   - a P-free program claim (docstring: program file, command, log line, and the kernel check that discharges or would discharge it).

   No field has the shape `∀ P : ℤ[X], … ¬ BoydIneq θ P → …` (§4.5). The search's enumeration claim over integer polynomials is allowed, and its docstring must say so.
5. The open concerns are visible in docstrings, not only in reports:
   - C2: Theorem T is a project theorem.
   - C5: unlogged split trees for k3 d 32–34 and k4 d 49–53.
   - C6/C8: k4 d 44–48 rests on fc_NOTE and on Arb in `annulus_ok`.
   - C4/C7: search certificates not yet generated; mtime-only evidence for 7 stages.

**Decomplection**
6. **[hard]** Maths folders (`Basic`, `Schur`, `Arith`, `Reduction`, `Certificate`, `Rows` except `Rows/CertRow/Row.lean`) import nothing from `Appendix/`. Check with grep on the import lines.
7. **[hard]** No hypothesis bag: no structure in a maths folder carries `Prop` fields that could be theorems about P. `ReductionData`, `SchurChains`, `datum` and `chooser` must not come back under any name.
8. D1–D23 are resolved: exactly one Schur step, one layer identity, one Schur–Cohn inequality, one `rts`, one centres table, one interval library (or two, justified in the header). Grep for `def .*[Ss]tep`, `reflect`, `def C3`.
9. k = 2 uses the same `CellAccept` as k = 3..5, and the equivalence with the programs' k = 2 test is proved.
10. Program constants appear once each: L0, p2, and the grids (nx = 160, ns = 1/3/6; nx = 480 for f3).

**Readability, explainability, naming**
11. Each file is under 300 lines (generated data exempt) and opens with its main statements and a "why it is true" paragraph that a mathematician can read without Lean.
12. Every top-level `def` and `theorem` has a 1–3-sentence plain-language docstring. None says only "helper".
13. Names say the mathematics: `quantisation`, `lemma_S0`, `index_bound`, `schurParam`, `blaschke`, `logCoeff`, `cert_lemma`, `weak_duality`, `cell_contradiction`, `row_*`. None of `T1`–`T10`, `datum`, `aux2`, `Fin3b`, `PStage`, `K2ARest`, `Sch5Fin3` remains.
14. The paper's named lemmas each appear exactly once:

    | Lemma | Theorem name(s) |
    |---|---|
    | L1 | `quantisation` |
    | L2 | `S_eq_I_add_O` |
    | L3 | `layers_shared`, `index_bound` |
    | L4 | `S_eq_layer_difference`, `lemma_S0` |
    | L5 | `cert_lemma` (+ `weak_duality`) |
    | L6 | `rem_*` |
    | Smyth | `smyth` |
    | Search | `toeplitz_psd` |
    | Cell | `cell_contradiction` |
15. Story test: `MainTheorem.lean` is about 60 lines at most and reads like §1 here, one line per row. Each `row_*` proof is at most about 30 lines of glue.
16. The conventions are stated once, in `Reduction/InsideOutside`, and never silently re-chosen: ε = P(0); σ of the Blaschke products; sig = sign S_m; γ_0 = e^{−x} > 0.

**Paper-readiness and computation**
17. `Schur/` reads as a self-contained textbook section with no mention of P. Test: could it go to Mathlib with renaming only?
18. Kernel instances use only `decide +kernel`. Each instance names the certificate or cell it checks and the matching program log line. Leaf boxes are literals (T7, lesson 2).
19. Each generated file names its generator and says "transcription only". The grader spot-checks 3 entries against the JSON, as in AUDIT §19.
20. Each module builds alone from a clean checkout with `LEAN_NUM_THREADS=1 lake build GodelMonodromy.BoydClean.<Module>`. The report gives the command and the wall time.

**Hand checks for graders (brains only, no programs)**
- §4.2, case m = 1: c_1 = (1 − γ_0²)γ_1.
- §4.2, case m = 2: the slope of ℓ_2 is 2(1/γ_0 − γ_0)(1 − γ_1²) = 4S(1 − γ_1²), matching `m2_closed_forms`; the centre is −4SKγ_1² (= C2).
- §4.3: check the case k = d − k (rigidity) and the exclusion of k = 0.
- §4.4: check `remCode` against `spec_region.cell_ok` (k = 2) and `pipe.py` (k ≥ 3), by reading the code.

---

### Change log and open questions
- 23:58 v1: all sections written.
- Open questions for the integrator and the rewriters:
  - (a) Does T8's `DPTree` land (D21)?
  - (b) Does R5 port T7's box checker onto T6's interval type (D17), or keep both?
  - (c) Does pipe.py use the same m ≤ 2 remainders for k ≥ 3 as for k = 2 (§4.4)? Answer by reading the code.
- Next update: re-read STATUS.md and the T6, T7 and T8 reports, and add their new files to the "replaces" lists.
