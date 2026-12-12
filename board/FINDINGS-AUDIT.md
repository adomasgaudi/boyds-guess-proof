# Findings audit: what is ours and still new (2026-12-08, about 20:00 Vilnius time)

The user asked (verbatim): "Yes, change it. The whole point of this is to find something that we've discovered new."

This file records an audit of every row of `FINDINGS.md`. At the start there were 316 rows (F001–F311, with five numbers used twice). Each row was checked on three questions:
- Is it ours, our restatement of known work, or an outside fact?
- Is it still new, given `explore/PRIOR-ART-1.md`, `-2`, `-3`, `explore/PREPRINTS-CHECK.md`, `explore/DUBININ-SOURCES.md`, `explore/REFEREE-SN.md`, `explore/PROVABLE-GAIN.md` §7–8 and `explore/KAPPA-BOUND.md` §5?
- Do its kind and rating fit the rules at the top of `FINDINGS.md`?

Old rows were not edited, apart from the allowed " → see F3xx" suffix. One sentence was added to the "Where we stand" summary to say it is superseded.

## Rows changed (correction rows F312–F330)

| Row | Was | Now | Why |
|---|---|---|---|
| F226 | observed (ours), S0 I1 | **external**, S0 I1 | It counts lean-eval problems that other people solved. |
| F227 | observed (ours), S1 I2 | **external**, S1 I2 | It counts other people's accepted Lean proofs (F304 already said so). It is rated as the outside fact itself. It was shown as ours with one of the highest ratings. |
| F229 | observed, S0 I0 | **external** | It describes the contents of someone else's public Lean proof. |
| F235 | observed, S0 I0 | **external** | It is a fact about the lean-eval and grh-lean repositories. |
| F238 | observed, S0 I0 | **external** | It is a fact about lean-eval's rules and other people's entries. |
| F142 | observed, S0 I0 | **external** | It is a fact about what Mathlib contains. |
| F271 | proved, S1 I2 | **superseded**, S0 I0 | The all-α hedgehog constant 0.2114 is below the 0.3466 that the two November 2026 preprints give (He for non-reciprocal α, shou for reciprocal α). Source: PREPRINTS-CHECK Verdict 2. |
| F273 | proved, S1 I2 | **superseded**, S0 I0 | shou's reciprocal 0.3723 together with Smyth already gives log θ₀ = 0.2812 for all α (F291). |
| F285 | proved, S0 I1 | **superseded**, S0 I0 | 0.329 is below shou's 0.3723 and below our own 0.3794 (F306). |
| F286 | proved, S0 I0 | **superseded**, S0 I0 | 0.1947 is below 0.2114, which is itself superseded. |
| F272 | proved, S1 I1 | proved, **S0 I1** | Still ours and new, now 0.3794 (F306). But it is only about 2% above shou's public 0.3723. |
| F270 | proved, S1 I1 | proved, **S0 I1** | It is a direct corollary of Theorem J (F269). |
| F201 | restatement, S1 I1 | restatement, **S0 I1** | Rule 6: a restatement is S0. |
| F159 | proved (mod cite), S1 I1 | **S0 I1** | The row itself names Bacon's related method. F165 closed the novelty bet on this line of work with a negative answer, and F222 records no review. |
| F184 | proved (textbook), S0 I0 | **restatement (textbook)** | Its own kind cell says textbook. |
| F212 | proved · external (shown as outside) | **proved** (ours) | It is our proof; it only uses cited tables. |
| F329, F330 | see "Labels" below | | |
| F328 | – | summary row | Records this audit. After it, our best rows are F269 and F160 (S1 I1, W = 2), and nothing of ours reaches I2. |

"Superseded" means: our own proof, but a newer outside result beats it, so it is not new. Such rows carry the kind `restatement (superseded by the Nov 2026 Zenodo preprints of shou and He Qijun)`. The frame shows them in grey with the pill "OURS · SUPERSEDED, NOT NEW".

## Rows checked and left as they are
- **Ours, but mentioning outside work.** These are our own decisions, opinions or checks that only refer to outside work:
  - F228, F230, F303: target choices and recommendations.
  - F237: this PC's resources.
  - F299: our statement of what is still ours.
  - F300: how our Theorem J would plug into the public Lean proof.
  - F289: already a restatement; it credits Lemma L to the public Lean proof.
