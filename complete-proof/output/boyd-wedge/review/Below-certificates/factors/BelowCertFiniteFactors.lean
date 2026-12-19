import BelowCertModular
import Mathlib.Data.ZMod.Basic

namespace BoydClean.BelowCert

open BoydClean.Nine Polynomial

namespace FiniteFactors

/-- Ascending coefficients. Arithmetic on these lists is executable in the kernel. -/
noncomputable def poly {R : Type*} [CommRing R] : List R → R[X]
  | [] => 0
  | a :: as => C a + X * poly as

theorem coeff_poly {R : Type*} [CommRing R] (as : List R) (i : ℕ) :
    (poly as).coeff i = as.getD i 0 := by
  induction as generalizing i with
  | nil => simp [poly]
  | cons a as ih =>
    cases i with
    | zero => simp [poly]
    | succ i => simp [poly, coeff_X_mul, ih]

theorem degree_poly {R : Type*} [CommRing R] {as : List R}
    (h : as.getD (as.length - 1) 0 ≠ 0) : (poly as).natDegree = as.length - 1 := by
  apply natDegree_eq_of_le_of_coeff_ne_zero _ (by rwa [coeff_poly])
  apply natDegree_le_iff_coeff_eq_zero.mpr
  intro i hi
  rw [coeff_poly, List.getD_eq_default _ _ (by omega)]

def add {R : Type*} [Add R] : List R → List R → List R
  | [], bs => bs
  | as, [] => as
  | a :: as, b :: bs => (a + b) :: add as bs

def mul {R : Type*} [Add R] [Mul R] [Zero R] : List R → List R → List R
  | [], _ => []
  | a :: as, bs => add (bs.map (a * ·)) (0 :: mul as bs)

def pow {R : Type*} [Semiring R] (as : List R) : ℕ → List R
  | 0 => [1]
  | n + 1 => mul as (pow as n)

theorem poly_add {R : Type*} [CommRing R] (as bs : List R) :
    poly (add as bs) = poly as + poly bs := by
  induction as generalizing bs with
  | nil => simp [add, poly]
  | cons a as ih =>
    cases bs with
    | nil => simp [add, poly]
    | cons b bs =>
      simp only [add, poly, ih, map_add, mul_add]
      abel

theorem poly_scale {R : Type*} [CommRing R] (a : R) (bs : List R) :
    poly (bs.map (a * ·)) = C a * poly bs := by
  induction bs with
  | nil => simp [poly]
  | cons b bs ih =>
    simp only [List.map_cons, poly, ih, map_mul, mul_add]
    ring

theorem poly_mul {R : Type*} [CommRing R] (as bs : List R) :
    poly (mul as bs) = poly as * poly bs := by
  induction as with
  | nil => simp [mul, poly]
  | cons a as ih =>
    simp only [mul, poly_add, poly_scale, poly, ih, map_zero, zero_add]
    ring

