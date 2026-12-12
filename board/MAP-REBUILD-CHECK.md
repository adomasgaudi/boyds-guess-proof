# Map frame rebuild: check (10 Dec 2026, 12:13 Vilnius)

Frame: "CORE · How it fits (overview map)" on page 1 of the Gödel board (artifact `19f537fd-baf6-47e5-a9e5-1a64af31b90c`), files `project/Map.dc.html` and `project/Map-notes.dc.html`. Asked: "update this" — the map still showed the 8–9 Dec plan (doubled constant in Lean) with Boyd only as a bottom strip.

Boyd's guess is **not proved**. Nothing on the map is checked by a human; nothing from the Boyd work is in Lean.

Generator: `board/map-rebuild/map.py HH:MM [notesHeight]` (from scratch; notes patched from the live copy in `board/map-rebuild/live/`). Output: `board/map-rebuild/out/`.

Sources read (file save times, Vilnius): `RESULTS.md` 09:43; `explore/BOYD-LITERATURE.md` 09:13, `BOYD-VERIFY.md` 09:13, `BOYD-REDUCTION.md` 03:48, `BOYD-HE-PUSH.md` 03:50, `BOYD-S-J2.md` 08:15, `BOYD-S-SMYTH.md` 08:23, `BOYD-F-EFFECTIVE.md` 09:07, `BOYD-REFEREE.md` 09:23, `BOYD-RECIPROCAL.md` 10:32, `BOYD-N2.md` 11:23 (still being written by another session), `BOYD-CONJ-H.md` 12:01; `board/BOYD-UPDATE-CHECK.md`.

Publishes: tag "Updating: the map on the left is being rebuilt" (orange sticky at x 1640, y 300, beside the frame, below its notes, covering nothing) `1796897417-8eb7`; Map + Map-notes `1796897620-54f5`; tag removed + notes height 250 → 480 `1796897624-170d` (live at 12:13).

| Item | Content now | Source | Result |
|---|---|---|---|
| Centre | "The lead now: Boyd's guess, n·log house(α) ≥ 0.4218 = (3/2)·log θ₀, sharp for x³ + x² − 1 · NOT PROVED · PARTIAL RESULTS · proved for every α: 0.3466 (outside) · open: two inside 41 ≤ n ≤ 2 388, reciprocal 0.374 < κ < ½" | BOYD-LITERATURE §1–2; BOYD-N2 verdict; BOYD-CONJ-H verdict | PASS |
| Old centre | "The plan, 8–9 Dec: check the doubled constant in Lean" removed; kept as chain node "Doubled, in Lean" and a one-line history under the lead column | – | PASS |
| How we got here | Gödel question → Mandelbrot liar → Dimitrov constant → Doubled, in Lean → **Conjecture A → Boyd's guess** | BOYD-RECIPROCAL §3 (A = Dubinin's exercise) | PASS |
| Legend | Swatches = the real node styles: ours done (black), ours running (blue outline), outside (orange outline), open (black outline), closed/stopped (dashed grey), needs you (vermillion) | – | PASS |
| Lead column (13 rows) | night Conj. A attempt 3 stopped · 03:48 reduction (≤ 2/3 outside, ≤ 1 inside) · 03:50 He's method stops at 0.3466 · 08:06 computer check to degree 40 (was 28; 31, 37 → xⁿ − 2, 37 at 09:13) · 08:15 Theorem F · 08:23 Smyth S1/S2 · 09:07 F effective, N(2) = 9 353 · 09:23 AI referee: no wrong proof, gap 37–39 repaired · 10:32 Conjecture H stated (margin ≥ 0.13), Conj. A settles κ ≥ 0.4717 · 11:23 N(2) 9 353 → 3 162 → 2 389, N(3) = 5 750 · 12:01 Theorem J_G κ ≤ 0.374, reciprocal 0.38795 (Arb) · 12:01 mixed-identity attempt failed · now: two-inside search 41–2 388, running | file save times of the sources above | PASS |
| Times caveat | J_G and the mixed-identity attempt both carry BOYD-CONJ-H's save time 12:01 (the file was updated in rounds) | – | NOTE |
| "Where the guess stands" | Non-reciprocal: ≤ 1 inside / ≤ 2/3 outside; degree ≤ 40; Theorem F (2 inside n ≥ 2 389, 3 inside n ≥ 5 750); Smyth classes; open 41–2 388 / 41–5 749. Reciprocal: κ ≤ 0.374 (given chart lemma + Dimitrov); 0.38795 for every reciprocal α; open 0.374 < κ < ½ | RESULTS B1–B6; BOYD-N2; BOYD-CONJ-H | PASS |
| Plan now | Two-inside search (running) · gap lemma above θ₀ (nobody) · Conjecture H (open core) · human check (needs you) | BOYD-N2 §6–7; BOYD-CONJ-H §8 | PASS |
| Needs you | Only: a human expert check (AI referee only for reduction, F, classes; effective F, N(2) search, J_G not refereed). 8 Dec asks (Post draft 4, Fable referee of Theorem J) dropped from this frame: the Boyd files ask nothing else | BOYD-REFEREE; BOYD-N2 header | PASS |
| Outside | Boyd 1985; He Qijun + shou (0.3466, unrefereed); Smyth 1971 · Rhin–Wu 2007 · Dimitrov 2019 · Pritsker 2021; Dubinin's Exercise 4.4(7) | BOYD-LITERATURE; BOYD-RECIPROCAL | PASS |
| Decks | NEW: Boyd deck `YDbPTWD1assoJs1PF3JVaJ`, Dubinin deck `W5MUpUHNy3so2G4GiMPWLx`, Lehmer video `NWgYBunz1J1PHQBQPccDua#mahler`; kept: Theorem J, how it fits 8 Dec, Gödel results, Mandelbrot liar, paper draft | task brief | PASS |
| Gödel phase | One dashed box ("Settled · the Gödel phase, 8 Dec") + 4 grey chain nodes | – | PASS |
| Stamp | "Rebuilt 12:13 Vilnius, 10 Dec 2026" (frame) and in the notes | – | PASS |
| Notes frame | Sources, honest labels, what changed from 8 Dec; height 454 measured → frame 480 | – | PASS |
| Size / layout | Frame stays 1600 × 1330 (content ends at 1264); no element overlaps another, no box overflows (DOM check, Geist loaded); canvas overlap check on page 1: none | – | PASS |
| Other frames | Untouched. Live re-read before each publish; between my tag and the main publish someone else changed `Timeline.dc.html` (version 1796897431); patch publishes touched only my two files, canvas edits were string edits | – | PASS |
| Local preview | `http://localhost:8795/map-rebuild/out/Map.dc.html` and `Map-notes.dc.html` rendered at 1600 × 1340 and 440 wide; no console errors | – | PASS |
| Live canvas looked at | Agent browsers are not signed in to claude.ai | – | NOT CHECKED |
