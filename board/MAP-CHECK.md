# MAP-CHECK: the "How it fits" frame (`project/Map.dc.html` + `project/Map-notes.dc.html`)

Session "Board - Map Refresh", 2026-12-08, 21:45–22:00 Vilnius time. Generator `board/gen3-plan/map.js` (old version kept as `map.bak-2135.js`); build output and live copies in `board/map-refresh/`.
Rebuild: `node board/gen3-plan/map.js $(date +%H:%M) > board/map-refresh/out/Map.dc.html` (the design-system hook converts to the board's Geist / LiMA look). Frame size kept: 1600 × 1100 at x 0, y 0 (user's layout, canvas.json not touched).

## 1. The old frame (live at 21:45, stamped "Updated 18:35")

| Old node | Current? | Source | Result |
|---|---|---|---|
| Stamp "Updated 18:35", sources TWO-LENGTH-PROOF, SN-ATTEMPT-PRELIM | stale by 3 h | file times | FAIL → replaced |
| Centre "Live lead: Dimitrov's constant 0.173 → 0.223? conjecture, 2 proof attempts stuck" | overtaken: plan is now the Lean check of 0.347 | explore/NEXT-TARGET.md, PREPRINTS-CHECK.md | FAIL → replaced |
| Route stage 4 "Dimitrov constant · live lead" | still true as history; plan moved on | NEXT-TARGET.md | FAIL → kept as history, 5th stage added |
| Steps "Proof attempt 2 · running", "Dubinin sources hunt · running" | both finished (SN-ATTEMPT 18:43, DUBININ-SOURCES-2 20:48) | file times | FAIL → replaced |
| "Fable attempt? · needs your yes" | stale: Fable attempt is running | board/BRIEFS-WAITING-MATH.md line 68 | FAIL → now "running" |
| "Agents · 9 working" | count not current | board/STATUS.md (mixed times) | FAIL → points to the Record frame |
| "Lean · 13 statements pass" | Lean grew (He leg, Theorem J) | lean/HE-LEG.md, lean/THEOREM-J-LEG.md | FAIL → replaced |
| "Paper draft · being rebuilt around the lead" | paper recentred on Theorem J at 20:10 | board/STATUS.md (Paper - Preprints Update) | FAIL → "Paper draft · page 6" |
| "Dubinin 2018 chapter · unread, paywalled" | read since (no such problem) | DUBININ-SOURCES-2.md §1 | FAIL → removed |
| Settled cluster (no escape, liar, revision theory, circle quantifier closed, Dimitrov in Lean by others) | still true | AGENT-ONBOARDING §2, deck/HOW-IT-FITS-CHECK.md | PASS (kept; "O-4" code dropped) |

## 2. The new frame: every node and label

Labels: ours = black / blue; outside = orange outline + "OUTSIDE" tag; overtaken = dashed grey. Honesty line in the legend: "ours is checked by AI only, no human referee".

