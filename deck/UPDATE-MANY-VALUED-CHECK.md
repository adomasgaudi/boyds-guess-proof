# Check: update of the deck "Truth with more than two values"

Task "Deck - Update Many-valued Truth", 2026-12-09, started 19:44 Vilnius (system clock). Artifact https://claude.ai/artifact/KU3usBXSjNapeAcQc1BbRr, updated in place (no new artifact).

## What changed
- **New slide 4, "godel"**: no choice of truth values escapes incompleteness. Label: known (Kleene 1936/1943, Post 1944), proved on paper. Source `math/CORE.md` Thm 6.1 = `RESULTS.md` row 9.
- **Stretch slide** (now Finding 2): retitled "Keeping distances is the exact threshold"; label "ours · proved on paper · novelty unchecked" (= `RESULTS.md` row 10). Text cut to two formulas and one line on the first prior-art search (`explore/PRIOR-ART-STRETCH.md`: the stretching argument is Restall 1993; the threshold statement itself was not found).
- **Circle slide** (Finding 3): label "ours · proved on paper · minor"; the mod-4 clause removed. It is not one of the ten results in `RESULTS.md`; `math/CORE.md` §3 calls it Post-style, divisibility only.
- **Iterate slide** (Finding 4): label "known · Grim 1993" + "our check in Lean" (= row 8); text shortened.
- **Sphere slide** (Finding 5): label "known · Lawvere 1969 · Cantor 1891"; one sentence shorter.
- **Summary slide**: five rows, columns whose / checking / where; new line "No outside expert has reviewed any of this."
- **Cover**: "five findings", new lede ("More truth values change the liar. They do not change incompleteness."), date "updated 2026-12-09".
- Superseded: "four findings"; the old label "outside work" (now "known"); "novelty not checked" (now "novelty unchecked", plus the prior-art note).
- Previous version kept in `archive/deck-many-valued-2026-12-08/`.

## Narration
`deck/NARRATION-MANY-VALUED.md`. Slides 1–3 unchanged, so their clips were kept. New clips for godel, stretch, circle, iterate, sphere, ours: Kokoro af_heart, speed 0.95, lexicon at phoneme level (`voiceover/kokoro-lex-wav.mjs`, `many-valued/clips/extra-lex.json`, Kleene added as "KLAY-nee"; "A" in "A is true" forced to "ay"). Nothing played aloud.

## Table

Checked 20:12 Vilnius. Screenshots: every slide in the local 1920×1080 preview (`many-valued/preview.html`, Browser pane). The live deck needs a sign-in in the Browser pane, so it was checked by file: every one of the 11 deck files on the live artifact (version `1796839967-0aee`) has the same sha256 as the local file. Present-mode autoplay was not opened (it would play sound on this PC); tile attributes are the same as the earlier, working version.

| # | Slide | Claims match files | Label honest | One idea, fewer words | Clip matches slide | No numbers spoken | Clip | Fits (no overflow) | Result |
|---|---|---|---|---|---|---|---|---|---|
| 1 | cover | five findings; lede = RESULTS rows 9–10 | n/a | yes (lede one line shorter) | yes (kept) | yes | kept, 20.3 s | yes | PASS |
| 2 | tarski | Tarski 1933 | known | unchanged | yes (kept) | yes | kept | yes | PASS |
| 3 | values | Łukasiewicz 1920, Post 1921 | known | unchanged | yes (kept) | yes | kept | yes | PASS |
| 4 | godel (new) | CORE Thm 6.1: r.e. + Π₁-sound ⇒ misses a true Π₁ sentence, any logic | known (Kleene, Post), proved on paper = RESULTS row 9 | yes: one claim, one picture | yes | yes | new, 44.5 s, 149 wpm | yes | PASS |
| 5 | stretch | O4 Thm 5 / Rem 5.2 / Thm 6(a); prior-art note = PRIOR-ART-STRETCH verdict | ours, proved on paper, novelty unchecked = RESULTS row 10 | yes: two formulas, one note | yes | yes | new, 49.3 s, 149 wpm | yes (formulas resized to one line each) | PASS |
| 6 | circle | CORE Thm 3.3–3.4 | ours, minor (not among the ten results) | yes: mod-4 clause cut | yes | yes | new, 37.0 s, 160 wpm | yes | PASS |
| 7 | iterate | MANDELBROT-LIAR, ProductLiar.lean | known (Grim 1993) + our Lean check = RESULTS row 8 | yes: shorter | yes | yes | new, 31.4 s, 148 wpm | yes | PASS |
| 8 | sphere | LAWVERE.md, CORE §3 | known (Lawvere, Cantor) + our correction | yes: one sentence shorter | yes | yes | new, 37.0 s, 143 wpm | yes | PASS |
| 9 | ours | five rows = slides 4–8; "no outside expert" = RESULTS header | as above | yes | yes | yes | new, 22.3 s, 147 wpm | yes | PASS |

Other checks: construction mark shown live 19:44–20:12, now removed (0 marks in the files) — PASS. Clips in each slide = the asset ids in `many-valued/assets.json` — PASS. Pronunciation from phoneme files: Kleene "klˈeɪni", Gödel "ɡˈɜːdəl", "A is true" with "ˈeɪ" — PASS. MP4 audio-track check (MediaClip) not run; each WAV had measured speech level (peaks −0.6 to −0.8 dBFS).

## Not done / limits
- Live screen not seen (Browser pane not signed in); live files are byte-identical to the checked local ones.
- Circle and sphere stills look alike (both "0:37"); this is right, both clips are 37 s.
