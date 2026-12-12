# Check: "Boyd’s guess: the progress" (narrated deck)

Deck: https://claude.ai/artifact/YDbPTWD1assoJs1PF3JVaJ · 26 slides · built 2026-12-10 by the session "deck - Boyd progress" from `deck/boyd/build.js` (pictures computed there) · narration `deck/NARRATION-BOYD.md` (Kokoro af_heart, speed 0.75, 0.8 s between sentences, 14.5 min, 99–129 words a minute; clips not listened to, by project rule) · local renders `deck/boyd/shots/*.png`, contact sheets `deck/boyd/shots/sheet0-4.png`.

Sources read for this deck (re-read before the final publish, 09:25 Vilnius): `explore/BOYD-LITERATURE.md`, `BOYD-VERIFY.md`, `BOYD-REDUCTION.md`, `BOYD-HE-PUSH.md`, `BOYD-S-J2.md`, `BOYD-S-SMYTH.md`, `BOYD-REFEREE.md` (09:23), `BOYD-F-EFFECTIVE.md` (09:07). BOYD-VERIFY.md and BOYD-LITERATURE.md changed at 09:13 (m(37) = 2^{1/37} added; slides verify, thirtyone, honest and the thirtyone clip updated). `BOYD-RECIPROCAL.md` did not exist yet: the reciprocal slide uses only BOYD-REDUCTION §4. No human mathematician has checked any of the maths; the deck says so on slides 1 and 25.

## 1. Every claim on screen or in the voice

Status words follow `board/METRICS.md` §3 (proof level). "Referee" = the AI referee session `BOYD-REFEREE.md`.

