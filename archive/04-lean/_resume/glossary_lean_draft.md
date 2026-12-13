| Admissible P | Lean: P monic, irreducible, P(0) ≠ 0, not cyclotomic (`BoydAssembly.Admissible`, `BoydClean.Admissible`) | 04-lean/PROOF-STATUS.md |
| BoydIneq θ P | Lean: some root β of P has ‖β‖^d ≥ θ^{3/2} | 04-lean/PROOF-STATUS.md |
| ProvedRow P | Lean disjunction of the rows the project claims (reciprocal; non-unit; d ≤ 31; d ≤ 3k; k = 1, 2, 3; k = 4 ∧ d ≥ 44; k = 5 ∧ d ≥ 75) | 04-lean/PROOF-STATUS.md |
| kIn P | number of roots of P in the open unit disc (k) | 04-lean/PROOF-STATUS.md |
| BoydAssembly | first assembly file (12 Dec 21:42), all rows as "named hypotheses ⇒ inequality" | 04-lean/01-PREHISTORY.md |
| BoydAssembly2 | team-tree final file, versions v1–v25; theorem `boyd_on_proved_rows2` | 04-lean/ASSEMBLY2-VERSIONS.md |
| RowInputs2 | the hypothesis bundle of BoydAssembly2 (fields thmT, search, F2, F3, fc4448, F4, F5) | 04-lean/PROOF-STATUS.md |
| BoydClean | phase-2 clean, comment-free tree; theorem `BoydClean.mainTheorem` | 04-lean/phase2/BOYDCLEAN-TREE.md |
| TrustedInputs | the hypothesis bundle of the clean tree (7 P-free fields) | 04-lean/PROOF-STATUS.md |
| STRICT / EXPLORE track | phase-2 split: a minimal proof versus exploratory files developing analogies (Explore/) | 04-lean/phase2/OWNER-STYLE.md |
| cold read | grading Lean code from the Lean files alone, with no reports or explanations | 04-lean/phase2/GRADING.md |
| decide +kernel | Lean decision procedure evaluated by the kernel itself (no `native_decide`, no compiled code trusted) | 04-lean/VERIFY-AND-MEMORY.md |
| #print axioms | Lean command listing the axioms a theorem depends on; target `[propext, Classical.choice, Quot.sound]` | 04-lean/VERIFY-AND-MEMORY.md |
| stage | a degree range [d0, d1] of a certificate row with its grid of (s, x) cells and certificate list | 04-lean/teams/T2.md |
| cell / leaf | a rectangle [s1,s2]×[x1,x2] of the region; a leaf is a cell after splitting by a split tree | 04-lean/teams/T2.md |
| split tree | the record of which x-cells an adaptive region run bisected (`SplitTree`); concern C5 | 04-lean/runs/TREES.md |
| acceptance (`accepted`, `LeafAccept`) | the program's own rational test that a leaf has no counterexample | 04-lean/teams/T10-T10b-INTEGRATION.md |
| obound | the certificate bounds σ·O_n(P) ≤ B(n, σ) on the actual outside power sums | 04-lean/teams/T6.md |
| certificate (C0)–(C2) | Smyth-type auxiliary-polynomial certificate conditions checked by Arb, and in the kernel by T6 | 04-lean/teams/T6.md |
| datum / chooserRD5 | the reduction data (series εP/P*, S_n, index m, Schur chains) built from P | 04-lean/teams/T10-T10b-INTEGRATION.md |
| B1 | audit bug: datum chosen by Classical.choice, possibly vacuous final theorem; fixed v6 | 04-lean/AUDIT-TRAIL.md |
| C5 | audit concern: split trees of adaptive stages not logged; closed v25 | 04-lean/AUDIT-TRAIL.md |
| C11 | audit concern: "no split" log lines possibly from cache-resumed runs | 04-lean/AUDIT-TRAIL.md |
| HEAVY.txt | staggering log of heavy Lean/Arb jobs | 04-lean/VERIFY-AND-MEMORY.md |
| Theorem T / thmT / PotentialTheoryInput | the project's own (AI-only) inequality for the reciprocal case; Lean field; clean-tree narrower analytic input | 04-lean/runs/THEOREMT.md |
| Dufresnoy–Pisot tree (DPTree) | finite Schur-walk tree below 61/40 of depth 8, kernel-checked (k = 1 row) | 04-lean/teams/T8.md |
| annulus certificate / confinement lemma | k = 4, d = 44–48: inside roots confined to a thin ring (fc_NOTE Lemmas A, B) | 04-lean/teams/T4.md |
| K45 | agent moving k = 4, 5 certificate bounds into the kernel (`BoydTeam/K45`) | 04-lean/runs/K45CERTS.md |
