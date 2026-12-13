import GodelMonodromy.BoydClean.Appendix.TrustedInputs

namespace BoydClean

open BoydTeam.T2 (StageSpec CellQ SplitTree progMem coverB s1Q s2Q x1Q x2Q L0q)

noncomputable section

theorem gridBounds_of_wellFormed {k : ℕ} {sp : StageSpec} (h : sp.wfB k = true) :
    0 < sp.ns ∧ 0 < sp.nx ∧ 0 ≤ sp.slo ∧ sp.slo ≤ sp.shi ∧ (k : ℚ) * sp.shi ≤ 1 := by
  obtain ⟨d0, d1, ns, nx⟩ := sp
  simp only [StageSpec.wfB, Bool.and_eq_true, decide_eq_true_eq] at h
  obtain ⟨⟨⟨⟨hns, hnx⟩, hd0⟩, hk⟩, h1⟩ := h
  have hd0' : (0 : ℚ) < d0 := by exact_mod_cast hd0
  have hk' : (k : ℚ) ≤ d0 := by exact_mod_cast hk
  refine ⟨hns, hnx, ?_, ?_, ?_⟩
  · cases d1 <;> simp [StageSpec.slo]
  · cases d1 with
    | none => simp only [StageSpec.slo, StageSpec.shi]; positivity
    | some e =>
      simp only [decide_eq_true_eq] at h1
      have he : (d0 : ℚ) ≤ e := by exact_mod_cast h1
      simp only [StageSpec.slo, StageSpec.shi]
      exact one_div_le_one_div_of_le hd0' he
  · simp only [StageSpec.shi]
    rw [mul_one_div, div_le_one hd0']
    exact hk'

theorem inverseDegree_mem_of_contains {sp : StageSpec} {d : ℕ} (hd0 : 0 < sp.d0)
    (h : sp.contains d = true) :
    ((sp.slo : ℚ) : ℝ) ≤ 1 / (d : ℝ) ∧ 1 / (d : ℝ) ≤ ((sp.shi : ℚ) : ℝ) := by
  obtain ⟨d0, d1, ns, nx⟩ := sp
  simp only [StageSpec.contains, Bool.and_eq_true, decide_eq_true_eq] at h
  obtain ⟨h0, h1⟩ := h
  simp only at hd0 h0
  have hd0' : (0 : ℝ) < d0 := by exact_mod_cast hd0
  have hle : (d0 : ℝ) ≤ d := by exact_mod_cast h0
  refine ⟨?_, ?_⟩
  · cases d1 with
    | none => simp only [StageSpec.slo]; push_cast; positivity
    | some e =>
      simp only [decide_eq_true_eq] at h1
      have he : (d : ℝ) ≤ e := by exact_mod_cast h1
      simp only [StageSpec.slo]
      push_cast
      exact one_div_le_one_div_of_le (lt_of_lt_of_le hd0' hle) he
  · simp only [StageSpec.shi]
    push_cast
    exact one_div_le_one_div_of_le hd0' hle

theorem exists_stage_of_coverB {k : ℕ} {specs : List StageSpec} {dmin D : ℕ}
    (hwf : specs.all (StageSpec.wfB k) = true) (hc : coverB specs dmin D = true) {d : ℕ}
    (hd : dmin ≤ d) :
    ∃ sp ∈ specs, ((sp.slo : ℚ) : ℝ) ≤ 1 / (d : ℝ) ∧ 1 / (d : ℝ) ≤ ((sp.shi : ℚ) : ℝ) := by
  simp only [coverB, Bool.and_eq_true, List.all_eq_true, List.mem_range, Bool.or_eq_true,
    decide_eq_true_eq, List.any_eq_true] at hc
  obtain ⟨hfin, ⟨spi, hspi, hinf⟩⟩ := hc
  have hd0 : ∀ sp ∈ specs, 0 < sp.d0 := by
    intro sp hsp
    have := List.all_eq_true.mp hwf sp hsp
    simp only [StageSpec.wfB, Bool.and_eq_true, decide_eq_true_eq] at this
    exact this.1.1.2
  rcases Nat.lt_or_ge D d with hD | hD
  · simp only [Option.isNone_iff_eq_none] at hinf
    refine ⟨spi, hspi, inverseDegree_mem_of_contains (hd0 spi hspi) ?_⟩
    simp only [StageSpec.contains, hinf.1, Bool.and_true, decide_eq_true_eq]
    omega
  · rcases hfin d (by omega) with h | ⟨sp, hsp, hcs⟩
    · omega
    · exact ⟨sp, hsp, inverseDegree_mem_of_contains (hd0 sp hsp) hcs⟩

theorem exists_unitGridIndex {t : ℝ} (ht0 : 0 ≤ t) (ht1 : t ≤ 1) {n : ℕ} (hn : 0 < n) :
    ∃ i < n, (i : ℝ) / n ≤ t ∧ t ≤ ((i : ℝ) + 1) / n := by
  have hn' : (0 : ℝ) < n := by exact_mod_cast hn
  by_cases h : t * n < n
  · refine ⟨⌊t * n⌋₊, ?_, ?_, ?_⟩
    · exact_mod_cast (Nat.floor_lt (mul_nonneg ht0 hn'.le)).mpr h
    · rw [div_le_iff₀ hn']
      exact Nat.floor_le (mul_nonneg ht0 hn'.le)
    · rw [le_div_iff₀ hn']
      exact (Nat.lt_floor_add_one _).le
  · have e : ((n - 1 : ℕ) : ℝ) + 1 = n := by rw [Nat.cast_sub (by omega)]; simp
    refine ⟨n - 1, by omega, ?_, ?_⟩
    · rw [div_le_iff₀ hn']
      push Not at h
      nlinarith
    · rw [e, div_self hn'.ne']
      exact ht1

theorem exists_gridIndex {a b t : ℝ} (ha : a ≤ t) (hb : t ≤ b) {n : ℕ} (hn : 0 < n) :
    ∃ i < n, a + (b - a) * i / n ≤ t ∧ t ≤ a + (b - a) * (i + 1) / n := by
  have hn' : (0 : ℝ) < n := by exact_mod_cast hn
  rcases eq_or_lt_of_le (ha.trans hb) with heq | hlt
  · subst heq
    exact ⟨0, hn, by simp; linarith, by simp; linarith⟩
  · have hd : 0 < b - a := by linarith
    obtain ⟨i, hi, h1, h2⟩ := exists_unitGridIndex (t := (t - a) / (b - a))
      (div_nonneg (by linarith) hd.le) ((div_le_one hd).mpr (by linarith)) hn
    refine ⟨i, hi, ?_, ?_⟩
    · rw [div_le_div_iff₀ hn' hd] at h1
      have : (b - a) * i / n ≤ t - a := by rw [div_le_iff₀ hn']; nlinarith
      linarith
    · rw [div_le_div_iff₀ hd hn'] at h2
      have : t - a ≤ (b - a) * (i + 1) / n := by rw [le_div_iff₀ hn']; nlinarith
      linarith

theorem exists_splitLeaf_containing (t : SplitTree) :
    ∀ (a b : ℚ) (x : ℝ), (a : ℝ) ≤ x → x ≤ b → ∃ p ∈ t.leaves a b, (p.1 : ℝ) ≤ x ∧ x ≤ p.2 := by
  induction t with
  | leaf => intro a b x h1 h2; exact ⟨(a, b), by simp [SplitTree.leaves], h1, h2⟩
  | node l r ihl ihr =>
    intro a b x h1 h2
    rcases le_total x (((a + b) / 2 : ℚ) : ℝ) with h | h
    · obtain ⟨p, hp, hp1, hp2⟩ := ihl a ((a + b) / 2) x h1 h
      exact ⟨p, by simp [SplitTree.leaves, hp], hp1, hp2⟩
    · obtain ⟨p, hp, hp1, hp2⟩ := ihr ((a + b) / 2) b x h h2
      exact ⟨p, by simp [SplitTree.leaves, hp], hp1, hp2⟩

theorem splitLeaf_within (t : SplitTree) :
    ∀ (a b : ℚ), a ≤ b → ∀ p ∈ t.leaves a b, a ≤ p.1 ∧ p.1 ≤ p.2 ∧ p.2 ≤ b := by
  induction t with
  | leaf =>
    intro a b hab p hp
    simp only [SplitTree.leaves, List.mem_singleton] at hp
    subst hp
    exact ⟨le_rfl, hab, le_rfl⟩
  | node l r ihl ihr =>
    intro a b hab p hp
    simp only [SplitTree.leaves, List.mem_append] at hp
    rcases hp with hp | hp
    · obtain ⟨h1, h2, h3⟩ := ihl a ((a + b) / 2) (by linarith) p hp
      exact ⟨h1, h2, by linarith⟩
    · obtain ⟨h1, h2, h3⟩ := ihr ((a + b) / 2) b (by linarith) p hp
      exact ⟨by linarith, h2, h3⟩

theorem exists_leaf_containing {k : ℕ} {slo shi : ℚ} {ns nx : ℕ} (T : ℕ → ℕ → SplitTree)
    (hns : 0 < ns) (hnx : 0 < nx) {s x : ℝ} (hlo : (slo : ℝ) ≤ s) (hhi : s ≤ shi) (hx0 : 0 < x)
    (hxt : x ≤ (L0q : ℝ) * (1 - k * s)) :
    ∃ c, progMem k slo shi ns nx T c ∧
      (c.s1 : ℝ) ≤ s ∧ s ≤ c.s2 ∧ (c.x1 : ℝ) ≤ x ∧ x ≤ c.x2 := by
  obtain ⟨i, hi, hi1, hi2⟩ := exists_gridIndex hlo hhi hns
  have es1 : ((s1Q slo shi ns i : ℚ) : ℝ) = slo + (shi - slo) * i / ns := by
    simp only [s1Q]; push_cast; ring
  have es2 : ((s2Q slo shi ns i : ℚ) : ℝ) = slo + (shi - slo) * (i + 1) / ns := by
    simp only [s2Q]; push_cast; ring
  have hL : (0 : ℝ) ≤ (L0q : ℝ) := by unfold L0q; norm_num
  have htop : x ≤ (L0q : ℝ) * (1 - k * ((s1Q slo shi ns i : ℚ) : ℝ)) := by
    rw [es1]
    refine hxt.trans (mul_le_mul_of_nonneg_left ?_ hL)
    have := mul_le_mul_of_nonneg_left hi1 (Nat.cast_nonneg (α := ℝ) k)
    linarith
  obtain ⟨j, hj, hj1, hj2⟩ := exists_gridIndex hx0.le htop hnx
  have ex1 : ((x1Q k slo shi ns nx i j : ℚ) : ℝ) =
      0 + ((L0q : ℝ) * (1 - k * ((s1Q slo shi ns i : ℚ) : ℝ)) - 0) * j / nx := by
    simp only [x1Q]; push_cast; ring
  have ex2 : ((x2Q k slo shi ns nx i j : ℚ) : ℝ) =
      0 + ((L0q : ℝ) * (1 - k * ((s1Q slo shi ns i : ℚ) : ℝ)) - 0) * (j + 1) / nx := by
    simp only [x2Q, s1Q]; push_cast; ring
  obtain ⟨p, hp, hp1, hp2⟩ := exists_splitLeaf_containing (T i j) _ _ x
    (ex1 ▸ hj1) (ex2 ▸ hj2)
  exact ⟨⟨s1Q slo shi ns i, s2Q slo shi ns i, p.1, p.2⟩, ⟨i, hi, j, hj, rfl, rfl, hp⟩,
    es1 ▸ hi1, es2 ▸ hi2, hp1, hp2⟩

theorem leaf_x2_mem_unitInterval {k : ℕ} {slo shi : ℚ} {ns nx : ℕ} {T : ℕ → ℕ → SplitTree}
    {c : CellQ} (h0 : 0 ≤ slo) (h1 : slo ≤ shi) (hk : (k : ℚ) * shi ≤ 1)
    (hc : progMem k slo shi ns nx T c) : 0 ≤ c.x2 ∧ c.x2 ≤ 1 := by
  obtain ⟨i, hi, j, hj, -, -, hcl⟩ := hc
  have hns : (0 : ℚ) < ns := by exact_mod_cast (Nat.zero_le i).trans_lt hi
  have hnx : (0 : ℚ) < nx := by exact_mod_cast (Nat.zero_le j).trans_lt hj
  have hi' : (i : ℚ) + 1 ≤ ns := by exact_mod_cast hi
  have hj' : (j : ℚ) + 1 ≤ nx := by exact_mod_cast hj
  have hf0 : 0 ≤ (shi - slo) * i / ns :=
    div_nonneg (mul_nonneg (by linarith) (Nat.cast_nonneg _)) hns.le
  have hf1 : (shi - slo) * i / ns ≤ shi - slo := by rw [div_le_iff₀ hns]; nlinarith
  have hk0 : (0 : ℚ) ≤ k := Nat.cast_nonneg _
  have hks : (k : ℚ) * s1Q slo shi ns i ≤ 1 :=
    (mul_le_mul_of_nonneg_left (by simp only [s1Q]; linarith) hk0).trans hk
  have hks0 : 0 ≤ (k : ℚ) * s1Q slo shi ns i :=
    mul_nonneg hk0 (by simp only [s1Q]; linarith)
  have hL : (0 : ℚ) ≤ L0q ∧ L0q ≤ 1 := by unfold L0q; norm_num
  have ht0 : 0 ≤ L0q * (1 - k * s1Q slo shi ns i) := mul_nonneg hL.1 (by linarith)
  have ht1 : L0q * (1 - k * s1Q slo shi ns i) ≤ 1 := by nlinarith
  have hq : (j : ℚ) / nx ≤ ((j : ℚ) + 1) / nx := by gcongr; linarith
  have hq0 : 0 ≤ (j : ℚ) / nx := by positivity
  have hq1 : ((j : ℚ) + 1) / nx ≤ 1 := by rw [div_le_one hnx]; exact hj'
  have e1 : x1Q k slo shi ns nx i j = L0q * (1 - k * s1Q slo shi ns i) * ((j : ℚ) / nx) := by
    simp only [x1Q]; ring
  have e2 : x2Q k slo shi ns nx i j =
      L0q * (1 - k * s1Q slo shi ns i) * (((j : ℚ) + 1) / nx) := by
    simp only [x2Q, s1Q]; ring
  have hab : x1Q k slo shi ns nx i j ≤ x2Q k slo shi ns nx i j := by
    rw [e1, e2]; exact mul_le_mul_of_nonneg_left hq ht0
  obtain ⟨l1, l2, l3⟩ := splitLeaf_within (T i j) _ _ hab _ hcl
  have hx1 : 0 ≤ x1Q k slo shi ns nx i j := by rw [e1]; exact mul_nonneg ht0 hq0
  have hx2 : x2Q k slo shi ns nx i j ≤ 1 := by rw [e2]; nlinarith
  exact ⟨by linarith, by linarith⟩

theorem sinh_le_sinhTaylorUpper {x : ℝ} (h0 : 0 ≤ x) (h1 : x ≤ 1) :
    Real.sinh x ≤ x + x ^ 3 / 6 + x ^ 5 / 120 + x ^ 7 / 5040 + 2 * x ^ 9 / 362880 := by
  have ha : |x| ≤ 1 := by rw [abs_of_nonneg h0]; exact h1
  have hb : |-x| ≤ 1 := by rw [abs_neg]; exact ha
  have e1 := Real.exp_bound ha (n := 10) (by norm_num)
  have e2 := Real.exp_bound hb (n := 10) (by norm_num)
  rw [abs_neg, abs_of_nonneg h0] at e2
  rw [abs_of_nonneg h0] at e1
  simp only [Finset.sum_range_succ, Finset.sum_range_zero, Nat.factorial] at e1 e2
  norm_num at e1 e2
  have u1 := (abs_le.mp e1).2
  have u2 := (abs_le.mp e2).1
  have hx10 : x ^ 10 ≤ x ^ 9 := pow_le_pow_of_le_one h0 h1 (by norm_num)
  have hx9 : 0 ≤ x ^ 9 := pow_nonneg h0 9
  rw [Real.sinh_eq]
  nlinarith

theorem lt_roundUp7 (v : ℚ) : v < roundUp7 v := by
  have hN : (0 : ℚ) < ((10 ^ 7 : ℕ) : ℚ) := by norm_num
  unfold roundUp7 truncTowardZero
  rw [lt_div_iff₀ hN]
  split_ifs
  · linarith [Int.sub_one_lt_floor (v * ((10 ^ 7 : ℕ) : ℚ))]
  · linarith [Int.le_ceil (v * ((10 ^ 7 : ℕ) : ℚ))]

theorem sinh_le_cellSinhBound {k : ℕ} {slo shi : ℚ} {ns nx : ℕ} {T : ℕ → ℕ → SplitTree}
    {c : CellQ} (h0 : 0 ≤ slo) (h1 : slo ≤ shi) (hk : (k : ℚ) * shi ≤ 1)
    (hc : progMem k slo shi ns nx T c) : Real.sinh (c.x2 : ℝ) ≤ (cellSinhUpper c : ℝ) := by
  obtain ⟨hx0, hx1⟩ := leaf_x2_mem_unitInterval h0 h1 hk hc
  have hs := sinh_le_sinhTaylorUpper (x := ((c.x2 : ℚ) : ℝ)) (by exact_mod_cast hx0)
    (by exact_mod_cast hx1)
  have hr : ((sinhUpper9 c.x2 : ℚ) : ℝ) < ((roundUp7 (sinhUpper9 c.x2) : ℚ) : ℝ) := by
    exact_mod_cast lt_roundUp7 _
  have he : ((sinhUpper9 c.x2 : ℚ) : ℝ) = (c.x2 : ℝ) + (c.x2 : ℝ) ^ 3 / 6 + (c.x2 : ℝ) ^ 5 / 120 +
      (c.x2 : ℝ) ^ 7 / 5040 + 2 * (c.x2 : ℝ) ^ 9 / 362880 := by
    simp only [sinhUpper9]; push_cast; ring
  show Real.sinh ((c.x2 : ℚ) : ℝ) ≤ ((roundUp7 (sinhUpper9 c.x2) : ℚ) : ℝ)
  linarith

end

end BoydClean
