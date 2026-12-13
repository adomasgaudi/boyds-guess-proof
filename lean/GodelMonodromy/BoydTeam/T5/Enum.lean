import GodelMonodromy.BoydTeam.T5.EnumDefs

/-!
# T5 / Enum: soundness of the Lean search, and the search row for small degrees

AI-written (Lean team member T5, 12 Dec 2026), unrefereed.

`enumT_complete`: every monic `P ∈ ℤ[x]` of degree `d` with `a₁ ≥ 0`, `a_d = ±1`, whose Newton power
sums pass every Toeplitz test at scale `ρ = p/2^B` (`IntPrune`), is a leaf of the tree `enumT`.
The proof uses only the exact integer test; the test vectors (`levPred`) are arbitrary.

`searchClass_of_check`: if the Boolean `searchCheck d p B K nMax` (search + tags + `CertOK`) is
`true`, then `SearchClass d (p/2^B)` holds.  For small `d` that Boolean is evaluated by the kernel
(`decide +kernel`) in `T5/EnumRun.lean`.
-/

namespace BoydTeam.T5

open Polynomial Finset BoydAssembly BoydEngine.Toeplitz

/-! ## Sums -/

theorem rsum_eq (n : ℕ) (f : ℕ → ℤ) : rsum n f = ∑ i ∈ range n, f i := by
  induction n with
  | zero => rfl
  | succ n ih => rw [rsum, ih, sum_range_succ]

lemma getD_map_range {n i : ℕ} (f : ℕ → ℤ) (hi : i < n) : ((List.range n).map f).getD i 0 = f i := by
  simp [List.getD_eq_getElem?_getD, hi]

/-! ## Newton's recursion on lists -/

