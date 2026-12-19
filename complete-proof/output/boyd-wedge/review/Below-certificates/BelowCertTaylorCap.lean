import BelowCertTaylorLog
import BelowCertBridge

namespace BoydClean.BelowCert.Taylor

open BoydClean.Below BoydClean.Nine

set_option maxHeartbeats 0

def covers (l : ℤ) : List (ℤ × ℤ) → Bool
  | [] => decide (l = unit)
  | (a,b) :: cs => decide (l = a) && (decide (a ≤ b) && covers b cs)

theorem covered (l : ℤ) (cs : List (ℤ × ℤ)) (hc : covers l cs = true) (hne : cs ≠ [])
    {t : ℝ} (hl : (l : ℝ)/unit ≤ t) (hu : t ≤ 1) :
    ∃ (a b : ℤ), (a,b) ∈ cs ∧ (a : ℝ)/unit ≤ t ∧ t ≤ (b : ℝ)/unit := by
  induction cs generalizing l with
  | nil => exact (hne rfl).elim
  | cons p ps ih =>
    rcases p with ⟨a,b⟩
    simp only [covers, Bool.and_eq_true, decide_eq_true_eq] at hc
    rw [hc.1] at hl
    by_cases h : t ≤ (b : ℝ)/unit
    · exact ⟨a,b,List.mem_cons_self ..,hl,h⟩
    · have hps : ps ≠ [] := by
        intro he
        subst ps
        have he' : b = unit := of_decide_eq_true hc.2.2
        exact h (by simpa [he', unit_pos.ne'] using hu)
      obtain ⟨j,k,hjk,hj,hk⟩ := ih b hc.2.2 hps (le_of_not_ge h)
      exact ⟨j,k,List.mem_cons_of_mem _ hjk,hj,hk⟩

