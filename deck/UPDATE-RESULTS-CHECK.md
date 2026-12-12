# Check: "Truth on a Circle: the Results" deck update (9 Dec 2026, Vilnius)

Deck: https://claude.ai/artifact/KhLuZir7p8e9FVxVk8Kj6j · local copy `deck/results-deck/project/` · local preview `deck/results-deck/preview.html` (`node deck/results-deck/build-preview.js`, served by `node deck/results-deck/serve.js` at http://localhost:8797/preview.html) · narration `deck/NARRATION-RESULTS.md` (old: `NARRATION-MATH.md`).

**What was checked:** every slide screenshotted in a local static preview in the Browser pane (an approximation of the Slides viewer: same HTML and `deck.css`, fonts may fall back, voiceover tiles shown as blank boxes). The published deck could not be opened by this agent: the Browser pane is not signed in to claude.ai. Audio was never played: clips were checked by length, level and phoneme files only.

**Changes:** 23 slides (was 23). Removed `smaller` (six-result table, not one idea) and `open` (older open items). Added `led` (where the question led) and `today` (current results table from RESULTS.md). Every left column cut to statement + labels + sources; labels now follow RESULTS.md (known / ours, new / ours, novelty unchecked / ours, beaten; proved on paper / Lean / not reviewed). "No human mathematician has checked any of this" on slides 2, 22, 23. Removed the clock metaphor on slide 3. Narration rewritten for every slide: shorter (about 25–30 s each, was 60–90 s), no numbers or years spoken, a word origin or a name and history on most slides, no metaphors. All 23 clips re-rendered (all texts changed) with Kokoro af_heart 0.95 and the name lexicon (`voiceover/kokoro-lex-wav.mjs`) plus an extra name lexicon (Eubulides, Kleene, Qijun, Argand, Varela, Riemann …).

## Claims vs RESULTS.md

| Slide | Claim on slide | RESULTS.md / source | Pass |
|---|---|---|---|
| 2 scoreboard | 48 results: 39 proved, 1 refuted, 3 open; labels; no human check | unchanged math record (CORE/COVER/O4/LAWVERE); RESULTS.md "Labels" and "No human mathematician has checked any of this" | pass |
| 6 rot-liar | known; core step in Lean | CORE Thm 2.1 (Post/Lawvere restatement); Lean `v ≠ −v` in Starter.lean | pass |
| 13 period2 | known; one revision step in Lean | CORE Thm 5.1; Lean single step | pass |
| 3–16 | static, revision and covering results labelled known | REVIEW-1 verdicts "restatement/trivial"; COVER self-rated restatement, not reviewed | pass |
| 17 flatten, 18 kleene-q | ours, novelty unchecked; proved on paper; not reviewed | RESULTS row 10 (Lipschitz threshold: ours, novelty unchecked, proved on paper) | pass |
| 20 any-logic | known; proved on paper | RESULTS row 9 (Kleene/Post restatement, proved on paper) | pass |
| 21 led | Mandelbrot liar z² + c, classical liar at centre of period-2 bulb, known (Grim 1993), Lean | RESULTS row 8 | pass |
| 21 led | Dimitrov's constant (log 2)/4, 2019 | RESULTS row 2 / HANDOFF §2 | pass |
| 22 today | Theorem J: ours, new; Lean, comparator pass | row 1 | pass |
| 22 today | 0.3794 vs Dimitrov 0.1733; ours, new; 2% above shou's 0.3723; given J; AI-refereed | row 2 | pass |
| 22 today | Theorem K ¼·log(1/κ); ours, new (web search only); given J; numerics | row 3 | pass |
| 22 today | He Qijun's inequality not ours (Nov 2026); Lean 618 lines | row 6 | pass |
| 22 today | Doubled constant (log 2)/2: not proved, 44 of 76 files build | row 7 | pass |
| 22 today | 0.2114, 0.2812, 0.329: ours, beaten | "Beaten by the Nov 2026 preprints" line | pass |
| 22 today | Open: Conjecture A (0.2228) | "Open" line | pass |
| 23 adds-up | Theorem J: ours, new, Lean; no human check | row 1; labels | pass |

## Slides and clips

| # | Slide | Screenshot (local preview) | Clip length | Clip text = slide notes | No digits spoken | Pass |
|---|---|---|---|---|---|---|
| 1 | cover | fits, nothing cut off | 28.7 s | yes | yes | pass |
| 2 | scoreboard | fits, nothing cut off | 29.0 s | yes | yes | pass |
| 3 | circle | fits, nothing cut off | 23.8 s | yes | yes | pass |
| 4 | liar-eq | fits, nothing cut off | 28.8 s | yes | yes | pass |
| 5 | two-negs | fits, nothing cut off | 27.3 s | yes | yes | pass |
| 6 | rot-liar | fits, nothing cut off | 27.2 s | yes | yes | pass |
| 7 | refl-liar | fits, nothing cut off | 26.2 s | yes | yes | pass |
| 8 | two-curry | fits, nothing cut off | 27.6 s | yes | yes | pass |
| 9 | certificate | fits, nothing cut off | 30.8 s | yes | yes | pass |
| 10 | refuted | fits, nothing cut off | 27.8 s | yes | yes | pass |
| 11 | no-topology | fits, nothing cut off | 26.9 s | yes | yes | pass |
| 12 | revision | fits, nothing cut off | 25.8 s | yes | yes | pass |
| 13 | period2 | fits, nothing cut off | 24.4 s | yes | yes | pass |
| 14 | doubling | fits, nothing cut off | 25.1 s | yes | yes | pass |
| 15 | sqrt | fits, nothing cut off | 27.3 s | yes | yes | pass |
| 16 | orthogonal | fits, nothing cut off | 28.1 s | yes | yes | pass |
| 17 | flatten | fits, nothing cut off | 27.4 s | yes | yes | pass |
| 18 | kleene-q | fits, nothing cut off | 25.6 s | yes | yes | pass |
| 19 | godel-apart | fits, nothing cut off | 23.2 s | yes | yes | pass |
| 20 | any-logic | fits, nothing cut off | 26.3 s | yes | yes | pass |
| 21 | led | fits, nothing cut off | 26.0 s | yes | yes | pass |
| 22 | today | fits, nothing cut off | 32.3 s | yes | yes | pass |
| 23 | adds-up | fits, nothing cut off | 28.4 s | yes | yes | pass |

All 23 MP4s have the Kokoro clip (make-clip lines ended `None <seconds> <bytes>`); uploaded as new assets; published file hashes for cover and today match the local files. Under-construction mark removed in the final publish (version 1796851980-baf1).

**Not checked:** the live deck on screen (Browser pane not signed in to claude.ai), and the sound itself (never played, by rule). Old clips from the previous narration remain as unused assets.

