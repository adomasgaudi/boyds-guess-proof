import Mathlib

/-!
# Lehmer paradox: the hidden liar and Lehmer's polynomial

See `explore/LEHMER-PARADOX.md`.

A finite affine sentence system with values in an abelian group `G` (the circle `ℝ/ℤ`,
`ℚ/ℤ`, `ℤ/2`, ...) revises by `x ↦ K x + c` with `K` an integer matrix.

* `comb_rev_iterate`: if `y` is an integer row vector with `y K = y`, then the
  `⊗`-combination `∑ yᵢ xᵢ` of the sentences moves by the constant `y · c` at every
  revision step. When `y · c` has order 2 (the value `½`, "false"), this combination
  is the liar in disguise.
* `no_odd_period`: such a system has no revision cycle of odd length, in particular
  no static valuation.
* `lehmer_identity`: Lehmer's polynomial is `(X+1)(X³-1)(X⁶-1) - X⁵`.
* `lehmerSystem`: the 13-occurrence, 10-sentence system. That its characteristic
  polynomial is `lehmer` is checked by exact computation (`explore/lehmer-sentences.js`)
  and by hand (cycle covers, see the md file), **not** in Lean: naive Laplace expansion
  of a 10×10 determinant did not go through.
-/

namespace GodelMonodromy.LehmerParadox

open Finset Polynomial

variable {G : Type*} [AddCommGroup G] {n : ℕ}

/-- One revision step of the affine system `x ↦ K x + c`. -/
def rev (K : Matrix (Fin n) (Fin n) ℤ) (c : Fin n → G) (x : Fin n → G) : Fin n → G :=
  fun i => (∑ j, K i j • x j) + c i

/-- The value of the `⊗`-combination of the sentences with integer exponents `y`. -/
def comb (y : Fin n → ℤ) (x : Fin n → G) : G := ∑ i, y i • x i

theorem comb_rev (K : Matrix (Fin n) (Fin n) ℤ) (c : Fin n → G) (y : Fin n → ℤ)
    (hy : ∀ j, ∑ i, y i * K i j = y j) (x : Fin n → G) :
    comb y (rev K c x) = comb y x + comb y c := by
  unfold comb rev
  simp only [smul_add, Finset.sum_add_distrib, Finset.smul_sum, smul_smul]
  congr 1
  rw [Finset.sum_comm]
  refine Finset.sum_congr rfl (fun j _ => ?_)
  rw [← Finset.sum_smul, hy j]

theorem comb_rev_iterate (K : Matrix (Fin n) (Fin n) ℤ) (c : Fin n → G) (y : Fin n → ℤ)
    (hy : ∀ j, ∑ i, y i * K i j = y j) (x : Fin n → G) (p : ℕ) :
    comb y ((rev K c)^[p] x) = comb y x + p • comb y c := by
  induction p with
  | zero => simp
  | succ p ih =>
    rw [Function.iterate_succ_apply', comb_rev K c y hy, ih, succ_nsmul, add_assoc]

/-- **Hidden liar.** If `y K = y` and `y · c` is a non-zero element of order 2, the system
has no revision cycle of odd length (in particular no static valuation). -/
theorem no_odd_period (K : Matrix (Fin n) (Fin n) ℤ) (c : Fin n → G) (y : Fin n → ℤ)
    (hy : ∀ j, ∑ i, y i * K i j = y j) (hne : comb y c ≠ 0) (h2 : 2 • comb y c = 0)
    (x : Fin n → G) (p : ℕ) (hp : Odd p) : (rev K c)^[p] x ≠ x := by
  intro hfix
  have h := comb_rev_iterate K c y hy x p
  rw [hfix] at h
  have h0 : p • comb y c = 0 := by
    have := congrArg (fun g => g - comb y x) h
    simpa using this.symm
  obtain ⟨k, rfl⟩ := hp
  rw [add_nsmul, one_nsmul, mul_nsmul, h2, nsmul_zero, zero_add] at h0
  exact hne h0

/-- Corollary: no static valuation. -/
theorem no_static (K : Matrix (Fin n) (Fin n) ℤ) (c : Fin n → G) (y : Fin n → ℤ)
    (hy : ∀ j, ∑ i, y i * K i j = y j) (hne : comb y c ≠ 0) (h2 : 2 • comb y c = 0)
    (x : Fin n → G) : rev K c x ≠ x :=
  no_odd_period K c y hy hne h2 x 1 odd_one

/-- Lehmer's polynomial. -/
noncomputable def lehmer : ℤ[X] :=
  X ^ 10 + X ^ 9 - X ^ 7 - X ^ 6 - X ^ 5 - X ^ 4 - X ^ 3 + X + 1

/-- Lehmer's polynomial as cyclotomic product minus a monomial: the cycles of lengths
1, 3, 6 of the system below are disjoint, the 5-cycle meets all of them. -/
theorem lehmer_identity :
    lehmer = (X + 1) * (X ^ 3 - 1) * (X ^ 6 - 1) - X ^ 5 := by
  unfold lehmer; ring

/-- The 10-sentence, 13-occurrence system (rows: what sentence `i` reads):
`x₁' = x₂ - x₁, x₂' = x₃, x₃' = x₄, x₄' = x₅ + x₈, x₅' = x₁ + x₆, x₆' = x₇,
 x₇' = x₅, x₈' = x₉, x₉' = x₁₀, x₁₀' = x₂`. -/
def lehmerSystem : Matrix (Fin 10) (Fin 10) ℤ :=
  !![-1, 1, 0, 0, 0, 0, 0, 0, 0, 0;
      0, 0, 1, 0, 0, 0, 0, 0, 0, 0;
      0, 0, 0, 1, 0, 0, 0, 0, 0, 0;
      0, 0, 0, 0, 1, 0, 0, 1, 0, 0;
      1, 0, 0, 0, 0, 1, 0, 0, 0, 0;
      0, 0, 0, 0, 0, 0, 1, 0, 0, 0;
      0, 0, 0, 0, 1, 0, 0, 0, 0, 0;
      0, 0, 0, 0, 0, 0, 0, 0, 1, 0;
      0, 0, 0, 0, 0, 0, 0, 0, 0, 1;
      0, 1, 0, 0, 0, 0, 0, 0, 0, 0]

end GodelMonodromy.LehmerParadox
