/-
Lean agent B (AI-written, 12 Dec 2026, unrefereed).  The pruning lemma of the rigorous search
(`boyd-cowork/explore/BOYD-SEARCH-RIGOR.md` §2, `rigor_code/rigor_search.js`).

Setting.  Roots z₁ … z_d (complex), a scale ρ > 0, and the sequence
    c k = Re (∑ᵣ (ρ zᵣ)^k)          (= s_k ρ^k when the power sums s_k are real, as for integer polynomials).
The search uses the Toeplitz quadratic form  Q_U = ∑_{i,j<m} U_i U_j c_{|i-j|}  (real U).

Proved here (no sorry):
* `toeplitz_psd`      : if every ‖ρ zᵣ‖ ≤ 1, then Q_U ≥ 0 for every real U and every m      (the Lemma of §2);
                         the proof is an explicit sum of squares (an AR(1)/Kac–Murdock–Szegő type identity),
                         Q = ∑ᵣ ( ‖Bᵣ‖² + (1 − ‖ρzᵣ‖²) Kᵣ ),  Kᵣ ≥ 0.
* `tf_cauchy`         : for a PSD Toeplitz form, |x'Ty| ≤ (x'Tx + y'Ty)/2.
* `leaf_test`         : with x = (U, 0), y = (0, reversed U) on length m+1:  x'Tx = y'Ty = Q_U, hence
                         |x'Ty| ≤ Q_U.  This is the test (*) of §2 ("|U₀² c_m + REST_U| ≤ Q_U"); a candidate
                         coefficient violating it cannot come from roots with ‖ρ z‖ ≤ 1.
* `rho_ok`            : the start-up check of rigor_search.js: if y := (1/ρ)^(2d) − 1 satisfies y ≥ 1 and
                         y³ − y − 1 ≥ 0, then every z with ‖z‖^(2d) ≤ θ³ (i.e. ‖z‖ ≤ R_d = θ^(3/(2d))) has ‖ρ z‖ ≤ 1.
Not formalised: Newton's identities (s_k from the coefficients, exact integers in the code), the integer scaling of
(*) by 2^(30 m) (a positive factor), and that the JS code computes exactly x'Ty and Q_U (see LEAN-B.md).
-/
import Mathlib.Analysis.Complex.Basic
import Mathlib.Algebra.BigOperators.Fin
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.NormNum

namespace BoydEngine.Toeplitz

open Complex Finset

/-! ## One root: an explicit sum of squares -/

/-- |i − j| for natural numbers. -/
def nd (i j : ℕ) : ℕ := (i - j) + (j - i)

lemma nd_comm (i j : ℕ) : nd i j = nd j i := by unfold nd; omega

/-- x'Ty = ∑_{i,j<M} x_i y_j c_{|i−j|}. -/
def TF (c : ℕ → ℝ) {M : ℕ} (x y : Fin M → ℝ) : ℝ := ∑ i, ∑ j, x i * y j * c (nd i j)

/-- B w U = U₀ + w U₁ + w² U₂ + …  (Horner form). -/
def Bf (w : ℂ) : (m : ℕ) → (Fin m → ℝ) → ℂ
  | 0, _ => 0
  | m + 1, U => (U 0 : ℂ) + w * Bf w m (Fin.tail U)

/-- K w U = ∑_{k ≥ 1} ‖B w (U_k, U_{k+1}, …)‖²  (≥ 0). -/
def Kf (w : ℂ) : (m : ℕ) → (Fin m → ℝ) → ℝ
  | 0, _ => 0
  | m + 1, U => normSq (Bf w m (Fin.tail U)) + Kf w m (Fin.tail U)

/-- P c V k = ∑_j V_j c (j + k). -/
def Pf (c : ℕ → ℝ) : (m : ℕ) → (Fin m → ℝ) → ℕ → ℝ
  | 0, _, _ => 0
  | m + 1, V, k => V 0 * c k + Pf c m (Fin.tail V) (k + 1)

