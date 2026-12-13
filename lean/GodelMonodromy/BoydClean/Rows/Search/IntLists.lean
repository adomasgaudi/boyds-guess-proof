import Mathlib.Algebra.Polynomial.Coeff
import Mathlib.Algebra.Polynomial.Monomial
import Mathlib.Algebra.Polynomial.Degree.Operations
import Mathlib.Data.List.GetD

namespace BoydClean

open Polynomial

noncomputable section

noncomputable def toPoly : List ℤ → ℤ[X]
  | [] => 0
  | c :: l => C c + X * toPoly l

theorem coeff_toPoly : ∀ (l : List ℤ) (i : ℕ), (toPoly l).coeff i = l.getD i 0
  | [], i => by simp [toPoly]
  | c :: l, 0 => by simp [toPoly]
  | c :: l, i + 1 => by
    rw [toPoly, coeff_add, coeff_C, coeff_X_mul, coeff_toPoly l i]; simp

def ladd : List ℤ → List ℤ → List ℤ
  | [], m => m
  | a :: l, [] => a :: l
  | a :: l, b :: m => (a + b) :: ladd l m

def lmul : List ℤ → List ℤ → List ℤ
  | [], _ => []
  | c :: f, g => ladd (g.map (c * ·)) (0 :: lmul f g)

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

noncomputable def cand (P : ℤ[X]) (d : ℕ) : List ℤ := (List.range (d + 1)).map P.coeff

theorem toPoly_cand {P : ℤ[X]} {d : ℕ} (hP : P.natDegree ≤ d) : toPoly (cand P d) = P := by
  ext i
  rw [coeff_toPoly, cand]
  by_cases hi : i < d + 1
  · simp [List.getD_eq_getElem?_getD, hi]
  · rw [List.getD_eq_default _ _ (by simp; omega)]
    exact (coeff_eq_zero_of_natDegree_lt (by omega)).symm

end

end BoydClean
