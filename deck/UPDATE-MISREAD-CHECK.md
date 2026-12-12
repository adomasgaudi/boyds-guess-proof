# Check: "Gödel, misread" update (9 Dec 2026)

Task "Deck - Update Gödel Misread". Deck https://claude.ai/artifact/D4UxnxY7x1yDgGrAFaCbWj (slug `61aa209c-…`). Mark published 19:44 Vilnius (version `1796838275-fed4`; the mark's text said 19:47, a typo); final version `1796851652-412c`, 21:27 Vilnius, mark removed. Previous check: `deck/GODEL-MISREAD-CHECK.md`. Narration: `deck/NARRATION-GODEL-MISREAD.md` (rewritten). Build folder (scratch): `C:\Users\fresh prince\AppData\Local\Temp\claude\s\287334971421\scratchpad\gm\` (gen.js, patch.js, clips/, shots/).

## What changed
- **Narration shortened on all 13 slides**: 32–63 words each (was about 55–85); clips 14.7–24.1 s (were 17.7–37.4 s). Same voice (Kokoro af_heart, speed 0.95, lexicon). All 13 clips re-rendered, because every script changed.
- **Slide 11 "ours" relabelled to match RESULTS.md row 9**: green "ours" pill → grey "known · our wording of Kleene and Post · proved on paper". Eyebrow "What our project found" → "checked". Escape row "proves 0 = 1 · inconsistent" → "proves something false · not sound" (CORE Thm 6.1 needs Π₁-soundness, not just consistency; Cor 6.2). Circle label "false" no longer clipped.
- **Slide 13 sources**: adds current state: RESULTS.md, this deck's logic is row 9 (known); newer work (Theorem J, Lean-checked) is potential and number theory; no expert review yet.
- Slide 5 history line trimmed; slide 9 row narrowed so its pill clears the narration tile.
- Unchanged: look, order, the other slide texts, deck.json, deck.css.

## Per-slide table

Screenshot = local headless Chrome render of the exact published slide file at 1920×1080 (fallback fonts; tile drawn as a dark box), files in `shots/`. Live = list_files sha256 equals local. Clip = new asset, uploaded sha256 = local MP4.

| # | Slide | Claim check | Narration matches slide | Digits spoken | Screenshot | Live | Clip | Result |
|---|---|---|---|---|---|---|---|---|
| 1 | cover | unchanged claims | yes | 0 | title, both phrases, no overlap | ✓ | 16.5 s ✓ | PASS |
| 2 | objection | user's words, SOURCE.md | yes | 0 | ✓ | ✓ | 14.7 s ✓ | PASS |
| 3 | misread | as before (videos from GODEL-VIDEO-CLAIMS.md) | yes ("some well-known videos") | 0 | ✓ | ✓ | 18.1 s ✓ | PASS |
| 4 | order | ∀∃ vs ∃∀, SEP | yes | 0 | ✓ | ✓ | 16.3 s ✓ | PASS |
| 5 | system | three conditions; Hilbert, Gödel 1931; *axíōma* | yes | 0 | ✓ | ✓ | 22.3 s ✓ | PASS |
| 6 | goodstein | Goodstein 1944, Kirby–Paris 1982 (unchanged) | yes | 0 | ✓ | ✓ | 22.6 s ✓ | PASS |
| 7 | ch | Gödel 1940, Cohen 1963, disputed | yes | 0 | ✓ | ✓ | 19.7 s ✓ | PASS |
| 8 | consistency | second theorem; Gentzen | yes | 0 | ✓ | ✓ | 17.5 s ✓ | PASS |
| 9 | ladder | gap moves; no program lists all truths | yes | 0 | pill clears tile (fixed) | ✓ | 17.4 s ✓ | PASS |
| 10 | fit | three rows; Franzén | yes | 0 | ✓ | ✓ | 18.6 s ✓ | PASS |
| 11 | ours | CORE §6 Thm 6.1, Cor 6.2; RESULTS row 9 "known, proved on paper" | yes ("known work of Kleene and Post, in our own words, proved on paper") | 0 | "false" label clipped in first render, fixed, re-rendered ✓ | ✓ | 24.1 s ✓ | PASS |
| 12 | open | Gibbs lecture disjunction, SEP | yes | 0 | ✓ | ✓ | 22.3 s ✓ | PASS |
| 13 | sources | RESULTS.md: row 9 known; Theorem J Lean (row 1); "No human mathematician has checked any of this" | yes | 0 | ✓ | ✓ | 21.2 s ✓ | PASS |

## Deck-wide

| Test | Result |
|---|---|
| check.js: one tile per slide with the new asset ids, autoplay attrs (`data-video-sound="on"`, loop off, no click-start), notes = narration, ≤ 75 words, no font < 24 px | ALL PASS |
| No digits in any `.tts.txt` (`grep [0-9]`) | PASS |
| Kokoro only (encode.ps1 refuses to run without the Kokoro WAV) | PASS |
| Live slides = local (13/13 sha256); deck.json, deck.css unchanged | PASS |
| Construction mark removed from live cover | PASS |
| Audio muted while testing: nothing played; headless Chrome ran with `--mute-audio` | PASS |

## Not checked
- The live deck in the viewer and Present-mode autoplay: the built-in browser has no claude.ai sign-in, and audio is not played on this PC by rule. Screenshots are local renders of the published files.
- Clips not listened to; pronunciation judged from phoneme strings only (same lexicon as before).
- The old clips remain as unused assets on the artifact.