/-- The Toeplitz form, built from the front: G c U = c₀ U₀² + 2 U₀ ∑_{j≥1} U_j c_j + G c (U₁, …). -/
def Gf (c : ℕ → ℝ) : (m : ℕ) → (Fin m → ℝ) → ℝ
  | 0, _ => 0
  | m + 1, U => c 0 * U 0 ^ 2 + 2 * U 0 * Pf c m (Fin.tail U) 1 + Gf c m (Fin.tail U)

lemma Kf_nonneg (w : ℂ) : ∀ (m : ℕ) (U : Fin m → ℝ), 0 ≤ Kf w m U
  | 0, _ => le_refl _
  | m + 1, U => by simp only [Kf]; exact add_nonneg (normSq_nonneg _) (Kf_nonneg w m _)

lemma Pf_pow (w : ℂ) : ∀ (m : ℕ) (V : Fin m → ℝ) (k : ℕ), Pf (fun n => (w ^ n).re) m V k = (w ^ k * Bf w m V).re
  | 0, _, k => by simp [Pf, Bf]
  | m + 1, V, k => by
    simp only [Pf, Bf, Pf_pow w m _ (k + 1), pow_succ, mul_add, add_re, mul_assoc]
    rw [mul_comm (w ^ k) (V 0 : ℂ)]
    simp

/-- **Sum-of-squares identity**:  G (Re w^·) U = ‖B w U‖² + (1 − ‖w‖²) K w U. -/
lemma Gf_pow (w : ℂ) : ∀ (m : ℕ) (U : Fin m → ℝ),
    Gf (fun n => (w ^ n).re) m U = normSq (Bf w m U) + (1 - normSq w) * Kf w m U
  | 0, _ => by simp [Gf, Bf, Kf]
  | m + 1, U => by
    simp only [Gf, Kf, Bf, Gf_pow w m, Pf_pow w m _ 1, pow_zero, one_re, pow_one]
    have h1 : normSq ((U 0 : ℂ) + w * Bf w m (Fin.tail U))
        = U 0 ^ 2 + 2 * U 0 * (w * Bf w m (Fin.tail U)).re + normSq w * normSq (Bf w m (Fin.tail U)) := by
      rw [normSq_add, normSq_ofReal, normSq_mul]
      simp [mul_re, conj_re, conj_im, ofReal_re, ofReal_im]
      ring
    rw [h1]; ring

lemma Gf_pow_nonneg (w : ℂ) (hw : normSq w ≤ 1) (m : ℕ) (U : Fin m → ℝ) : 0 ≤ Gf (fun n => (w ^ n).re) m U := by
  rw [Gf_pow]
  exact add_nonneg (normSq_nonneg _) (mul_nonneg (by linarith) (Kf_nonneg w m U))

/-! ## Several roots: linearity in c -/

lemma Pf_sum {ι : Type*} (s : Finset ι) (f : ι → ℕ → ℝ) :
    ∀ (m : ℕ) (V : Fin m → ℝ) (k : ℕ), Pf (fun n => ∑ r ∈ s, f r n) m V k = ∑ r ∈ s, Pf (f r) m V k
  | 0, _, k => by simp [Pf]
  | m + 1, V, k => by simp only [Pf, Pf_sum s f m _ (k + 1), mul_sum, sum_add_distrib]

lemma Gf_sum {ι : Type*} (s : Finset ι) (f : ι → ℕ → ℝ) :
    ∀ (m : ℕ) (U : Fin m → ℝ), Gf (fun n => ∑ r ∈ s, f r n) m U = ∑ r ∈ s, Gf (f r) m U
  | 0, _ => by simp [Gf]
  | m + 1, U => by
    simp only [Gf, Gf_sum s f m, Pf_sum s f m _ 1, sum_mul, mul_sum, sum_add_distrib]

/-! ## The Toeplitz form as a double sum -/

lemma Pf_eq_sum (c : ℕ → ℝ) : ∀ (m : ℕ) (V : Fin m → ℝ) (k : ℕ), Pf c m V k = ∑ j : Fin m, V j * c (j + k)
  | 0, _, k => by simp [Pf]
  | m + 1, V, k => by
    rw [Pf, Pf_eq_sum c m _ (k + 1), Fin.sum_univ_succ]
    simp only [Fin.tail, Fin.val_zero, zero_add, Fin.val_succ]
    congr 1; apply sum_congr rfl; intro j _
    rw [show (j : ℕ) + 1 + k = j + (k + 1) by omega]