lemma newton_rsum {A : List ℤ} {P : ℤ[X]} {d k : ℕ} {s : ℕ → ℤ} (S : List ℤ)
    (hS : ∀ i, i < k → S.getD i 0 = s i)
    (hA : ∀ j, 1 ≤ j → j < k → aOf A j = acoef P d j) :
    rsum k (fun j => if j = 0 then 0 else aOf A j * S.getD (k - j) 0)
      = ∑ j ∈ Ico 1 k, acoef P d j * s (k - j) := by
  rw [rsum_eq]
  rcases Nat.eq_zero_or_pos k with rfl | hk
  · simp
  obtain ⟨k', rfl⟩ : ∃ k', k = k' + 1 := ⟨k - 1, by omega⟩
  rw [sum_range_succ', sum_Ico_eq_sum_range]
  simp only [Nat.add_one_ne_zero, ↓reduceIte, add_zero, Nat.add_sub_cancel]
  apply sum_congr rfl; intro j hj
  have hj' := mem_range.mp hj
  rw [hA (j + 1) (by omega) (by omega), hS _ (by omega),
    show 1 + j = j + 1 by omega]

theorem newtonList_spec {A : List ℤ} {P : ℤ[X]} {d : ℕ} {s : ℕ → ℤ} (hs : NewtonSeq P d s) :
    ∀ n, (∀ j, 1 ≤ j → j ≤ n → aOf A j = acoef P d j) →
      newtonList A d n = (List.range (n + 1)).map s := by
  intro n
  induction n with
  | zero => intro _; simp [newtonList, hs.1]
  | succ n ih =>
    intro hA
    have hL := ih (fun j h1 h2 => hA j h1 (by omega))
    rw [newtonList, hL]
    conv_rhs => rw [List.range_succ, List.map_append, List.map_singleton]
    congr 2
    rw [newtonNext, List.length_map, List.length_range]
    rw [newton_rsum (P := P) (d := d) (s := s) _ (fun i hi => getD_map_range s hi)
      (fun j h1 h2 => hA j h1 (by omega)), hA (n + 1) (by omega) le_rfl, hs.2 (n + 1) (by omega)]

/-! ## The exact test: from `IntPrune` to integers -/

lemma wt_real (p B m e : ℕ) (he : e ≤ m) :
    ((wt p B m e : ℤ) : ℝ) = (2 : ℝ) ^ (B * m) * ((p : ℝ) / 2 ^ B) ^ e := by
  rw [wt]; push_cast
  rw [div_pow, ← pow_mul]
  have h : B * m = B * e + B * (m - e) := by rw [← mul_add, Nat.add_sub_cancel' he]
  rw [h, pow_add]
  field_simp

lemma nd_lt {m i j : ℕ} (hi : i < m) (hj : j < m) : nd i j < m := by unfold nd; omega

/-- **The exact test is implied by `IntPrune`** (for any integer vector `U`): with `S` agreeing with
`s` below `m`, `0 ≤ Q` and `-Q ≤ REST + U₀² p^m s_m ≤ Q`, all scaled by `2^{Bm}`. -/
theorem key_test {p B m : ℕ} (hm : 1 ≤ m) {s : ℕ → ℤ} (hpr : IntPrune ((p : ℝ) / 2 ^ B) s)
    (U S : List ℤ) (hS : ∀ i, i < m → S.getD i 0 = s i) :
    0 ≤ qv p B m U S ∧
      dv p B m U S + U.getD 0 0 * U.getD 0 0 * ((p ^ m : ℕ) : ℤ) * s m ≤ qv p B m U S ∧
      -qv p B m U S ≤ dv p B m U S + U.getD 0 0 * U.getD 0 0 * ((p ^ m : ℕ) : ℤ) * s m := by
  set ρ : ℝ := (p : ℝ) / 2 ^ B
  set u : Fin m → ℝ := fun i => ((U.getD i 0 : ℤ) : ℝ)
  obtain ⟨h0, h1⟩ := hpr m u
  set F : ℝ := (2 : ℝ) ^ (B * m)
  have hF : 0 < F := by positivity
  have eQ : ((qv p B m U S : ℤ) : ℝ) = F * TF (fun k => ρ ^ k * (s k : ℝ)) u u := by
    rw [qv]; simp only [rsum_eq]; push_cast
    rw [TF, mul_sum, ← Fin.sum_univ_eq_sum_range]
    apply sum_congr rfl; intro i _
    rw [mul_sum, ← Fin.sum_univ_eq_sum_range]
    apply sum_congr rfl; intro j _
    have hnd := nd_lt i.2 j.2
    have hnn : ndd i j = nd i j := rfl
    have e1 : S.getD (ndd i j) 0 = s (nd i j) := hS _ hnd
    rw [hnn] at e1 ⊢
    rw [e1, wt_real p B m _ hnd.le]
    simp only [u, F, ρ]; ring
  have eD : (((dv p B m U S + U.getD 0 0 * U.getD 0 0 * ((p ^ m : ℕ) : ℤ) * s m) : ℤ) : ℝ)
      = F * ∑ i : Fin m, ∑ j : Fin m, u i * u j * (fun k => ρ ^ k * (s k : ℝ)) (nd m (i + j)) := by
    have hsplit : ∀ i j : ℕ, i < m → j < m →
        F * ((U.getD i 0 : ℝ) * (U.getD j 0 : ℝ) * (ρ ^ nd m (i + j) * (s (nd m (i + j)) : ℝ)))
          = (((if i + j = 0 then 0 else
              U.getD i 0 * U.getD j 0 * S.getD (ndd m (i + j)) 0 * wt p B m (ndd m (i + j)) : ℤ)) : ℝ)
            + (if i = 0 ∧ j = 0 then ((U.getD 0 0 * U.getD 0 0 * ((p ^ m : ℕ) : ℤ) * s m : ℤ) : ℝ)
              else 0) := by
      intro i j hi hj
      by_cases h : i + j = 0
      · have hi0 : i = 0 := by omega
        have hj0 : j = 0 := by omega
        subst hi0; subst hj0
        simp only [if_true, and_self, zero_add]
        have hn : nd m 0 = m := by unfold nd; omega
        rw [hn]
        have hw := wt_real p B m m le_rfl
        simp only [wt, Nat.sub_self, mul_zero, pow_zero, mul_one] at hw
        push_cast at hw ⊢
        rw [hw]; simp only [F, ρ]; ring
      · have hn : nd m (i + j) < m := by unfold nd; omega
        have hij : ¬ (i = 0 ∧ j = 0) := by omega
        rw [if_neg h, if_neg hij, add_zero]
        have hnn : ndd m (i + j) = nd m (i + j) := rfl
        have e1 : S.getD (ndd m (i + j)) 0 = s (nd m (i + j)) := hS _ hn
        rw [hnn] at e1 ⊢
        push_cast
        rw [e1, wt_real p B m _ hn.le]
        simp only [F, ρ]; ring
    rw [mul_sum]
    simp only [mul_sum]
    rw [Fin.sum_univ_eq_sum_range (fun i => ∑ j : Fin m, F * (((U.getD i 0 : ℤ) : ℝ) *
      ((U.getD j 0 : ℤ) : ℝ) * (ρ ^ nd m (i + j) * (s (nd m (i + j)) : ℝ))))]
    have e2 : ∀ i ∈ range m, (∑ j : Fin m, F * (((U.getD i 0 : ℤ) : ℝ) * ((U.getD j 0 : ℤ) : ℝ) *
        (ρ ^ nd m (i + j) * (s (nd m (i + j)) : ℝ)))) = ∑ j ∈ range m, F * (((U.getD i 0 : ℤ) : ℝ) *
        ((U.getD j 0 : ℤ) : ℝ) * (ρ ^ nd m (i + j) * (s (nd m (i + j)) : ℝ))) := by
      intro i _
      exact Fin.sum_univ_eq_sum_range (fun j => F * (((U.getD i 0 : ℤ) : ℝ) * ((U.getD j 0 : ℤ) : ℝ) *
        (ρ ^ nd m (i + j) * (s (nd m (i + j)) : ℝ)))) m
    rw [sum_congr rfl e2]
    rw [sum_congr rfl (fun i hi => sum_congr rfl (fun j hj =>
      hsplit i j (mem_range.mp hi) (mem_range.mp hj)))]
    simp only [sum_add_distrib]
    have hz : (0 : ℕ) ∈ range m := mem_range.mpr (by omega)
    have hB : ∀ X : ℝ, (∑ i ∈ range m, ∑ j ∈ range m, if i = 0 ∧ j = 0 then X else 0) = X := by
      intro X
      rw [sum_eq_single 0 (fun i _ hi => sum_eq_zero (fun j _ => if_neg (fun h => hi h.1)))
        (fun h => absurd hz h)]
      rw [sum_eq_single 0 (fun j _ hj => if_neg (fun h => hj h.2)) (fun h => absurd hz h)]
      simp
    rw [hB, dv]; simp only [rsum_eq]; push_cast; ring
  refine ⟨?_, ?_, ?_⟩
  · have : (0 : ℝ) ≤ (qv p B m U S : ℝ) := by rw [eQ]; exact mul_nonneg hF.le h0
    exact_mod_cast this
  · have h2 := (abs_le.mp h1).2
    have : ((dv p B m U S + U.getD 0 0 * U.getD 0 0 * ((p ^ m : ℕ) : ℤ) * s m : ℤ) : ℝ)
        ≤ (qv p B m U S : ℝ) := by
      rw [eD, eQ]; exact mul_le_mul_of_nonneg_left h2 hF.le
    exact_mod_cast this
  · have h2 := (abs_le.mp h1).1
    have : -(qv p B m U S : ℝ)
        ≤ ((dv p B m U S + U.getD 0 0 * U.getD 0 0 * ((p ^ m : ℕ) : ℤ) * s m : ℤ) : ℝ) := by
      rw [eD, eQ]; nlinarith
    exact_mod_cast this

/-! ## Fast forms (convolutions) equal the double sums -/

theorem toPoly_eq_sum : ∀ U : List ℤ, toPoly U = ∑ i ∈ range U.length, C (U.getD i 0) * X ^ i
  | [] => by simp [toPoly]
  | c :: l => by
    rw [toPoly, toPoly_eq_sum l, List.length_cons, sum_range_succ', mul_sum]
    simp only [List.getD_cons_succ, List.getD_cons_zero, pow_zero, mul_one]
    rw [add_comm]; congr 1
    apply sum_congr rfl; intro i _; ring

theorem lmul_getD (U V : List ℤ) (q : ℕ) :
    (lmul U V).getD q 0 = ∑ i ∈ range U.length, ∑ j ∈ range V.length,
      if i + j = q then U.getD i 0 * V.getD j 0 else 0 := by
  rw [← coeff_toPoly, toPoly_lmul, toPoly_eq_sum U, toPoly_eq_sum V, sum_mul_sum, finsetSum_coeff]
  apply sum_congr rfl; intro i _
  rw [finsetSum_coeff]
  apply sum_congr rfl; intro j _
  rw [show C (U.getD i 0) * X ^ i * (C (V.getD j 0) * X ^ j)
      = C (U.getD i 0 * V.getD j 0) * X ^ (i + j) by rw [C_mul, pow_add]; ring,
    coeff_C_mul_X_pow]
  by_cases h : i + j = q
  · rw [if_pos h.symm, if_pos h]
  · rw [if_neg (Ne.symm h), if_neg h]

theorem conv_sum (U V : List ℤ) (g : ℕ → ℤ) (N : ℕ) (hN : U.length + V.length ≤ N + 1) :
    rsum N (fun q => (lmul U V).getD q 0 * g q)
      = ∑ i ∈ range U.length, ∑ j ∈ range V.length, U.getD i 0 * V.getD j 0 * g (i + j) := by
  rw [rsum_eq]
  simp_rw [lmul_getD, sum_mul]
  rw [sum_comm]
  apply sum_congr rfl; intro i hi
  rw [sum_comm]
  apply sum_congr rfl; intro j hj
  simp_rw [ite_mul, zero_mul]
  rw [sum_ite_eq, if_pos]
  have := mem_range.mp hi; have := mem_range.mp hj
  exact mem_range.mpr (by omega)

theorem qvF_eq {p B m : ℕ} {U : List ℤ} (hU : U.length = m) (S : List ℤ) :
    qvF p B m U S = qv p B m U S := by
  unfold qvF
  dsimp only
  rw [conv_sum U U.reverse _ (2 * m) (by simp [hU]; omega), qv, rsum_eq, List.length_reverse, hU]
  apply sum_congr rfl; intro i hi
  rw [rsum_eq, ← sum_range_reflect]
  apply sum_congr rfl; intro j hj
  have hi' := mem_range.mp hi; have hj' := mem_range.mp hj
  have e1 : U.reverse.getD (m - 1 - j) 0 = U.getD j 0 := by
    rw [List.getD_eq_getElem?_getD, List.getElem?_reverse (l := U) (i := m - 1 - j) (by rw [hU]; omega),
      List.getD_eq_getElem?_getD, hU]
    congr 2; omega
  have e2 : ndd (i + (m - 1 - j)) (m - 1) = ndd i j := by unfold ndd; omega
  rw [e1, e2]; ring

theorem dvF_eq {p B m : ℕ} {U : List ℤ} (hU : U.length = m) (S : List ℤ) :
    dvF p B m U S = dv p B m U S := by
  unfold dvF
  dsimp only
  have e := conv_sum U U (fun q => if q = 0 then 0 else S.getD (ndd m q) 0 * wt p B m (ndd m q)) (2 * m)
    (by omega)
  have e' : (rsum (2 * m) fun q => if q = 0 then 0 else (lmul U U).getD q 0 *
      (S.getD (ndd m q) 0 * wt p B m (ndd m q))) = rsum (2 * m) (fun q => (lmul U U).getD q 0 *
      (if q = 0 then 0 else S.getD (ndd m q) 0 * wt p B m (ndd m q))) := by
    simp only [rsum_eq]; apply sum_congr rfl; intro q _; split_ifs <;> ring
  rw [e', e, dv, rsum_eq, hU]
  apply sum_congr rfl; intro i _
  rw [rsum_eq]
  apply sum_congr rfl; intro j _
  split_ifs <;> ring

/-! ## The test vector -/

theorem levPred_length (p B d : ℕ) {m : ℕ} (hm : 1 ≤ m) (S : List ℤ) :
    (levPred p B d m S).length = m := by
  simp [levPred]; omega

theorem fixU_length {U : List ℤ} (h : U ≠ []) : (fixU U).length = U.length := by
  unfold fixU
  split_ifs
  · cases U with
    | nil => exact absurd rfl h
    | cons a l => simp
  · rfl

theorem fixU_head (U : List ℤ) : (fixU U).getD 0 0 ≠ 0 := by
  unfold fixU
  split_ifs with h
  · simp
  · exact h

/-- the test vector used at index `m` -/
abbrev Uof (p B d m : ℕ) (S : List ℤ) : List ℤ := fixU (levPred p B d m S)

theorem Uof_length (p B d : ℕ) {m : ℕ} (hm : 1 ≤ m) (S : List ℤ) : (Uof p B d m S).length = m := by
  rw [Uof, fixU_length, levPred_length p B d hm]
  intro h; have := levPred_length p B d hm S; rw [h] at this; simp at this; omega

/-! ## A node keeps the right coefficient -/

theorem mem_candRange {lo hi a : ℤ} (h1 : lo ≤ a) (h2 : a ≤ hi) : a ∈ candRange lo hi := by
  unfold candRange
  refine List.mem_map.mpr ⟨(a - lo).toNat, List.mem_range.mpr ?_, ?_⟩
  · omega
  · omega

theorem node_mem {P : ℤ[X]} {d p B k : ℕ} {s : ℕ → ℤ} (hs : NewtonSeq P d s)
    (hpr : IntPrune ((p : ℝ) / 2 ^ B) s) (hp : 0 < p) (hk1 : 1 ≤ k) (hkd : k ≤ d) {A : List ℤ}
    (hA : ∀ j, 1 ≤ j → j < k → aOf A j = acoef P d j)
    (ha1 : k = 1 → k ≠ d → 0 ≤ acoef P d k)
    (had : k = d → acoef P d k = 1 ∨ acoef P d k = -1) :
    acoef P d k ∈ nodeRange d p B k A := by
  have hS : newtonList A d (k - 1) = (List.range k).map s := by
    rw [newtonList_spec hs (k - 1) (fun j h1 h2 => hA j h1 (by omega))]
    congr 2; omega
  have hSg : ∀ i, i < k → ((List.range k).map s).getD i 0 = s i := fun i hi => getD_map_range s hi
  unfold nodeRange
  dsimp only
  rw [hS]
  set S := (List.range k).map s
  set U := fixU (levPred p B d k S) with hU
  have hUl : U.length = k := Uof_length p B d hk1 S
  rw [qvF_eq hUl, dvF_eq hUl]
  obtain ⟨hQ, hup, hlo⟩ := key_test hk1 hpr U S hSg
  have hT := newton_rsum (P := P) (d := d) (s := s) S hSg hA
  rw [hT]
  have hsk := hs.2 k hk1
  rw [if_neg (not_lt.mpr hQ)]
  by_cases hkd' : k = d
  · rw [if_pos hkd']
    rcases had hkd' with h | h <;> simp [h]
  rw [if_neg hkd']
  set Q := qv p B k U S
  set D := dv p B k U S
  set T := ∑ j ∈ Ico 1 k, acoef P d j * s (k - j)
  set a := acoef P d k
  set mn := U.getD 0 0 * U.getD 0 0 * ((p ^ k : ℕ) : ℤ)
  have hmn : 0 < mn := by
    have h0 := fixU_head (levPred p B d k S)
    have : (0 : ℤ) < ((p ^ k : ℕ) : ℤ) := by exact_mod_cast pow_pos hp k
    exact mul_pos (mul_self_pos.mpr h0) this
  have hkpos : (0 : ℤ) < (k : ℤ) := by exact_mod_cast hk1
  -- the window for s_k
  have hx1 : -((Q + D) / mn) ≤ s k := by
    have : -s k ≤ (Q + D) / mn := (Int.le_ediv_iff_mul_le hmn).mpr (by nlinarith)
    omega
  have hx2 : s k ≤ (Q - D) / mn := (Int.le_ediv_iff_mul_le hmn).mpr (by nlinarith)
  have hlo' : -(((Q - D) / mn + T) / k) ≤ a := by
    have : -a ≤ ((Q - D) / mn + T) / k := (Int.le_ediv_iff_mul_le hkpos).mpr (by rw [hsk] at hx2; nlinarith)
    omega
  have hhi' : a ≤ (-(-((Q + D) / mn)) - T) / k :=
    (Int.le_ediv_iff_mul_le hkpos).mpr (by rw [hsk] at hx1; nlinarith)
  apply mem_candRange _ hhi'
  split_ifs with h1
  · exact max_le hlo' (ha1 h1 hkd')
  · exact hlo'

/-! ## Completeness of the tree -/

/-- The prefix list `[a₁, …, a_d]` of `P`. -/
noncomputable def aList (P : ℤ[X]) (d : ℕ) : List ℤ := (List.range d).map (fun j => acoef P d (j + 1))

theorem aOf_aList (P : ℤ[X]) (d : ℕ) {j : ℕ} (hj : 1 ≤ j) : aOf (aList P d) j = acoef P d j := by
  unfold aOf aList
  rw [if_neg (by omega)]
  by_cases h : j ≤ d
  · rw [getD_map_range _ (by omega)]; congr 1; omega
  · rw [List.getD_eq_default _ _ (by simp; omega)]
    simp [acoef, h]

theorem aOf_take (P : ℤ[X]) (d : ℕ) {j n : ℕ} (hj : 1 ≤ j) (hjn : j ≤ n) :
    aOf ((aList P d).take n) j = acoef P d j := by
  rw [← aOf_aList P d hj]
  unfold aOf
  rw [if_neg (by omega), if_neg (by omega)]
  simp only [List.getD_eq_getElem?_getD, List.getElem?_take]
  rw [if_pos (by omega)]

theorem leafOK_aList {P : ℤ[X]} {d p B K : ℕ} {s : ℕ → ℤ} (hs : NewtonSeq P d s)
    (hpr : IntPrune ((p : ℝ) / 2 ^ B) s) (hdK : d ≤ K) : leafOK d p B K (aList P d) = true := by
  unfold leafOK
  dsimp only
  rw [newtonList_spec hs K (fun j h1 _ => aOf_aList P d h1)]
  rw [List.all_eq_true]
  intro m hm
  rw [List.mem_range'_1] at hm
  have hm1 : 1 ≤ m := by omega
  unfold leafTest
  dsimp only
  set S := (List.range (K + 1)).map s
  have hSg : ∀ i, i < m → S.getD i 0 = s i := fun i hi => getD_map_range s (by omega)
  have hUl := Uof_length p B d hm1 S
  rw [qvF_eq hUl, dvF_eq hUl, getD_map_range s (by omega)]
  obtain ⟨h1, h2, h3⟩ := key_test hm1 hpr (Uof p B d m S) S hSg
  simp only [Bool.and_eq_true, decide_eq_true_eq]
  exact ⟨⟨h1, h2⟩, h3⟩

theorem enumT_complete {P : ℤ[X]} {d p B K nMax : ℕ} {s : ℕ → ℤ} (hs : NewtonSeq P d s)
    (hpr : IntPrune ((p : ℝ) / 2 ^ B) s) (hp : 0 < p) (hdK : d ≤ K)
    (ha1 : 2 ≤ d → 0 ≤ acoef P d 1) (had : acoef P d d = 1 ∨ acoef P d d = -1) :
    ∀ f k, f + k = d + 1 → 1 ≤ k →
      aList P d ∈ enumT d p B K nMax f k ((aList P d).take (k - 1)) := by
  intro f
  induction f with
  | zero =>
    intro k hfk _
    have hk : k - 1 = d := by omega
    rw [hk, List.take_of_length_le (by simp [aList]), enumT, keepLeaf, leafOK_aList hs hpr hdK,
      Bool.or_true]
    simp
  | succ f ih =>
    intro k hfk hk1
    rw [enumT, List.mem_flatMap]
    refine ⟨acoef P d k, node_mem hs hpr hp hk1 (by omega)
      (fun j h1 h2 => aOf_take P d h1 (by omega)) (fun h1 h2 => h1 ▸ ha1 (by omega)) (fun h => h ▸ had), ?_⟩
    have htake : (aList P d).take (k - 1) ++ [acoef P d k] = (aList P d).take (k + 1 - 1) := by
      rw [show k + 1 - 1 = (k - 1) + 1 by omega, List.take_succ]
      congr 1
      simp [aList, List.getElem?_range, show k - 1 < d by omega, show k - 1 + 1 = k by omega]
    rw [htake]
    exact ih (k + 1) (by omega) (by omega)

theorem candOf_aList {P : ℤ[X]} {d : ℕ} (hm : P.Monic) (hdeg : P.natDegree = d) :
    candOf d (aList P d) = cand P d := by
  unfold candOf cand
  apply List.map_congr_left
  intro i hi
  have hi' := List.mem_range.mp hi
  by_cases h : i = d
  · subst h; simp [aOf, ← hdeg, hm.coeff_natDegree]
  · rw [aOf_aList P d (by omega)]
    simp [acoef, show d - i ≤ d by omega, show d - (d - i) = i by omega]

/-! ## The search row for small degrees -/

/-- **A kernel-checkable search.**  If `searchCheck d p B K nMax = true` then `SearchClass d (p/2^B)`:
every monic irreducible `T` of degree `d` with `a₁ ≥ 0`, `a_d = ±1` passing all Toeplitz tests at
`ρ = p/2^B` is cyclotomic or a family member. -/
theorem searchClass_of_check {d p B K nMax : ℕ} (hd : 1 ≤ d) (hdK : d ≤ K) (hp : 0 < p)
    (h : searchCheck d p B K nMax = true) : SearchClass d ((p : ℝ) / 2 ^ B) := by
  unfold searchCheck at h
  refine searchClass_of_cert _ h ?_
  have hfst : ((survivors d p B K nMax).map (fun e => (e, mkTag nMax d e))).map Prod.fst
      = survivors d p B K nMax := by
    rw [List.map_map]; exact (List.map_congr_left (fun _ _ => rfl)).trans (List.map_id _)
  rw [hfst]
  intro P hm hdeg ha1 had s hs hpr
  unfold survivors
  refine List.mem_map.mpr ⟨aList P d, ?_, candOf_aList hm hdeg⟩
  have h1 : 2 ≤ d → 0 ≤ acoef P d 1 := fun _ => by simpa [acoef, hd] using ha1
  have h2 : acoef P d d = 1 ∨ acoef P d d = -1 := by simpa [acoef] using had
  have := enumT_complete (nMax := nMax) hs hpr hp hdK h1 h2 d 1 (by omega) le_rfl
  simpa using this

end BoydTeam.T5

#print axioms BoydTeam.T5.key_test
#print axioms BoydTeam.T5.enumT_complete
#print axioms BoydTeam.T5.searchClass_of_check
