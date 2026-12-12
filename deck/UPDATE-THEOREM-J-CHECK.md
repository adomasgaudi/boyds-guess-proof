# Check: Deck - Update Theorem J

Deck: "Theorem J, simply", https://claude.ai/artifact/BQSUc6fDTo1PM2AeeGtqaU (same artifact, updated in place). 2026-12-09, 19:43–20:16 Vilnius (system clock). Session "Deck - Update Theorem J".

**What was checked:** a local preview of the exact slide files that were published (`deck/theorem-j-preview.html`, all 15 slides at half scale, opened in the Browser pane and screenshotted slide by slide). The live page could not be opened: the Browser pane is not signed in to claude.ai ("Sign in to view this page"). Audio was never played; clips were checked by length, level and text.

## What changed
- 13 → 15 slides. New: **lean** (the proof is checked by Lean, with its three limits) and **kappa** (Theorem K chart). Order: the Lean slide follows the two proof-idea slides.
- Status labels: "claimed · checked only by AI" replaced by the labels in `RESULTS.md`: Theorem J Lean-checked; two-length corollary and reciprocal bound AI-refereed; Theorem K no referee; nothing human-checked.
- Reciprocal bound 0.378 → **0.3794** (KAPPA-BOUND §3); shou 0.372 → **0.3723**, marked unrefereed; "about 2% above shou".
- Superseded line removed: "few roots off the circle … computed only" (Theorem K is now proved given J).
- Honest slide: Lean status, He Qijun's part Lean-checked by us, Lean assembly unfinished.
- Narration rewritten for 11 slides: no numbers spoken, history and etymology (capacity from Latin *capax*, Fekete's transfinite diameter, arcsine, the "house" symbol, Lean's kernel), no metaphors ("pays a price" removed). Pronunciation lexicon used (Dimitrov, Dubinin, Schinzel, Zassenhaus, fedja, plus J, shou, He Qijun, Lehmer, Fekete, Moura in `voiceover/theorem-j-lexicon.json`); the old "Theorem jay-tick-ess" bug is gone (phonemes: `dʒˈeɪz`).

## Pass/fail

| # | Check | Result |
|---|---|---|
| 1 | Construction mark published first (cover, 19:43), removed at the end | Pass |
| 2 | Every slide renders, nothing cut off or overlapping the narration tile (15 screenshots, local preview) | Pass |
| 3 | Cover: "Proof checked in Lean. No expert has read it." = RESULTS row 1 | Pass |
| 4 | Theorem J slide: "ours · new · Lean-checked" = RESULTS row 1 | Pass |
| 5 | Lean slide: kernel accepts `theorem_J`, no `sorry`, standard axioms; same session wrote statement and proof; one kernel; no expert review = RESULTS row 1, THEOREM-J-LEG checks 2–5 | Pass |
| 6 | Lean slide: "Lean checks the circle form; the step to hedgehogs is on paper" = THEOREM-J-LEG ("in its own chart §1.1") | Pass |
| 7 | Two-length slide: "corollary · ours · AI-refereed" = RESULTS row 4 | Pass |
| 8 | Circle slide: ≥ 0.3794, "proved given Theorem J · AI-refereed" = RESULTS row 2 | Pass |
| 9 | Numbers slide: 0.173 / 0.3723 (unrefereed) / 0.3794, "about 2% above shou" = RESULTS row 2 and PREPRINTS-CHECK; Pritsker 0.441 = PREPRINTS-CHECK table (0.44069) | Pass |
| 10 | Kappa slide: 0.629 at κ = 0.1, 1.170 at κ = 0.01, ≥ ¼·log(1/κ), "proved given Theorem J · no AI referee" = RESULTS row 3, KAPPA-BOUND §1, §3 table | Pass |
| 11 | Honest slide: ours/not ours/checked/beaten match RESULTS rows 1–7 and the "Beaten" line | Pass |
| 12 | No superseded wording left ("checked only by AI", "claimed", 0.378, "computed only"): grep of all slide files | Pass |
| 13 | Each re-rendered clip's text = that slide's speaker notes (attach.js wrote notes from the same text) and says nothing the slide does not show | Pass (11 clips) |
| 14 | No digits in any re-rendered clip text (script check) | Pass |
| 15 | Unchanged clips (hedgehog, waste, unroll, arcs) still match their unchanged slides | Pass; note: arcs says the year "2011" aloud (a date, not arithmetic; left as is) |
| 16 | Clips rendered: Kokoro af_heart 0.95, peaks −0.5 to −2.8 dBFS, 20–37 s each; each MP4 encoded ("None <s> <bytes>") | Pass |
| 17 | Clips start by themselves (`data-video` without `data-video-start`, sound on) | Pass (markup) |
| 18 | Audio muted on this PC while testing (nothing played) | Pass |
| 19 | Live page screenshot | **Not checked**: Browser pane not signed in |

Files: narration `deck/NARRATION-THEOREM-J.md`; lexicon `deck/voiceover/theorem-j-lexicon.json`; preview `deck/theorem-j-preview.html` (unchanged slides show an empty dashed tile there because their stills are only on the server). Clips and WAVs: session scratchpad (rebuildable).
