# DOUBLED-IMPACT-CHECK: “The doubled constant: progress and reach”

Deck: https://claude.ai/artifact/WpZFGgTfrnYaDWRr6mxiPd (Slides type, 21 slides). Built 2026-12-09 from 20:09 Vilnius by "Deck - Doubled Constant Impact". Files: `deck/doubled-impact/` (slides, `check.js`, `preview.js`, `extra-lex.json`, `assets.json`), narration `deck/NARRATION-DOUBLED-IMPACT.md`. Clips rendered silently (Kokoro af_heart 0.95 + lexicon); nothing was played aloud.

**What was checked:** claims against the named files and sources (below, by reading); layout by screenshots of a local preview of every slide in the Browser pane (`doubled-impact/preview.html`, fallback fonts, no network); clips, notes, autoplay attributes and spoken numbers by `node doubled-impact/check.js <clipsDir>` (output at the end). The live deck in the Slides viewer was not screenshotted (the pane's browser is not signed in to claude.ai).

## 1. Every claim sourced

| Slide | Claim | Source | Result |
|---|---|---|---|
| problem | Kronecker 1857; S–Z conjecture 1965; Dimitrov 2019, (log 2)/4 ≈ 0.1733 | J. reine angew. Math. 53; Michigan Math. J. 12; arXiv:1912.12545; HANDOFF.md §2 | PASS |
| row7 | (log 2)/2 ≈ 0.3466 for every α; He leg proved in Lean; Theorem J in Lean; 0.3794; not assembled; statement frozen 8 Dec | RESULTS.md rows 1, 2, 6, 7; HE-LEG.md; FREEZE-DOUBLED.md; ASSEMBLY.md | PASS |
| before | Dimitrov Dec 2019; mlgraham Lean proof (commit 27 Aug 2026); shou v2 12 Nov 2026, 0.3723, AI-assisted; He 14 Nov 2026 | THEOREM-J-LEG.md Part A; PREPRINTS-CHECK.md §1; HE-LEG.md header | PASS |
| evening | Theorem J and AI referee; 19:10 preprints found; 19:40 checked; 20:20 freeze incl. house_ge_doubled | SN-ATTEMPT.md; HANDOFF.md §2; PRIOR-ART-3.md; PREPRINTS-CHECK.md; FREEZE-DOUBLED.md; RUNLOG.md freezes | PASS |
| legs | He: 618 lines, no sorry; Theorem J 20:29–22:06, 10 files, comparator PASS; 23:15 assembly; 23:25 76 files | HE-LEG.md; THEOREM-J-LEG.md; RUNLOG.md; ASSEMBLY.md | PASS |
| stopped | 01:30 on 9 Dec; 44 of 76 build; the four steps left | ASSEMBLY.md status, handoff, stage table; RUNLOG.md last row | PASS |
| fits | how rows 1, 2, 6, 7, Dimitrov, mlgraham and shou connect | RESULTS.md; ASSEMBLY.md 2c (non-reciprocal → He, reciprocal → Theorem J) | PASS |
| matches | same all-α constant as He + shou; 0.3794 vs 0.3723 | RESULTS.md rows 2, 6, 7; PREPRINTS-CHECK.md verdict | PASS |
| impact | “about 2%”; strongest single claim; board row 7 impact “the field”, difficulty “hard”; shou’s AI statement | RESULTS.md row 2 and last line; progress board row 7 (as given in the brief); PREPRINTS-CHECK.md §1 | PASS |
| entropy | entropy = log Mahler measure; Lehmer ⇔ entropy question | Yuzvinskii 1967; Lind–Schmidt–Ward, Invent. Math. 101 (1990); Everest–Ward (1999) | PASS (cited, not re-read) |
| entropy | log house = fastest stretching rate; row 7 ⇒ ≥ (log 2)/(2n) on the n-torus | our own reading, labelled [Hand] on the slide: for A ∈ GL(n,ℤ) with irreducible non-cyclotomic characteristic polynomial, the eigenvalues are the conjugates, so the spectral radius is house(α) | PASS (labelled as ours) |
| othermaths | knots; Lehmer’s number as pseudo-Anosov dilatation; Salem numbers in Coxeter groups; Mahler measures as L-values | Silver–Williams 2002; Leininger, Geom. Topol. 8 (2004) 1301–1359 (checked by web search: “pseudo-Anosov … dilatation is Lehmer’s number”); McMullen 2002; Boyd 1998; Deninger 1997 | PASS |
| factoring | Zassenhaus 1969; Mignotte 1974; LLL 1982 invented for factoring; NIST FIPS 203 (2024) lattice KEM | the named papers; FIPS 203 | PASS (marked direct / through the area) |
| stability | Schur–Cohn–Jury stability; Stein matrix and Cauchy/Pick matrix in He’s lemma | the named sources; HE-LEG.md (`stein`, `cauchyMat` definitions) | PASS (marked shared tools) |
| sequences | ±1 polynomials, flatness ↔ autocorrelation; Barker codes; Golay merit factor 1977 | Golay, IEEE Trans. IT 23 (1977) 43–51 (web search); Borwein–Mossinghoff, LMS LN 352 (2008) 71–88 (web search) | PASS |
| roots | Erdős–Turán 1950; Wilkinson 1963; MPSolve | the named sources | PASS |
| capacity | Fekete 1923, Szegő 1924; Pólya–Szegő 1951; Driscoll–Toh–Trefethen 1998; Dubinin 2014 | the named sources; HANDOFF.md §2 (Dubinin bound) | PASS |
| quasi | Pisot numbers; Bombieri–Taylor 1986; Shechtman 1984; Nobel 2011 | the named sources | PASS |
| lean | Intel FDIV 1994 → Harrison HOL Light; seL4, CompCert 2009; Flyspeck 2017; Lean 4, Mathlib | Harrison, J. UCS 13(5) 2007 629–638 (web search); Klein et al. SOSP 2009; Leroy CACM 2009; Hales et al. 2017; de Moura–Ullrich 2021 | PASS |
| honest | summary of the above; no human expert has checked | RESULTS.md labels | PASS |

Not verified by opening the paper itself (cited from knowledge; titles, venues and years only): Yuzvinskii, Lind–Schmidt–Ward, Silver–Williams, McMullen, Boyd, Deninger, Mignotte, Zassenhaus, LLL, Schur, Jury, Pick, Francis, Barker, Erdős–Turán, Wilkinson, Bini–Robol, Fekete, Szegő, Pólya–Szegő, Driscoll–Toh–Trefethen, Pisot, Bombieri–Taylor, Shechtman, Klein, Leroy, Hales, de Moura–Ullrich.

## 2. Layout (screenshots, local preview in the Browser pane)

| Check | Result |
|---|---|
| All 21 slides screenshotted at 1920×1080 (`doubled-impact/preview.html`); nothing cut off, nothing past the footer band | PASS |
| Narration tile bottom-right clears the source line on every slide (re-checked on cover, impact, lean after attaching) | PASS |
| Construction mark removed from the cover (screenshot after removal) | PASS |
| Live Slides viewer | not screenshotted (pane browser not signed in to claude.ai) |

## 3. Clips and narration (`node doubled-impact/check.js <clipsDir>`, 10 Dec)

Per slide: tile has this slide's clip, autoplay attributes (sound on, no loop, no click start), speaker notes = narration, narration speaks no number, ≤ 60 visible words, no metaphor words, clip MP4 exists. Clip lengths 23–46 s, speech levelled to −18 dBFS. Problem clip re-rendered after correcting Dimitrov's first name (Vesselin).

```
PASS cover: narration tile with this slide's clip
PASS cover: autoplay attributes
PASS cover: speaker notes = narration
PASS cover: narration speaks no number
PASS cover: 36 visible words (limit 60; source line and footer excluded)
PASS cover: no metaphor words
PASS cover: clip mp4 exists
PASS problem: narration tile with this slide's clip
PASS problem: autoplay attributes
PASS problem: speaker notes = narration
PASS problem: narration speaks no number
PASS problem: 55 visible words (limit 60; source line and footer excluded)
PASS problem: no metaphor words
PASS problem: clip mp4 exists
PASS row7: narration tile with this slide's clip
PASS row7: autoplay attributes
PASS row7: speaker notes = narration
PASS row7: narration speaks no number
PASS row7: 60 visible words (limit 60; source line and footer excluded)
PASS row7: no metaphor words
PASS row7: clip mp4 exists
PASS before: narration tile with this slide's clip
PASS before: autoplay attributes
PASS before: speaker notes = narration
PASS before: narration speaks no number
PASS before: 49 visible words (limit 60; source line and footer excluded)
PASS before: no metaphor words
PASS before: clip mp4 exists
PASS evening: narration tile with this slide's clip
PASS evening: autoplay attributes
PASS evening: speaker notes = narration
PASS evening: narration speaks no number
PASS evening: 49 visible words (limit 60; source line and footer excluded)
PASS evening: no metaphor words
PASS evening: clip mp4 exists
PASS legs: narration tile with this slide's clip
PASS legs: autoplay attributes
PASS legs: speaker notes = narration
PASS legs: narration speaks no number
PASS legs: 48 visible words (limit 60; source line and footer excluded)
PASS legs: no metaphor words
PASS legs: clip mp4 exists
PASS stopped: narration tile with this slide's clip
PASS stopped: autoplay attributes
PASS stopped: speaker notes = narration
PASS stopped: narration speaks no number
PASS stopped: 47 visible words (limit 60; source line and footer excluded)
PASS stopped: no metaphor words
PASS stopped: clip mp4 exists
PASS fits: narration tile with this slide's clip
PASS fits: autoplay attributes
PASS fits: speaker notes = narration
PASS fits: narration speaks no number
PASS fits: 54 visible words (limit 60; source line and footer excluded)
PASS fits: no metaphor words
PASS fits: clip mp4 exists
PASS matches: narration tile with this slide's clip
PASS matches: autoplay attributes
PASS matches: speaker notes = narration
PASS matches: narration speaks no number
PASS matches: 49 visible words (limit 60; source line and footer excluded)
PASS matches: no metaphor words
PASS matches: clip mp4 exists
PASS impact: narration tile with this slide's clip
PASS impact: autoplay attributes
PASS impact: speaker notes = narration
PASS impact: narration speaks no number
PASS impact: 56 visible words (limit 60; source line and footer excluded)
PASS impact: no metaphor words
PASS impact: clip mp4 exists
PASS area: narration tile with this slide's clip
PASS area: autoplay attributes
PASS area: speaker notes = narration
PASS area: narration speaks no number
PASS area: 52 visible words (limit 60; source line and footer excluded)
PASS area: no metaphor words
PASS area: clip mp4 exists
PASS entropy: narration tile with this slide's clip
PASS entropy: autoplay attributes
PASS entropy: speaker notes = narration
PASS entropy: narration speaks no number
PASS entropy: 58 visible words (limit 60; source line and footer excluded)
PASS entropy: no metaphor words
PASS entropy: clip mp4 exists
PASS othermaths: narration tile with this slide's clip
PASS othermaths: autoplay attributes
PASS othermaths: speaker notes = narration
PASS othermaths: narration speaks no number
PASS othermaths: 44 visible words (limit 60; source line and footer excluded)
PASS othermaths: no metaphor words
PASS othermaths: clip mp4 exists
PASS factoring: narration tile with this slide's clip
PASS factoring: autoplay attributes
PASS factoring: speaker notes = narration
PASS factoring: narration speaks no number
PASS factoring: 50 visible words (limit 60; source line and footer excluded)
PASS factoring: no metaphor words
PASS factoring: clip mp4 exists
PASS stability: narration tile with this slide's clip
PASS stability: autoplay attributes
PASS stability: speaker notes = narration
PASS stability: narration speaks no number
PASS stability: 58 visible words (limit 60; source line and footer excluded)
PASS stability: no metaphor words
PASS stability: clip mp4 exists
PASS sequences: narration tile with this slide's clip
PASS sequences: autoplay attributes
PASS sequences: speaker notes = narration
PASS sequences: narration speaks no number
PASS sequences: 47 visible words (limit 60; source line and footer excluded)
PASS sequences: no metaphor words
PASS sequences: clip mp4 exists
PASS roots: narration tile with this slide's clip
PASS roots: autoplay attributes
PASS roots: speaker notes = narration
PASS roots: narration speaks no number
PASS roots: 46 visible words (limit 60; source line and footer excluded)
PASS roots: no metaphor words
PASS roots: clip mp4 exists
PASS capacity: narration tile with this slide's clip
PASS capacity: autoplay attributes
PASS capacity: speaker notes = narration
PASS capacity: narration speaks no number
PASS capacity: 49 visible words (limit 60; source line and footer excluded)
PASS capacity: no metaphor words
PASS capacity: clip mp4 exists
PASS quasi: narration tile with this slide's clip
PASS quasi: autoplay attributes
PASS quasi: speaker notes = narration
PASS quasi: narration speaks no number
PASS quasi: 48 visible words (limit 60; source line and footer excluded)
PASS quasi: no metaphor words
PASS quasi: clip mp4 exists
PASS lean: narration tile with this slide's clip
PASS lean: autoplay attributes
PASS lean: speaker notes = narration
PASS lean: narration speaks no number
PASS lean: 53 visible words (limit 60; source line and footer excluded)
PASS lean: no metaphor words
PASS lean: clip mp4 exists
PASS honest: narration tile with this slide's clip
PASS honest: autoplay attributes
PASS honest: speaker notes = narration
PASS honest: narration speaks no number
PASS honest: 54 visible words (limit 60; source line and footer excluded)
PASS honest: no metaphor words
PASS honest: clip mp4 exists
PASS construction mark removed
ALL PASS
```