| Node / label | Source | Checked | Result |
|---|---|---|---|
| Legend + stamp "Updated 21:49 Vilnius" + 12 source files | `date`; files listed | time from system clock | PASS |
| Route: Gödel closed · self-reference known · 2 outside targets dropped by 17:07 · Dimitrov constant since 17:35 | AGENT-ONBOARDING §2; HOW-IT-FITS-CHECK row "path" | already verified | PASS |
| Route 5 "Lean check, doubled · the plan since 19:32" | explore/NEXT-TARGET.md (header 19:30, saved 19:32) | Verdict: machine-check the doubled constant | PASS |
| Centre "Check the doubled constant in Lean 0.173 → 0.347" | NEXT-TARGET Verdict; PREPRINTS-CHECK Verdict 2 ((log 2)/2 = 0.34657) | recomputed in source | PASS |
| Centre "He's leg ✓ · Theorem J ✓ · rest of the reciprocal leg not done" | lean/HE-LEG.md (3 frozen statements proved, house_ge_doubled not); lean/THEOREM-J-LEG.md checks 1–3 PASS, status IN PROGRESS, weighted equalisation "out of scope" | read | PASS |
| Settled: no escape; liar = z² + c in Lean, Grim 1993; revision theory restatement; circle quantifier closed; Dimitrov in Lean done by others | AGENT-ONBOARDING §2; HOW-IT-FITS-CHECK rows godel/liar/targets | already verified | PASS |
| Ours: Theorem J, passed AI referee and numerical attack, compiles in Lean, not found in literature checked | REFEREE-SN Verdict ("correct as far as I can tell"); STRESS-SN Verdict ("no violation found"); THEOREM-J-LEG check 3; DUBININ-SOURCES-2 §2 ("not found in the literature checked") | read | PASS |
| Ours: reciprocal 0.3794, about 2% above shou's 0.372, more when most conjugates on the circle | KAPPA-BOUND Verdict (0.37942; c(0.1) = 0.629); FINDINGS-AUDIT F272; 0.3794/0.3723 = 1.019 | recomputed | PASS |
| Ours: Ruzsa extension, widens Delaygue's case, correct with one fixable gap, footnote-sized | REFEREE-RUZSA Verdict ("S0 I1 at most", "footnote-level") | read | PASS |
| Overtaken: 0.211 and 0.281 for every α, beaten by He's (log 2)/2 | PREPRINTS-CHECK Verdict 2; FINDINGS-AUDIT F271/F273 | read | PASS |
| Needs you: human expert for Theorem J; post draft 4 not posted; Fable referee waits for yes | REFEREE-SN / AGENT-ONBOARDING (no human); post/POST-DRAFT-4.md header; HANDOFF.md §4 item 2 | read; Fable *referee* not found started anywhere | PASS |
| "Machine-checked in Lean so far: the liar, He's inequality and its bound, Theorem J" | ProductLiar.lean (onboarding); HE-LEG; THEOREM-J-LEG | read | PASS |
| Outside: He Qijun preprint 14 Nov 2026, non-reciprocal 2^(1/(2n)), unrefereed, we proved it in Lean (Zenodo link) | HE-LEG header + result; PREPRINTS-CHECK §2 | read | PASS |
| Outside: shou preprint Nov 2026, reciprocal 0.372, with He doubles the constant, AI found no error (Zenodo link) | PREPRINTS-CHECK Verdict 1–2, §1 | read | PASS |
| Outside: Dubinin's 2014 book Exercise 4.4(7) asks the conjecture with four spikes, no answer, still open | DUBININ-SOURCES-2 Verdict 1 | read | PASS |
| Outside: Dimitrov 2019 (log 2)/4 = 0.173 + public Lean proof (links) | HOW-IT-FITS-CHECK row "lead"; lib.js links | already verified | PASS |
| Decks: how it fits (AeRL22MH57i4dcVdypBmGP), Theorem J (BQSUc6fDTo1PM2AeeGtqaU), results, Mandelbrot; paper page 6; posts not posted | deck/HOW-IT-FITS-CHECK.md; board/thmj/build-link.js; AGENT-ONBOARDING §6 | URLs copied from those files | PASS |
| Steps 17:35 conjecture · 18:24 symmetric case · 18:43 Theorem J · 19:02 referee · 19:12 numerical attack · 19:22 preprints · 19:32 plan · 19:57 0.3794 · 20:48 Dubinin book · 20:54 He leg · 21:21 Ruzsa · 21:29 Theorem J in Lean | file save times (`ls`, Vilnius) of DIMITROV-CONSTANT era (old map), SN-ATTEMPT-PRELIM (old map), SN-ATTEMPT, REFEREE-SN, STRESS-SN, PREPRINTS-CHECK, NEXT-TARGET, KAPPA-BOUND, DUBININ-SOURCES-2, HE-LEG, REFEREE-RUZSA, THEOREM-J-LEG | `ls --time-style` | PASS (save times; the preprints file's own header says "about 19:40", its save time is 19:22) |
| "now" Proof attempt on Dubinin's question, Opus, running; second attempt, Fable, running | linked sessions list 21:45 (proof-dubinin-ex, proof-dubinin-fable: working); BRIEFS-WAITING-MATH line 68; `explore/dubex-fable-*.js` saved 21:32–21:45 | read | PASS |
| "–" Rest of the reciprocal leg in Lean, not started | THEOREM-J-LEG plan section (weighted equalisation etc. "out of scope") | read | PASS |
| Plain words, no project codes | grep of build: no "O-4", "S_n", "F2xx", "WS-" | checked | PASS |
| Nothing cut off, no horizontal scroll | local preview (built-in browser, fallback fonts which run 5–10% wider): no element past the root, no box overflows; notes frame content ≤ its 250 px | measured | PASS (local) |
| Notes frame: rebuilt time, link to this file, honesty line | out/Map-notes.dc.html | read | PASS |

## 3. Publish and live check
| Test | Result |
|---|---|
| Live read right before publishing: version 1796759111-ef51, Map and Map-notes sha256 unchanged since 21:46 read, canvas.json not sent | PASS |
| One publish (publish_files, patch, 2 files) → version 1796759431-111b at 21:50 Vilnius | PASS |
| Live re-read: Map.dc.html sha256 4a0e410b… and Map-notes.dc.html ec51efe1… = local | PASS |
| Frame size and position kept (1600 × 1100 at 0, 0; notes 440 × 250 at 1640, 0) | PASS (canvas.json untouched) |
| Seen on the live canvas by eye | NOT DONE: Claude in Chrome not used; checked in a local preview only (fallback fonts) |

Publishes left today after this one: 4 (server message, all sessions).