/-- The recursive form equals the double sum. -/
lemma Gf_eq_TF (c : ℕ → ℝ) : ∀ (m : ℕ) (U : Fin m → ℝ), Gf c m U = TF c U U
  | 0, _ => by simp [Gf, TF]
  | m + 1, U => by
    rw [Gf, Gf_eq_TF c m, Pf_eq_sum c m _ 1]
    simp only [TF, Fin.sum_univ_succ, Fin.tail, Fin.val_zero, Fin.val_succ]
    have hd0 : nd 0 0 = 0 := by simp [nd]
    have hdl : ∀ j : ℕ, nd 0 (j + 1) = j + 1 := by intro j; unfold nd; omega
    have hdr : ∀ i : ℕ, nd (i + 1) 0 = i + 1 := by intro i; unfold nd; omega
    have hdd : ∀ i j : ℕ, nd (i + 1) (j + 1) = nd i j := by intro i j; unfold nd; omega
    simp only [hd0, hdl, hdr, hdd, sum_add_distrib]
    have e1 : (∑ j : Fin m, U 0 * U j.succ * c (↑j + 1)) = U 0 * ∑ j : Fin m, U j.succ * c (↑j + 1) := by
      rw [mul_sum]; apply sum_congr rfl; intro j _; ring
    have e2 : (∑ j : Fin m, U j.succ * U 0 * c (↑j + 1)) = U 0 * ∑ j : Fin m, U j.succ * c (↑j + 1) := by
      rw [mul_sum]; apply sum_congr rfl; intro j _; ring
    rw [e1, e2]; ring

/-! ## The search lemma -/

/-- **Toeplitz PSD (BOYD-SEARCH-RIGOR §2, Lemma).**  If ‖ρ zᵣ‖ ≤ 1 for every root, then for
c k = Re ∑ᵣ (ρ zᵣ)^k the form ∑_{i,j<M} x_i x_j c_{|i−j|} is ≥ 0 for every real vector x. -/
theorem toeplitz_psd {ι : Type*} (s : Finset ι) (z : ι → ℂ) (ρ : ℝ) (hz : ∀ r ∈ s, ‖(ρ : ℂ) * z r‖ ≤ 1)
    {M : ℕ} (x : Fin M → ℝ) :
    0 ≤ TF (fun k => (∑ r ∈ s, ((ρ : ℂ) * z r) ^ k).re) x x := by
  have hc : (fun k => (∑ r ∈ s, ((ρ : ℂ) * z r) ^ k).re) = fun k => ∑ r ∈ s, (((ρ : ℂ) * z r) ^ k).re := by
    funext k; exact re_sum _ _
  rw [hc, ← Gf_eq_TF, Gf_sum]
  apply sum_nonneg; intro r hr
  apply Gf_pow_nonneg
  have h := hz r hr
  rw [normSq_eq_norm_sq]
  nlinarith [norm_nonneg ((ρ : ℂ) * z r)]

/-! ## Cauchy–Schwarz for a PSD Toeplitz form -/

lemma TF_symm (c : ℕ → ℝ) {M : ℕ} (x y : Fin M → ℝ) : TF c x y = TF c y x := by
  unfold TF; rw [sum_comm]; apply sum_congr rfl; intro i _; apply sum_congr rfl; intro j _
  rw [nd_comm]; ring

lemma TF_add_left (c : ℕ → ℝ) {M : ℕ} (x x' y : Fin M → ℝ) : TF c (x + x') y = TF c x y + TF c x' y := by
  unfold TF; rw [← sum_add_distrib]; apply sum_congr rfl; intro i _; rw [← sum_add_distrib]
  apply sum_congr rfl; intro j _; simp only [Pi.add_apply]; ring