| Slide | Claim | Source | Status in the source | Deck says |
|---|---|---|---|---|
| roots | x³ + x² − 1 has roots 0.754878, −0.877439 ± 0.744862 i | build.js (Durand–Kerner) | computed | same |
| circle | "cyclotomic" = Greek kyklos + tomē, circle cutting | standard etymology | – | same |
| kronecker | Kronecker 1857: all roots on or inside the circle ⇒ all on it (roots of unity) | classical | cited from memory | same |
| kronecker | house of x³ + x² − 1 = 1.1510 | build.js; BOYD-REDUCTION §1 | computed | same |
| growth | 1.1510³ = 1.5247; x¹² + x⁸ − 1 stretch 1.0358, twelve ticks also reach 1.5247 | build.js; LITERATURE §3 (m(12) = 1.03577500) | computed | same |
| guess | Boyd’s number θ₀^{3/2} = 1.5247; the guess; sharp at x³ + x² − 1 | LITERATURE §1; REDUCTION §1 | cited (secondary: Boyd 1985 not reached) | same; "sharpest form of Schinzel–Zassenhaus’s 1965 question" |
| plastic | plastic number 1.3247, x³ = x + 1; named by Hans van der Laan 1928 (Dutch plastisch) | general history (not in the explore files) | cited from memory | same |
| plastic | Pisot number named after Charles Pisot (1938 thesis); powers approach whole numbers (chart: powers 1–40) | general; chart computed in build.js | from memory + computed | same |
| plastic | 1.3247 × 1.1510 = 1.5247 | arithmetic (θ₀·θ₀^{1/2}) | computed | same |
| extremal | reversal of x³ − x − 1 is x³ + x² − 1; flips roots through the circle; two outside at 1.1510, one inside | REDUCTION §1 | proved | same (animation moves each root z to 1/z) |
| family | x^{3k} + x^{2k} − 1 keeps growth 1.5247 (shown k = 1, 2, 4, 8) | LITERATURE §1; Smyth 1971 via survey | cited | same |
| sz | Schinzel–Zassenhaus 1965 asked; proved by Dimitrov 2019 | LITERATURE §2 | cited | same |
| smyth | "reciprocal" = Latin reciprocus, back and forth; mirrored pairs | standard | – | same |
| smyth | Smyth 1971: non-reciprocal ⇒ Mahler measure ≥ 1.3247; the cubic caps any wall at 1.5247 | LITERATURE §2; REDUCTION §2 | cited | same |
| boyd | Boyd 1985 computed every size ≤ 12; guessed 1.5247, extremals non-reciprocal, about 2/3 of roots outside | LITERATURE §1, §3 | cited, secondary (paper not reached) | same; source line says "original not reached" |
| boyd | dots m(n)^n, n ≤ 12 | LITERATURE §3 table | cited, secondary (Rhin–Wu via Stankov) | same |
| ladder | Dimitrov 2019: 2^{1/4} = 1.1892 for all; Smyth 1.3247; Dubickas 1997 e^{0.30965} ≈ 1.363; He Qijun Nov 2026 √2 = 1.4142 (non-reciprocal, unrefereed); shou Nov 2026 e^{0.3723} ≈ 1.451 (reciprocal, unrefereed); Pritsker 2021 √(1+√2) = 1.5538 (reciprocal, none on circle) | LITERATURE §2; REDUCTION §4 | cited; Dubickas secondary; He, shou unrefereed preprints | same, with "unrefereed" on screen and in the voice |
| computers | Boyd ≤ 12 (1985), Rhin–Wu ≤ 28 (2007), ours ≤ 40 (tonight) | LITERATURE §3; VERIFY | cited secondary / computed | same |
| verify | m(n)^n for n ≤ 37 and 39; on the line at every third size; new exact values 29–37, 39; 38, 40 above the wall, exact value not computed | VERIFY Verdict, §2–4 | numerical evidence (floating-point pruning with margins, exact certification) | same |
| verify | sizes 37–39 had a bookkeeping gap, re-run by the referee, nothing new | REFEREE Summary 2 | referee re-run | source line on slide; voice on slide 25 |
| search | tree, one coefficient per level; Carathéodory–Toeplitz test; size 40: 206,331,690,475 nodes, 38,185 CPU s (= 10.6 h), 5,970,762 survivors, factored exactly, Arb root balls, none below | VERIFY §1, §3 | computed | same; "pruning in floating point with margins" in source line |
| thirtyone | m(31) = 2^{1/31}, only x³¹ ∓ 2; m(37) = 2^{1/37}, only x³⁷ ∓ 2; growth exactly 2; answers Stankov 2018’s question | VERIFY status line + Verdict 4; REFEREE (31 supported, not re-searched; 37 not covered) | numerical evidence; novelty not checked | same; dashed "not checked against Rhin and Wu’s paper · 37 not yet refereed" |
| twothirds | Theorem A: k ≤ 2n/3 ⇒ Boyd, given Smyth; equality at the cubic | REDUCTION §2; REFEREE: correct | proved, AI-refereed | "proved · a few lines · likely known to specialists" |
| oneinside | Theorem 2: j ≤ 1 ⇒ Boyd; five Pisot numbers below 1.5247 (1.3247, 1.3803, 1.4433, 1.4656, 1.5016) all pass; sixth 1.5342 | REDUCTION §3; REFEREE: correct, given the cited list | proved given a secondary citation, AI-refereed | "rests on the Dufresnoy–Pisot list, read second hand" |
| oneinside | example x⁴ + x − 1 flips to x⁴ − x³ − 1 (Pisot 1.3803) | build.js | computed | source line |
| theoremf | Theorem F: fixed j, size → ∞ ⇒ liminf growth ≥ √3 = 1.7321; uses Bilu 1997 | S-J2 §3; REFEREE: correct | proved, AI-refereed | same |
| theoremf | effective version: j = 2 from size 9,353; gap 41 to 9,352 | F-EFFECTIVE Verdict 1–2 | proved + computer-assisted, one author, not refereed | same; honest slide says "size not yet refereed" |
| he | He Qijun’s estimate at the cubic: 1.4302 vs truth 1 (43% loose); a built configuration passes every ingredient yet reaches only √2 = 1.4142 | HE-PUSH §2, §4; REFEREE (value is 1.43016; HE-PUSH’s 1.4304 was a nit) | computed, AI-refereed | 1.4302 (corrected per referee) |
| smythre | Smyth’s proof rebuilt from the outline (paper not reached); class 1 (|a_ℓ| ≥ 2) growth ≥ φ = 1.6180; class 2 (b ∉ {−1,0,1,2}) growth ≥ 1.7484; prefix blind spot: degree-30 example with the same start and more roots outside | S-SMYTH §2, §3, §5; REFEREE: correct | proved + exact check, AI-refereed | same; coefficient boxes marked "illustrative" |
| map | non-reciprocal map: size ≤ 40 done by computer; j ≤ 1 done; j ≥ n/3 done (Theorem A); F beyond a border; wedge left | REDUCTION §6; S-J2 §5; F-EFFECTIVE | as above | sketch, "not to scale" on slide |
| recip | none on the circle ⇒ Pritsker 1.5538; left: large, some on the circle, measure < 1.2348; sizes ≤ 40 done | REDUCTION §4; VERIFY | cited / computed | same |
| honest | status table; "No human mathematician has checked any of this"; Boyd’s guess open | METRICS §3–4; REFEREE | – | same |
| next | close the gap (9,353 vs 40); new idea for j growing with n, where Boyd’s family lives | S-J2 §5; F-EFFECTIVE | opinion of the source files | same |

