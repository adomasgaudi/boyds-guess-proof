# Check: Deck - Revision Theory

Deck: "Revision theory: truth as a rule you repeat", https://claude.ai/artifact/9sfieAFaG5we2diS2jNLzF (Slides type, 13 slides). Source: `deck/revision-theory/` (`build.js` writes every slide and computes every plotted point; `shots.js` renders `shots/<id>.png`). Narration: `deck/NARRATION-REVISION-THEORY.md`. Checked 2026-12-10, Vilnius.

**What "checked" means here.** Slides: local renders at 1920×1080 in headless Edge with the deck's own CSS (`deck/revision-theory/shots/*.png`), final animation state. The live page was not opened (the agent's browser is not signed in). Audio: never played; checked from the script text, the phoneme files and the WAV/MP4 levels and lengths.

**Design system.** "The vertasium design system" = **System - style - Maths Video** (https://claude.ai/artifact/GZiqLmgUsKv2UHD1BtRPLM). Its README (read with `read_file`, version 1796853313-394a) says it was built from Veritasium's *The Obviously True Theorem No One Can Prove*, YouTube `x32Zq-XvID4`. A `list_artifacts` search for "Veritasium" and the Design System list found no other system of that name. Installed in the deck: `designSystems` record in `project/deck.json` and `project/ds/maths-video/tokens.json` copied from the system.

## 1. Design-system rules

Rule numbers are the system README's. Type sizes are the system's half-scale styles doubled for the 1920×1080 frame (its README: "space-4 (64px) is the safe margin of a 1920×1080 frame at half scale").

| Rule | What the rule asks | Where in the deck | Result |
|---|---|---|---|
| Tokens: colour | board `#222222`, plane `#11171d`, chalk / chalk-2, paper `#efe7d6` for procedures and history | `deck.css` `:root` and every section background | PASS |
| Tokens: type | one serif (STIX Two Text) for words and symbols, italic variables, upright numbers; mono only for small labels | `deck.json` faces; `deck.css` | PASS (mono used for step and source lines, which the system reserves for storyboards: minor deviation, kept for the 24px source rule of the Slides type) |
| Tokens: timing | t-write-term 700 ms fades, beat 600 ms between staged steps, nothing bounces | `deck.css` `.a1–.a4`, `.d0–.d11` | PASS |
| Tokens: pace | pace-maths 140, pace-story 150 wpm | Kokoro speed 0.85; measured wpm in §3 | see §3 |
| F1 | count by hand, name the count, stack examples | `stages` (stage-by-stage table), `recap` (stack) | PASS |
| F2 | one colour per variable for the whole deck | input x / θ pale blue `var-input` on every slide; parameter p, c salmon `param`; traced graph `curve`; true green `out-true`, false orange `out-false` | PASS |
| F3 | inputs on a number line before a formula | `mandel`: c-line from −1 to 0 with the −¾ threshold | PASS |
| F4 | a graph only to justify one step, then the step in words | `liar-fn`, `teller-fn`, `chaotic`, `circle`, `mandel`: each plot has one claim captioned beside it | PASS |
| F5 | equation term by term, box the term in use | equations fade in before captions; `limits` boxes the ω cell | PARTIAL (no term-by-term build inside one equation) |
| F6 | parameter gets a slider in its colour | `mandel`: p and c in `param` salmon on a line | PARTIAL (static line, no slider: Slides runs no script) |
| F7 | sweep the whole range, leave the trace | cobwebs leave every step on screen | PASS |
| F8 | the rule as a procedure before a formula | `rule` (3-step procedure + input/output table) comes before `liar-fn` | PASS |
| F9 | case output as coloured values | `rule` table: true green / false orange, words not only colour | PASS |
| F10 | substitute by colour | `mandel`: z = −p x with p salmon | PASS |
| F11 | small example first, large second | one start value on each cobweb; liar on {0,1} then on [0,1] | PARTIAL |
| F12 | three linked panels | `circle`: circle, doubling cobweb, formula column | PASS |
| F13 | table that fills row by row | `stages`: rows fade in one after another | PASS |
| F14 | change the view when shape matters | `circle`: the same values shown on the circle and on the unit interval | PASS |
| F15 | compare two functions on one axis | `teller-fn`: x ↦ x beside x ↦ x², same axes | PARTIAL (side by side, not one axis) |
| F16 | data first, then estimate | not applicable (no measured data) | N/A |
| F17 | rough first, clean later | cover sketch of the liar orbit returns as the exact cobweb on `liar-fn` | PASS |
| F18 | say what a simplification costs | `liar-fn` (½ attracts nothing), `mandel` (product drops contraction), `chaotic` (⚠ map form from notes) | PASS |
| F19 | about a minute per idea | every clip ≤ 1 min (§3) | PASS |
| S1 | open with stakes, question alone on screen | `hook`: question card on `plane`, nothing else | PARTIAL (no person in a scene; Eubulides named) |
| S2 | say how simple it is, then examples | `hook` → `rule` table | PASS |
| S3 | ask, then leave room | `hook` narration ends "Which value would you give it?" | PASS |
| S4 | history as people, places, dates in order | `history` timeline 1933 → 1993 | PASS |
| S5 | primary sources verbatim | `history`, `rule`: titles of the works quoted exactly | PARTIAL (no verbatim quotation: no primary text was read) |
| S6 | turn the yes/no question into a function | `liar-fn`: "true or false?" becomes x ↦ 1 − x | PASS |
| S7 | signpost the hardest part | `limits`: "The hardest step"; narration "so we go slowly" | PASS |
| S8 | recap before a new method; closing recap | `honest`, `recap` | PASS |
| S9 | name the obstacles | `limits` (the choice point), `mandel` (the cost) | PASS |
| S10 | picture and voice take turns; result lands in silence | staged picture parts; results arrive last (`.a4`) | PARTIAL (not synchronised to the audio) |
| S11 | intuition before rigour | procedure and tables before functions and maps | PASS |
| S12 | bookend | `recap` returns to the liar from `hook` and ends on the open question | PASS |
| User: no numbers spoken | numbers, years, letters for variables on screen only | `NARRATION-REVISION-THEORY.md`; `grep [0-9]` on every `.tts.txt`: 0 hits | PASS |
| User: technical, plain | real terms (fixed point, orbit, ordinal, contraction) | all slides | PASS |
| User: history and etymology | revision, paradox, hypothesis, ω, orbit, cobweb | `history`, `rule`, `limits`, `liar-fn` | PASS |
| User: no metaphors | none in slides or narration | read through | PASS |
| User: voiceover starts by itself | clip tiles with no `data-video-start` | `attach.js … auto sound` | see §3 |
| C1–C8 conflicts | numbers off-voice, no hosts, no music, no sponsor, slower pace, etymology | as above | PASS |

## 2. Claims and sources

| Claim (slide) | Source | Result |
|---|---|---|
| Liar credited to Eubulides of Miletus, Megarian school, 4th c. BCE (`hook`) | Diogenes Laertius, *Lives* II.108; SEP "Liar paradox" | PASS (standard attribution) |
| Tarski 1933, Warsaw: arithmetic cannot define its own truth (`history`) | Tarski, *Pojęcie prawdy…* (1933), German 1935 | PASS |
| Kripke 1975, *Outline of a theory of truth*, J. Phil. 72:690–716; liar ungrounded (`history`) | lit/LITMAP.md B1; JSL review listing (cambridge.org) | PASS |
| Gupta 1982 *Truth and paradox* JPL 11:1–60 and Herzberger 1982 *Notes on naive semantics* JPL 11:61–102, same issue, independent (`history`) | web: cambridge.org JSL review listing, philarchive GUPTAP, doi 10.1007/BF00302339 | PASS |
| Belnap 1982, *Gupta's rule of revision theory of truth*, JPL 11:103–116 (`history`) | web search (bibliographic record); LITMAP A3 | PASS |
| Gupta and Belnap 1993, *The Revision Theory of Truth*, MIT Press (`history`) | SEP "Revision Theory of Truth"; LITMAP A4 | PASS |
| Revision step: hypothesis, evaluate, new hypothesis; liar reverses, truth-teller copies (`rule`, `stages`) | SEP; Gupta and Belnap 1993 | PASS |
| "stably true", "categorical" (`stages`) | Gupta and Belnap 1993 terms, via SEP | PASS |
| Limit stages: stably true → true; Herzberger makes the rest false; other limit rules allowed (`limits`) | LITMAP A2 ("all-false at limits"); SEP ("many other reasonable limit rules"); Fjellstad on Herzberger's rule | PASS |
| Gupta and Belnap "allow every choice and keep only what holds under all" (`limits`) | SEP presentation of revision sequences (any limit value coherent with the sequence) | PASS (paraphrase) |
| ω: Cantor's symbol for the first infinite ordinal, 1883 (`limits`) | Cantor, *Grundlagen einer allgemeinen Mannigfaltigkeitslehre* (1883) | PASS (from memory) |
| x ↦ 1 − x: no fixed point on {0,1}; ½ on [0,1], neutral, every other start has period 2 (`liar-fn`) | direct computation (f∘f = id); math/CORE.md Prop 5.2 | PASS |
| x ↦ x²: 0 attracts, 1 repels; orbit from 0.93 (`teller-fn`) | computed in `build.js` | PASS |
| Chaotic Liar is the tent map; Mar & Grim, Noûs 25(5):659–693 (1991); Grim, IEEE TFS 1(4):237–253 (1993) (`chaotic`) | LITMAP A8–A9; math/CORE.md Prop 5.3a; web: Grim 1993 abstract ("fully chaotic") | PARTIAL: the tent-map form is from the project's notes; the paper text was not read; marked ⚠ on the slide |
| Doubling on the circle is a 2:1 lift of the tent map, d(2θ) = τ(d(θ)) (`circle`) | math/CORE.md Prop 5.3a (proof); label "ours, novelty unchecked · proved on paper" (CORE: remark-level) | PASS |
| Doubled liar 1 − p x² ≅ z² + c, threshold p = ¾, p = 1 gives the 0,1 cycle at the centre of the period-2 bulb (`mandel`) | explore/MANDELBROT-LIAR.md Thm A; RESULTS.md row 8 "known (Grim 1993, in other words) · Lean" | PASS |
| Product drops contraction; under min or probability no Mandelbrot set (`mandel`) | explore/MANDELBROT-LIAR.md "On the semantics" | PASS |
| Labels table (`honest`) | RESULTS.md rows 8–9; math/CORE.md Thm 5.1, 5.3a, 6.1 | PASS |

## 3. Clips

Kokoro `af_heart`, speed 0.85, lexicon `deck/revision-theory/extra-lex.json` (Eubulides, Tarski, Kripke, Gupta, Herzberger, Belnap, Cantor, orbita…; Łukasiewicz from `voiceover/math-test/lexicon.json`), rendered with `voiceover/kokoro-lex-wav.mjs`, encoded with `make-all.ps1 -WavsReady`. Nothing was played aloud. A first render at speed 0.95 ran at 146–178 wpm, above the system's `pace-maths` 140 / `pace-story` 150; it was re-rendered at 0.85.

"Matches its slide" = (a) the narration section heading names the slide id, (b) the slide's `<aside>` notes equal that section's text, (c) the slide's tile points at the asset whose SHA-256 equals the local `clips/<id>.mp4`. Tiles have no `data-video-start`, so each clip starts by itself in Present mode, with sound.

| Slide | Length | wpm | Peak | Heading | Notes = script | Asset SHA = local clip | Numbers spoken | Result |
|---|---|---|---|---|---|---|---|---|
| cover | 23.8 s | 148 | −0.7 dBFS | ✓ | ✓ | faaeec89… ✓ | none | PASS |
| hook | 24.9 s | 165 | −1.1 | ✓ | ✓ | ff6a30eb… ✓ | none | PASS (pace above 150 on short sentences) |
| history | 44.4 s | 137 | −0.7 | ✓ | ✓ | 4e8e62a3… ✓ | none (years on slide only) | PASS |
| rule | 32.8 s | 140 | −1.1 | ✓ | ✓ | 56e98858… ✓ | none | PASS |
| stages | 40.7 s | 145 | −0.6 | ✓ | ✓ | 99bf6160… ✓ | none | PASS |
| limits | 42.6 s | 156 | −0.7 | ✓ | ✓ | 0579c401… ✓ | none | PASS (pace slightly above 150) |
| liar-fn | 44.3 s | 150 | −0.6 | ✓ | ✓ | bb95e223… ✓ | none | PASS |
| teller-fn | 33.3 s | 136 | −0.6 | ✓ | ✓ | 5879e66e… ✓ | none | PASS |
| chaotic | 33.5 s | 146 | −0.6 | ✓ | ✓ | 0331a131… ✓ | none | PASS |
| circle | 35.2 s | 159 | −0.7 | ✓ | ✓ | ddc05daa… ✓ | none | PASS (pace slightly above 150) |
| mandel | 49.4 s | 154 | −0.6 | ✓ | ✓ | 5c51414b… ✓ | none | PASS |
| honest | 37.0 s | 150 | −0.8 | ✓ | ✓ | a8cc1579… ✓ | none | PASS |
| recap | 41.7 s | 136 | −0.7 | ✓ | ✓ | 02cbb124… ✓ | none | PASS |

Sound track present (Windows MediaClip `EmbeddedAudioTracks` = 1) checked on cover, mandel and recap. Every clip is under a minute (F19). Live autoplay in the claude.ai viewer: not checked (agent browser not signed in); same tile markup as the project's other voiced decks.

## 4. Screens

Every slide rendered after the last change: `deck/revision-theory/shots/<id>.png` (13 files). Fixed during the check: two-line titles shortened (rule, stages, limits, chaotic, circle), plots shrunk so no panel crosses the source line, graph labels that overlapped cobwebs removed, cover text clear of the orbit sketch, labels chip wraps inside the column. The construction mark was removed from the cover in the last publish.

## Summary

Design-system rules: 32 PASS (pace and autoplay via §3; four clips run 154–165 wpm, a little above `pace-story`), 7 PARTIAL (F5, F6, F11, F15, S1, S5, S10; reasons in the table), 1 N/A. Claims: 16 PASS, 1 PARTIAL (the Chaotic Liar's exact map, marked ⚠ on its slide). Clips: 13/13 match their slides.