theorem poly_pow {R : Type*} [CommRing R] (as : List R) (n : ℕ) :
    poly (pow as n) = poly as ^ n := by
  induction n with
  | zero => simp [pow, poly]
  | succ n ih => rw [pow, poly_mul, ih, pow_succ']

def equal {R : Type*} [Zero R] [DecidableEq R] (as bs : List R) : Bool :=
  (List.range (max as.length bs.length)).all fun i => as.getD i 0 == bs.getD i 0

theorem equal_sound {R : Type*} [CommRing R] [DecidableEq R] {as bs : List R}
    (h : equal as bs = true) : poly as = poly bs := by
  ext i
  simp only [coeff_poly]
  by_cases hi : i < max as.length bs.length
  · exact beq_iff_eq.mp (List.all_eq_true.mp h i (List.mem_range.mpr hi))
  · push Not at hi
    rw [List.getD_eq_default _ _ ((le_max_left _ _).trans hi),
      List.getD_eq_default _ _ ((le_max_right _ _).trans hi)]

theorem poly_map {R S : Type*} [CommRing R] [CommRing S] (ν : R →+* S) (as : List R) :
    poly (as.map ν) = (poly as).map ν := by
  induction as with
  | nil => simp [poly]
  | cons a as ih => simp [poly, ih, Polynomial.map_add, Polynomial.map_mul]

theorem poly_int (as : List ℤ) : poly as = Schur.poly as := by
  induction as with
  | nil => rfl
  | cons a as ih => rw [poly, Schur.poly, ih]

/-- One modular powering step. The Bézout coefficients are used at proper
divisors of the degree. They may be empty at the other steps. -/
structure Step (p : ℕ) where
  rem : List (ZMod p)
  quo : List (ZMod p)
  left : List (ZMod p)
  right : List (ZMod p)

def checkSteps (p d i : ℕ) (f a : List (ZMod p)) : List (Step p) → Bool
  | [] => equal a [0, 1]
  | s :: ss =>
    equal (pow a p) (add (mul f s.quo) s.rem) &&
    (if i + 1 ∣ d ∧ i + 1 ≠ d then
      equal (add (mul s.left f) (mul s.right (add s.rem [0, -1]))) [1]
     else true) &&
    checkSteps p d (i + 1) f s.rem ss

private theorem checkSteps_sound {p d i : ℕ} [Fact p.Prime] {f a : List (ZMod p)}
    {ss : List (Step p)} (h : checkSteps p d i f a ss = true)
    (ha : poly f ∣ X ^ (p ^ i) - poly a) :
    (poly f ∣ X ^ (p ^ (i + ss.length)) - X) ∧
      ∀ j, i < j → j ≤ i + ss.length → j ∣ d → j ≠ d →
        IsCoprime (poly f) (X ^ (p ^ j) - X) := by
  induction ss generalizing i a with
  | nil =>
    have he : poly a = X := by
      simpa [poly] using equal_sound (show equal a [0, 1] = true from h)
    exact ⟨by simpa [he] using ha, fun j hj hle _ _ => by simp at hle; omega⟩
  | cons s ss ih =>
    simp only [checkSteps, Bool.and_eq_true] at h
    obtain ⟨⟨hstep, hbez⟩, hrest⟩ := h
    have hpower := equal_sound hstep
    rw [poly_pow, poly_add, poly_mul] at hpower
    have hs : poly f ∣ (poly a) ^ p - poly s.rem :=
      ⟨poly s.quo, by rw [hpower, add_sub_cancel_right]⟩
    have hnext := frobenius_step p ha hs
    obtain ⟨hdvd, hcoprime⟩ := ih hrest hnext
    have hend : i + (s :: ss).length = i + 1 + ss.length := by simp; omega
    refine ⟨by simpa only [hend] using hdvd, ?_⟩
    intro j hj hle hjd hne
    by_cases hfirst : j = i + 1
    · subst j
      have hgood := equal_sound (by simpa [hjd, hne] using hbez)
      simp only [poly_add, poly_mul] at hgood
      have hminus : poly ([0, -1] : List (ZMod p)) = -X := by simp [poly]
      rw [hminus, ← sub_eq_add_neg] at hgood
      apply coprime_frobenius hnext
      exact ⟨poly s.left, poly s.right, by simpa [poly] using hgood⟩
    · exact hcoprime j (by omega) (by rwa [← hend]) hjd hne

theorem irreducible_of_steps {p : ℕ} [Fact p.Prime] (f : List (ZMod p))
    (hl : f.getD (f.length - 1) 0 ≠ 0) (hd : 0 < f.length - 1) (ss : List (Step p))
    (hlen : ss.length = f.length - 1)
    (h : checkSteps p (f.length - 1) 0 f [0, 1] ss = true) : Irreducible (poly f) := by
  have hcard : Nat.card (ZMod p) = p := Nat.card_zmod p
  have hn := degree_poly hl
  have hpos : 0 < (poly f).natDegree := by rwa [hn]
  rw [irreducible_iff_dvd_X_pow_card_pow_sub_X_and_isCoprime hpos, hn, hcard]
  have hstart : poly f ∣ X ^ (p ^ 0) - poly ([0, 1] : List (ZMod p)) := by simp [poly]
  obtain ⟨hdvd, hcoprime⟩ := checkSteps_sound h hstart
  rw [zero_add, hlen] at hdvd hcoprime
  exact ⟨hdvd, fun j hj hne => hcoprime j (Nat.pos_of_dvd_of_pos hj hd)
    (Nat.le_of_dvd hd hj) hj hne⟩

theorem irreducible_linear {R : Type*} [Field R] (a : R) :
    Irreducible (poly [a, 1]) := by
  simpa [poly, add_comm, sub_eq_add_neg] using (irreducible_X_sub_C (-a))

def product {R : Type*} [CommRing R] : List (List R) → List R
  | [] => [1]
  | f :: fs => mul f (product fs)

theorem poly_product {R : Type*} [CommRing R] (fs : List (List R)) :
    poly (product fs) = (fs.map poly).prod := by
  induction fs with
  | nil => simp [product, poly]
  | cons f fs ih => simp [product, poly_mul, ih]

theorem checked_pattern {p : ℕ} [Fact p.Prime] (as : List ℤ) (c : ZMod p)
    (fs : List (List (ZMod p))) (hl : as.getD (as.length - 1) 0 ≠ 0)
    (hlm : (as.getD (as.length - 1) 0 : ZMod p) ≠ 0) (hc : c ≠ 0)
    (hf : ∀ f ∈ fs, f.getD (f.length - 1) 0 ≠ 0 ∧ Irreducible (poly f))
    (he : equal (as.map (Int.castRingHom (ZMod p))) (mul [c] (product fs)) = true) :
    ModDegreePattern (Schur.poly as) (fs.map fun f => f.length - 1) := by
  have hlead : (Schur.poly as).leadingCoeff = as.getD (as.length - 1) 0 := by
    rw [← coeff_natDegree, Schur.degree_poly hl, Schur.coeff_poly]
    rfl
  have hprod := equal_sound he
  rw [poly_map, poly_int, poly_mul, poly_product] at hprod
  simp [poly] at hprod
  have h := modDegreePattern (Int.castRingHom (ZMod p))
    (by simpa [hlead] using hlm) (fs.map poly) (by
      intro f hf'
      obtain ⟨g, hg, rfl⟩ := List.mem_map.mp hf'
      exact (hf g hg).2) hc hprod
  have hdegrees : (fs.map poly).map natDegree = fs.map (fun f => f.length - 1) := by
    rw [List.map_map]
    exact List.map_congr_left (fun f hf' => degree_poly (hf f hf').1)
  rwa [hdegrees] at h

end FiniteFactors
end BoydClean.BelowCert
