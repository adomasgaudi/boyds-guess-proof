# CHECK: brown-paper marker video on the two-length hedgehog conjecture

> 2026-12-08, about 22:40 Vilnius time. Session "Video - Chalk (Numberphile-style)". Nothing was posted or sent. No audio was played aloud: every check below reads the files.
> **Deliverable:** `video/chalk/chalk-dimitrov.mp4`. 5 min 51 s (351.2 s), 1920×1080, 25 fps, H.264 + AAC (mono, 48 kHz), about 55 MB.
> **Version 2 (about 23:10 Vilnius):** the user asked, via the orchestrator: "remove the info about me and claude from it and tokens, should just state the math". Removed: every mention of AI agents, this project, how the work was done, Theorem J (an agent-made claim), "our agents found no error", the project-file sources and the narration credit. Kept: the theorem, the conjecture (still called a conjecture), the evidence and whether it is known.
> **Made from:** `narration.json` (spoken text) → `tts.mjs` (Kokoro `af_heart`, speed 1.1, project lexicon + inline phoneme fixes; writes `build/narration.wav`, `build/timeline.json`, `build/phonemes.txt`) → `chalk.html` + `engine.js` + `scenes.js` (hand-drawn sheets, every drawing timed to a narration line) → `render.mjs` (headless Chrome screenshots piped into ffmpeg). Storyboard: `STORYBOARD.md`. Checks: `check.sh`.
> **Style:** the manner of a one-person brown-paper explainer only. No channel name, logo, music, person or likeness. The marker pen on screen is a generic drawing.

## Verdict

| Test | Result |
|---|---|
| Every spoken and written statement and number matches the project's source files | **Pass** (table below; one wording note) |
| Only the mathematics: nothing about the user, Claude, AI agents, this project, how the work was done, tokens or cost | **Pass**: `narration.json` and `build/phonemes.txt` searched for we, our, AI, agent, Claude, token, project: 0 hits; on-screen texts in `scenes.js` checked the same way; tags now read "COMPUTED · numerical evidence", "CONJECTURE A", "OPEN, as far as the literature shows" |
| The file plays to the end | **Pass**: full decode with `ffmpeg -f null`, no errors; video and audio both 351.2 s |
| Sound present and in sync | **Pass**: mean −19.3 dB, peak −0.2 dB; all 45 narration lines start in the MP4 within 0.050 s of the timeline (that 0.05 s is the fixed silence pad in front of each clip, so there is no drift); the drawings are keyed to the same timeline |
| Every drawing finishes before its sheet is covered | **Pass**: `build()` lists late items; the final render reports none (two were found and fixed: the "NOT a proof" line in s08, the formula box in s07) |
| Legible at phone size | **Pass**: every scene's final frame scaled to 640×360 (`build/phone-1.png`, `phone-2.png`) reads; smallest text is 40 px at 1080p (chart axis labels), main text 60–130 px |
| Length "about 4–6 minutes" | **Pass**: 5:51 |
| Pronunciation | **Pass on the phoneme strings** (`build/phonemes.txt`): Dimitrov, Dubinin, Schinzel, Zassenhaus come from the project lexicon; "n-th" was read "en-tee-aitch" in the first take and is now forced to "enth"; variable "a" is forced to "ay". Not checked by ear (project rule) |

## Statements and numbers, against the sources

Labels as on screen: PROVED, CONJECTURE, COMPUTED · numerical evidence, PREPRINTS · not refereed, OPEN as far as the literature shows.

