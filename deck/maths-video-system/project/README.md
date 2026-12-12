# System - style - Maths Video

The house style for every maths video and every voiced maths deck: how a function is put on screen, and how the story around it is paced. Built from a frame-by-frame and line-by-line study of one reference video, Veritasium's *The Obviously True Theorem No One Can Prove* (YouTube `x32Zq-XvID4`, 42:34, on Goldbach's conjecture). Every rule below carries the timestamp (mm:ss) where the video does it. Where the video breaks one of the user's standing rules, the user's rule wins and the rule says so (see **Conflicts**).

Sibling systems: [System - style - Ink](https://claude.ai/artifact/23F7TxA8hnxjswz9zavCWo) for data pages, [System - logic - Bertin](https://claude.ai/artifact/Efo4kd6MqqcASXongbkshH) for checking a chart's encoding. This system covers motion, narration and the 16:9 frame.

## The frame in one paragraph

A dark board (`board`, sampled at 09:32), one serif for everything (`font-math`), chalk-white ink, and a small fixed set of colours where **each colour is one variable for the whole video**. One idea per screen, about a minute each. The picture comes before the formula, the formula is written term by term on the word that names each term, and results land in silence. Plot panels sit on `plane` with a thin `chalk-2` border; parchment (`paper` theme) is for quotes and for the step-by-step procedures (06:44, 15:42).

## 1. Explaining a function (first priority)

**F1. Count by hand, then name the count, then stack examples.** The video first finds sums by hand on paper (01:16–01:50), then asks a new question, "in how many different ways" (08:05), names it "H of N" (08:15) and shows h(4), h(20), h(42) one after another: the newest row large and centred, the earlier rows shrunk to the top in `chalk-2` (08:17–08:31). Component: **NameTheQuantity**.

**F2. One colour per variable, held for the whole video.** n is pale blue, a lavender, b green, the offset C khaki (09:13–09:35); α is salmon and its slider track is salmon too (17:24); the index m is magenta (17:15). Each prime keeps its colour from the formula to its rotating vector to its table row (21:51–22:20, 24:30). Tokens: `var-input`, `var-a`, `var-b`, `var-offset`, `param`, `index`, `series-1` … `series-5`. Never reuse a variable colour for decoration.

**F3. Put the inputs on a number line before any formula about them.** 0, n and 2n on a line; a and b placed symmetrically; the distance C drawn as two brackets; under each point a caption with its own expression, 1/ln(n − C) and 1/ln(n + C) (09:03–09:35). Component: **NumberLineInput**.

**F4. Draw a graph only to justify one step, then say the step in plain words.** The graph of 1/ln n appears for one reason: it "drops very quickly at the start" and is "almost constant" for large n (09:44–09:57), so C can be dropped. The claim is then written as a caption, "Changes slowly when n is large", and both terms become 1/ln n (10:05–10:16). Component: **FunctionReveal**.

**F5. Build an equation term by term, each term on its spoken word; box the term being discussed.** 2n = a + b arrives one symbol at a time (09:13); the reminder "Chance of n being prime ≈ 1/ln(n)" shrinks to the top of the screen and stays there as context (09:05); the term in use gets a rounded `highlight` outline (09:25–09:35). Component: **EquationBuild**.

**F6. A parameter gets a slider in its own colour; the slider is the input, the picture is the output.** "You can think of it as a slider" (17:28): α runs 0 to 1 on a salmon track under the formula, and the vector e^(i2πmα) turns as the knob moves (17:30–17:43). Component: **ParameterSweep** (draggable).

**F7. To show an average or an integral, sweep the whole input range and leave the trace.** "Taking all possible values of α simultaneously" (17:46) fills the circle with vectors; they cancel in pairs (18:04) and the integral is written only after the picture, "= 0" (18:13). Then the one exception, m = 0, where every vector points right and the average is 1 (18:24–18:35). Component: **ParameterSweep**.

**F8. Show the rule as a procedure before writing it as a formula.** Inputs (three primes), a sum, a comparison with N, an output 1 or 0, a running count, run through a worked case, N = 11 (15:39–16:35). Only afterwards: "this equation is very close to the machine we were trying to create" (18:38). Component: **InputOutputMap** (drawn literally as a table of inputs and outputs; see Conflicts C2).

**F9. A case-defined output is a brace with coloured values.** 1 in `out-true` green "if m = 0", 0 in `out-false` orange "if m ≠ 0" (18:24–18:49). Component: **InputOutputMap**.

**F10. Substitute by colour.** The expression p₁ + p₂ + p₃ − N is coloured magenta, underbraced and labelled m, then dropped into the place of m (18:51–19:07). The colour carries the identity, so the eye follows it.

**F11. A small example first, a large one second.** N = 11 gives four vectors and "nothing too exciting" (22:09–22:54); N = 99 gives twenty-five and the pattern appears (22:55–23:41). Component: **RotatingSum** (both buttons).

**F12. Three linked panels for a function of a swept parameter.** Left: the plane with the sum drawn tip to tail. Right top: the formula stack. Right bottom: the size of the sum against α, growing as α moves (22:37–23:55). The peaks are named by their inputs, 1/6, 1/3, 1/2 (23:20–23:48). Component: **RotatingSum**.

**F13. Explain "why" with a table that fills row by row, one glowing column at a time, then drop the column that does not matter.** p = 2n + r; columns p, n, r; the n column glows, then the r column glows, then n fades: "we'll just keep track of the remainders" (24:19–25:16). Component: **WhyTable**.

**F14. Change the view when the shape matters more than the axis.** The plot of |S| against α is wrapped around a circle so the "major arcs" can be pointed at (26:41–26:58).

**F15. Compare two functions on one axis, winner cyan, loser orange, and shade where the claim holds.** Main term f(N) against error term e(N); the crossing; beyond K the region is shaded green and labelled h(N) ≥ 1 (27:15–27:31). Component: **CompareCurves**.

**F16. Real data first, then the estimate laid over it.** Goldbach's comet as a scatter (38:13–38:24), then the heuristic curve in full chalk on top: "it matches up remarkably well" (38:31–38:38). Component: **DataVsEstimate**.

**F17. Hand-drawn first, clean later.** The prime pyramid is drawn with a marker on paper (01:58–02:48) and returns 5 minutes later redrawn cleanly, coloured lines and green sums (07:27–08:05). Introduce a picture roughly, then reuse it precisely.

**F18. Say when a picture simplifies, and what it costs.** The counting formula gives 6, not 2, for N = 11 because it counts orderings: "we've simplified the logic a little bit, so we actually get some duplicates" (19:43–19:58). The heuristic is called "a crude version" (09:00) and "just an estimate, not a proof" (11:02).

**F19. Pace per idea: about a minute, never more.** h(N) takes 08:15–08:31; the 1/ln n step 09:38–10:16; the integral 17:46–18:24. Token `idea-length` = 60s. A longer argument is split into named steps.

## 2. Cadence and story (second priority)

**S1. Open on a person in a moment with stakes, then state the question alone on screen within about a minute.** Chen Jingrun in an air-raid shelter (00:00–00:47); the question card at 01:07, white text on black, nothing else. Component: **QuestionHook**.

**S2. Say how simple the statement is, then do examples by hand.** "A child can understand the statement" (00:48); "we can do some examples" (01:16).

**S3. Ask before telling, and leave room to answer.** "Can you guess who?" (04:41); "Do you want to have any guess as to what the number is?" (28:29). Token `hold-question`.

**S4. History is people, places and dates, in order.** Goldbach's journey, Leipzig, London, St Petersburg (03:52–04:43); the letter of 7 June 1742 (05:03); Hilbert's 1900 list (07:01–07:19); portraits named on screen (08:37). Component: **HistoryCard**.

**S5. Quote primary sources verbatim, with who and when.** Euler: "I regard this as a completely certain theorem, although I cannot prove it" (06:48); Hardy and Littlewood: "It is only proof that counts" (11:05); Ramanujan's letter (11:36). Component: **HistoryCard**.

**S6. Turn the yes/no question into a function.** "Not just whether … but in how many different ways" (08:05–08:15). The rest of the video is about that function.

**S7. Signpost the hardest part.** "I want to take you through it step by step" (16:46).

**S8. Recap before each new method.** "Let's remind ourselves of the problem" (15:16); the formula stack stays on screen as a running recap (22:07); the closing recap (40:41). Component: **Recap**.

**S9. Name the obstacles and count them.** "There are two issues with this approach" (20:12); "there are two problems" (27:31).

**S10. Picture and voice take turns; a result lands in silence.** The vectors fill the circle while the voice pauses, then "we get 0" (18:04–18:13); the tail unwinds, then "a large resultant value" (23:20–23:26). Tokens `beat`, `hold`. Component: **PauseBeat**.

**S11. Intuition before rigour.** The heuristic count (08:51–11:02) comes before the circle method (15:00–27:31); the procedure (15:39) comes before the integral (17:46).

**S12. Bookend.** The opening character returns at the climax (32:38 "the person who arguably got the closest was Chen"), and the video closes on the open question, "maybe it's false" (37:14), and a reflection (39:45).

**S13. Pace.** Measured from the subtitles: about 150 words per minute in story passages (00:00–01:15, 33:53–36:35) and 170–185 while maths is on screen (09:00–11:00, 16:38–27:15). This system slows the maths to `pace-maths` = 140 (Conflict C6).

## 3. The user's standing rules, applied here

- **No numbers in narration.** Every number, formula and symbol is on screen only. The voice names the object and points: "this count", "the chance that a number near here is prime", "the larger example". The screen carries h(20) = 2.
- **Technical but plain, about twelfth-grade.** Say the real word (integral, remainder, logarithm) and show it.
- **History and etymology.** Each new term gets who named it, when, and where the word comes from, on a **HistoryCard** etymology line (theorem: Greek *theōrēma*, a thing looked at; conjecture: Latin *coniectura*, a throwing together).
- **No metaphors or analogies.** Describe the mechanism directly.
- **Voiceover starts by itself** on every slide and scene (Kokoro or another natural voice); no click to play. Agents never play audio aloud while building.

## Conflicts (the video against the user's rules; the user's rule wins)

| # | The video | Where | This system |
| --- | --- | --- | --- |
| C1 | Speaks numbers and formulas aloud: "H of 4 is 1", "1 over L and N" | 08:17, 09:44 | Numbers and formulas on screen only; narration names and points. |
| C2 | Metaphors: "clocks", "dragon's tail", "machine", "slider", "pearl on the crown", "Himalayas" | 22:20, 23:11, 15:39, 17:28, 03:05, 33:18 | Literal names: "unit vector turning at rate p", "the path of the sum", "the counting rule", "α runs from zero to one". The pictures stay; the words change. |
| C3 | Hosts on camera, banter, guesses by guests | 01:44, 28:32 | No hosts. Quote cards with a source line. Guesses become a held question to the viewer (S3). |
| C4 | Sound effects and music under derivations (bells, whirring) | 16:21–16:35 | Voice only during a derivation. |
| C5 | Sponsor read | 41:00–42:26 | None. |
| C6 | Maths narrated at 170–185 words per minute | 09:00–27:15 | `pace-maths` 140, `pace-story` 150, with `beat` and `hold` pauses. |
| C7 | Little etymology | throughout | Etymology line on every new term (HistoryCard). |
| C8 | Huge numbers spoken and compared to protons in the universe | 29:08–29:21 | The comparison stays, on screen, as two magnitudes side by side; the voice says "far beyond". |

## Tokens

- **Colour by role** (two themes, `board` first): ground `board`, panel `plane`, ink `chalk` and `chalk-2`, lines `axis` and `fill-grid` (decorative, below 3:1 on purpose); variables `var-input`, `var-a`, `var-b`, `var-offset`, `param`, `index`; outputs `out-true`, `out-false`; traced output `curve`; the pointing outline `highlight`; families `series-1` … `series-5`; comparisons `main-term` (cyan) against `error-term` (orange), which also differ in lightness; `fill-region` for where a claim holds; `data` for measured points. Every text colour passes 4.5:1 on `board` and on `plane` in both themes.
- **Type**: one serif family `math` (STIX Two Text; Latin Modern if installed) for words and symbols alike, italics for variables, upright for numbers and operators (as the video does throughout). Styles `t-question`, `t-eq-hero`, `t-eq`, `t-eq-small`, `t-label`, `t-caption`, `t-tick`, `t-source`; `t-timing` (mono) is for storyboards only.
- **Timing** (`timing` family): `t-write-term` 700ms, `t-move` 900ms, `t-draw-curve` 2400ms, `t-sweep` 4000ms, `t-highlight` 400ms; pauses `beat` 600ms, `hold` 1200ms, `hold-question` 2000ms; `pace-story` 150 and `pace-maths` 140 words per minute; `idea-length` 60s.
- **Spacing**: `space-4` (64px) is the safe margin of a 1920×1080 frame at half scale; equation rows `space-2` apart. **Radius**: `radius-box` for the highlight outline, `radius-panel` for plot panels.

Motion: everything enters by fading (and at most a small rise); curves are drawn left to right; nothing bounces. Under reduced motion the previews show the final state.

## Components

Story: **QuestionHook**, **HistoryCard**. Functions: **NameTheQuantity**, **NumberLineInput**, **EquationBuild**, **FunctionReveal**, **ParameterSweep**, **InputOutputMap**, **RotatingSum**, **WhyTable**, **CompareCurves**, **DataVsEstimate**. Cadence: **PauseBeat**, **Recap**. Each preview plays once on open and has a Replay button; its footer names the timestamps it was built from. `components/bundle.js` holds the shared timeline helper (`MathsVideo.timeline`, `MathsVideo.ms` reads timing tokens).

## A scene, end to end

1. **QuestionHook** (hold-question). 2. **HistoryCard** for who asked it. 3. Examples by hand. 4. **NameTheQuantity**: the yes/no question becomes a count. 5. **NumberLineInput** then **EquationBuild** for the estimate; **FunctionReveal** for the one simplifying step. 6. **DataVsEstimate**. 7. **Recap**. Each step under a minute, a `hold` after each result, the voice silent while the picture moves.

## Evidence

Subtitles and frames were read from the reference video (muted, never played aloud); frame sheets and the transcript are kept outside the repository. The check table, one line per rule timestamp and per preview: `godel-monodromy/deck/MATHS-VIDEO-SYSTEM-CHECK.md`.
