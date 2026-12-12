# CHECK: spacetime-hedgehog.mp4, the check loop

> 2026-12-08, evening (Vilnius time). Video: `video/spacetime/spacetime-hedgehog.mp4` (1920×1080, 30 fps, H.264 + AAC, about 7 min 9 s). Nothing was played aloud: audio was checked with ffmpeg filters, pictures with frame grabs.
> Pass/fail tests, re-run after every fix: (1) every statement against the source files; (2) every number recomputed; (3) the file decodes to the end, with sound, picture and voice in sync; (4) text legible at phone size; (5) manner rules (no channel name, logo, music, likeness); (6) **mathematics only** (added 2026-12-08 on the user's correction, "remove the info about me and claude from it and tokens, should just state the math"): nothing about the user, Claude, AI agents, how the work was done, or tokens and costs; Conjecture A stated as a conjecture.

## Result

**All six tests pass** on the final render (section 6 has the machine output). What could not be checked is in section 7.

## 1. Statements against the sources

Every spoken line, with its honesty label and source, is in `SCRIPT.md` (generated from `narration.json`). Each was re-read against the named file. Lines that needed care:

| Line | Claim | Check | Verdict |
|---|---|---|---|
| open.1 | holes around roots of unity in the {−1, 0, 1} root cloud | computed here (`roots.mjs`); holes at ±1, ±i, cube and sixth roots are visible in the frame | pass |
| open.2, sz.0–3 | posed 1965, settled 2019 by Dimitrov, c = ¼·log 2 | `explore/TARGETS-1.md` L26; `explore/DIMITROV-CONSTANT.md` Verdict 1 | pass |
| house.1 | Lehmer root, degree 10, house 1.176 | `post/dimitrov-figure.facts.json` (1.17628); recomputed | pass |
| house.2 | Kronecker: all conjugates in the closed unit disc ⇒ 0 or a root of unity | `explore/EXPLORE-1.md` L64, `explore/KAPPA-BOUND.md` L25 (cited, standard) | pass |
| sz.2 | "more than fifty years nobody could prove any fixed c works" | 1965 → 2019 = 54 years, conjecture open until Dimitrov (`TARGETS-1.md` L26) | pass |
| proof.1–5 | congruence P₄ ≡ P₂ mod 4 ⇒ integer coefficients; branch points; hedgehog of 2n spikes; Bertrandias: cap < 1 ⇒ rational ⇒ root of unity | `DIMITROV-CONSTANT.md` §1 table; `DIMITROV-CONSTANT-CHECK.md` Verdict (1) | pass |
| capacity.0–2 | electrostatic description; disc r; segment L/4 | standard potential theory; L/4 also in `DIMITROV-CONSTANT.md` §1 | pass (standard, labelled) |
| capacity.3–4 | Dubinin's bound, equality for the regular star; chain to 2^(1/(4n)) | `DIMITROV-CONSTANT.md` §1; recomputed | pass |
| conj.2–3 | Conjecture A; alternating star folds onto [−bⁿ, aⁿ], capacity (aⁿ + bⁿ)/4 | `DIMITROV-CONSTANT.md` §2 ("Exact for symmetric configurations [Proved]") | pass; on screen "CONJECTURE A" and "PROVED for the star" |
| conj.4–5 | t² + t < 4, c = 0.2228, "almost 29 %" (28.6 %) | `DIMITROV-CONSTANT-CHECK.md` Verdict (3); recomputed | pass |
| conj.6 | ceiling: for odd n, points of the right size form the alternating star | `DIMITROV-CONSTANT.md` §2; `post/POST-DRAFT-2.md` (points need not be actual conjugates: said on screen as "points of modulus R") | pass |
| known.1 | up to 12 spikes, six length ratios, nothing above the formula by more than one part in a trillion | `DIMITROV-CONSTANT-CHECK.md` Verdict (2): n ≤ 6, worst 1 + 6.7·10⁻¹³; on screen "all orders for n ≤ 4; sampled for n = 5, 6" | pass |
| known.2–3 | Dubinin 2014, Exercise 4.4(7), four-spike case in a stronger form, posed without answer; open in every source read | `explore/DUBININ-SOURCES-2.md` Verdict 1, 4 | pass |
| known.3 | open in every source checked; neither a proof nor a counterexample is known | `DUBININ-SOURCES-2.md` Verdict 1, 4; `explore/DUBININ-EXERCISE-FABLE.md` Verdict ("Not proved. … No counterexample either") | pass |
| known.4 | two unrefereed November 2026 preprints give (log 2)/2 ≈ 0.347, other methods | `explore/PREPRINTS-CHECK.md` Verdict 1–2, §4 (together: He non-reciprocal + shou reciprocal); on screen in violet "theirs, unrefereed" | pass |
| meaning.0 | a proof would settle the *limiting case* of Dubinin's question | `DUBININ-SOURCES-2.md` Verdict 1: the exercise asks every finite R; Conjecture A is the R → ∞ limit | pass (fixed in loop 2, see §5) |
| meaning.2 | if false, a lopsided hedgehog not found by any search beats the star | logical consequence; `DIMITROV-CONSTANT-CHECK.md` "Strongest evidence against" | pass |

Colour code: green = proved (cited); rose = conjecture; violet = unrefereed preprints. Since loop 5 the video contains no project work of its own except the labelled numerical evidence ("computed only") and the root picture, so no ours/theirs split is shown.

**Test 6, mathematics only.** `narration.json` and `scene.html` are searched for: we/our/us, AI, Claude, agent, token, cost, Kokoro, ours, theirs, human, Theorem J. Result after loop 5: one hit, "as close to one as we like" (house.3), a mathematical idiom, kept. Every spoken line in `SCRIPT.md` was re-read for the same: none mentions the user, Claude, AI, the project, or costs. Pass.

## 2. Numbers (`node check-numbers.mjs`)

All 17 items PASS: (log 2)/4 = 0.1733; (√17 − 1)/2 = 1.5616; ½·log((√17 − 1)/2) = 0.2228; gain 28.6 %; (log 2)/2 = 0.3466; Conjecture A chain gives capacity exactly 1 at the threshold (n = 1, 3, 10); Dubinin chain gives 1 at R = 2^(1/(4n)) (n = 1, 5, 10); 2^(1/30) ≈ 1 + (log 2)/30; Lehmer house 1.1762808 with 8 conjugates on the circle; 54 > 50 years; 6.7·10⁻¹³ < 10⁻¹²; 12 = 2·6 spikes.

Capacity solver used for the pictures (`node render.mjs selftest`): segment of length 2 → 0.5019 (exact 0.5); regular 6-star → 0.7944 (exact 0.7937); alternating 3-star, b = 0.62 → 0.6772 (exact 0.6765). About 0.4 % high, so the on-screen "here cap(K) ≈ 0.62" is given to two digits and labelled "computed"; no claim rests on it.

## 3. The file plays to the end, with sound, in sync (`node check-video.mjs`)

See §6 for the final run. The test decodes every frame and audio packet with ffmpeg (no output means no errors), compares video, audio and narration durations, counts frames, measures loudness (volumedetect), and matches every line start in `build/timeline.json` to a speech onset found by `silencedetect` in the encoded file. Sync is by construction: every animation beat is keyed to a line's start time in the same timeline the audio was assembled from.

## 4. Legible at phone size

Frame grabs at 25 times, scaled to 854×480 (a phone in landscape; `build/grabs/phone_*.jpg`, contact sheets `psheet*.jpg`), were inspected one by one. Smallest text is 32 px at 1080p (about 14 px at 854 wide); headings 40–120 px. After loop 2 all text was readable; low-contrast grey was brightened (`#5b6476` → `#8089a0`) because "computed (…)" notes were faint.

## 5. Loop history

| Loop | Found | Fix |
|---|---|---|
| 1 (stills, estimated timing) | root cloud invisible on the dark background; number-line labels collided; "degree n" overlapped "30"; contour lines ran through text | brighter root image; Theorem J moved below the axis; label moved; fewer contour levels in the last scene |
| 1 | text as small as 26 px | every label raised to ≥ 32 px |
| 1 | proof scene: the closing question overlapped faded panels | panels fade out before the question appears |
| 2 (first audio) | Kokoro read "n-th" as "en-tee-aitch" (phonemes file) | "nth" with an explicit phoneme /ˈɛnθ/ |
| 2 | "a proof would answer Dubinin's question" overstated: the exercise asks every finite R, Conjecture A is only the R → ∞ limit | narration and screen now say "settle the limiting case" |
| 3 | "two proof attempts are under way" was stale: one had finished, "Not proved" | "were started today; so far neither has proved it" |
| 3 (first full render) | frame-count test misparsed ffprobe's trailing comma; stream tagged full-range `yuvj420p` (some phone players show washed-out blacks) | parser fixed; encode now converts to limited-range `yuv420p` |
| 3 | legend dot drawn twice ("●● clustered"); faint grey | legend redrawn; grey brightened |
| 4 (render) | — | tests 1–5 pass |
| 5 (user's correction via the orchestrator) | Theorem J ("our AI agents proved…", AI referee, no human), "two more proof attempts started today", "ours/theirs" tags, "narration: synthetic voice (Kokoro)" | removed; "is it known?" now ends: open in every source checked, neither proof nor counterexample known, then the preprints; test 6 added |
| 5 | first re-render crashed at frame 9,600 (a variable used before its definition) and the "OPEN" line was clipped at the left edge | fixed; stills of the changed scene checked before the full render |
| 6 (final render) | — | all six tests pass (§6) |

## 6. Final run

Final render 2026-12-08, 22:24 Vilnius time (file time), 7 min 9 s. `node check-video.mjs`:

```
PASS	video stream	h264 1920x1080 30/1 yuv420p
PASS	audio stream	aac 48000 Hz 1 ch
PASS	durations match narration	video 428.533 s, audio 428.523 s, container 428.533 s, narration 428.523 s
PASS	length 6-8 min	7.14 min
PASS	full decode to the end, no errors	0 decode errors
PASS	frame count	12856 frames (expected 12856)
PASS	sound present, not clipped	mean -19.3 dB, max -0.3 dB
PASS	speech onsets match timeline (sync)	39/39 line starts found within 0.35 s of a speech onset; worst offset 50 ms
ALL PASS
```

`node check-numbers.mjs`: ALL PASS (17 items). Test 6 (mathematics only): pass, see §1. Phone-size grabs of this render: `build/grabs/final5.jpg` (10 frames), all text readable.

## 7. Not checked, or limits

- **Listening.** Nothing was played aloud (project rule). Pronunciation was checked only through the phoneme file `build/phonemes.txt` (names via `deck/voiceover/math-test/lexicon.json`; Bertrandias, Vesselin and Kronecker given explicit phonemes). Intonation and pacing were not heard.
- **Actual phone.** Legibility was judged from 854×480 grabs, not on a device.
- **Sources outside the project** were not re-read for this video; every cited fact comes from the project files named in `SOURCES.md`, which record how they were read (e.g. Dubinin's book through the Google Books preview, some pages unread).
- **Status at render time.** Conjecture A is open; the preprints are unrefereed. If a proof or counterexample appears, the known.3 line and the end card must be redone.
- The root cloud skips polynomials with constant term 0 (their roots are 0 plus roots already shown) and 38 of 59,048 root solves stopped before the 10⁻¹² test (repeated roots); this does not change the picture.
- `build/` (about 90 MB: narration WAV, per-line cache, grabs) is rebuildable and can be deleted.