| # | Claim in the video | Source | Check |
|---|---|---|---|
| 1 | x² − 2: roots ±√2, house ≈ 1.41; x² − x − 1: 1.618 and −0.618; x³ − 1: house exactly 1 | arithmetic | recomputed |
| 2 | Kronecker (1857): monic integer polynomial, all roots in the closed unit disc, none zero ⇒ all roots of unity | `explore/EXPLORE-1.md` §3 ("Kronecker 1857", standard) | ✔ |
| 3 | xⁿ − 2: house 2^(1/n); n = 10: 1.072, n = 100: 1.007; n·log house = log 2 ≈ 0.693 | arithmetic (2^0.1 = 1.0718, 2^0.01 = 1.00696) | ✔ (an earlier draft showed 1.0069; fixed to 1.007) |
| 4 | Lehmer's polynomial, degree 10, house ≈ 1.176, n·log house ≈ 1.62 | `post/dimitrov-figure.facts.json` (lehmerHouse 1.17628, lehmerNLogHouse 1.6236) | ✔ |
| 5 | Schinzel–Zassenhaus conjecture, 1965; Dimitrov proved it in 2019 with n·log house ≥ ¼·log 2 ≈ 0.173, i.e. house ≥ 2^(1/(4n)) | `explore/TARGETS-1.md` §1 (1965, arXiv 1912.12545, Annals); `explore/DIMITROV-CONSTANT.md` Verdict 1 | ✔ |
| 6 | The hedgehog: spikes to αᵢ² and αᵢ⁴, 2n spikes; f = √(P₂P₄) has integer coefficients because P₄ ≡ P₂ mod 4; single-valued off K; capacity < 1 ⇒ f rational ⇒ root of unity | `DIMITROV-CONSTANT.md` §1 table; `DIMITROV-CONSTANT-CHECK.md` Verdict (1) | ✔ ("classical criterion" = Bertrandias/Pólya, not named on screen) |
| 7 | The drawn hedgehog is the real one of Lehmer's polynomial (roots computed in `scenes.js` by Durand–Kerner) | `post/dimitrov-figure.facts.json` (20 spikes, 8 roots on the circle) | ✔ visually: 8 roots on the circle, 2 real roots off it |
| 8 | Segment capacity L/4; Dubinin: N spikes ≤ L ⇒ capacity ≤ L/4^(1/N), regular star extremal; N = 2n, L = R⁴ ⇒ < 1 iff R < 2^(1/(4n)) | `DIMITROV-CONSTANT.md` §1 ("Dubinin … equality iff a regular N-gon"; chain row) | ✔ |
| 9 | Half the spikes (to αᵢ²) have length ≤ R², but are charged at R⁴ | `DIMITROV-CONSTANT.md` Verdict 1 ("The loss") | ✔ |
| 10 | Conjecture A: n spikes ≤ a, n ≤ b ⇒ capacityⁿ ≤ (aⁿ + bⁿ)/4; equality for the alternating star via z ↦ zⁿ onto [−bⁿ, aⁿ]; labelled "CONJECTURE A" | `DIMITROV-CONSTANT.md` §2; `post/POST-DRAFT-2.md` | ✔ The fold animation uses n = 3, b/a = 0.75: long spikes at angles 2πj/3 go to angle 0, short ones at (2j+1)π/3 go to π |
| 11 | A computer search: exact solver, up to 6 + 6 spikes, every order up to 4 + 4, samples for 5 and 6; worst ratio 1 + 6.7·10⁻¹³ ("about seven parts in ten trillion"); "not a proof" | `DIMITROV-CONSTANT-CHECK.md` Verdict (2) (9 of 26 orders for n = 5, 12 sampled for n = 6) | ✔ |
| 12 | Chart: best capacity / formula against b/a, n = 2, 3, alternating on 1, clustered below (lowest ≈ 0.9925) | `post/dimitrov-figure.facts.json` `points` (plotted directly) | ✔ The chart is a different, earlier run (36 maximisations) from the one that gave 6.7·10⁻¹³; its caption says n = 2, 3 |
| 13 | If A holds: a = R⁴, b = R², t = R^(2n) ⇒ t² + t < 4 ⇒ t < (√17 − 1)/2 ≈ 1.5616 ⇒ ½·log t ≈ 0.2228 vs 0.1733, +28.6 % ("almost twenty-nine percent") | `DIMITROV-CONSTANT-CHECK.md` Verdict (3) (0.2228404; +28.6 %) | ✔ recomputed: 0.222840, ratio 1.28596 |
| 14 | Dubinin's 2014 book, Exercise 4.4(7), contains the four-spike case (two of each length) as a question, with no answer, hint or reference; no answer found since; general case open as far as found | `explore/DUBININ-SOURCES-2.md` Verdict 1 | ✔ Wording: the exercise asks a condenser version for every R, and a "yes" implies Conjecture A for n = 2. The narration says "asks a question which, translated, contains exactly the four-spike case" |
| 16 | Two November 2026 preprints together give ½·log 2 ≈ 0.347 (0.34657), by linear algebra (He Qijun) and heights (shou), no hedgehogs; not refereed; "if they hold" | `explore/PREPRINTS-CHECK.md` Verdict 1–2, §1–§2 (shou v2 12 Nov 2026; He 14 Nov 2026) | ✔ "Together": He covers non-reciprocal α, shou (or our Theorem R) the reciprocal case |
| 17 | Closing: "The computer says yes. But no proof is known. It's still a conjecture." | `DUBININ-SOURCES-2.md` Verdict 1; brief (proof attempts running, nothing proved) | ✔ no claim that it is proved |

**Not said, on purpose:** that Conjecture A is new (Dubinin asked its first case), or that the preprints are correct. Theorem J and the project's own checks of the preprints were dropped in version 2 (only the mathematics).

## How the checks were run

- `bash check.sh` (from `video/chalk/`): ffprobe streams, full decode, volumedetect, silencedetect onsets vs `build/timeline.json`, frame grabs at the end of every scene and on the sources card, contact sheets at phone size.
- `render.mjs` prints `late: []` when no drawing is still unfinished as its sheet is covered.
- Frame grabs were inspected by eye (images, not playback) at full size during development and at 640×360 for the final file.

## Not done or not checked

- Not listened to (project rule). Pacing and pronunciation are judged from durations and phoneme strings only.
- The chart's data (`post/dimitrov-figure.facts.json`) is an earlier run than the n ≤ 6 search quoted in words.
- Kronecker's year comes from the project's own notes, not from a primary source read here.

## Rebuild

```
node tts.mjs build af_heart 1.1          # ~10–20 min, cached per line in build/cache (the cache from this run was moved out of the repo)
PUPPETEER_DIR=<folder with node_modules/puppeteer-core> node render.mjs video 25   # ~8 min
bash check.sh
```
puppeteer-core 26.0.0 was installed in this session's scratchpad (logged in `tooling/INSTALLS.md`); ffmpeg 9.0.2 was already installed. Large intermediates (`build/narration.wav`, `build/cache/`, frame PNGs) are rebuildable.
