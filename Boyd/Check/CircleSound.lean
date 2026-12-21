import Boyd.Check.Bridge
import AnalyticTools.CertifiedArithmetic.CosineData
import AnalyticTools.CertifiedArithmetic.LogModel

open CertCheck

namespace BoydClean.BelowCert

open BoydClean.Below BoydClean.Nine

local notation "U" => ((Taylor.unit : ℤ) : ℝ)

noncomputable def potential (gs : List ℤ) (ws : Weights) (z : ℂ) : ℝ :=
  (polyValue gs z).re + weightedLogs ws z

private theorem polyValue_of_auxNonzero {r : Row} {ws : Weights} (he : r.auxiliary = auxData ws)
    {z : ℂ} (hz : r.AuxNonzero z) : ∀ p ∈ ws, polyValue p.1 z ≠ 0 := by
  intro p hp
  rw [polyValue_eq]
  exact hz (auxEntry p) (by rw [he]; exact List.mem_map_of_mem hp)

private theorem weightedLogs_scaled (ws : Weights) (z : ℂ) :
    weightedLogs ws z = (200000000 : ℝ) *
      ((auxData ws).map (fun q => (q.weight : ℝ) * Real.log ‖AnalyticTools.Trace.evalAux q.polynomial z‖)).sum := by
  induction ws with
  | nil => simp [weightedLogs, auxData]
  | cons p ps ih =>
    simp only [weightedLogs, auxData, auxEntry, List.map_cons, List.sum_cons, polyValue_eq,
      Real.log_pow, Rat.cast_div, Rat.cast_natCast, Rat.cast_ofNat] at ih ⊢
    rw [mul_add, ← ih]
    ring

private theorem potential_scaled (r : Row) (gs : List ℤ) (ws : Weights) (ha : r.auxiliary = auxData ws)
    (hg : ∀ z : ℂ, polyValue gs z = (200000000 : ℂ) *
      (z + ∑ j ∈ Finset.Icc 2 r.N, (r.gamma j : ℂ) * z ^ j))
    (z : ℂ) : potential gs ws z = 200000000 * r.V z := by
  rw [potential, hg, weightedLogs_scaled, Row.V, ha, mul_add]
  norm_num [Complex.mul_re]
  ring

namespace TK

open CertCheck.TK
open Taylor (horner FixedPoly.Rep LogData logTerms)

variable {x : ℝ}

theorem translated_holds (hx : |x| ≤ 1) {p : FixedPoly} {vs : List ℝ} (hp : FixedPoly.Rep p.val vs)
    (c h : Signed) : (translated p c h).Holds x (horner vs ((c.val + h.val * x) / U)) := by
  unfold FixedPoly.val at hp
  rw [FixedPoly.Rep, List.forall₂_map_left_iff] at hp
  unfold translated horner
  suffices ∀ m y, m.Holds x y →
      (p.foldl (fun (m : Model) (a, e) => ((m.linear c h).add ⟨Coeffs.constant a, e⟩).force id) m).Holds x
        (vs.foldl (fun y a => y * ((c.val + h.val * x) / U) + a) y) from
    this _ 0 (by simpa [zero] using point_holds (x := x) zero)
  induction hp with
  | nil => exact fun _ _ h => h
  | @cons ae v _ _ hv _ ih =>
    rcases ae with ⟨a, e⟩
    intro m y hm
    apply ih
    have hcoeff : (⟨Coeffs.constant a, e⟩ : Model).Holds x v := by
      simpa [Model.Holds, ev, Coeffs.constant, zero] using Taylor.ball_iff.1 hv
    simpa using add_holds (linear_holds hx hm c h) hcoeff

theorem estimate_ge (hx : |x| ≤ 1) {g : FixedPoly} {gs : List ℝ} {ws : TK.Weights}
    {qs : List (List ℝ × ℕ)} (hg : FixedPoly.Rep g.val gs) (hw : LogData (weightsVal ws) qs)
    {c h : Signed} (hn : ∀ q ∈ qs, 0 < horner q.1 ((c.val + h.val * x) / U)) :
    horner gs ((c.val + h.val * x) / U) + logTerms qs ((c.val + h.val * x) / U) ≤
      (estimate g ws c h).val / U := by
  rw [le_div_iff₀ U_pos]
  apply upper_ge hx
  suffices ∀ m y, m.Above x y → (ws.foldl (fun (m : Model) (p, w) =>
      (m.add ((logModel (translated p c h)).scale (.pos w))).force id) m).Above x
      (y + logTerms qs ((c.val + h.val * x) / U)) from
    this _ _ (above_of_holds (translated_holds hx hg c h))
  unfold weightsVal at hw
  rw [LogData, List.forall₂_map_left_iff] at hw
  induction hw with
  | nil => intro m y hm; simpa [logTerms] using hm
  | @cons pw qv ws qs hpq _ ih =>
    rcases pw with ⟨p, w⟩
    rcases qv with ⟨q, v⟩
    obtain ⟨rfl, hq⟩ := hpq
    intro m y hm
    have hlog := logModel_above hx (translated_holds hx hq c h) (hn _ List.mem_cons_self)
    have := ih (fun q hq => hn q (List.mem_cons_of_mem _ hq)) _ _ (above_add hm (above_scale hlog w))
    simpa [logTerms, add_assoc] using this