- **Outside rows with a proof or check of ours inside them**, left as outside facts: F243 and F244 (analysis of Dimitrov's published method); F296 and F297 (our AI referee reports on the two outside preprints).
- **F302** contains unescaped `|` characters, so the old generator dropped it from the frame. The generator now reads cells from the right, so it shows.
- **F265–F268 and F281** are each used for two different rows. The frame shows the second use with a prime (F265′).
- **Early rows F001–F223** were re-rated on 2026-12-08 against the absolute scale. Their external, restatement and negative tags match their sources. Apart from the rows above, nothing in them claims novelty that a prior-art file contradicts.
- **F160** (S1 I1) is kept. No prior-art file covers it. Its novelty is simply unchecked, and the top view says so.

## The generator now applies corrections
`board/gen3/single.js` reads three forms of correction row and shows the corrected kind and rating:
- `Audit sets Fxxx: kind \`…\`, S? I?`
- `Re-rates Fxxx: S? I?`
- `Corrects Fxxx: its kind is \`…\``

Each corrected row's source line ends "corrected by F3xx (was …, S? I?)". The one-off script that appended the rows is `board/gen3/append-audit.js`.

## Labels: what is a new discovery (added 20:00 Vilnius on the user's request)
The user, looking at the live frame, said: "update labels so i can clearly see whats new novel discoveries that we've made". Every row now carries exactly one of six labels. The frame opens on the first one.

| Label | Rule | Rows |
|---|---|---|
| **NEW · OUR DISCOVERY** (filled blue, bold, blue-tinted row) | Ours, not beaten, and a prior-art search was made that did not find it, recorded with its files in `board/gen3/status.json` | 8 |
| OURS · NOVELTY NOT YET CHECKED (blue outline) | A real result of ours (proved, W ≥ 1) that no prior-art search has covered | 7 |
| OURS · BEATEN BY NEWER WORK (struck through) | Our proof, but a newer outside result is better | 4 |
| OURS · ROUTINE (light grey) | Checks, bookkeeping, decisions, opinions, small lemmas (W = 0), dead ideas, correction rows | 199 |
| OURS · RESTATES KNOWN WORK (dotted grey) | Our wording of a known result | 46 |
| NOT OURS · OUTSIDE FACT (orange, dashed) | Literature or news we recorded | 71 |

The orchestrator's brief listed five labels. I added a sixth, "novelty not yet checked", because seven proved results of ours have had no prior-art search. Calling them new would overclaim. Calling them routine would hide them. They are: F035, F150, F157, F159, F160, F210 and F261. The first job for any one of them is a prior-art search.

Two more correction rows came with this round:
- **F329**: F092 is set to a likely restatement. COVER's own verdict calls it elementary and "presumably known" in the contextuality-cohomology literature, and F098 rates its novelty low.
- **F330**: F173 is set to a textbook restatement. The Julia set of z² is the unit circle; PRIOR-ART-1 calls the remark trivial.

**Incident, fixed.** The first run of `append-audit2.js` had a regex mangled by the shell. It garbled the text of rows F092 and F173: every character came out separated by "|". Both rows were restored byte-for-byte from the backup taken before the audit, with only " → see F329 / F330" added. A comparison of rows F001–F311 against that backup, ignoring the " → see" suffixes, shows no other change.

## Top view: "New discoveries of ours"
This is the box at the top of the Findings frame. It shows the five highest of the eight NEW rows. They are ranked by corrected S + I, then by how many of proof, check and novelty search are done, then by row number. The other three are named under the box as "Also new, ranked lower".

| # | Row | S I | What | Proof | Check | Novelty |
|---|---|---|---|---|---|---|
| 1 | F269 | S1 I1 | Theorem J: a multi-length form of Dubinin's hedgehog capacity inequality | Proved on paper by an AI agent (SN-ATTEMPT §3.1–3.2) | AI-refereed twice, no error (REFEREE-SN; paper re-derivation F276); stress test passed (STRESS-SN) | Searched: not in the literature found, nor in either preprint. Lemma L is in a public Lean proof (credited). Some Dubinin pages unread. |
| 2 | F270 | S0 I1 | Two-length Dubinin inequality, sharp at equal lengths (corollary of Theorem J) | Proved (SN-ATTEMPT §3.3) | AI-refereed with J; adversarial numerics | Searched with J |
| 3 | F272 | S0 I1 | Reciprocal bound n·log house(α) ≥ 0.3794 for every reciprocal non-cyclotomic α | Proved, given Theorem J (SN-ATTEMPT Thm R; KAPPA-BOUND §3) | AI-refereed; certificates recomputed | Checked against the preprints: about 2% above shou's unrefereed 0.3723, by an unrelated method |
| 4 | F282 | S0 I1 | Hedgehog log capacity is convex in the logs of the spike lengths | Proved (PROVABLE-GAIN Thm 2.2) | Fresh AI referee, no error | Searched, not found in print; a specialist may know it |
| 5 | F305 | S0 I1 | Theorem K: the reciprocal bound grows like ¼·log(1/κ) when only a share κ of the conjugates leave the unit circle | Proved, given Theorem J (KAPPA-BOUND §2–3) | Independent numerical checks, no AI referee | Web search found no such bound; zbMATH and MathSciNet not reached |

Also new, ranked lower:
- F199: the branch-point criterion. Proved, not reviewed. PRIOR-ART-1 calls the application partly new and the mathematics classical.
- F245: Conjecture A, the two-length bound. **Not proved.** Searched, not found.
- F246: c ≈ 0.4457 for reciprocal α, *if* the multi-length capacities are sharp. **Not proved.**

Changed from the first round (19:56): F160 left the top box. Its novelty was never searched, so it is now labelled "novelty not yet checked" instead of new.

**No human has checked any row in this list.** Every "proved" means proved by AI agents and refereed by AI agents.

## Checks (pass/fail loop)
`node board/gen3/verify-findings.js <Findings.dc.html>` runs on the local build or on a copy of the live file. It checks:
- F227 is labelled an outside fact; F271 and F273 are labelled beaten.
- All rows are present.
- Every audited row shows its corrected kind and rating.
- Every row carries one of the six labels, and all six label texts appear.
- The frame opens on the new-discoveries view.
- Outside facts, and only they, carry the outside label.
- Every NEW row is ours, is not beaten, has a recorded novelty search, and is backed by files that exist.
- Every proved result of ours with W ≥ 1 is judged in `status.json`, either new or novelty-unchecked.
- Every ours-row that mentions outside work is accounted for in this file.
- The top box shows at most five rows, all NEW, ranked by S + I. Each one's rating matches its row, the files behind it exist, and no prior-art file names it as superseded or known.

The component logic was also run in Node for every view and a cell filter: "New discoveries of ours" (8 rows), "Everything of ours" (264), "Ours and outside facts" (335), "Outside facts only" (71). The S1·I1 cell shows 1 new (F269), 1 other of ours (F160) and 4 outside rows.

## Result after publishing
- **19:56 Vilnius:** first round, version `1796752591-038d`.
- **20:02 Vilnius:** labels round. `project/Findings.dc.html` was published as version `1796752918-3935`, a patch over `1796752742-0963`. The live Findings file there was still my 19:56 publish, so nothing of anyone else's was replaced.
- The live file was read back. It is byte-identical to the local build, and `verify-findings.js` gives **ALL PASS, 67 checks** (`board/gen3/live-verify.log`).
- **Findings-notes frame:** its "Where we stand" text still said "our rows top out at W = 3: F227, F271, F273". That is probably what the user saw. It was rewritten in place with `edit_version`: the new standing, the six labels, the build line, and a stale "scroll inside this box" line removed. Final version `1796752961-48d5`. Measured at 1251 px in fallback fonts, which run 5–10% tall, so it fits its 1250 px frame.
- **Still a trap:** the declutter spec (`board/declutter/specs/Findings.json`) still holds the old notes text. Rebuilding the notes from that spec would bring back the wrong "W = 3: F227…" paragraph. Use the live file, also saved as `board/gen3/out/live/Findings-notes.dc.html`, instead.
- **Not done:** a look at the live canvas by eye. Claude in Chrome was not connected, and the built-in browser is not signed in to claude.ai. The new frame was seen only in a local, unstyled preview, where the header, legend and top box rendered correctly.
- Publishes left today across all sessions: 18.
