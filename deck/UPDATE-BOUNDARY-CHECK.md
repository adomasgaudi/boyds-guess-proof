# Check: update of deck "Where Gödel's theorem stops" (task "Deck - Update Gödel Boundary")

9 Dec 2026, started 19:44 and finished about 23:35 Vilnius (system clock). There was a pause of a few hours: the user interrupted the render, then sent "continue all tasks".

- **Live deck:** https://claude.ai/artifact/W3xF4fvE4hH6kqBHd8H7To, same artifact, slug `eb428d95-…`. The final version is `1796852005-7726`. It went up in two publishes: the construction mark `1796838266-53de`, then the update. The update also removed the mark.
- **Source:** `deck/godel-boundary/gen.js` (edit there), `deck-base.css` (a frozen copy of the shared base CSS, so edits to the many-valued deck no longer leak in), `assets.json`, `HISTORY-SOURCES.md` (Kleene and Post added), `extra-lex.json` (Kleene added). Narration: `deck/NARRATION-GODEL-BOUNDARY.md`.

## What changed
- **New slide 10, `values`:** "New truth values do not remove incompleteness". It carries 2 labels, *known · Kleene 1943 · Post 1944* and *our wording · proved on paper*, matching `RESULTS.md` row 9 and `math/CORE.md` Thm 6.1. It states the hypotheses: checkable proofs, and no false "p never stops" proved, which is CORE's Π₁-soundness. It links both papers through their DOIs; Crossref metadata confirms title, author and year.
- **Narration shortened on 17 of 19 slides**, from about 80–130 words to about 35–85 words each. Each slide keeps a single point. All history and etymology stay.
- **Cover:** eyebrow now reads "updated 9 Dec 2026". The cover still says "nothing here is our result", which remains true: row 9 is labelled *known*.
- **Fixes:** the minds diagram's alt text said "most logicians"; it now says "most scholars", matching the slide and the source. The sources slide gained the Kleene and Post links and a link to this file.
- **Superseded:** nothing in the old deck contradicts `RESULTS.md`, so nothing was removed. The deck is about known logic and makes no claim about the project's numbers.

## Pass/fail

| # | Item | Result | What exactly was checked |
|---|---|---|---|
| 1 | Construction mark published first, then removed | **PASS** | `edit_version` added a dashed mark reading "Under construction: Deck - Update Gödel Boundary, 19:44 Vilnius" to `cover.html` (version `1796838266-53de`). The final `cover.html` has no `uc-mark` (local preview, JS count = 0), and the live sha256 equals the local file. |
| 2 | Claims match the files | **PASS** | `values`: the labels and the hypothesis wording were compared with `RESULTS.md` row 9 ("known (Kleene/Post restatement)", "proved on paper") and `math/CORE.md` Thm 6.1 and Cor 6.2 (r.e. plus Π₁-soundness; the change of logic or values is irrelevant). The other slides make only historical claims, which are unchanged and sourced in `HISTORY-SOURCES.md`. |
| 3 | Narration speaks no numbers and has no metaphor words | **PASS** | `check.js` scanned all 19 `.tts.txt` files. 2 first-draft words were caught and replaced: "single", replaced with "pick out", and "one", replaced with "the weak assumption". |
| 4 | Visible words ≤ 60 per slide (sources ≤ 90) | **PASS** | `check.js`. The `values` slide was cut from 68 to 59 words. |
| 5 | User quotes match the source character for character | **PASS** | `check.js`: all 13 quotes, unchanged. |
| 6 | Each clip matches its slide | **PASS** | `check.js` checked 3 things on every slide: the tile points to that slide's id in `assets.json`, speaker notes = the clip's TTS text, and autoplay attributes are on (`data-video-sound="on"`, loop off, no start). For `sources` and `question` the narration is word-for-word unchanged, so their old clips were kept. Both clips are still in the asset store (`list_assets`). `check.js` reports "clip mp4 exists" FAIL for those 2 slides only because their mp4 files are not in this run's scratch folder; this is expected. |
| 7 | Only changed clips regenerated; Kokoro af_heart; even pace | **PASS** | 17 clips were rendered with `kokoro-lex-wav.mjs` (af_heart; lexicon includes Grzegorczyk, Mojżesz, Presburger, Kleene). 11 clips were re-rendered at adjusted speed. Final pace is 140–156 words a minute; each clip runs 16–33 s. Uploaded sha256 = local file for all 34 files. |
| 8 | Live files = local files | **PASS** | `list_files` on version `1796852005-7726`: the sha256 of `deck.json`, `deck.css` and all 19 slides equals the local files (21/21). |
| 9 | Every slide screenshotted | **PASS (local preview)** | All 19 slides were screenshotted in the Browser pane from `deck/godel-boundary/preview.html` at 1920×1080, scaled. Cover, `values` and `sources` were taken again after the final build. No overlaps or cut-offs were seen. The Browser pane was not signed in to claude.ai (the live URL showed "Sign in to view this page"), so the live viewer was **not** seen. |
| 10 | Audio muted on this PC | **PASS** | Nothing was played. Rendering writes WAV files only, and the deck was never presented. |
| 11 | Background tasks stopped | **PASS** | All renders finished. The monitor expired. No server was started; the preview is a file. |

## Limits
- The layout was checked in a local preview, possibly with fallback fonts, not in the Slides viewer.
- Pronunciation was judged from phoneme strings, not by ear.
- Publisher pages for Kleene 1943 and Post 1944 refuse scripts (403). The citations rest on Crossref metadata.
