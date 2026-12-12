# Timeline (DIRECTION) frame: Boyd log brought up to date — check (10 Dec 2026, 12:15 Vilnius)

Asked by the Boyd orchestrator after the user said "and this" about the Timeline frame. Board artifact `19f537fd-baf6-47e5-a9e5-1a64af31b90c`, page 1. Boyd's guess is **not proved**; nothing here is checked by a human; nothing is in Lean.

Files touched on the board: `project/Timeline.dc.html`, `project/Timeline-notes.dc.html` only. Generator: `board/tlboyd/build.py HH:MM HIST_ZOOM [--tag]` (reads live copies in `board/tlboyd/live/`, writes `board/tlboyd/out/`). Canvas not touched (frame sizes unchanged: 1200 × 2820 and 440 × 740).

Publishes: "UPDATING…" tag `1796897431-aaba` (orange, top-right of the Timeline frame, inside its top padding, covers nothing); update + tag removed `1796897702-0703`. Before each publish the live files were re-read: only `canvas.json` and Map files had changed (the Map session); Timeline files were exactly my last version.

Sources re-read at 12:14 (file save times): `explore/BOYD-N2.md` 11:23, `BOYD-RECIPROCAL.md` 10:32, `BOYD-CONJ-H.md` 12:01, `BOYD-SUMMARY.md` 12:13 (new), older `BOYD-*.md` unchanged; run logs `boyd-n2-bound-j2.log` 10:13, `boyd-n2-certify-2389.log` 11:07, `boyd-n2-certify-j3-5750.log` 11:21, `boyd-conjh-arb.py` 10:28, `boyd-n2-chunks-800-A-j2.log` still growing at 12:14.

| Item | What changed | Check | Result |
|---|---|---|---|
| Route rows | +8 rows: 10:13 N(2) 9 353 → 3 162, N(3) 8 769 · 10:28 Theorem J_G, κ ≤ 0.374, 0.38795 (Arb) · 10:32 Pritsker fails with circle roots, Conj. A ⇒ κ ≥ 0.4717 · 11:07 N(2) → 2 389 (certified search) · 11:23 N(3) → 5 750, Boyd-core blocker · 12:01 shape lemma false / Dubinin per configuration / no mixed Jensen identity · 12:01 LP test supports Conj. H (δ ≥ 0.17, κ ≤ 0.45) · 12:13 proof work paused, BOYD-SUMMARY | every number matches its source file (and BOYD-SUMMARY §2–3) | PASS |
| Next on Boyd's guess | j = 2 window 41–2 388 (running: chunked certified search at degree 800; next idea a gap lemma) · reciprocal 0.374 < κ < ½ (blocked: uniform angle-aware certificate / mixed identity, same core as Conj. A) · complex Pisot classification (nobody) · specialist review (needs you) | old "41 ≤ n ≤ 9 352 — nobody", "reciprocal — running", Pisot rows gone/updated | PASS |
| Legend | key line in the Boyd block: done · turning point · dropped or no gain · running · nobody on it / blocked · needs you (same marks as the frame) | – | PASS |
| Header | "Still open" sentence (two-inside 41–2 388, three-inside 41–5 749, reciprocal 0.374 < κ < ½); stamp lists all sources incl. BOYD-SUMMARY | – | PASS |
| 8 Dec history | kept whole, shown at 72% (CSS zoom) to fit the frame | no text cut, no overflowing element | PASS |
| Frame height | content 2 763 ≤ 2 820 (Geist loaded, local preview) | – | PASS |
| Notes frame | new "Top block: Boyd's guess" section; 8 Dec "how to read" and sources folded into fewer lines (same words) | content 721 ≤ 740 | PASS |
| Local preview | `node board/local-dev/server.js 8795`, `/tlboyd/out/…`: renders, 0 console errors | – | PASS |
| Live canvas looked at | agent browsers are not signed in to claude.ai | – | NOT CHECKED |

Not done: the Boyd deck, Map, Findings, ResultsExplained, RESULTS.md and ACHIEVEMENTS.md still show N(2) = 9 353 (BOYD-SUMMARY §8); out of scope here.
