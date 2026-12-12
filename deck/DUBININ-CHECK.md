# Check: Deck - Dubinin (remake)

Deck: "Dubinin's hedgehog bound and the doubled Dimitrov constant", https://claude.ai/artifact/W5MUpUHNy3so2G4GiMPWLx (Slides type, slug `eb749e03-6370-4aec-b568-cb3f7cc0eb29`, version `1796868366-7e9f`). Remade in place on 2026-12-10 after the user called the first version "unwatchable"; why, and the rules used: `deck/DUBININ-REMAKE.md`. First version: `dubinin/build-v1.js`, `dubinin/deck-v1.css`, and history versions up to `1796865885-e9a1` of the artifact.

Source: `deck/dubinin/` — `build.js <clipsDir>` writes all 33 slides and `project/deck.css` (base `deck-base.css` + generated keyframes), computing every plotted point; `prep.js` splits the narration and its cue marks; `shots.js [--t=ms]` renders slides in headless Edge; `sheet.js` makes contact sheets. Narration: `deck/NARRATION-DUBININ.md`.

**What "checked" means here.** Slides: local 1920×1080 renders in headless Edge with the deck's CSS, final state (`dubinin/shots/sheet0-5.png`), plus mid-animation renders of fold, alternating, bound, tips and convex to confirm the motion starts and ends where it should. The live page was not opened in a browser (Present-mode autoplay and timing not seen). Audio: never played; checked from text, phoneme files, sentence times and levels. Claims: matched to the same project files as the first version (§2). **No human mathematician has checked any of the mathematics.**

## 1. Against the "unwatchable" list (DUBININ-REMAKE.md)

| # | Problem in v1 | Remake | Result |
|---|---|---|---|
| 1 | Text walls (60–120 words a slide) | 33 slides, one idea each; besides labels, numbers and the footer, about 10–30 words on screen | PASS |
| 2 | Symbol soup, Greek letters | No Greek letter in any slide's body text; formulas are pictures (rectangles of equal area, a capacity gauge, two walls squeezing, a folding star). Symbols survive only in the small source footers (e.g. `2^(1/(4n))`, `log((π−2) ÷ share)`) for anyone checking | PASS (footers keep a few symbols on purpose) |
| 3 | Several ideas per slide | Dimitrov's proof split over 4 slides (dimitrov, whole, squeeze, waste); Theorem J over 2 (theoremj, jstatus); 0.3794 and Theorem K split; labels table split in 2 | PASS |
| 4 | Nothing moves | Every slide stages its parts at the moment the voice names them (cue marks → sentence times from the TTS). Motions: spikes grow, the even star winds onto one rod, long/short spikes swing to opposite sides, charges slide to the strip's ends, wedges turn, the even-star wall slides into the wall at 1, a spike grows exponentially while a dot rides the log-capacity curve, a root slides to its mirror image, bars rise | PASS (local render; live Present timing not seen) |
| 5 | Abstract | Capacity from the Leyden jar and Volta's condenser; charge running to the tips of a strip (computed Fekete points) and a lightning rod; a plane shape as the cross-section of a long metal bar whose far field matches a round wire (computed confocal ellipses vs circles); roots drawn as points in the plane | PASS |
| 6 | Jargon raw | Conjugate, house, root of unity, reciprocal, capacity, transfinite diameter, hedgehog, dissymmetrization each get a picture or a plain sentence where first used; harmonic measure and layer-cake not shown as terms | PASS |
| 7 | Etymology misplaced | Only: capacity (capax), conjugate (iugum, yoke), house (roof-shaped bracket), reciprocal (reciprocus), transfinite diameter, condenser (Volta). Dropped: symmetrization, hedgehog | PASS |
| 8 | Fast, dense narration | Kokoro af_heart, speed 0.75 (was 0.85), 0.8 s between sentences (was 0.42); 97–124 wpm (was 134–158); 33 clips, 22–47 s, 17.2 min total | PASS |
| 9 | Voice and screen disagree | Each on-screen part appears on its cue; no spoken number (digits in .tts.txt: 0 files); small counting words kept (one, four, eighth power, a quarter) | PASS |
| 10 | Small type, crowded footers | Body text 32–44 px, numbers 40 px, labels 28 px; one footer line of sources at 24 px. Remaining tight spots: some footers wrap to two lines | PASS (minor) |

