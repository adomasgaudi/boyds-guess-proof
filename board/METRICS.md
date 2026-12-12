# Board metrics: names, levels and encoding (9 Dec 2026, Vilnius)

Owner: "Board - Remake Surprise Grid". Only that worker writes this file; other workers read it. **Changed 20:01 Vilnius by "Board - Grid Proof Axis"** (user: "x axis should be the proof level not 5 different aspects"): the grid X axis is now machine checking (§3) only; closeness of known work (§2) moved to the marks' fill. Grid builder now `board/proofaxis/build.js`; placements in `board/GRID-PROOF-AXIS-CHECK.md`. First used in `project/Findings.dc.html` (the grid under the RESULTS table), built by `board/surprise/build.js`. Every finding's grade is in `board/SURPRISE-GRID-CHECK.md`, and the grading code is in `board/surprise/grade.js`.

The user's words that set these scales, verbatim:
- "add grades of surprise like 12th grade level (hopefully none) undergrad, graduate level, phd level, pro level, sub-fields medal level and fields medal level"
- "lets think of a better axis for x - maybe proof level. how much evidence we have for similar work and how close it is to ours"
- "of course theya re still related but thats better i think"
- "then projects naturaly drift from dumb ideas to irrefutable"
- "i don't think human read is more proof than several hernels we'd need a more substantial expert to evaluate not only the math but the lean code for the "human read part""

## 1. Surprise: the level of mathematician it would surprise (ordered, up the page)
| Level | Name | Meaning |
|---|---|---|
| 1 | None (12th grade) | a strong school student would see it |
| 2 | Undergraduate | news to a maths undergraduate |
| 3 | Graduate | news to a graduate student; a specialist expects it |
| 4 | PhD | a specialist would not have predicted it |
| 5 | Professional | research mathematicians in the field take note |
| 6 | Sub-Fields | a landmark result for a whole field |
| 7 | Fields | a famous problem; all of mathematics notices |
| 0 | Not a result | records, checks, decisions, opinions: not graded for surprise; hide by default |

Rule from the audited FINDINGS.md scales, where no hand grade exists: S0 I0 → Undergraduate; S0 I1 or S1 I0 → Graduate; S1 I1 → PhD; I2 → Professional; S2 → Sub-Fields; S3 or I4+ → Fields. Hand grades for the 23 headline rows are in `grade.js` (HAND).
Where ours stand: best = PhD (Theorem J, its Lean check, and the doubled Dimitrov constant F371: 3 rows); 32 at Graduate; 172 at Undergraduate; none above PhD. (Updated 20:13 Vilnius by "Board - Grid Add Doubled": F371 added; counts from `board/proofaxis/build.js`.)

## 2. Closeness of known work (ordered; encoded as fill value of the mark, darker = further from known work)
| Level | Name | Meaning | Fill |
|---|---|---|---|
| 0 | Same theorem known | a published source already has it (restatements) | white, blue outline |
| 1 | Close prior work | a known result is stronger or nearly the same (incl. beaten by the Nov 2026 preprints) | pale blue `#bfdbfe` |
| 2 | Related work | standard method, or a known special case (routine rows) | mid blue `#60a5fa` |
| 3 | Nothing found | searched, nothing close; each row says how deep the search was | dark blue `#1e3a8a` |
| – | Not searched | no prior-art search yet; no data, never ordered with the others | blue diagonal stripes |

A "Closeness" filter (buttons with the same swatches) shows one kind at a time in the grid and the list.

## 3. Machine checking = proof level (ordered; the grid's X axis, left to right)
| Level | Name | Column |
|---|---|---|
| 1 | Idea | a guess, plan or opinion |
| 2 | Conjecture | stated, not proved (incl. Lean statements with sorry bodies) |
| 3 | Numerical evidence | computed or observed (incl. compile-only records) |
| 4 | Proved on paper (AI-refereed) | proved on paper; each row says whether an AI referee actually ran |
| 5 | Lean, single kernel | no sorry, standard axioms, Lean default kernel |
| 6 | Lean, multi-kernel | `lake check --paranoid` replay; none run, column empty |

Every Lean check of ours is single kernel. No multi-kernel replay (`lake check --paranoid`) is recorded for Theorem J or the He leg (`lean/HE-LEG.md` says "Not done").

## 4. Expert review (a separate dimension, not a column)
A specialist checks the maths AND that the Lean statement says what we claim. Status for everything on the board: **none yet** (0 of 207). Encoded as a green outer ring on the mark (`box-shadow: 0 0 0 2px #fff, 0 0 0 4px #15803d`), shown in the legend; no mark has it.

## 5. Other markings (unchanged meaning)
- Ours vs not ours: hue. Ours = blue; not ours = orange `#c2410c` dashed border, `#fff7ed` tint, italic, and the words "not ours". Never counted as ours. On the grid, outside examples are small orange dashed circles in the cell of their own surprise and proof level, hidden until "Show outside examples on the grid" is pressed.
- New discovery of ours: black ring (2px `#0b0b0c` outline) on the mark.
- Archive: ARCHIVE label, red outline.
- Lean in progress: dashed black outline (`outline: 1.5px dashed #0b0b0c; outline-offset: 1.5px`) on the mark; the statement is frozen in Lean but the proof is unfinished, so the mark stays in its paper column. Only F371 (doubled Dimitrov constant) has it.

## 6. Encoding rules (Marks & Channels)
- One mark per finding: a 10px square.
- Position up = surprise; position across = proof level (machine checking); fill value = closeness of known work; hue = ours / not ours; black ring = new discovery; green outer ring = expert review. One attribute per channel.
- Outside reference points (RH proof, 4D Poincaré, FLT in Lean, 722-paper release, easy Erdős, Abramsky 2015, Lean kernel bug, Grim 1993) are placed on the same two axes, as they stood when they appeared. Their placements (surprise, proof level, closeness) are in `board/GRID-PROOF-AXIS-CHECK.md`.
- Drift: show real moves recorded in FINDINGS.md (e.g. Theorem J paper F269 → Lean F342) as a short strip, or as faint arrows only where a move changes cell and stays readable.
- Proof level and closeness are only weakly related (rank correlation ρ = 0.16 over results with a search), so one sits on position and the other on fill.