lemma TF_neg_left (c : ℕ → ℝ) {M : ℕ} (x y : Fin M → ℝ) : TF c (-x) y = - TF c x y := by
  unfold TF; rw [← sum_neg_distrib]; apply sum_congr rfl; intro i _; rw [← sum_neg_distrib]
  apply sum_congr rfl; intro j _; simp only [Pi.neg_apply]; ring

/-- If the form is PSD, |x'Ty| ≤ (x'Tx + y'Ty)/2. -/
theorem tf_cauchy (c : ℕ → ℝ) {M : ℕ} (hpsd : ∀ v : Fin M → ℝ, 0 ≤ TF c v v) (x y : Fin M → ℝ) :
    |TF c x y| ≤ (TF c x x + TF c y y) / 2 := by
  have h1 := hpsd (x + y)
  have h2 := hpsd (x + -y)
  have e1 : TF c (x + y) (x + y) = TF c x x + 2 * TF c x y + TF c y y := by
    rw [TF_add_left, TF_symm c x (x + y), TF_symm c y (x + y), TF_add_left, TF_add_left, TF_symm c y x]; ring
  have e2 : TF c (x + -y) (x + -y) = TF c x x - 2 * TF c x y + TF c y y := by
    rw [TF_add_left, TF_neg_left, TF_symm c x (x + -y), TF_symm c y (x + -y), TF_add_left, TF_add_left,
      TF_neg_left, TF_neg_left, TF_symm c y x]; ring
  rw [abs_le]; constructor <;> linarith

/-! ## The leaf / node test of the search: x = (U, 0), y = (0, reversed U) -/

/-- x = (U₀, …, U_{m−1}, 0) on length m+1. -/
def xv {m : ℕ} (U : Fin m → ℝ) : Fin (m + 1) → ℝ := Fin.lastCases 0 U
/-- y = (0, U_{m−1}, …, U₀) on length m+1. -/
def yv {m : ℕ} (U : Fin m → ℝ) : Fin (m + 1) → ℝ := Fin.cases 0 (fun i => U (Fin.rev i))

lemma TF_xv (c : ℕ → ℝ) {m : ℕ} (U : Fin m → ℝ) : TF c (xv U) (xv U) = TF c U U := by
  unfold TF xv
  rw [Fin.sum_univ_castSucc]; simp only [Fin.lastCases_last, zero_mul, Finset.sum_const_zero, add_zero,
    Fin.lastCases_castSucc]
  apply sum_congr rfl; intro i _
  rw [Fin.sum_univ_castSucc]; simp [Fin.lastCases_castSucc, Fin.lastCases_last]

lemma TF_yv (c : ℕ → ℝ) {m : ℕ} (U : Fin m → ℝ) : TF c (yv U) (yv U) = TF c U U := by
  unfold TF yv
  rw [Fin.sum_univ_succ]; simp only [Fin.cases_zero, zero_mul, Finset.sum_const_zero, zero_add, Fin.cases_succ]
  have hstep : ∀ i : Fin m, (∑ j : Fin (m + 1), U i.rev * Fin.cases (motive := fun _ => ℝ) 0 (fun i => U i.rev) j
      * c (nd (i.succ : ℕ) j)) = ∑ j : Fin m, U i.rev * U j.rev * c (nd i j) := by
    intro i
    rw [Fin.sum_univ_succ]; simp only [Fin.cases_zero, mul_zero, zero_mul, zero_add, Fin.cases_succ, Fin.val_succ]
    apply sum_congr rfl; intro j _; congr 2; unfold nd; omega
  simp only [hstep]
  rw [← Equiv.sum_comp Fin.revPerm]
  apply sum_congr rfl; intro i _
  rw [← Equiv.sum_comp Fin.revPerm]
  apply sum_congr rfl; intro j _
  simp only [Fin.revPerm_apply, Fin.rev_rev]
  congr 2; simp only [Fin.val_rev]; unfold nd; have := i.isLt; have := j.isLt; omega

