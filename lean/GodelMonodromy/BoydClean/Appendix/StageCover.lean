import GodelMonodromy.BoydClean.Appendix.TrustedInputs

namespace BoydClean

open BoydTeam.T2 (StageSpec coverB)

theorem searchStagesK2_eq : searchStagesK2 = 3 := by decide

theorem searchStagesK3_eq : searchStagesK3 = 1 := by decide

theorem annulusStagesK4_eq : annulusStagesK4 = 5 := by decide

theorem groupK2_wellFormed : groupK2.specs.all (StageSpec.wfB groupK2.k) = true := by decide

theorem groupK2_covers : coverB groupK2.specs 32 41 = true := by decide

theorem groupK3_wellFormed : groupK3.specs.all (StageSpec.wfB groupK3.k) = true := by decide

theorem groupK3_covers : coverB groupK3.specs 32 120 = true := by decide

theorem groupK4Annulus_wellFormed :
    groupK4Annulus.specs.all (StageSpec.wfB groupK4Annulus.k) = true := by decide

theorem groupK4Annulus_contains : ∀ d : ℕ, 44 ≤ d → d ≤ 48 →
    ∃ sp ∈ groupK4Annulus.specs, sp.contains d = true := by
  intro d h1 h2
  interval_cases d <;> decide

theorem groupK4Annulus_minDegree_pos : ∀ sp ∈ groupK4Annulus.specs, 0 < sp.d0 := by decide

theorem groupK4_wellFormed : groupK4.specs.all (StageSpec.wfB groupK4.k) = true := by decide

theorem groupK4_covers : coverB groupK4.specs 49 130 = true := by decide

theorem groupK5_wellFormed : groupK5.specs.all (StageSpec.wfB groupK5.k) = true := by decide

theorem groupK5_covers : coverB groupK5.specs 75 161 = true := by decide

end BoydClean
