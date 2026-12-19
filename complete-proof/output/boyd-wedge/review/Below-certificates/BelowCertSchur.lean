import BelowCertArithmetic

namespace BoydClean.BelowCert

open Polynomial
open BoydClean.Nine

/-- Clear denominators in P((a / b) X) by multiplying by b^degree. -/
def scaleCoeffs (a b : ℤ) : List ℤ → List ℤ
  | [] => []
  | k :: ks => (k * b^ks.length) :: (scaleCoeffs a b ks).map (a * ·)

private theorem aeval_scale_int (xs : List ℤ) (c : ℤ) (z : ℂ) :
    aeval z (Schur.poly (xs.map (c * ·))) = (c : ℂ) * aeval z (Schur.poly xs) := by
  induction xs with
  | nil => simp [Schur.poly]
  | cons a xs ih =>
    simp only [List.map_cons, Schur.poly, map_add, map_mul, aeval_X, ih,
      eq_intCast, map_intCast]
    ring

private theorem scaled_eval (a b : ℤ) (xs : List ℤ) (z : ℂ) (hb : b ≠ 0) :
    aeval z (Schur.poly (scaleCoeffs a b xs)) =
      (b : ℂ) ^ (xs.length - 1) * aeval (((a : ℂ) / b) * z) (Schur.poly xs) := by
  induction xs with
  | nil => simp [scaleCoeffs, Schur.poly]
  | cons c xs ih =>
    cases xs with
    | nil => simp [scaleCoeffs, Schur.poly]
    | cons d ys =>
      have hb' : (b : ℂ) ≠ 0 := by exact_mod_cast hb
      change aeval z (C (c * b ^ (d :: ys).length) +
        X * Schur.poly ((scaleCoeffs a b (d :: ys)).map (a * ·))) =
        (b : ℂ) ^ (d :: ys).length *
          aeval (((a : ℂ) / b) * z) (C c + X * Schur.poly (d :: ys))
      simp only [map_add, map_mul, aeval_X, aeval_scale_int,
        eq_intCast, map_intCast, Int.cast_mul, Int.cast_pow, ih, List.length_cons, Nat.add_sub_cancel]
      rw [pow_succ (b : ℂ) ys.length]
      simp only [map_mul, map_pow, map_intCast]
      field_simp [hb']
      <;> ring

theorem outside_of_scaled_rejects {a b : ℤ} {xs : List ℤ} (ha : 0 < a) (hb : 0 < b)
    (h : ¬ Schur.ClosedDisc (Schur.poly (scaleCoeffs a b xs))) :
    ∃ z : ℂ, aeval z (Schur.poly xs) = 0 ∧ (a : ℝ) / b < ‖z‖ := by
  change ¬ (∀ z : ℂ, aeval z (Schur.poly (scaleCoeffs a b xs)) = 0 → ‖z‖ ≤ 1) at h
  push_neg at h
  obtain ⟨z,hz,hn⟩ := h
  rw [scaled_eval _ _ _ _ hb.ne'] at hz
  have hb' : (b : ℂ) ≠ 0 := by exact_mod_cast hb.ne'
  refine ⟨((a : ℂ) / b) * z, (mul_eq_zero.mp hz).resolve_left (pow_ne_zero _ hb'), ?_⟩
  rw [norm_mul, norm_div, Complex.norm_intCast, Complex.norm_intCast]
  have hpos : 0 < (a : ℝ) / b := div_pos (by exact_mod_cast ha) (by exact_mod_cast hb)
  simp only [abs_of_pos (show (0 : ℝ) < a by exact_mod_cast ha),
    abs_of_pos (show (0 : ℝ) < b by exact_mod_cast hb)]
  simpa only [mul_one] using mul_lt_mul_of_pos_left hn hpos

/-- Each row gives the primitive part of the unnormalized Schur transform.
The multiplier is included so the verifier can check the product exactly. -/
structure TransformRow where
  content : ℤ
  coeffs : List ℤ

def coeffAt (p : List ℤ) (i : ℕ) := p.getD i 0
def leadAt (p : List ℤ) := coeffAt p (p.length-1)
theorem poly_coeffAt (p : List ℤ) (i : ℕ) : (Schur.poly p).coeff i = coeffAt p i :=
  Schur.coeff_poly p i
def transformCoeffs (p : List ℤ) : List ℤ :=
  List.ofFn fun i : Fin (p.length-1) =>
    leadAt p * coeffAt p (i+1) - coeffAt p 0 * coeffAt p (p.length-1-(i+1))

theorem poly_mul_const (p : List ℤ) (c : ℤ) :
    Schur.poly (p.map (c*·)) = C c * Schur.poly p := by
  induction p with
  | nil => simp [Schur.poly]
  | cons a p ih => simp [Schur.poly, ih, C_mul, mul_add, mul_left_comm]

theorem scale_closedDisc {p : ℤ[X]} {c : ℤ} (hc : c ≠ 0)
    (hp : Schur.ClosedDisc (C c * p)) : Schur.ClosedDisc p := by
  intro z hz
  apply hp
  simp [hz]

theorem transformCoeffs_eq (p : List ℤ) (hp : leadAt p ≠ 0) :
    X * Schur.poly (transformCoeffs p) =
      C (Schur.poly p).leadingCoeff * Schur.poly p -
        C ((Schur.poly p).coeff 0) * (Schur.poly p).reverse := by
  have hd := Schur.degree_poly hp
  have hl : (Schur.poly p).leadingCoeff = leadAt p := by
    rw [← coeff_natDegree,hd,poly_coeffAt]
    rfl
  ext i
  simp only [coeff_sub, coeff_C_mul, Polynomial.reverse, coeff_reflect, hl, poly_coeffAt, hd]
  cases i with
  | zero => simp [leadAt, coeffAt, mul_comm]
  | succ i =>
    rw [coeff_X_mul, poly_coeffAt]
    by_cases hi : i < p.length - 1
    · rw [revAt_le (by omega : i + 1 ≤ p.length - 1)]
      simp [transformCoeffs, coeffAt, List.getElem?_ofFn, hi]
    · have hlen : (transformCoeffs p).length ≤ i := by simpa [transformCoeffs] using hi
      have hentry : coeffAt (transformCoeffs p) i = 0 := List.getD_eq_default _ _ hlen
      have hp0 : coeffAt p (i+1) = 0 := List.getD_eq_default _ _ (by omega)
      rw [revAt_eq_self_of_lt (by omega : p.length - 1 < i + 1)]
      simp [hentry,hp0]

def rejectsWith (p : List ℤ) : List TransformRow → Bool
  | [] => (leadAt p != 0) && decide (|leadAt p| < |coeffAt p 0|)
  | r :: rs => (leadAt p != 0) && decide (|coeffAt p 0| < |leadAt p|) &&
    (r.content != 0) && decide (transformCoeffs p = r.coeffs.map (r.content * ·)) &&
    rejectsWith r.coeffs rs

theorem rejectsWith_sound {p : List ℤ} {rs : List TransformRow} (h : rejectsWith p rs = true) :
    ¬ Schur.ClosedDisc (Schur.poly p) := by
  induction rs generalizing p with
  | nil =>
    simp only [rejectsWith,Bool.and_eq_true,bne_iff_ne,ne_eq,decide_eq_true_eq] at h
    obtain ⟨hl,hh⟩ := h
    have hd := Schur.degree_poly hl
    have hlead : (Schur.poly p).leadingCoeff = leadAt p := by
      rw [← coeff_natDegree,hd,Schur.coeff_poly]
      rfl
    have hp : Schur.poly p ≠ 0 := leadingCoeff_ne_zero.mp (hlead ▸ hl)
    intro hc
    exact (not_lt_of_ge (Schur.constant_le hp hc)) (by simpa only [hlead,poly_coeffAt] using hh)
  | cons r rs ih =>
    simp only [rejectsWith,Bool.and_eq_true,bne_iff_ne,ne_eq,decide_eq_true_eq] at h
    obtain ⟨⟨⟨⟨hl,hstrict⟩,hcontent⟩,he⟩,hrest⟩ := h
    intro hp
    have hd := Schur.degree_poly hl
    have hlead : (Schur.poly p).leadingCoeff = leadAt p := by
      rw [← coeff_natDegree,hd,Schur.coeff_poly]
      rfl
    have hstep := transformCoeffs_eq p hl
    rw [he,poly_mul_const] at hstep
    exact ih hrest (scale_closedDisc hcontent
      (Schur.step (by simpa only [hlead,poly_coeffAt] using hstrict) hstep hp))

end BoydClean.BelowCert