/-- **The search's test (*)**: if the roots satisfy ‖ρ zᵣ‖ ≤ 1, then for every real U (the program's integer
predictor U) and every m,  |x'Ty| ≤ Q_U  with x = (U,0), y = (0, rev U) on length m+1.
Here x'Ty = U₀² c_m + REST_U (BOYD-SEARCH-RIGOR §2); a candidate violating this is correctly discarded. -/
theorem leaf_test {ι : Type*} (s : Finset ι) (z : ι → ℂ) (ρ : ℝ) (hz : ∀ r ∈ s, ‖(ρ : ℂ) * z r‖ ≤ 1)
    {m : ℕ} (U : Fin m → ℝ) :
    |TF (fun k => (∑ r ∈ s, ((ρ : ℂ) * z r) ^ k).re) (xv U) (yv U)|
      ≤ TF (fun k => (∑ r ∈ s, ((ρ : ℂ) * z r) ^ k).re) U U := by
  have h := tf_cauchy _ (fun v => toeplitz_psd s z ρ hz v) (xv U) (yv U)
  rw [TF_xv, TF_yv] at h; linarith

/-- The corner term: the (0, m) entry of x'Ty is U₀ · U₀ · c_m (y_m = U_{rev(m−1)} = U₀). -/
lemma corner_entry (c : ℕ → ℝ) {m : ℕ} (U : Fin (m + 1) → ℝ) :
    xv U 0 * yv U (Fin.last (m + 1)) * c (nd 0 (m + 1)) = U 0 * U 0 * c (m + 1) := by
  have h1 : xv U 0 = U 0 := by
    unfold xv; rw [show (0 : Fin (m + 2)) = Fin.castSucc (0 : Fin (m + 1)) from rfl, Fin.lastCases_castSucc]
  have h2 : yv U (Fin.last (m + 1)) = U 0 := by
    unfold yv; rw [show Fin.last (m + 1) = (Fin.last m).succ from rfl, Fin.cases_succ]; simp
  rw [h1, h2]; congr 2; unfold nd; omega

/-! ## The start-up check on ρ -/

/-- If y ≥ 1 and y³ − y − 1 ≥ 0 then y ≥ θ, for the real root θ ≥ 1 of t³ = t + 1. -/
lemma ge_theta (θ y : ℝ) (hθ : 1 ≤ θ) (hθc : θ ^ 3 = θ + 1) (hy : 1 ≤ y) (hyc : 0 ≤ y ^ 3 - y - 1) : θ ≤ y := by
  by_contra h; push Not at h
  nlinarith [mul_pos (by linarith : (0 : ℝ) < θ - y) (by nlinarith : (0 : ℝ) < θ ^ 2 + θ * y + y ^ 2 - 1)]

/-- **ρ check** (rigor_search.js start-up): with y = (1/ρ)^(2d) − 1, y ≥ 1, y³ − y − 1 ≥ 0, every z with
‖z‖^(2d) ≤ θ³ (= θ + 1) satisfies ‖ρ z‖ ≤ 1. -/
theorem rho_ok (θ ρ : ℝ) (d : ℕ) (hd : 0 < d) (hρ : 0 < ρ) (hθ : 1 ≤ θ) (hθc : θ ^ 3 = θ + 1)
    (hy1 : 1 ≤ (1 / ρ) ^ (2 * d) - 1) (hyc : 0 ≤ ((1 / ρ) ^ (2 * d) - 1) ^ 3 - ((1 / ρ) ^ (2 * d) - 1) - 1)
    (z : ℂ) (hz : ‖z‖ ^ (2 * d) ≤ θ ^ 3) : ‖(ρ : ℂ) * z‖ ≤ 1 := by
  have hy := ge_theta θ _ hθ hθc hy1 hyc
  have hR : θ ^ 3 ≤ (1 / ρ) ^ (2 * d) := by linarith
  rw [norm_mul, Complex.norm_real, Real.norm_eq_abs, abs_of_pos hρ]
  have h2d : 2 * d ≠ 0 := by omega
  have hz' : ‖z‖ ^ (2 * d) ≤ (1 / ρ) ^ (2 * d) := le_trans hz hR
  have hle : ‖z‖ ≤ 1 / ρ := (pow_le_pow_iff_left₀ (norm_nonneg z) (by positivity) h2d).mp hz'
  calc ρ * ‖z‖ ≤ ρ * (1 / ρ) := mul_le_mul_of_nonneg_left hle hρ.le
    _ = 1 := by field_simp