## 2. Claims and numbers (same sources as v1, plus new ones)

| Slide | Claim on screen | Source | Result |
|---|---|---|---|
| roots | x³ = x + 1: 1.3247, −0.6624 ± 0.5623 i | computed (Durand–Kerner) | PASS |
| roots | Wessel 1799 · Argand 1806 · Gauss 1831 | standard history | PASS (not re-read) |
| conjugate | Latin con- + iugum, yoke | standard etymology | PASS |
| circle | 7 roots of unity come back; powers of 1.12 at 0.75 rad spiral out | computed | PASS |
| question | Lehmer: 8 of 10 roots on the circle, house 1.1763; Schinzel–Zassenhaus 1965 | computed (house 1.176281); DIMITROV-CONSTANT-CHECK | PASS |
| question | "house" named for the roof-shaped bracket | standard notation | PASS |
| answer | number of conjugates × log of house ≥ 0.1733 = ¼ log 2; Dimitrov 2019 | DIMITROV-CONSTANT §1; arXiv 1912.12545 | PASS |
| condenser | Leiden 1745–46; Volta 1782 condensatore; capax | standard history and etymology | PASS (not re-read) |
| tips | 12 charges at the Fekete points (Gauss–Lobatto nodes); density 1/(π√(1−x²)) | computed; standard | PASS |
| robin | Robin 1886; Fekete 1923 transfinite diameter; Szegő 1924 equality | standard (Robin, Ann. ENS; Math. Z. 17, 21) | PASS (not re-read) |
| farfield | Strip of width 4 ≅ round wire of radius 1: capacity = width ÷ 4 | DIMITROV-CONSTANT §1 ("segment capacity b/4"); ellipses 2cosh u, 2sinh u vs circles e^u computed | PASS |
| who | 1984 paper, 1994 survey, 2009 book Vladivostok (English 2014), 2019, 2023 | TWO-LENGTH-PROOF sources; DUBININ-SOURCES §1, §3 | PASS |
| bound | Even star of the longest spike holds at least as much; 8 spikes longest 1 → at most 0.841 | DIMITROV-CONSTANT §1; ¼^(1/8) = 0.8409 | PASS · label cited |
| fold | 8th power winds the even star onto one rod; rod capacity ¼ | standard; DIMITROV-CONSTANT §1 | PASS |
| alternating | 4 long (1), 4 short (0.8): rod 1 + 0.41, capacity⁴ 0.35 vs 0.5 | DIMITROV-CONSTANT §2; (1+0.8⁴)/4 = 0.3524 | PASS · label proved (exact computation) |
| dimitrov | spikes to squares and 4th powers; longest 1.3247⁴ = 3.080 | DIMITROV-CONSTANT §1 table; computed | PASS |
| whole | coefficients whole by a rule mod 4; Pólya–Bertrandias: capacity below 1 only if roots of unity | DIMITROV-CONSTANT §1 steps 2–3 | PASS · cited |
| squeeze | 3 conjugates (6 spikes): house ≥ 2^(1/12) = 1.0595; in general 2^(1/(4n)); 0.1733 | DIMITROV-CONSTANT §1; computed | PASS · cited |
| waste | 16 of 20 spikes length 1; charged at house⁴ = 1.914 | computed (1.91445); DIMITROV-CONSTANT Verdict 1, §3 | PASS |
| conja | 0.2228 (vs 0.1733); Exercise 4.4(7) pp. 120–121 no answer; two attempts failed; special shapes proved | RESULTS "Open"; DUBININ-SOURCES-2 V1; DUBININ-EXERCISE; TWO-LENGTH-PROOF | PASS · open conjecture |
| theoremj | Score curve m (m(1) = π log 2 = 2.1776); all equal → Dubinin exactly. Spikes, bars and the bar line are marked as an illustration | RESULTS row 1; SN-ATTEMPT §3.1 | PASS · ours, new; Lean, single kernel |
| jstatus | fedja MathOverflow 2011 (Jensen); layer-cake slicing; theorem_J no sorry, comparator PASS; same session wrote statement and proof | SN-ATTEMPT header §3.1–3.2; THEOREM-J-LEG | PASS |
| twolength | Dubinin ½; ours to 0.2929; Conjecture A 0.25 | SN-ATTEMPT §3.3; computed J2(0) = 0.2929 | PASS · ours, new; proved on paper, AI-refereed |
| convex | rod eˢ + 1: log cap = log(eˢ+1) − log 4 bends up; chord above | TWO-LENGTH-PROOF Thm 1; PROVABLE-GAIN Thm 2.2 | PASS · ours, new (a specialist may know it); AI-refereed |
| reciprocal | Lehmer 1.1763 × 0.8501 = 1; reciprocus | computed; standard etymology | PASS |
| recipbound | 0.1733 → shou 0.3723 (Nov 2026, unrefereed) → ours 0.3794 | RESULTS row 2; PREPRINTS-CHECK §1 | PASS · ours, new; proved given J; AI-refereed |
| theoremk | ½: 0.379; 1/10: 0.629; 1/100: 1.170; 1/10,000: 2.333; dashed ¼ log((π−2)/share) | KAPPA-BOUND Verdict 1; computed | PASS · ours, new; proved given J; numerical checks, no referee |
| ladder | 0.1733, 0.2114 beaten, 0.2228 open, 0.2812 Smyth, 0.3466 He, 0.3723 shou, 0.3794 ours, 0.4407 Pritsker; line 0.3466 | SN-ATTEMPT §3.4; PREPRINTS-CHECK; RESULTS | PASS |
| doubled | not ±1: 0.6931 classical; ±1 not reciprocal: He 0.3466; reciprocal: shou 0.3723 / ours 0.3794 | DIMITROV-CONSTANT Verdict 4; PREPRINTS-CHECK §2; RESULTS row 7; F371 | PASS · known: not ours first; ours a second route, AI-refereed |
| lean | J PASS; He 618 lines PASS; join 44 of 76 files, not proved; single kernel | THEOREM-J-LEG; HE-LEG; ASSEMBLY; METRICS §3 | PASS |
| honest / ours | every row as in v1 §1 (labels unchanged) | METRICS §2–3; RESULTS | PASS |

