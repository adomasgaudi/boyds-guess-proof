import BC29cCircleCheck
import BC29cScalarCheck

/-! The harmonic polynomial identity from a list comparison, so rows need no
per-row identity proof. -/

namespace BoydClean.BelowCert29c

open BoydClean.Below BoydClean.Nine BoydClean.BelowCert Polynomial

noncomputable def hornerC (hs : List ℚ) (z : ℂ) : ℂ := hs.foldr (fun (h : ℚ) (acc : ℂ) => (h : ℂ) + z * acc) 0

theorem aeval_poly_cons (a : ℤ) (xs : List ℤ) (z : ℂ) :
    aeval z (Schur.poly (a :: xs)) = a + z * aeval z (Schur.poly xs) := by
  simp [Schur.poly]

theorem aeval_poly_scaled : ∀ (ks : List ℤ) (hs : List ℚ),
    ks.map (fun k : ℤ => (k : ℚ)) = hs.map (fun q => 200000000 * q) → ∀ z : ℂ,
    aeval z (Schur.poly ks) = 200000000 * hornerC hs z
  | [], [], _, z => by simp [Schur.poly, hornerC]
  | [], _ :: _, h, _ => by simp at h
  | _ :: _, [], h, _ => by simp at h
  | k :: ks, q :: hs, h, z => by
    simp only [List.map_cons, List.cons.injEq] at h
    rw [aeval_poly_cons, aeval_poly_scaled ks hs h.2 z]
    have hk := congrArg (fun x : ℚ => (x : ℂ)) h.1
    push_cast at hk
    simp only [hornerC, List.foldr_cons]
    rw [hk]
    ring

theorem sum_horner : ∀ (hs : List ℚ) (k : ℕ) (z : ℂ),
    ∑ i ∈ Finset.range hs.length, ((hs[i]?.getD 0 : ℚ) : ℂ) * z ^ (i + k) = z ^ k * hornerC hs z
  | [], k, z => by simp [hornerC]
  | q :: hs, k, z => by
    rw [List.length_cons, Finset.sum_range_succ']
    have ih := sum_horner hs (k + 1) z
    simp only [List.getElem?_cons_succ, List.getElem?_cons_zero, Option.getD_some, zero_add]
    simp only [hornerC, List.foldr_cons] at ih ⊢
    rw [show (fun i => ((hs[i]?.getD 0 : ℚ) : ℂ) * z ^ (i + 1 + k)) =
        (fun i => ((hs[i]?.getD 0 : ℚ) : ℂ) * z ^ (i + (k + 1))) by
      funext i; rw [Nat.add_right_comm, Nat.add_assoc]]
    rw [ih]
    ring

/-- The circle checker's harmonic identity follows from comparing coefficient lists. -/
theorem harmonic_of_list (r : Row) (gs : List ℤ)
    (h : gs.map (fun k : ℤ => (k : ℚ)) = 0 :: 200000000 :: r.harmonics.map (fun q => 200000000 * q))
    (z : ℂ) : polyValue gs z = (200000000 : ℂ) *
      (z + ∑ j ∈ Finset.Icc 2 r.N, (r.gamma j : ℂ) * z ^ j) := by
  match gs, h with
  | a :: b :: ks, h =>
    simp only [List.map_cons, List.cons.injEq] at h
    obtain ⟨ha, hb, hks⟩ := h
    have ha' : a = 0 := by exact_mod_cast ha
    have hb' : b = 200000000 := by exact_mod_cast hb
    subst ha' hb'
    have hsum : ∑ j ∈ Finset.Icc 2 r.N, (r.gamma j : ℂ) * z ^ j = z ^ 2 * hornerC r.harmonics z := by
      have hI : Finset.Icc 2 (r.harmonics.length + 1) = Finset.Ico 2 (2 + r.harmonics.length) := by
        ext j
        simp only [Finset.mem_Icc, Finset.mem_Ico]
        omega
      rw [← sum_horner r.harmonics 2 z, Row.N, hI, Finset.sum_Ico_eq_sum_range, Nat.add_sub_cancel_left]
      refine Finset.sum_congr rfl fun i _ => ?_
      rw [Row.gamma, Nat.add_sub_cancel_left, Nat.add_comm 2 i]
      norm_num
    rw [polyValue, aeval_poly_cons, aeval_poly_cons, aeval_poly_scaled ks _ hks, hsum]
    push_cast
    ring

/-- Circle certificates of a row from one Boolean check on its numeric copy. -/
theorem circles_of_row (r r' : Row) (gs : List ℤ) {ws : Weights}
    (ha : r.auxiliary = auxData ws) (depth : ℕ) (hn : { r with auxiliary := [] } = r')
    (h : (decide (gs.map (fun k : ℤ => (k : ℚ)) = 0 :: 200000000 :: r'.harmonics.map (fun q => 200000000 * q)) &&
      rowOK gs ws depth r'.upper r'.B r'.grid) = true) : LogCircleCertificates r := by
  subst hn
  simp only [Bool.and_eq_true, decide_eq_true_eq] at h
  exact circles_of_check r ha (harmonic_of_list r gs h.1) depth rfl rfl rfl h.2

end BoydClean.BelowCert29c

#print axioms BoydClean.BelowCert29c.circles_of_row