private theorem covered {t : ℝ} (hu : t * U ≤ U) : ∀ {l : ℤ} {cs : List (ℤ × ℤ)},
    Taylor.covers l cs = true → (l : ℝ) ≤ t * U → (l : ℝ) ≠ U → ∃ p ∈ cs, (p.1 : ℝ) ≤ t * U ∧ t * U ≤ p.2
  | _, [], hc, _, hne => by simp [Taylor.covers] at hc; exact absurd (by rw [hc]) hne
  | _, (a, b)::cs, hc, hl, _ => by
    simp only [Taylor.covers, Bool.and_eq_true, decide_eq_true_eq] at hc
    by_cases h : t * U ≤ b
    · exact ⟨(a, b), List.mem_cons_self, hc.1 ▸ hl, h⟩
    · obtain ⟨p, hp, h'⟩ := covered hu hc.2.2 (by linarith) (by intro e; linarith)
      exact ⟨p, List.mem_cons_of_mem _ hp, h'⟩

private theorem cells_sound {g : FixedPoly} {ws : TK.Weights} {b : Signed} {cs : List Cell}
    (hc : Taylor.covers (-Taylor.unit) (cellsVal cs) = true) (hd : cellsOK g ws b cs = true)
    {t : ℝ} (ht : |t| ≤ 1) : ∃ c h : Signed, ∃ x : ℝ, |x| ≤ 1 ∧ t = (c.val + h.val * x) / U ∧
      (estimate g ws c h).val ≤ b.val := by
  obtain ⟨p, hp, hl, hu⟩ := covered (t := t) (by nlinarith [abs_le.1 ht, U_pos]) hc
    (by push_cast; nlinarith [abs_le.1 ht, U_pos]) (by push_cast; linarith [U_pos])
  obtain ⟨⟨l, u⟩, hm, rfl⟩ := List.mem_map.1 hp
  have hcell := List.all_eq_true.1 hd _ hm
  simp only [Bool.and_eq_true, Signed.le_eq_true, Signed.force_eq] at hcell
  refine ⟨(l.add u).floor 2, u.add ((l.add u).floor 2).flip, ?_⟩

  have hmid := Signed.floor_spec (l.add u) (d := 2) (by decide)
  have hlu : (l.val : ℝ) ≤ u.val := by exact_mod_cast hcell.1
  simp only [Signed.val_add, Signed.val_flip] at hmid hcell ⊢
  push_cast at hmid hl hu ⊢
  set c := (((l.add u).floor 2).val : ℝ)
  by_cases hh : (u.val : ℝ) + -c = 0
  · exact ⟨0, by simp, by field_simp [U_pos.ne']; linarith, hcell.2⟩
  · have hh' : 0 < (u.val : ℝ) + -c := lt_of_le_of_ne (by linarith) (Ne.symm hh)
    refine ⟨(t * U - c) / (u.val + -c), ?_, by field_simp [U_pos.ne']; ring, hcell.2⟩
    rw [abs_le, le_div_iff₀ hh', div_le_iff₀ hh']; constructor <;> linarith

theorem cap_of_ball (r : Row) {gs : List Int} {ws : CertCheck.Weights} {R : Taylor.Ball}
    {radius bound : ℝ} {g : FixedPoly} {ws' : TK.Weights} {b : Signed} {cs : List Cell}
    (ha : r.auxiliary = auxData ws)
    (hg : ∀ z : ℂ, polyValue gs z = (200000000 : ℂ) *
      (z + ∑ j ∈ Finset.Icc 2 r.N, (r.gamma j : ℂ) * z ^ j))
    (hr : Taylor.Ball.Holds R radius) (hpos : 0 < radius) (hb : (b.val : ℝ) / Taylor.unit ≤ 200000000 * bound)
    (hgd : Taylor.harmonicData R gs = g.val) (hwd : Taylor.weightData R ws = weightsVal ws')
    (hc : Taylor.covers (-Taylor.unit) (cellsVal cs) = true)
    (hd : cellsOK g ws' b cs = true) : LogCircleCap r radius bound := by
  intro z hz hne
  let w := z / (radius : ℂ)
  have hw : ‖w‖ = 1 := by simp [w, hz, abs_of_nonneg hpos.le, hpos.ne']
  have hzw : (radius : ℂ) * w = z := by
    dsimp [w]; rw [mul_comm, div_mul_cancel₀ _ (by exact_mod_cast hpos.ne')]

  obtain ⟨gs', hgs, hharm⟩ := Taylor.harmonicData_sound hr w hw gs
  obtain ⟨qs, hqs, hlog, hq⟩ := Taylor.weightData_sound hr w hw ws
    (by simpa only [hzw] using polyValue_of_auxNonzero ha hne)

  obtain ⟨c, h, x, hx, ht, hest⟩ := cells_sound hc hd ((Complex.abs_re_le_norm w).trans_eq hw)
  rw [hgd] at hgs
  rw [hwd] at hqs
  rw [ht] at hharm hlog hq
  have hbound := estimate_ge hx hgs hqs hq
  rw [hharm, hlog, hzw] at hbound
  have hcap : (estimate g ws' c h).val / U ≤ b.val / U :=
    div_le_div_of_nonneg_right (by exact_mod_cast hest) U_pos.le
  have hV := potential_scaled r gs ws ha hg z
  unfold potential at hV
  linarith

end TK
end BoydClean.BelowCert
