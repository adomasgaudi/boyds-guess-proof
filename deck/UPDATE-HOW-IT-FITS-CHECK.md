# Check: "How it fits, tonight" deck, updated to 9 Dec

Deck: https://claude.ai/artifact/AeRL22MH57i4dcVdypBmGP (same artifact, Slides type). Updated 9 Dec 2026, 19:44–20:20 Vilnius, by "Deck - Update How It Fits". Source of truth: `RESULTS.md` (9 Dec). Narration: `deck/NARRATION-HOW-IT-FITS.md` (rewritten). Work files, clips and screenshots: session scratchpad `fit/` (clips/, shots/, mkshots.js).

**What changed:** 13 → 12 slides. "running" (stale session list) removed. "needs" became "what comes next" (specialist read, finish the Lean assembly). "plan" now says the doubled constant is **not proved** in Lean (assembly stopped, 44 of 76 ported files build). "ours" lost the Ruzsa row (not in RESULTS.md) and gained a Lean column. "dubinin" says the two proof attempts failed. Godel and liar slides carry the *known* label. Every narration clip was re-recorded: all texts changed (shorter, no numbers spoken, history and word origins). The deck title "How it fits, tonight" is kept: still accurate as an evening snapshot, and the cover shows the date.

## 1. Claims against RESULTS.md

| Slide | Claim | Source | Result |
|---|---|---|---|
| cover | Snapshot as of 9 Dec 2026, evening | system clock | PASS |
| path | Gödel closed; self-reference true but known; outside targets taken; Dimitrov constant live | RESULTS rows 8–9; HANDOFF §1 | PASS |
| godel | No truth-value scheme escapes incompleteness; known, Kleene/Post restatement, on paper | RESULTS row 9 | PASS |
| liar | Doubled liar = z² + c, classical liar at centre of period-2 bulb; known (Grim 1993); Lean | RESULTS row 8 | PASS |
| targets | First Lean Dimitrov proof done by others; Weyl bound hard step public; constant survived | HANDOFF §1.4 (unchanged slide) | PASS |
| lead | n·log house(α) ≥ (log 2)/4 ≈ 0.173, Dimitrov 2019, proving Schinzel–Zassenhaus | HANDOFF §2 background | PASS |
| overtaken | Ours 0.211 and 0.281 beaten; He + shou (log 2)/2 = 0.347, unrefereed; AI found no error | RESULTS "Beaten by the Nov 2026 preprints"; rows 6–7 | PASS |
| plan | Non-units and non-reciprocal (He, 618 lines) in Lean; Theorem J in Lean, rest of reciprocal leg not done; all-α bound not proved, assembly stopped, 44 of 76 files build | RESULTS rows 1, 6, 7; lean/ASSEMBLY.md | PASS |
| dubinin | Dubinin's Exercise 4.4(7) = our question; open; two proof attempts failed | RESULTS "Open" line | PASS |
| ours | Theorem J: Lean ●, AI ●, prior art ○ (Dubinin pages unread); 0.3794 vs shou 0.3723: AI ●, prior art ●; Theorem K: prior art ○ (web only), no AI referee; convexity: AI ●, prior art ○ (specialist may know); no human on any | RESULTS rows 1–5 | PASS |
| needs | Specialist read (Dubinin, Pritsker or Dimitrov) before posting; finishing the assembly gives the strongest claim | RESULTS last paragraph | PASS |
| links | Board, Theorem J deck, results deck, Mandelbrot deck URLs | AGENT-ONBOARDING §6; RESULTS "Show off" | PASS |
| all | No claim beyond RESULTS.md; superseded items (running list, Ruzsa row, "attacks running", "Theorem J … rest in progress") removed | diff against old slides | PASS |

## 2. Screenshots (headless Edge, 1920×1080, muted, local copy of the published files)

Each slide was rendered from the exact files published and looked at: `fit/shots/<id>.png`. The narration tile shows as a dark box outlined red (the blob is not reachable locally).

| Slide | Seen | Fits, nothing cut off, tile corner clear | Result |
|---|---|---|---|
| cover | yes (mark removed) | yes | PASS |
| path | yes | yes | PASS |
| godel | yes | yes (label pill shortened after first shot wrapped) | PASS |
| liar | yes | yes | PASS |
| targets | yes | yes (redundant "Asked" line removed) | PASS |
| lead | yes | yes (formula shortened after first shot wrapped) | PASS |
| overtaken | yes | yes | PASS |
| plan | yes | yes | PASS |
| dubinin | yes | yes | PASS |
| ours | yes | yes ("Human" header was clipped in the old version too; svg widened) | PASS |
| needs | yes | yes | PASS |
| links | yes | yes | PASS |
| words per slide (visible, without source line) | 34–60 | | PASS |

## 3. Clips

| Test | Result |
|---|---|
| Kokoro af_heart, speed 0.95, lexicon (Dimitrov, Dubinin, Schinzel, Zassenhaus) + extras (Qijun, shou, Eubulides, Pritsker, "He's" as the surname) seen in the phoneme files | PASS |
| No digits in any spoken text; no formulas spoken | PASS 12/12 |
| Speaker notes identical to the narration file for each slide | PASS 12/12 |
| Exactly one tile per slide, pointing at this deck's new MP4 and PNG, `data-video-sound="on"`, `data-video-loop="off"`, no `data-video-start` (starts by itself in Present mode) | PASS 12/12 |
| Clip lengths 16–40 s, speech levelled (peaks −0.5 to −1.7 dBFS), every MP4 encoded without error | PASS |
| Live files byte-identical to local (sha256 from list_files) | PASS 13/13 (deck.json + 12 slides) |
| Nothing played aloud while testing | PASS |

## 4. Not checked

- The live deck by eye: the built-in browser hits the claude.ai sign-in page. Layout checked on a local render of the same files (fallback fonts: Arial and Courier instead of Inter and IBM Plex Mono).
- Audio by ear, and Present-mode autoplay in the live viewer (project rule: nothing played). MP4 audio-track count via MediaClip was not rerun.
- Old clip assets from 8 Dec are still in the artifact's asset store, unreferenced.
