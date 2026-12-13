import GodelMonodromy.BoydClean.Appendix.CoefficientLists
import GodelMonodromy.BoydClean.Appendix.FractionFreeSchur
import GodelMonodromy.BoydTeam.T8.DPTCheck

namespace BoydClean

open BoydTeam.T8.DPT (CI subP addP mulP iterL polys bok bdiv rawN rawD iniN iniD sq2 killAny
  killUp killDown nodeChk nonneg nonpos divOK pdivG)

noncomputable section

theorem getD_map_of_lt {α β : Type*} (g : α → β) (R : List α) (d : α) (d' : β) (j : ℕ)
    (hj : j < R.length) :
    (R.map g).getD j d' = g (R.getD j d) := by
  rw [List.getD_eq_getElem _ _ (by simpa using hj), List.getD_eq_getElem _ _ hj, List.getElem_map]

theorem getD_map_range_of_lt {β : Type*} (F : ℕ → β) (n j : ℕ) (d : β) (hj : j < n) :
    ((List.range n).map F).getD j d = F j := by
  rw [List.getD_eq_getElem _ _ (by simpa using hj), List.getElem_map, List.getElem_range]

theorem getD_mem_of_lt {α : Type*} (R : List α) (d : α) (j : ℕ) (hj : j < R.length) :
    R.getD j d ∈ R := by
  rw [List.getD_eq_getElem _ _ hj]; exact List.getElem_mem hj

theorem getD_append_singleton_of_lt (q : List ℤ) (x : ℤ) (i : ℕ) (hi : i < q.length) :
    (q ++ [x]).getD i 0 = q.getD i 0 := by
  rw [List.getD_eq_getElem _ _ (by simp; omega), List.getD_eq_getElem _ _ hi,
    List.getElem_append_left]

theorem getD_append_singleton_length (q : List ℤ) (x : ℤ) : (q ++ [x]).getD q.length 0 = x := by
  rw [List.getD_eq_getElem _ _ (by simp)]; simp

theorem iterL_evalCoeffs (u : ℕ → ℤ) (c : ℝ) : ∀ (f i : ℕ) (prev : List ℤ) (N D : List (List ℤ))
    (PN PD : List ℤ), N.length = f + 1 →
    (∀ j < f + 1, evalCoeffs (N.getD j []) c = ffNum u c i j ∧
      evalCoeffs (D.getD j []) c = ffDen u c i j) →
    evalCoeffs prev c = ffPivot u c i → (∀ i' < i + f, LevelInside u c i') →
    iterL f prev N D = some (PN, PD) →
    evalCoeffs PN c = ffNum u c (i + f) 0 ∧ evalCoeffs PD c = ffDen u c (i + f) 0
  | 0, i, prev, N, D, PN, PD, _, hev, _, _, h => by
    simp only [iterL, Option.some.injEq, Prod.mk.injEq] at h
    obtain ⟨rfl, rfl⟩ := h
    exact hev 0 (by omega)
  | f + 1, i, prev, N, D, PN, PD, hlen, hev, hprev, ht, h => by
    simp only [iterL] at h
    split_ifs at h with hb
    simp only [Bool.and_eq_true] at hb
    obtain ⟨hbN, hbD⟩ := hb
    have hP : 0 < ffPivot u c i := (ffDen_pos u c i (fun i' hi' => ht i' (by omega))).2
    have hlenR : (rawN N D).length = f + 1 := by simp [rawN, hlen]
    have hlenR' : (rawD N D).length = f + 1 := by simp [rawD, hlen]
    have e0 := hev 0 (by omega)
    have key : ∀ (R : List (List ℤ)), bok prev R = true → ∀ j < R.length,
        evalCoeffs ((bdiv prev R).getD j []) c * ffPivot u c i = evalCoeffs (R.getD j []) c := by
      intro R hR j hj
      rw [bdiv, getD_map_of_lt _ _ [] [] j hj, ← hprev]
      exact evalCoeffs_of_divOK (List.all_eq_true.mp hR _ (getD_mem_of_lt R [] j hj)) c
    have ih := iterL_evalCoeffs u c f (i + 1) (D.getD 0 []) (bdiv prev (rawN N D))
      (bdiv prev (rawD N D)) PN PD (by simp [bdiv, hlenR]) ?_ (by rw [e0.2, ffPivot_succ])
      (fun i' hi' => ht i' (by omega)) h
    · rw [show i + (f + 1) = i + 1 + f by omega]; exact ih
    · intro j hj
      constructor
      · have k1 := key _ hbN j (by omega)
        have hr : (rawN N D).getD j [] = subP (mulP (D.getD 0 []) (N.getD (j + 1) []))
            (mulP (N.getD 0 []) (D.getD (j + 1) [])) := by
          unfold rawN; exact getD_map_range_of_lt _ _ _ _ (by omega)
        rw [hr, evalCoeffs_subP, evalCoeffs_mulP, evalCoeffs_mulP, e0.1, e0.2,
          (hev (j + 1) (by omega)).1, (hev (j + 1) (by omega)).2] at k1
        rw [ffNum_succ, eq_div_iff hP.ne', k1]
      · have k1 := key _ hbD j (by omega)
        have hr : (rawD N D).getD j [] = subP (mulP (D.getD 0 []) (D.getD j []))
            (mulP (N.getD 0 []) (N.getD j [])) := by
          unfold rawD; exact getD_map_range_of_lt _ _ _ _ (by omega)
        rw [hr, evalCoeffs_subP, evalCoeffs_mulP, evalCoeffs_mulP, e0.1, e0.2,
          (hev j (by omega)).1, (hev j (by omega)).2] at k1
        rw [ffDen_succ, eq_div_iff hP.ne', k1]

theorem polys_evalCoeffs {q : List ℤ} (hq : q ≠ []) {PN PD : List ℤ} (h : polys q = some (PN, PD))
    (u : ℕ → ℤ) (hu : ∀ i < q.length, u i = q.getD i 0) (c : ℝ)
    (ht : ∀ i < q.length - 1, LevelInside u c i) :
    evalCoeffs PN c = ffNum u c (q.length - 1) 0 ∧
      evalCoeffs PD c = ffDen u c (q.length - 1) 0 := by
  have hl : 0 < q.length := List.length_pos_of_ne_nil hq
  have := iterL_evalCoeffs u c (q.length - 1) 0 [1] (iniN q) (iniD q.length) PN PD
    (by simp [iniN]; omega) ?_ (by simp [ffPivot_zero]) (by simpa using ht) h
  · simpa using this
  · intro j hj
    have hj' : j < q.length := by omega
    constructor
    · rw [iniN, getD_map_range_of_lt _ _ _ _ hj', ffNum_zero]
      split_ifs with h0
      · subst h0; simp [hu 0 hl]
      · simp [hu j hj', hu (j - 1) (by omega)]; ring
    · rw [iniD, getD_map_range_of_lt _ _ _ _ hj', ffDen_zero]
      split_ifs <;> simp

theorem sq_le_sq_of_sq2 {I : CI} {a b : List ℤ} (h : sq2 I a b = true) {c : ℝ} (h1 : I.lo ≤ c)
    (h2 : c ≤ I.hi) : evalCoeffs b c ^ 2 ≤ evalCoeffs a c ^ 2 := by
  simp only [sq2, Bool.or_eq_true, Bool.and_eq_true] at h
  rcases h with ⟨hA, hB⟩ | ⟨hA, hB⟩
  · have e1 := evalCoeffs_nonneg_of_nonneg hA h1 h2; have e2 := evalCoeffs_nonneg_of_nonneg hB h1 h2
    rw [evalCoeffs_subP] at e1; rw [evalCoeffs_addP] at e2
    nlinarith
  · have e1 := evalCoeffs_nonpos_of_nonpos hA h1 h2; have e2 := evalCoeffs_nonpos_of_nonpos hB h1 h2
    rw [evalCoeffs_subP] at e1; rw [evalCoeffs_addP] at e2
    nlinarith

theorem exists_polys_of_killAny {I : CI} {facs : List (List ℤ × List ℤ)} {q : List ℤ}
    (h : killAny I facs q = true) {c : ℝ} (h1 : I.lo ≤ c) (h2 : c ≤ I.hi) :
    ∃ PN PD, polys q = some (PN, PD) ∧ evalCoeffs PD c ^ 2 ≤ evalCoeffs PN c ^ 2 := by
  unfold killAny at h
  split at h
  · exact absurd h (by simp)
  · rename_i PN PD hpq
    refine ⟨PN, PD, hpq, ?_⟩
    split at h
    · exact sq_le_sq_of_sq2 h h1 h2
    · rename_i m _
      simp only [Bool.and_eq_true] at h
      obtain ⟨⟨ha, hb⟩, hs⟩ := h
      have e1 := evalCoeffs_of_divOK ha c
      have e2 := evalCoeffs_of_divOK hb c
      have := sq_le_sq_of_sq2 hs h1 h2
      rw [← e1, ← e2, mul_pow, mul_pow]
      exact mul_le_mul_of_nonneg_right this (sq_nonneg _)

theorem false_of_killAny {I : CI} {facs : List (List ℤ × List ℤ)} {q : List ℤ} (hq : q ≠ [])
    (hl : q.length ≤ 8) (h : killAny I facs q = true) {c : ℝ} (h1 : I.lo ≤ c) (h2 : c ≤ I.hi)
    (u : ℕ → ℤ) (hu : ∀ i < q.length, u i = q.getD i 0) (ha : InsideThroughSeven u c) : False := by
  obtain ⟨PN, PD, hp, hsq⟩ := exists_polys_of_killAny h h1 h2
  obtain ⟨eN, eD⟩ := polys_evalCoeffs hq hp u hu c (fun i hi => ha i (by omega))
  have := ha (q.length - 1) (by omega)
  unfold LevelInside at this
  rw [← eN, ← eD] at this
  linarith

theorem false_of_nodeChk (I : CI) (facs : List (List ℤ × List ℤ)) (tbl : List (List ℤ × ℤ × ℕ))
    {c : ℝ} (hc0 : 0 < c) (h1 : I.lo ≤ c) (h2 : c ≤ I.hi) :
    ∀ (f : ℕ) (q : List ℤ), q ≠ [] → nodeChk I facs tbl f q = true →
      ∀ u : ℕ → ℤ, (∀ i < q.length, u i = q.getD i 0) → InsideThroughSeven u c → False
  | 0, q, hq, h, u, hu, ha => by
    simp only [nodeChk, Bool.and_eq_true, decide_eq_true_eq] at h
    exact false_of_killAny hq h.1 h.2 h1 h2 u hu ha
  | f + 1, q, hq, h, u, hu, ha => by
    simp only [nodeChk] at h
    split at h
    · simp only [Bool.and_eq_true, decide_eq_true_eq] at h
      exact false_of_killAny hq h.1 h.2 h1 h2 u hu ha
    · rename_i lo n _
      simp only [Bool.and_eq_true, decide_eq_true_eq, List.all_eq_true, List.mem_range] at h
      obtain ⟨⟨⟨hlen, hdown⟩, hup⟩, hkids⟩ := h
      set L := q.length with hL
      have hqL : 0 < L := List.length_pos_of_ne_nil hq
      have htL : ∀ i < L, LevelInside u c i := fun i hi => ha i (by omega)
      obtain ⟨hD0, -⟩ := ffDen_pos u c L htL
      have hAL := ha L (by omega)
      unfold LevelInside at hAL
      have hagree : ∀ x : ℤ, ∀ i < L, u i = (fun j => if j = L then x else u j) i := by
        intro x i hi; simp [show i ≠ L by omega]
      have hmod : ∀ x : ℤ, ∀ PN PD, polys (q ++ [x]) = some (PN, PD) →
          ∃ A : ℝ, 0 < A ∧ evalCoeffs PD c = ffDen u c L 0 ∧
            ffNum u c L 0 - evalCoeffs PN c = A * ((u L : ℝ) - x) := by
        intro x PN PD hp
        set u' : ℕ → ℤ := fun j => if j = L then x else u j with hu'def
        have hag := hagree x
        have hu' : ∀ i < (q ++ [x]).length, u' i = (q ++ [x]).getD i 0 := by
          intro i hi
          simp only [List.length_append, List.length_singleton] at hi
          rcases Nat.lt_succ_iff_lt_or_eq.mp hi with hi | hi
          · rw [getD_append_singleton_of_lt q x i hi, ← hu i hi]; simp [u', show i ≠ L by omega]
          · rw [hi, getD_append_singleton_length]; simp [u', hL]
        have ht' := levelInside_of_agree hc0 hag htL
        obtain ⟨eN, eD⟩ := polys_evalCoeffs (by simp) hp u' hu' c (by simpa [hL] using ht')
        obtain ⟨-, hDe, A, hA, hdiff⟩ := ffNum_affine_in_last u u' c hc0 L hag htL
        simp only [List.length_append, List.length_singleton, Nat.add_sub_cancel, ← hL] at eN eD
        refine ⟨A, hA, by rw [eD, hDe], ?_⟩
        rw [eN, hdiff]; simp [u']
      by_cases hlo : u L < lo
      · unfold killDown at hdown
        split at hdown
        · exact absurd hdown (by simp)
        · rename_i PN PD hp
          obtain ⟨A, hA, eD, ed⟩ := hmod (lo - 1) PN PD hp
          have hs := evalCoeffs_nonpos_of_nonpos hdown h1 h2
          rw [evalCoeffs_addP] at hs
          have hv : (u L : ℝ) - ((lo - 1 : ℤ) : ℝ) ≤ 0 := by
            have : u L ≤ lo - 1 := by omega
            have : ((u L : ℤ) : ℝ) ≤ ((lo - 1 : ℤ) : ℝ) := by exact_mod_cast this
            linarith
          have hm : A * ((u L : ℝ) - ((lo - 1 : ℤ) : ℝ)) ≤ 0 :=
            mul_nonpos_of_nonneg_of_nonpos hA.le hv
          have hR : ffNum u c L 0 ≤ -ffDen u c L 0 := by linarith
          nlinarith
      by_cases hhi : lo + n ≤ u L
      · unfold killUp at hup
        split at hup
        · exact absurd hup (by simp)
        · rename_i PN PD hp
          obtain ⟨A, hA, eD, ed⟩ := hmod (lo + n) PN PD hp
          have hs := evalCoeffs_nonneg_of_nonneg hup h1 h2
          rw [evalCoeffs_subP] at hs
          have hv : 0 ≤ (u L : ℝ) - ((lo + n : ℤ) : ℝ) := by
            have : ((lo + n : ℤ) : ℝ) ≤ ((u L : ℤ) : ℝ) := by exact_mod_cast hhi
            linarith
          have hm : 0 ≤ A * ((u L : ℝ) - ((lo + n : ℤ) : ℝ)) := mul_nonneg hA.le hv
          have hR : ffDen u c L 0 ≤ ffNum u c L 0 := by linarith
          nlinarith
      have hi : (u L - lo).toNat < n := by omega
      have hv : lo + (((u L - lo).toNat : ℕ) : ℤ) = u L := by omega
      refine false_of_nodeChk I facs tbl hc0 h1 h2 f (q ++ [lo + ((u L - lo).toNat : ℕ)]) (by simp)
        (hkids _ hi) u ?_ ha
      intro i hi'
      simp only [List.length_append, List.length_singleton] at hi'
      rcases Nat.lt_succ_iff_lt_or_eq.mp hi' with hi' | hi'
      · rw [getD_append_singleton_of_lt _ _ i hi', hu i hi']
      · rw [hi', getD_append_singleton_length]; exact hv.symm

end

end BoydClean
