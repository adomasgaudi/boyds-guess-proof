# Check: update of "The liar in the Mandelbrot set" (task "Deck - Update Mandelbrot Liar")

2026-12-09, 19:44–23:35 Vilnius. Deck https://claude.ai/artifact/4HGVJrApRp8up4vDSGpw6K (slug `1a90dc74-…`), updated in place. Final version `1796852078-8082`.

- **Labels used** (from `RESULTS.md` row 8): known result (Grim 1993, in other words) · Lean-checked on a single kernel (`lean/GodelMonodromy/ProductLiar.lean`, default kernel; multi-kernel replay not run) · no expert review.
- **Superseded and removed:** "What is left: the arrangement … not found in print" (prior slide), the "note level, ten specialists" rating, "What the project adds is an arrangement" (takeaway narration). The prior slide now says "Ours: only the Lean check and this picture".
- **Shorter:** every slide's body text cut (about half the words); the p-table on `fixed`, the colour-key line on `mandel` and the worked checks on `flip`/`conj` removed. 20 slides kept, same order, figures and look.
- **Narration:** `deck/NARRATION-MANDELBROT-LIAR.md` (replaces `NARRATION-POST.md` for this deck). Kokoro af_heart 0.95 with the MATH-TTS lexicon (`voiceover/kokoro-lex-wav.mjs`). All 20 clips regenerated (the old ones spoke numbers on every slide). 24–40 s per clip, 151–170 wpm, peaks −0.5 to −1.3 dBFS. Nothing played aloud.
- **Autoplay:** each tile `data-video-sound="on" data-video-loop="off"`, no `data-video-start` (attach.js `auto sound`); speaker notes = narration.
- **What "checked" means here:** the live deck needs a sign-in in the Browser pane (page showed "Sign in to view this page"), so every slide was screenshotted in the local preview (`deck/mandelbrot-liar/preview.html` via `serve.js`, real images and stills, 1920×1080 at 0.4 zoom, not the Slides viewer). Live files were confirmed identical to local by sha256 (`list_files`, version `1796851974-be91`); the final publish changed only `cover.html` and `deck.css`. Present mode and live rendering not seen.
- **Number scan:** script grep for digits and zero…five, half, quarter, first, second, third: none. Counting words left: "twice", "single", "pair", "even stages".
- Source and clips: `deck/mandelbrot-liar/` (`orig/` = live files before the update, `edit-slides.js` = every text change, `assets.json`, `clips/`).

| # | Slide | Claims match RESULTS / MANDELBROT-LIAR | Clip matches slide | No numbers spoken | No metaphor | History / etymology | Screenshot (local) | Result |
|---|---|---|---|---|---|---|---|---|
| 1 | cover | known, Grim 1993; Lean single kernel; no review | yes | yes | yes | Grim | seen; construction mark removed at end | PASS |
| 2 | origin | post/ORIGIN.md story | yes | yes | yes | – | seen | PASS |
| 3 | liar | revision never settles | yes | yes | yes | Eubulides; paradox, revision | seen | PASS |
| 4 | degrees | product logic, A and A = x² is a choice | yes | yes | yes | Zadeh, fuzzy sets | seen | PASS |
| 5 | map | f_p(x) = 1 − p x² | yes | yes | yes ("biased coin" dropped) | – | seen | PASS |
| 6 | fixed | unique root in [0,1]; 1/φ at p = 1 | yes | yes | yes | fixed point | seen | PASS |
| 7 | settle | p ≤ ¾ converges (Lean `below_threshold`) | yes | yes | yes | iterate | seen | PASS |
| 8 | threshold | slope −1 at p = ¾ | yes | yes | yes | bifurcation, "forked" | seen | PASS |
| 9 | flip | 2-cycle roots (1 ∓ √(4p−3))/(2p) | yes | yes | yes | – | seen | PASS |
| 10 | classical | p = 1 phases (Lean `classical_liar_low/high`) | yes | yes | yes | – | seen | PASS |
| 11 | conj | z = −p x, c = −p (Lean `conj`) | yes | yes ("whenever p is positive") | yes | conjugacy, "yoked" | seen | PASS |
| 12 | mandel | definition; c = −1 in, c = 1 out | yes | yes | yes | Mandelbrot, IBM | seen | PASS |
| 13 | segment | cardioid, bulb, centre | yes | yes | yes | cardioid, "heart" | seen | PASS |
| 14 | centre | multiplier 0, superattracting | yes | yes | yes | Julia, Great War | seen | PASS |
| 15 | teller | Julia set of z² is the unit circle (textbook) | yes | yes | yes | – | seen | PASS |
| 16 | identity | f∘f − x = −A·B; B ≥ 0 for p ≤ ¾ | yes | yes | yes | – | seen | PASS |
| 17 | proved | Lean single kernel; paper; computed; expert review none | yes | yes | yes | Lean, de Moura | seen; table spacing fixed (deck.css) | PASS |
| 18 | prior | known: Grim 1993 Emphatic Liar; Mar–Grim 1991; 1998 book not read | yes | yes | yes | – | seen | PASS |
| 19 | choice | contraction dropped; ŁΠ logic | yes | yes | yes | – | seen | PASS |
| 20 | takeaway | known, Lean single kernel, no review, rests on x² | yes | yes | yes | – | seen | PASS |

Limits: the Slides viewer itself and Present-mode autoplay were not seen (sign-in; would play sound). The first Kokoro run stopped after slide 19 (exit 4); the takeaway clip was rendered alone on rerun.
