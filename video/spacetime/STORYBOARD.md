# STORYBOARD: spacetime-hedgehog.mp4

Manner: calm, dense, scripted narrator over a dark star-field background; clean motion graphics that build one idea per layer; a big-picture opening and a "what it would mean" ending. Manner only: no channel name, logo, music or likeness. 1920×1080, 30 fps, H.264 + AAC. Narration: Kokoro `af_heart`, speed 1.0, levelled to −18 dBFS speech RMS. Every animation beat is keyed to the start time of a spoken line (`build/timeline.json`), so picture and voice cannot drift.

Colour code, held through the video: amber = long spikes / Dimitrov's constant; cyan = short spikes / data; rose = the conjecture; green = proved results; violet = unrefereed preprints. The video states only mathematics: nothing about who did the work or how.

| # | Scene (chapter label) | Narration beats | Picture |
|---|---|---|---|
| 0 | Cold open | rigid rules → root cloud → 1965/2019, ¼·log 2 → conjecture, "Is it known?" | Density image of 560,966 roots of {−1,0,1} monic polynomials (degree ≤ 10) fades in, slow drift; dashed unit circle; amber rings on the holes at roots of unity of order 1, 2, 3, 4, 6. Question "How hard do the roots push back?", "conjectured 1965 · proved 2019", big ¼·log 2 ≈ 0.1733. Title card "THE HEDGEHOG AND THE CONSTANT", ¼·log 2 → ½·log((√17 − 1)/2), tag CONJECTURE. |
| 1 | 01 Algebraic integers | α, conjugates → house → Kronecker → by how much? | Complex plane, unit circle; the 10 conjugates of Lehmer's polynomial appear one by one; amber house circle sweeps round, radius to the top conjugate, "house(α) = 1.17628"; Kronecker panel (CITED); "By how much?". |
| 2 | 02 Schinzel–Zassenhaus | conjecture 1 + c/n → xⁿ − 2 → log form, 50 years → Dimitrov 2019 | Left: formula stack. Right: plot house vs degree, the shaded band under 1 + 0.1733/n, dots for 2^(1/n). Green panel "Dimitrov (2019): proved, c = ¼·log 2, house ≥ 2^(1/(4n))". |
| 3 | 03 Dimitrov's proof | P₂, P₄ → congruence, ℤ[[1/x]] → spikes → hedgehog → Bertrandias → "how big is cap(K)?" | Lehmer's conjugates fly to their squares (cyan) and fourth powers (amber); spikes grow from 0; panels for the congruence and Bertrandias' criterion; closing question with the computed cap(K) = 1.049 for this α. |
| 4 | 04 Capacity = electrical size | conductor and charge → far field disc → disc r, segment L/4 → Dubinin → Dimitrov's chain | A five-spike hedgehog with computed equipotential lines and shimmering charge; dashed disc of radius cap(K); disc vs segment; regular 6-star with Dubinin's bound; Lehmer hedgehog with every spike charged at radius R⁴ and the chain to 2^(1/(4n)). |
| 5 | 05 The two-length conjecture | half the spikes short → lossy step → Conjecture A → alternating star folds under zⁿ → t² + t < 4 → 0.2228, +28.6 % → ceiling | Lehmer hedgehog in two colours; dashed cyan ghost extensions show the short spikes charged as long. Rose Conjecture A card. A random two-length 3-hedgehog rotates into the alternating star, then z ↦ z^s (s from 1 to 3) folds it onto the segment [−bⁿ, aⁿ]. Substitution, quadratic, bar chart 0.1733 vs 0.2228. Ceiling panel. |
| 6 | 06 Is it known? | numerics → Dubinin's exercise → open, no proof or counterexample → preprints | Numerics panel (real points from `post/dimitrov-figure.facts.json`; COMPUTED ONLY). Book panel: four arbitrary spikes "?" vs the alternating cross (CITED · POSED AS A QUESTION). Number line of constants: Dimitrov 0.1733 (green, cited), Conjecture A 0.2228 (rose, open), "Conjecture A: OPEN in every source checked", then (log 2)/2 ≈ 0.3466 (violet, 2 preprints, unrefereed). |
| 7 | 07 What it would mean | not the best constant, but Dubinin's question → star extremal, lossy step closed → if false, a lopsided hedgehog → whole numbers → electric field | Alternating star with its computed equipotentials; list of what a proof would do; a lopsided hedgehog with "?"; root cloud returns faintly behind "whole numbers ↓ the shape of an electric field". |
| 8 | End card (7 s) | — | "Where things stand · 8 December 2026": Dimitrov (proved, cited), Conjecture A (open; n = 2 asked in Dubinin's Exercise 4.4(7)), preprints (unrefereed); sources pointer. |

## Files

| File | Role |
|---|---|
| `narration.json` | the script: spoken text, label, source per line |
| `tts.mjs` | Kokoro → `build/narration.wav`, `build/timeline.json`, `build/phonemes.txt` (copied from `post/video/tts.mjs`, same lexicon) |
| `roots.mjs`, `png.mjs` | the root-cloud image `build/roots.png` |
| `scene.html` | all graphics; `frame(t)` draws one frame |
| `render.mjs` | headless Chrome (DevTools protocol, Node's built-in WebSocket) → JPEG frames → ffmpeg with the narration; also `stills` and `selftest` modes |
| `check-numbers.mjs` | recomputes every number |
| `make-script.mjs` | writes `SCRIPT.md` with line timings |
| `SCRIPT.md`, `SOURCES.md`, `CHECK.md` | script with labels, sources, the check loop |

Rebuild: `node roots.mjs; node tts.mjs build af_heart 1.0; node render.mjs video 30` (from this folder; ffmpeg on PATH or `FFMPEG=`).
