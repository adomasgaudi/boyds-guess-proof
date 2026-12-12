# Dubinin deck: why it was hard to watch, and the remake rules

Deck: https://claude.ai/artifact/W5MUpUHNy3so2G4GiMPWLx. Written 2026-12-10 by the session "Deck - Dubinin remake", before rebuilding. Evidence: local 1920×1080 renders of all 18 old slides (`deck/dubinin/shots/sheet0-2.png`, made by `shots.js` from the slide files that were live, sha256 matched), the old narration `deck/NARRATION-DUBININ.md`, and the user's words: "unwatchable"; "use etymology and historical ways people understood math … for any complicated formulas please use diagrams … explained in the context of reality which is space time and physics"; "don't etymo obvious words".

## What made it unwatchable

| # | Problem | Where (old slide) | Evidence |
|---|---|---|---|
| 1 | **Text walls.** Most content slides carried a title, a diagram and four to six text blocks; the viewer reads instead of listening, and loses both. | bound, alternating, dimitrov, waste, conja, theoremj, twolength, convex, reciprocal | 60 to 120 words on screen per slide; captions at 32 px in grey |
| 2 | **Symbol soup.** Formulas as the main content, with Greek letters and notation never shown as pictures. | bound `cap(K)ᴺ ≤ Lᴺ/4`; dimitrov `√(P₂P₄)`, `P₄ ≡ P₂ mod 4`, `R ≥ 2^{1/(4n)}`; theoremj `2π·log(λ/(λ−1)) ≤ (1/n)Σ m(Mₖ/λ)`, `m(ρ) = ∫…arcsin`; reciprocal `¼·log((π−2)/κ)`; convex `f(s + t𝟙)` | 14 of 18 slides show a formula; α, λ, κ, ρ, π, Σ, ∫ all appear |
| 3 | **Several ideas per slide.** Dimitrov's whole proof (four steps) on one slide; Theorem J's statement, definition, proof history and Lean status on one slide. | dimitrov, theoremj, conja, reciprocal (0.3794 and Theorem K together) | 3 to 5 separate claims per slide |
| 4 | **Nothing moves.** Every slide is a still picture that fades in within 1.5 s; the narration then talks for 30 to 50 s over a frozen frame. Things that are motions (raising to a power winds a star onto one rod; charge running to the tips) were drawn as an arrow with `z ↦ zᴺ`. | all | animations: 4 fade classes, last at 1.5 s |
| 5 | **Abstract, not physical.** Capacity was defined as "minimise energy" in one sentence; the condenser, the charge on a metal strip, the far-field picture were missing. Roots were never shown as points in a place. | capacity, hook | |
| 6 | **Jargon left raw.** Algebraic integer, conjugate, house, root of unity, reciprocal, transfinite diameter, harmonic measure, Pólya–Bertrandias, layer-cake, dissymmetrization: used, rarely explained. | hook, dimitrov, waste, conja, theoremj | |
| 7 | **Etymology in the wrong place.** Obvious or unhelpful origins were given ("symmetrization: Greek sun + metron"; "hedgehog: a star of segments"), while the jargon whose origin does explain it (conjugate = yoked; capacity and the condenser; reciprocal = going back and forth; house = the roof-shaped bracket) got none. | who | |
| 8 | **Narration fast and dense.** 134–158 words a minute, long sentences with nested clauses, the whole 11.5 minutes at one density; every slide 30–50 s. | all clips | DUBININ-CHECK §3 |
| 9 | **Screen and voice disagree.** The voice says one thing while the screen shows five others, so the eye does not know where to look. | dimitrov, theoremj, reciprocal, honest | |
| 10 | **Small type and footers.** 24–26 px labels and a two-line monospace source footer on every slide; the honest-labels table had 10 rows × 3 columns at 26 px. | honest, ladder, lean, all footers | |

## Remake rules (applied to every slide)

1. One idea per slide; a slide's title is that idea as a short sentence.
2. At most about 25 words of text on screen besides labels and numbers; numbers on screen, never spoken.
3. Every formula becomes a picture or a motion: spikes are lengths, roots are points, powers are turns, capacity is the radius of an equivalent round wire. No Greek letters on screen; symbols only where a picture labels a number.
4. Every slide moves: parts arrive when the voice names them (cue times taken from the narration and the rendered clip length), and motions (spikes growing, a star folding onto a rod, charge running to the tips) play in time.
5. Physical grounding: capacity from the condenser (Leyden jar, Volta's "condensatore"), Robin's charged conductors, Fekete's repelling points; a plane shape is the cross-section of a long metal bar.
6. History as a thread: Fekete 1923, Schinzel and Zassenhaus 1965, Dubinin 1984, Dimitrov 2019, He and shou Nov 2026.
7. Etymology only where the origin explains: capacity / condenser, conjugate, house, reciprocal, transfinite diameter. Never obvious words.
8. Narration: short sentences, slower voice, even pace, nothing spoken that is not on screen or in the picture.
9. Same content and the same proof-level labels as `board/METRICS.md` (table in `DUBININ-CHECK.md` §1); "no human mathematician has checked this" kept.
