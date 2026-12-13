import GodelMonodromy.BoydClean.Certificate.CertData
import Mathlib.RingTheory.Polynomial.Cyclotomic.Roots

namespace BoydClean

open Polynomial

noncomputable section

def cyclotomicProduct (l : List (ℕ × ℕ)) : ℤ[X] := (l.map fun e => cyclotomic e.1 ℤ ^ e.2).prod

theorem cyclotomicProduct_ne_zero (l : List (ℕ × ℕ)) : cyclotomicProduct l ≠ 0 := by
  unfold cyclotomicProduct
  induction l with
  | nil => simp
  | cons e l ih =>
    rw [List.map_cons, List.prod_cons]
    exact mul_ne_zero (pow_ne_zero _ (cyclotomic_ne_zero _ _)) ih

theorem eval_map_cyclotomicProduct (l : List (ℕ × ℕ)) (z : ℂ) :
    ((cyclotomicProduct l).map (algebraMap ℤ ℂ)).eval z =
      (l.map fun e => (cyclotomic e.1 ℂ).eval z ^ e.2).prod := by
  unfold cyclotomicProduct
  induction l with
  | nil => simp
  | cons e l ih =>
    rw [List.map_cons, List.prod_cons, Polynomial.map_mul, eval_mul, ih, Polynomial.map_pow,
      map_cyclotomic, eval_pow, List.map_cons, List.prod_cons]

theorem norm_eq_one_of_eval_cyclotomic_eq_zero {q : ℕ} (hq : 0 < q) {z : ℂ}
    (hz : (cyclotomic q ℂ).eval z = 0) : ‖z‖ = 1 := by
  have hdvd := cyclotomic.dvd_X_pow_sub_one q ℂ
  obtain ⟨g, hg⟩ := hdvd
  have h := congrArg (eval z) hg
  rw [eval_mul, hz, zero_mul, eval_sub, eval_pow, eval_X, eval_one, sub_eq_zero] at h
  have hn : ‖z‖ ^ q = 1 := by rw [← norm_pow, h, norm_one]
  exact (pow_eq_one_iff_of_nonneg (norm_nonneg _) hq.ne').mp hn

theorem roots_cyclotomicProduct_on_circle (l : List (ℕ × ℕ)) (hl : ∀ e ∈ l, 0 < e.1) :
    ∀ z ∈ ((cyclotomicProduct l).map (algebraMap ℤ ℂ)).roots, ‖z‖ = 1 := by
  intro z hz
  have hne : (cyclotomicProduct l).map (algebraMap ℤ ℂ) ≠ 0 :=
    (Polynomial.map_ne_zero_iff (RingHom.injective_int _)).mpr (cyclotomicProduct_ne_zero l)
  have h0 := (mem_roots hne).mp hz
  rw [IsRoot.def, eval_map_cyclotomicProduct] at h0
  obtain ⟨e, he, he0⟩ := List.mem_map.mp (List.prod_eq_zero_iff.mp h0)
  exact norm_eq_one_of_eval_cyclotomic_eq_zero (hl e he) (pow_eq_zero_iff'.mp he0).1

theorem CertShape.of_cyclotomicProduct {C : CertData} {l : List (ℕ × ℕ)}
    (hF : C.F = cyclotomicProduct l) (hl : ∀ e ∈ l, 0 < e.1) (hdenom : 0 < C.denom)
    (hn : 1 ≤ C.n) (hdeg : 0 < C.minDegree) : CertShape C where
  denom_pos := hdenom
  n_pos := hn
  F_ne_zero := hF ▸ cyclotomicProduct_ne_zero l
  roots_on_circle := by rw [CertData.Fc, hF]; exact roots_cyclotomicProduct_on_circle l hl
  minDegree_pos := hdeg

end

end BoydClean