private theorem affine_coord {l u : ℤ} {t : ℝ} (hl : (l : ℝ)/unit ≤ t)
    (hu : t ≤ (u : ℝ)/unit) :
    let c := (l+u)/2
    let h := u-c
    ∃ x : ℝ, |x| ≤ 1 ∧ t = (c : ℝ)/unit+(h : ℝ)/unit*x := by
  let c : ℤ := (l+u)/2
  let h := u-c
  have hl' : l ≤ u := by
    have h := (div_le_div_iff_of_pos_right unit_pos).mp (hl.trans hu)
    exact_mod_cast h
  have hc : c-h ≤ l := by dsimp [c,h]; omega
  have hh : 0 ≤ h := by dsimp [c,h]; omega
  have he : c+h = u := by dsimp [h]; omega
  have hleft : ((c : ℝ) - (h : ℝ))/unit ≤ t := by
    have hc' : (c : ℝ) - (h : ℝ) ≤ l := by exact_mod_cast hc
    exact (div_le_div_of_nonneg_right hc' unit_pos.le).trans hl
  have hright : t ≤ ((c : ℝ)+(h : ℝ))/unit := by
    simpa only [← Int.cast_add, he] using hu
  by_cases hz : h = 0
  · refine ⟨0, by norm_num, ?_⟩
    have h1 : t ≤ (c : ℝ)/unit := by simpa [hz] using hright
    have h2 : (c : ℝ)/unit ≤ t := by simpa [hz] using hleft
    simpa using le_antisymm h1 h2
  · have hh' : (0 : ℝ) < (h : ℝ)/unit := div_pos (by exact_mod_cast lt_of_le_of_ne hh (Ne.symm hz)) unit_pos
    refine ⟨(t-(c : ℝ)/unit)/((h : ℝ)/unit), ?_, ?_⟩
    · rw [abs_le]
      constructor
      · apply (le_div_iff₀ hh').2
        rw [sub_div] at hleft
        linarith only [hleft]
      · apply (div_le_iff₀ hh').2
        rw [add_div] at hright
        linarith only [hright]
    · change t = (c : ℝ)/unit+(h : ℝ)/unit*((t-(c : ℝ)/unit)/((h : ℝ)/unit))
      rw [mul_div_cancel₀ _ hh'.ne']
      ring

noncomputable def LogData (ws : List (FixedPoly × ℕ)) (data : List (List ℝ × ℕ)) : Prop :=
  List.Forall₂ (fun (p,k) (q,v) => k = v ∧ FixedPoly.Rep p q) ws data

noncomputable def logTerms (qs : List (List ℝ × ℕ)) (t : ℝ) : ℝ :=
  (qs.map fun (p,w) => (w : ℝ)*Real.log (horner p t)).sum

theorem estimate_sound {g : FixedPoly} {gs : List ℝ} {ws : List (FixedPoly × ℕ)}
    {qs : List (List ℝ × ℕ)} (hg : FixedPoly.Rep g gs) (hw : LogData ws qs)
    {c h : ℤ} {x : ℝ} (hx : |x| ≤ 1)
    (hn : ∀ q ∈ qs, 0 < horner q.1 ((c : ℝ)/unit+(h : ℝ)/unit*x)) :
    horner gs ((c : ℝ)/unit+(h : ℝ)/unit*x) + logTerms qs ((c : ℝ)/unit+(h : ℝ)/unit*x)
      ≤ (estimate g ws c h : ℝ)/unit := by
  let t := (c : ℝ)/unit+(h : ℝ)/unit*x
  let f := fun (m : Model) (p : FixedPoly × ℕ) => m.add ((logModel (translated p.1 c h)).scale p.2)
  have hfold {m : Model} {y : ℝ} (hm : m.Above x y) :
      (ws.foldl f m).Above x (y+logTerms qs t) := by
    induction hw generalizing m y with
    | nil => simpa [logTerms] using hm
    | @cons p q ps qs hp _ ih =>
      rcases p with ⟨p,w⟩
      rcases q with ⟨q,v⟩
      obtain ⟨rfl,hq⟩ := hp
      have h := logModel_above (translated_holds hq hx c h) hx (hn _ (List.mem_cons_self ..))
      have hb := Model.above_add hm (Model.above_scale h w)
      have ht := ih (fun q hq => hn q (List.mem_cons_of_mem _ hq)) hb
      simpa only [f, logTerms, List.map_cons, List.sum_cons, List.foldl_cons, add_assoc] using ht
  exact Model.above_upper (hfold (Model.above_of_holds (translated_holds hg hx c h))) hx

theorem log_horner_cap {g : FixedPoly} {gs : List ℝ} {ws : List (FixedPoly × ℕ)}
    {qs : List (List ℝ × ℕ)} (hg : FixedPoly.Rep g gs) (hw : LogData ws qs)
    {b : ℤ} {cs : List (ℤ × ℤ)} (hc : covers (-unit) cs = true)
    (hcheck : cellsOK g ws b cs = true) {t : ℝ} (ht : |t| ≤ 1)
    (hn : ∀ q ∈ qs, 0 < horner q.1 t) : horner gs t + logTerms qs t ≤ (b : ℝ)/unit := by
  have hne : cs ≠ [] := by
    intro he
    subst cs
    have h : -unit = unit := of_decide_eq_true hc
    have hp : (0 : ℤ) < unit := by exact_mod_cast unit_pos
    omega
  obtain ⟨a,d,had,hta,htd⟩ := covered (-unit) cs hc hne
    (by simpa [unit_pos.ne'] using (abs_le.mp ht).1) (abs_le.mp ht).2
  let c := (a+d)/2
  let h := d-c
  obtain ⟨x,hx,he⟩ := affine_coord hta htd
  have hd := List.all_eq_true.mp hcheck (a,d) had
  simp only [Bool.and_eq_true, decide_eq_true_eq] at hd
  have hbd : estimate g ws c h ≤ b := hd.2
  have he' : t = (c : ℝ)/unit+(h : ℝ)/unit*x := he
  rw [he'] at hn ⊢
  exact (estimate_sound hg hw hx hn).trans
    (div_le_div_of_nonneg_right (by exact_mod_cast hbd) unit_pos.le)

end BoydClean.BelowCert.Taylor

#print axioms BoydClean.BelowCert.Taylor.log_horner_cap
