# Deck - Update Plan: check (9 Dec 2026, 23:35 Vilnius)

Deck: “Gödel × Monodromy: the plan”, https://claude.ai/artifact/MFEsuC9LidXtp5AJcVe9pH, updated in place. Publishes: mark `1796838222-64b9` (19:43), content `1796852095-af14`, mark removed `1796852143-32b9`.
Working copy: `deck/plan/project/` (original as read: `deck/plan/project-orig/`). Narration: `deck/NARRATION.md` (rewritten). Clips: `deck/plan/clips/`, map `deck/plan/assets.json`. Local preview: `deck/plan/preview.html` (`node deck/plan/preview.js`). Slide check: `node deck/plan/check.js <clipsDir>`.

## What changed
- 16 slides → 18. Removed `g1` (its verdict folded into `p1`). Rewrote `now` (the branch-point lead and the GRH/Annals target were superseded). New: `pivot` (Dimitrov's constant and the hedgehog), `theoremj` (Theorem J with novelty, proof level, surprise level, expert review), `race` (bar chart of the bounds against the Nov 2026 preprints). `scoreboard` now carries all 10 rows of RESULTS.md; `changes` has the five goals from STRATEGY.md's goal history.
- Fewer words: visible slide text 1,624 → 1,398 words (about 101 → 78 per slide); narration about 2,180 → 1,500 words.
- Narration: no numbers spoken (no digits in any spoken text, checked by script; numbers stay on slides); history and etymology added (Gödel in Vienna, Aristotle and Boole, monodromy “single course”, conjugate “yoked together”, capacity from electrostatics); no metaphors.
- Every clip's text changed, so all 18 were regenerated: Kokoro `af_heart` via `voiceover/kokoro-lex-wav.mjs` (lexicon for Dimitrov, Dubinin, Schinzel, Zassenhaus, fedja, Łukasiewicz; “He Qijun” sent as “Huh Chee-jun”). Nine re-rendered at adjusted speed for an even pace: all clips 143–158 words a minute, 22–42 s. Nothing was played aloud.

## Pass/fail

| # | Check | Result | How checked |
|---|---|---|---|
| 1 | Mark published first, removed at the end | PASS | publish results above; `uc-mark` absent from live cover.html (sha `f9601ba7…` after removal differs, re-sent) |
| 2 | Every claim matches RESULTS.md | PASS | slide by slide, below |
| 3 | Honest labels: ours/new, beaten, known, not ours; Lean vs AI-refereed vs on paper; “no human has checked” | PASS | cover pill, method card, theoremj, race, scoreboard title, now |
| 4 | Superseded content removed | PASS | old `now` leads (branch points, Petrow–Young/GRH) and the “best result so far” label on mandel removed |
| 5 | One idea per slide, fewer words | PASS | word counts above; screenshots of all 18 slides in the local preview |
| 6 | Nothing overflows the slide or covers the voice tile | PASS (after fix) | script on local preview: no element past the slide edge; `pivot` caption overlapped the tile, svg shrunk, rechecked clear |
| 7 | Each slide has exactly one tile, sound on, loop off, no start attribute (starts by itself) | PASS | `check.js`: 18/18 |
| 8 | Speaker notes = narration section for that slide | PASS | `check.js`: 18/18 |
| 9 | Clip text = current narration (incl. last-minute edits to `race` and `now`) | PASS | `race` and `now` re-split and re-rendered after the edits; tts files compared |
| 10 | Kokoro voice, not Windows voice; audio muted while testing | PASS | `kokoro-lex-wav.mjs` logs; `make-all.ps1 -WavsReady` only encoded; nothing played |
| 11 | Live files = local files | PASS | `list_files` sha256 of deck.json, deck.css and all 18 slides matched local before the final two-file republish |
| 12 | Live deck seen on screen | NOT CHECKED | Browser pane shows “Sign in to view this page” for claude.ai; checked in the local preview instead |
| 13 | Present-mode autoplay with sound | NOT CHECKED | would play audio on this PC; tile attributes match the pattern the other decks use |

## Claims, slide by slide (against RESULTS.md, 9 Dec)

| Slide | Claim | Source | OK |
|---|---|---|---|
| cover | answer no; new inequality checked in Lean; no human checked | rows 1, 9; header | yes |
| godel | known (Kleene, Post), proved on paper | row 9 | yes |
| p1, covering | known work | HANDOFF §1 | yes |
| o4 | Lipschitz threshold: ours, novelty unchecked, on paper | row 10 | yes |
| mandel | known (Grim 1993), Lean `ProductLiar.lean` | row 8 | yes |
| pivot | Dimitrov 2019: n·log house(α) ≥ (log 2)/4 ≈ 0.1733 | row 2; HANDOFF §2 | yes |
| theoremj | formula; ours, new; not in Nov 2026 preprints; some Dubinin pages unread; Lean, comparator PASS; same session wrote statement and proof; surprise level PhD specialist | row 1; `board/surprise/grade.js` F269 | yes |
| race | 0.2114, 0.2812, 0.329 beaten; He 0.3466 not ours, Lean-checked by us; shou 0.3723 unrefereed; ours 0.3794 new, AI-refereed; doubled constant assembly 44 of 76 files | rows 2, 6, 7; “Beaten” line | yes |
| scoreboard | all 10 rows with their novelty and checking labels | rows 1–10 | yes |
| changes | five goals | STRATEGY.md goal history | yes |
| now | J and He Lean-checked; doubled constant unfinished; Conjecture A (0.2228) open; specialist next | rows 1, 6, 7; “Open”; “Before posting” | yes |