/-! ## Matching the program's formulas (rigor_search.js `sRange`) -/

/-- The program's Delta := ∑_{i,j<m} U_i U_j c_{|m−i−j|} is exactly x'Ty for x = (U, 0), y = (0, rev U). -/
lemma TF_xy (c : ℕ → ℝ) {m : ℕ} (U : Fin m → ℝ) :
    TF c (xv U) (yv U) = ∑ i : Fin m, ∑ j : Fin m, U i * U j * c (nd m (i + j)) := by
  unfold TF xv yv
  rw [Fin.sum_univ_castSucc]
  simp only [Fin.lastCases_last, zero_mul, Finset.sum_const_zero, add_zero, Fin.lastCases_castSucc]
  apply sum_congr rfl; intro i _
  rw [Fin.sum_univ_succ]
  simp only [Fin.cases_zero, mul_zero, zero_mul, zero_add, Fin.cases_succ, Fin.val_castSucc, Fin.val_succ]
  rw [← Equiv.sum_comp Fin.revPerm]
  apply sum_congr rfl; intro j _
  simp only [Fin.revPerm_apply, Fin.rev_rev]
  congr 2; simp only [Fin.val_rev]; unfold nd; have := i.isLt; have := j.isLt; omega

/-- c_k = Re ∑ᵣ (ρ zᵣ)^k = ρ^k · Re s_k  (the program uses c_k = s_k ρ^k with s_k an integer power sum). -/
lemma c_eq (ι : Type*) (s : Finset ι) (z : ι → ℂ) (ρ : ℝ) (k : ℕ) :
    (∑ r ∈ s, ((ρ : ℂ) * z r) ^ k).re = ρ ^ k * (∑ r ∈ s, z r ^ k).re := by
  simp only [mul_pow, ← mul_sum, ← ofReal_pow, re_ofReal_mul]

/-- **Search pruning theorem.**  Roots zᵣ (r ∈ s, with multiplicity) all in ‖z‖^(2d) ≤ θ³, the start-up check on ρ
passed, and the power sums s_k = ∑ zᵣ^k are real.  Then for every real test vector U and every m:
  Q := ∑_{i,j<m} U_i U_j s_{|i−j|} ρ^{|i−j|} ≥ 0   and   |∑_{i,j<m} U_i U_j s_{|m−i−j|} ρ^{|m−i−j|}| ≤ Q.
So the program discards only candidates that no admissible root set can produce. -/
theorem search_prune {ι : Type*} (s : Finset ι) (z : ι → ℂ) (θ ρ : ℝ) (d : ℕ) (hd : 0 < d) (hρ : 0 < ρ)
    (hθ : 1 ≤ θ) (hθc : θ ^ 3 = θ + 1)
    (hy1 : 1 ≤ (1 / ρ) ^ (2 * d) - 1) (hyc : 0 ≤ ((1 / ρ) ^ (2 * d) - 1) ^ 3 - ((1 / ρ) ^ (2 * d) - 1) - 1)
    (hz : ∀ r ∈ s, ‖z r‖ ^ (2 * d) ≤ θ ^ 3) {m : ℕ} (U : Fin m → ℝ) :
    let c : ℕ → ℝ := fun k => ρ ^ k * (∑ r ∈ s, z r ^ k).re
    0 ≤ TF c U U ∧ |∑ i : Fin m, ∑ j : Fin m, U i * U j * c (nd m (i + j))| ≤ TF c U U := by
  intro c
  have hz' : ∀ r ∈ s, ‖(ρ : ℂ) * z r‖ ≤ 1 := fun r hr => rho_ok θ ρ d hd hρ hθ hθc hy1 hyc (z r) (hz r hr)
  have hc : c = fun k => (∑ r ∈ s, ((ρ : ℂ) * z r) ^ k).re := by funext k; rw [c_eq]
  rw [hc]
  refine ⟨toeplitz_psd s z ρ hz' U, ?_⟩
  have h := leaf_test s z ρ hz' U
  rw [TF_xy] at h; exact h

end BoydEngine.Toeplitz
