# Check: "Lehmer's question" version 3 (the dark band)

12 Dec 2026. Video: `video/lehmer3/lehmer-v3.mp4` (1920×1080, 30 fps, H.264 + AAC). Remake of version 2 (`video/lehmer/lehmer.mp4`, kept) in the visual language of "How hard do the roots push back?" (`video/spacetime`).

**No human mathematician has checked this video or the project's own results in it.**

## What changed from version 2, and why

Scored on the revised rubric in `deck/video-quality` (picture scores added 12 Dec 2026). Version 2's logged failures and the fix:

| v2 failure | v3 |
|---|---|
| Nothing concrete to picture at the start ("a rule built only from whole numbers" that "wobbles") | Opens on 6,111,572 computed roots glowing round the unit circle; the question is asked about that picture |
| 0.07 "you" per 100 words | The viewer is addressed directly throughout ("you can see", "you'd expect", "if you ever find") |
| Ends "So, where things stand." then four status sentences | Ends on a computed payoff: the Mahler measures of all 531,440 polynomials from the opening cloud, a pile at exactly 1, a dark band with none, and Lehmer's rule as the first light after it. Status moved to a silent end card |
| Grey field, small type, text panels in the second half (craft 2, depth 2) | Dark star field, glowing computed points, one palette (amber = clocks, rose = stretching, cyan = data, green = proved); the root cloud opens the video, returns in scenes 5, 7, 12 and 13, and is read three ways: where roots crowd, where the clocks are, and what the band of measures looks like |

## How it was made
- `data.mjs`: every monic polynomial with other coefficients in {−1, 0, 1}, nonzero constant term, degree 1–12 (531,440 polynomials, 6,111,572 roots, Durand–Kerner, 178 slow solves, all repeated-root cyclotomic products). Writes `build/cloud.png` and `build/measures.json`.
- `narration.json` → `tts.mjs` (copied from `video/lehmer`), Kokoro af_heart, speed 0.95. Nothing played aloud.
- `scene.html` (helpers copied from `video/spacetime/scene.html`) draws every frame; `render.mjs video 30` in muted headless Chrome → ffmpeg.

## New claims (everything else is carried over from version 2: `../LEHMER-CHECK.md` rows 2–28, 34–35)

| # | Scene | Claim | Kind | Status |
|---|---|---|---|---|
| N1 | s01 | 531,440 polynomials, 6,111,572 roots in the cloud | Computed (`build/measures.json`) | PASS |
| N2 | s05 | 576 of them have Mahler measure exactly 1; their roots are the roots of unity of every order n with φ(n) ≤ 12 | Computed (count); Proved (every Φₙ with φ(n) ≤ 12 has coefficients in {−1, 0, 1}; first exception Φ₁₀₅) | PASS |
| N3 | s07 | Lehmer's polynomial is in the cloud (degree 10, coefficients 1 1 0 −1 −1 −1 −1 −1 0 1 1) | Computed | PASS |
| N4 | s13 | No polynomial in the cloud has measure strictly between 1 and 1.17628; the smallest above 1 is 1.17628082 (Lehmer's, up to z ↦ −z) | Computed (`inGapBelowLehmer: 0`; `smallest[0]`) | PASS |
| N5 | s13 | No integer polynomial of degree up to 54 has measure in (1, 1.17628) | Cited: Mossinghoff, Rhin & Wu, Exp. Math. 17 (2008) | as v2 row 18 (abstract-level) |
| N6 | s06 | Plot: Lehmer's numbers ∏ |αᵢⁿ − 1| for x² − 3x + 1 and Lehmer's polynomial, log scale | Computed in the page | PASS |
| N7 | s08 | xⁿ − 2 is "next = 2 × the value n ticks back"; roots on a ring of radius 2^(1/n) | Proved | PASS |
| N8 | s09 | Padovan 1, 1, 1, 2, 2, 3, 4, 5, 7, 9, 12, 16, 21, 28, 37, 49, 65, 86; ratio → 1.3247 | Computed | PASS |
