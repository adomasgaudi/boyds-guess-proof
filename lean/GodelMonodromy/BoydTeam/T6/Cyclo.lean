/-
T6 (AI-only, unrefereed, 12 Dec 2026).  Cyclotomic polynomials on a circle `|z| = ρ`:
* `norm_sq_sub_exp`  : `‖ρ e^{iθ} - e^{iα}‖² = fac ρ θ α`;
* `cyclo_eval`       : `Φ_q(z) = ∏_{j<q, gcd(j,q)=1} (z - e^{2πij/q})`;
* `Wq_eq`            : `Σ_j log fac ρ θ (2πj/q) = 2 log ‖Φ_q(ρ e^{iθ})‖` when no factor vanishes;
* `cyclo_conj`       : `‖Φ_q(conj z)‖ = ‖Φ_q(z)‖`.
-/
import GodelMonodromy.BoydTeam.T6.CellCheck
import Mathlib.RingTheory.Polynomial.Cyclotomic.Roots
import Mathlib.RingTheory.RootsOfUnity.Complex
import Mathlib.Analysis.SpecialFunctions.Complex.Circle

namespace BoydTeam.T6

open Complex Polynomial Finset

theorem norm_sq_sub_exp (ρ θ α : ℝ) :
    ‖(ρ : ℂ) * exp (θ * I) - exp (α * I)‖ ^ 2 = fac ρ θ α := by
  rw [Complex.sq_norm, Complex.normSq_apply]
  have h1 : ((ρ : ℂ) * exp (θ * I) - exp (α * I)).re = ρ * Real.cos θ - Real.cos α := by
    simp [Complex.exp_ofReal_mul_I_re]
  have h2 : ((ρ : ℂ) * exp (θ * I) - exp (α * I)).im = ρ * Real.sin θ - Real.sin α := by
    simp [Complex.exp_ofReal_mul_I_im]
  rw [h1, h2]
  unfold fac
  rw [Real.cos_sub]
  have := Real.sin_sq_add_cos_sq θ
  have := Real.sin_sq_add_cos_sq α
  nlinarith

/-- The primitive `q`-th roots of unity are `e^{2πij/q}`, `j < q`, `gcd(j, q) = 1`. -/
theorem cyclo_eval (q : ℕ) (hq : 0 < q) (z : ℂ) :
    (cyclotomic q ℂ).eval z = ∏ j ∈ (range q).filter (fun j => Nat.gcd j q = 1),
      (z - exp (2 * Real.pi * I * (j / q))) := by
  have hq0 : q ≠ 0 := hq.ne'
  have : NeZero q := ⟨hq0⟩
  have hζ := Complex.isPrimitiveRoot_exp q hq0
  rw [cyclotomic_eq_prod_X_sub_primitiveRoots hζ, eval_prod]
  simp only [eval_sub, eval_X, eval_C]
  symm
  refine Finset.prod_bij (fun i _ => exp (2 * Real.pi * I / q) ^ i) ?_ ?_ ?_ ?_
  · intro i hi
    simp only [mem_filter, mem_range] at hi
    rw [mem_primitiveRoots hq]
    exact hζ.pow_of_coprime i hi.2
  · intro i hi j hj H
    simp only [mem_filter, mem_range] at hi hj
    exact hζ.pow_inj hi.1 hj.1 H
  · intro ξ hξ
    rw [mem_primitiveRoots hq, hζ.isPrimitiveRoot_iff] at hξ
    obtain ⟨i, hin, hi, H⟩ := hξ
    refine ⟨i, ?_, H⟩
    simp only [mem_filter, mem_range]
    exact ⟨hin, hi⟩
  · intro i _
    congr 1
    rw [← Complex.exp_nat_mul]; congr 1; ring

theorem exp_angle (q j : ℕ) (hq : 0 < q) : exp (2 * Real.pi * I * (j / q)) = exp ((ang q j : ℂ) * I) := by
  congr 1
  unfold ang; rw [SZ.r_ofNat]; push_cast; ring

/-- Finset sum over the coprime residues = the list sum used by `Wq`. -/
theorem sum_coprimes (q : ℕ) (f : ℕ → ℝ) :
    ∑ j ∈ (range q).filter (fun j => Nat.gcd j q = 1), f j = ((coprimes q).map f).sum := by
  rw [Finset.sum_eq_multiset_sum]
  unfold coprimes
  simp only [Finset.filter_val, Finset.range_val, Multiset.range, Multiset.filter_coe, Multiset.map_coe,
    Multiset.sum_coe]
  congr 2

theorem norm_cyclo_sq (q : ℕ) (hq : 0 < q) (ρ θ : ℝ) :
    ‖(cyclotomic q ℂ).eval ((ρ : ℂ) * exp (θ * I))‖ ^ 2 =
      ∏ j ∈ (range q).filter (fun j => Nat.gcd j q = 1), fac ρ θ (ang q j) := by
  rw [cyclo_eval q hq, norm_prod, ← Finset.prod_pow]
  apply Finset.prod_congr rfl
  intro j _
  rw [exp_angle q j hq, norm_sq_sub_exp]

/-- `Σ_j log fac = 2 log ‖Φ_q(ρ e^{iθ})‖` when every factor is positive. -/
theorem Wq_eq (q : ℕ) (hq : 0 < q) (ρ θ : ℝ) (hpos : ∀ j ∈ coprimes q, 0 < fac ρ θ (ang q j)) :
    Wq ρ θ q = 2 * Real.log ‖(cyclotomic q ℂ).eval ((ρ : ℂ) * exp (θ * I))‖ := by
  have hpos' : ∀ j ∈ (range q).filter (fun j => Nat.gcd j q = 1), 0 < fac ρ θ (ang q j) := by
    intro j hj
    apply hpos
    unfold coprimes
    simp only [mem_filter, mem_range] at hj
    simp [List.mem_filter, List.mem_range, hj.1, hj.2]
  rw [show (2 : ℝ) * Real.log ‖(cyclotomic q ℂ).eval ((ρ : ℂ) * exp (θ * I))‖ =
      Real.log (‖(cyclotomic q ℂ).eval ((ρ : ℂ) * exp (θ * I))‖ ^ 2) by rw [Real.log_pow]; norm_num,
    norm_cyclo_sq q hq, Real.log_prod (fun j hj => (hpos' j hj).ne'), sum_coprimes]
  rfl

/-- Integer coefficients: `‖Φ_q(conj z)‖ = ‖Φ_q(z)‖`. -/
theorem cyclo_conj (q : ℕ) (z : ℂ) :
    ‖(cyclotomic q ℂ).eval ((starRingEnd ℂ) z)‖ = ‖(cyclotomic q ℂ).eval z‖ := by
  rw [← map_cyclotomic_int, eval_map, eval_map]
  have : eval₂ (Int.castRingHom ℂ) ((starRingEnd ℂ) z) (cyclotomic q ℤ) =
      (starRingEnd ℂ) (eval₂ (Int.castRingHom ℂ) z (cyclotomic q ℤ)) := by
    rw [eval₂_eq_sum_range, eval₂_eq_sum_range, map_sum]
    apply Finset.sum_congr rfl
    intro i _
    simp [map_mul, map_pow]
  rw [this, Complex.norm_conj]

end BoydTeam.T6