Not checked by me: the history dates from memory (Kronecker 1857, van der Laan 1928, Pisot 1938) were not re-read at a source tonight; Boyd 1985, Rhin–Wu 2007, Smyth 1971 were not reached by any session (AMS bot wall), so their content is secondary.

## 2. Against the "unwatchable" list (`deck/DUBININ-REMAKE.md`)

Checked on the local 1920×1080 renders (`deck/boyd/shots/`, final state of each slide), not on the live Present mode.

| # | Problem in the old deck | This deck | Pass |
|---|---|---|---|
| 1 | Text walls | Most slides 10–30 words besides labels; heaviest: honest (status table, 7 rows, asked for by the brief), smythre (about 40 words incl. labels) | mostly; honest is a table by design |
| 2 | Symbol soup, Greek letters | No Greek letters on any slide; formulas only as names of equations (x³ + x² − 1, x³¹ − 2); every bound shown as a "growth" number or bar | yes |
| 3 | Several ideas per slide | One claim per slide; history, results, map split over 26 slides | yes |
| 4 | Nothing moves | Parts arrive at cue times from the clip’s sentence times; motions: powers turning and spiralling (circle), roots flipping through the circle (extremal, oneinside), staircases growing tick by tick (growth, twothirds), dots rising size by size (boyd, verify), tree pruning (search), rings filling (thirtyone), sizes growing (theoremf) | yes (timing not checked in live Present) |
| 5 | Abstract, not physical | Roots as places; multiplying as turn + stretch; degree as repeated growth ticks (compound growth); wall as a barrier | yes |
| 6 | Jargon raw | conjugate, cyclotomic, house, reciprocal, plastic, Pisot explained where they first appear; Mahler measure never named (said "outside points multiplied together") | yes |
| 7 | Etymology in the wrong place | Only conjugate, cyclotomic, house, plastic, Pisot, reciprocal | yes |
| 8 | Narration fast and dense | 99–129 wpm, short sentences, no digits spoken (prep.js refuses digits); some number words remain ("two in every three", "one point inside", "five Pisot numbers") | mostly |
| 9 | Screen and voice disagree | Each cue’s text appears as the voice says it | yes |
| 10 | Small type, footers | Smallest text 24 px (axis labels, source lines); one source line per slide | yes |

## 3. Build and publish record

- `deck/boyd/prep.js` → clips (`deck/boyd/clips/`), `voiceover/kokoro-lex-wav.mjs` with `deck/boyd/extra-lex.json` (names: Kronecker, Pisot, Bilu, Stankov, He Qijun, …), `voiceover/make-all.ps1 -WavsReady`, 62 uploads (`deck/boyd/assets.json`), `voiceover/attach.js … auto sound` (tiles autoplay in Present; speaker notes = narration).
- Five clips (theoremf, map, honest, next, thirtyone) were re-voiced after BOYD-REFEREE.md and BOYD-F-EFFECTIVE.md appeared mid-build.
- Construction mark removed in the final publish.
- Not checked: live Present mode (autoplay, animation timing against the voice), audio by ear, the deck in the browser.