Proof-level labels are the same as v1 (board/METRICS.md): Dubinin's bound and Dimitrov cited; Conjecture A open; Theorem J ours, Lean single kernel; two-length, convexity, 0.3794 AI-refereed; Theorem K no referee; He's inequality his, Lean-checked by us; doubled constant He + shou first.

## 3. Narration

- `deck/NARRATION-DUBININ.md`, 33 sections, cue marks `{n}`. `prep.js` strips them and refuses any digit. Kokoro af_heart, speed 0.75, `GAP_MS=800`, lexicon `voiceover/math-test/lexicon.json` + `dubinin/extra-lex.json` (added Wessel, Argand, Robin, Gustave, Szegő, Volta, Vladivostok, Pritsker, Leiden, dissymmetrization). `voiceover/kokoro-lex-wav.mjs` now also writes `<id>.times.json` (sentence start times) and reads `GAP_MS`.
- 33 clips, 22.3–46.9 s, 17.2 min; 97–124 wpm; peaks −0.5 to −2.0 dBFS; every clip encoded ("None <seconds> <bytes>"); uploaded and attached with `attach.js … auto sound` (autoplay in Present; notes = narration).
- Nothing was played aloud.

## 4. Not checked

- The live page in a browser: Present-mode autoplay, and whether the Slides viewer restarts the CSS animations on each slide in time with the clip (it is documented to; not seen).
- The audio by ear (pronunciation of the new names checked only in the phoneme files).
- History dates and etymologies were written from standard knowledge, not re-read from sources this session.
- Any of the mathematics by a human.
