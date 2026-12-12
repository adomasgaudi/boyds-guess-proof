# Surprise grid check: Board - Remake Surprise Grid (9 Dec 2026, 19:57 Vilnius)

Frames: `project/Findings.dc.html` (lower part: the grid and list) and `project/Findings-notes.dc.html` on the progress board (slug `19f537fd-…`). Published as version `1796838274-22f3`, after the construction mark `1796837845-7b7c`; then version 1796839049-c88f with the METRICS.md names: 3 publishes.
**What was checked:** the local render in the Browser pane (screenshot `board/surprise/grid-local.jpg`; row, view and cell clicks tried) and the published files by sha256. **Not checked:** the live board screen, because agents' browsers are not signed in.
Build: `node board/surprise/build.js <live Findings> out/Findings.dc.html` and `node board/surprise/notes.js <live notes> out/Findings-notes.dc.html`; grades in `board/surprise/grade.js`.

| Check | Result |
|---|---|
| Every FINDINGS.md row graded (375 after correction rows) | PASS |
| Every row of ours has a surprise level (0–7) and a novelty-evidence column | PASS |
| Every result of ours (206) is placed in exactly one grid cell | PASS |
| Every grade carries a written reason (rule or hand) | PASS |
| Hand-graded headline rows: 23 (table below) | PASS |
| Every row has a machine-checking level from METRICS.md (idea … Lean multi-kernel); Lean rows are single kernel; expert review shown as a separate 'none yet' | PASS |
| Outside facts (76) are never placed as ours; shown as 'not ours' cells and rows | PASS |
| All 8 outside reference points re-placed on the new axes | PASS |
| Axes labelled with METRICS.md names: 7 surprise levels None (12th grade) … Fields (+ 'Not a result' only under Everything); 4 closeness columns + Not searched | PASS |
| Legend in the frame: proof-level fill, black ring = new discovery, 'not ours' style | PASS |
| Question answered in the frame and notes: why the old grid said 'restatement' | PASS |
| Filter-on-click list kept: rows, columns and cells filter the list; four views | PASS |
| Drift strip shows real moves from FINDINGS.md (F269→F342, F337/F338, F334→F341, F245→F270, F333, beaten, restated, F363) | PASS |
| Construction mark removed | PASS |
| Published Findings.dc.html = local build (sha256 c0ae49a9c846…) | PASS |
| Published Findings-notes.dc.html = local build (sha256 df54dcdf7a04…) | PASS |
| Layout untouched: canvas.json not sent; only my two files published (3 publishes: mark, first remake, METRICS.md names; built on the page-saved version 1796838893-78b0, so the user's hand edits and the two other workers' construction marks are kept) | PASS |

## Placement of the results of ours
| Surprise level | Same theorem known | Close prior work | Related work | Nothing found | Not searched |
|---|---|---|---|---|---|
| Fields |  |  |  |  |  |
| Sub-Fields |  |  |  |  |  |
| Professional |  |  |  |  |  |
| PhD |  |  |  | 2 |  |
| Graduate | 10 |  | 8 | 8 | 6 |
| Undergraduate | 39 | 4 | 129 |  |  |
| None (12th grade) |  |  |  |  |  |

Records, checks, decisions and opinions of ours (not results): 93, shown only under "Everything".

## Hand-graded rows (the headline results)
| Row | Surprise | Closeness | Machine checking | Why |
|---|---|---|---|---|
| F035 | Graduate | Not searched | Proved on paper (AI-refereed) | a close reading of McGee's proof |
| F150 | Graduate | Related work | Proved on paper (AI-refereed) | a special case is very likely known in social choice |
| F157 | Graduate | Not searched | Proved on paper (AI-refereed) | ω-models from symmetric nonexpansive Q |
| F159 | Graduate | Related work | Proved on paper (AI-refereed) | F363: a few-line application of the Sine–Soardi fixed-point theorem |
| F160 | Graduate | Related work | Proved on paper (AI-refereed) | F363: Restall's 1993 ω-inconsistency mechanism with the stretch moved into the quantifier |
| F199 | Graduate | Related work | Proved on paper (AI-refereed) | classical branch-point mathematics applied to paradoxes |
| F210 | Graduate | Related work | Proved on paper (AI-refereed) | the surrounding dictionary is known; ⇐ directions in Lean |
| F245 | Graduate | Nothing found | Numerical evidence | two-length bound sharp for the alternating star; about 25 Dubinin pages unread |
| F246 | Graduate | Nothing found | Numerical evidence | conditional: would need a multi-length inequality not in the literature |
| F261 | Graduate | Not searched | Proved on paper (AI-refereed) | an obstruction (no-go) for dissymmetrization |
| F269 | PhD | Nothing found | Lean, single kernel | Theorem J: a potential-theory specialist would not have predicted the exact multi-length form, but believes it at once |
| F270 | Graduate | Nothing found | Proved on paper (AI-refereed) | a direct corollary of Theorem J |
| F272 | Graduate | Nothing found | Proved on paper (AI-refereed) | 0.3794 is only 2% above shou's 0.3723; after shou a specialist expects such a gain |
| F282 | Graduate | Nothing found | Proved on paper (AI-refereed) | short corollary of Renggli 1961; a specialist may know it |
| F305 | Graduate | Nothing found | Proved on paper (AI-refereed) | Theorem K: follows from J in three lines; web search only (zbMATH, MathSciNet not reached) |
| F334 | Graduate | Nothing found | Proved on paper (AI-refereed) | Theorem J applied to Delaygue's case of Ruzsa's conjecture; rests on unrefereed J |
| F337 | Graduate | Same theorem known | Lean, single kernel | He Qijun's Theorem 1.1 (Nov 2026) checked in Lean: the theorem is his, the machine check is ours |
| F338 | Graduate | Same theorem known | Lean, single kernel | He Qijun's Corollary 4.3 checked in Lean: the theorem is his, the machine check is ours |
| F341 | Graduate | Nothing found | Proved on paper (AI-refereed) | referee check of the Ruzsa corollary (same result as F334) |
| F342 | PhD | Nothing found | Lean, single kernel | Theorem J's Lean check (same theorem as F269) |
| F345 | Graduate | Not searched | Proved on paper (AI-refereed) | reduction of Dubinin's Exercise 4.4(7) to Claim E; Claim E itself unproved |
| F347 | Graduate | Not searched | Proved on paper (AI-refereed) | degeneracy of Claim E at the cross: a technical step |
| F354 | Graduate | Not searched | Proved on paper (AI-refereed) | convexity per harmonic-measure pattern: a technical step |

## Outside reference points (not ours)
| Item | Surprise | Closeness (when it appeared) | Note |
|---|---|---|---|
| RH proof (Alpöge–Claude, Lean) | Fields | Nothing found | Nov 2026; Lean, certified by the Lean FRO |
| 4D Poincaré disproof (claim) | Fields | Nothing found | Dec 2026; existence part passed an outside Lean build |
| FLT in Lean (AI lab) | Professional | Same theorem known | Sep 2026; Wiles's theorem is known, the formalization is the news |
| 722-paper release | Professional | Not searched | Oct 2026; 3 withdrawn; novelty never assessed |
| easy Erdős by AI | PhD | Related work | Tao: “lowest hanging fruit” |
| Abramsky 2015: liar cycles as cohomology | PhD | Nothing found | new when published |
| Lean kernel bug (lean4#14576) | Professional | Nothing found | a soundness bug; news to Lean users |
| Grim 1993: the emphatic liar | Graduate | Nothing found | expected by a dynamicist; new to logicians |

## Rule-graded rows: grade and reason for every other row
| Row | Surprise | Closeness | Machine checking | Reason |
|---|---|---|---|---|
| F001 | Undergraduate | Related work | Proved on paper (AI-refereed) | S0 I0: routine, expected by anyone trained in the area; routine: standard method |
| F002 | Undergraduate | Related work | Proved on paper (AI-refereed) | S0 I0: routine, expected by anyone trained in the area; routine: standard method |
| F003 | Undergraduate | Same theorem known | Proved on paper (AI-refereed) | S0 I0: routine, expected by anyone trained in the area; restates known work |
| F004 | Undergraduate | Same theorem known | Proved on paper (AI-refereed) | S0 I0: routine, expected by anyone trained in the area; restates known work |
| F005 | Undergraduate | Same theorem known | Proved on paper (AI-refereed) | S0 I0: routine, expected by anyone trained in the area; restates known work |
| F006 | Undergraduate | Same theorem known | Proved on paper (AI-refereed) | S0 I0: routine, expected by anyone trained in the area; restates known work |
| F007 | Undergraduate | Related work | Proved on paper (AI-refereed) | S0 I0: routine, expected by anyone trained in the area; routine: standard method |
| F008 | Professional | not ours | Proved on paper (AI-refereed) | S1 I2: about a hundred mathematicians should care; not ours |
| F009 | Undergraduate | Related work | Proved on paper (AI-refereed) | S0 I0: routine, expected by anyone trained in the area; routine: standard method |
| F010 | Undergraduate | Same theorem known | Proved on paper (AI-refereed) | S0 I0: routine, expected by anyone trained in the area; restates known work |
| F011 | Undergraduate | Related work | Numerical evidence | S0 I0: routine, expected by anyone trained in the area; routine: standard method |
| F012 | Undergraduate | Same theorem known | Proved on paper (AI-refereed) | S0 I0: routine, expected by anyone trained in the area; restates known work |
| F013 | Undergraduate | Same theorem known | Proved on paper (AI-refereed) | S0 I0: routine, expected by anyone trained in the area; restates known work |
| F014 | Undergraduate | Related work | Proved on paper (AI-refereed) | S0 I0: routine, expected by anyone trained in the area; routine: standard method |
| F015 | Graduate | Same theorem known | Proved on paper (AI-refereed) | S0 I1: a note for specialists, expected by them; restates known work |
| F016 | Undergraduate | Related work | Proved on paper (AI-refereed) | S0 I0: routine, expected by anyone trained in the area; routine: standard method |
| F017 | Undergraduate | Same theorem known | Proved on paper (AI-refereed) | S0 I0: routine, expected by anyone trained in the area; restates known work |
| F018 | Undergraduate | Related work | Proved on paper (AI-refereed) | S0 I0: routine, expected by anyone trained in the area; routine: standard method |
| F019 | Graduate | Same theorem known | Proved on paper (AI-refereed) | S0 I1: a note for specialists, expected by them; restates known work |
| F020 | Undergraduate | Related work | Proved on paper (AI-refereed) | S0 I0: routine, expected by anyone trained in the area; routine: standard method |
| F021 | Undergraduate | Related work | Numerical evidence | S0 I0: routine, expected by anyone trained in the area; routine: standard method |
| F022 | Undergraduate | Related work | Proved on paper (AI-refereed) | S0 I0: routine, expected by anyone trained in the area; routine: standard method |
| F023 | Undergraduate | Related work | Numerical evidence | S0 I0: routine, expected by anyone trained in the area; routine: standard method |
| F024 | Undergraduate | Related work | Proved on paper (AI-refereed) | S0 I0: routine, expected by anyone trained in the area; routine: standard method |
| F025 | Undergraduate | Related work | Proved on paper (AI-refereed) | S0 I0: routine, expected by anyone trained in the area; routine: standard method |
| F026 | Undergraduate | Related work | Proved on paper (AI-refereed) | S0 I0: routine, expected by anyone trained in the area; routine: standard method |
| F027 | Undergraduate | Related work | Numerical evidence | S0 I0: routine, expected by anyone trained in the area; routine: standard method |
| F028 | Undergraduate | Related work | Proved on paper (AI-refereed) | S0 I0: routine, expected by anyone trained in the area; routine: standard method |
| F029 | Undergraduate | Same theorem known | Proved on paper (AI-refereed) | S0 I0: routine, expected by anyone trained in the area; restates known work |
| F030 | Not a result | Related work | Numerical evidence | not a result: observed; routine: standard method |
| F031 | Undergraduate | Same theorem known | Proved on paper (AI-refereed) | S0 I0: routine, expected by anyone trained in the area; restates known work |
| F032 | Undergraduate | Same theorem known | Proved on paper (AI-refereed) | S0 I0: routine, expected by anyone trained in the area; restates known work |
| F033 | Undergraduate | Related work | Proved on paper (AI-refereed) | S0 I0: routine, expected by anyone trained in the area; routine: standard method |
| F034 | Undergraduate | Same theorem known | Proved on paper (AI-refereed) | S0 I0: routine, expected by anyone trained in the area; restates known work |
| F036 | Undergraduate | Related work | Proved on paper (AI-refereed) | S0 I0: routine, expected by anyone trained in the area; routine: standard method |
| F037 | Undergraduate | Related work | Numerical evidence | S0 I0: routine, expected by anyone trained in the area; routine: standard method |
| F038 | Not a result | not ours | Numerical evidence | not a result: external; not ours |
| F039 | Not a result | not ours | Numerical evidence | not a result: external; not ours |
| F040 | Not a result | not ours | Numerical evidence | not a result: external; not ours |
| F041 | Undergraduate | Same theorem known | Proved on paper (AI-refereed) | S0 I0: routine, expected by anyone trained in the area; restates known work |
| F042 | Undergraduate | Related work | Proved on paper (AI-refereed) | S0 I0: routine, expected by anyone trained in the area; routine: standard method |
| F043 | Undergraduate | Related work | Numerical evidence | S0 I0: routine, expected by anyone trained in the area; routine: standard method |
| F044 | Undergraduate | Same theorem known | Proved on paper (AI-refereed) | S0 I0: routine, expected by anyone trained in the area; restates known work |
| F045 | Undergraduate | Related work | Proved on paper (AI-refereed) | S0 I0: routine, expected by anyone trained in the area; routine: standard method |
| F046 | Undergraduate | Same theorem known | Proved on paper (AI-refereed) | S0 I0: routine, expected by anyone trained in the area; restates known work |
| F047 | Undergraduate | Related work | Numerical evidence | S0 I0: routine, expected by anyone trained in the area; routine: standard method |
| F048 | Undergraduate | Same theorem known | Proved on paper (AI-refereed) | S0 I0: routine, expected by anyone trained in the area; restates known work |
| F049 | Undergraduate | Related work | Proved on paper (AI-refereed) | S0 I0: routine, expected by anyone trained in the area; routine: standard method |
| F050 | Undergraduate | Related work | Numerical evidence | S0 I0: routine, expected by anyone trained in the area; routine: standard method |
| F051 | Not a result | Related work | Numerical evidence | not a result: observed; routine: standard method |
| F052 | Undergraduate | Related work | Proved on paper (AI-refereed) | S0 I0: routine, expected by anyone trained in the area; routine: standard method |
| F053 | Undergraduate | Related work | Proved on paper (AI-refereed) | S0 I0: routine, expected by anyone trained in the area; routine: standard method |
| F054 | Undergraduate | Same theorem known | Proved on paper (AI-refereed) | S0 I0: routine, expected by anyone trained in the area; restates known work |
| F055 | Not a result | Related work | Numerical evidence | not a result: observed; routine: standard method |
| F056 | Undergraduate | not ours | Numerical evidence | S0 I0: routine, expected by anyone trained in the area; not ours |
| F057 | Not a result | Related work | Numerical evidence | not a result: observed; routine: standard method |
| F058 | Undergraduate | Same theorem known | Proved on paper (AI-refereed) | S0 I0: routine, expected by anyone trained in the area; restates known work |
| F059 | Not a result | Related work | Idea | not a result: opinion; routine: standard method |
| F060 | Not a result | Related work | Numerical evidence | not a result: observed; routine: standard method |
| F061 | Graduate | not ours | Proved on paper (AI-refereed) | S0 I1: a note for specialists, expected by them; not ours |
| F062 | Not a result | not ours | Numerical evidence | not a result: external; not ours |
| F063 | Not a result | not ours | Numerical evidence | not a result: external; not ours |
| F064 | Not a result | not ours | Numerical evidence | not a result: external; not ours |
| F065 | Undergraduate | not ours | Numerical evidence | S0 I0: routine, expected by anyone trained in the area; not ours |
| F066 | Not a result | not ours | Numerical evidence | not a result: external; not ours |
| F067 | Undergraduate | Related work | Numerical evidence | S0 I0: routine, expected by anyone trained in the area; routine: standard method |
| F068 | Undergraduate | Related work | Numerical evidence | S0 I0: routine, expected by anyone trained in the area; routine: standard method |
| F069 | Undergraduate | Related work | Numerical evidence | S0 I0: routine, expected by anyone trained in the area; routine: standard method |
| F070 | Not a result | not ours | Numerical evidence | not a result: external; not ours |
| F071 | Undergraduate | Related work | Numerical evidence | S0 I0: routine, expected by anyone trained in the area; routine: standard method |
| F072 | Undergraduate | Same theorem known | Proved on paper (AI-refereed) | S0 I0: routine, expected by anyone trained in the area; restates known work |
| F073 | Undergraduate | Related work | Proved on paper (AI-refereed) | S0 I0: routine, expected by anyone trained in the area; routine: standard method |
| F074 | Undergraduate | Related work | Numerical evidence | S0 I0: routine, expected by anyone trained in the area; routine: standard method |
| F075 | Not a result | Related work | Numerical evidence | not a result: observed; routine: standard method |
| F076 | Undergraduate | Related work | Lean, single kernel | S0 I0: routine, expected by anyone trained in the area; routine: standard method |
| F077 | Undergraduate | Related work | Proved on paper (AI-refereed) | S0 I0: routine, expected by anyone trained in the area; routine: standard method |
| F078 | Not a result | Related work | Idea | not a result: opinion; routine: standard method |
| F079 | Undergraduate | Same theorem known | Proved on paper (AI-refereed) | S0 I0: routine, expected by anyone trained in the area; restates known work |
| F080 | Undergraduate | Related work | Proved on paper (AI-refereed) | S0 I0: routine, expected by anyone trained in the area; routine: standard method |
| F081 | Undergraduate | Related work | Proved on paper (AI-refereed) | S0 I0: routine, expected by anyone trained in the area; routine: standard method |
| F082 | Undergraduate | Related work | Proved on paper (AI-refereed) | S0 I0: routine, expected by anyone trained in the area; routine: standard method |
| F083 | Undergraduate | Same theorem known | Proved on paper (AI-refereed) | S0 I0: routine, expected by anyone trained in the area; restates known work |
| F084 | Undergraduate | Related work | Numerical evidence | S0 I0: routine, expected by anyone trained in the area; routine: standard method |
| F085 | Undergraduate | Related work | Proved on paper (AI-refereed) | S0 I0: routine, expected by anyone trained in the area; routine: standard method |
| F086 | Undergraduate | Related work | Proved on paper (AI-refereed) | S0 I0: routine, expected by anyone trained in the area; routine: standard method |
| F087 | Undergraduate | Related work | Proved on paper (AI-refereed) | S0 I0: routine, expected by anyone trained in the area; routine: standard method |
| F088 | Undergraduate | Related work | Proved on paper (AI-refereed) | S0 I0: routine, expected by anyone trained in the area; routine: standard method |
| F089 | Undergraduate | Same theorem known | Proved on paper (AI-refereed) | S0 I0: routine, expected by anyone trained in the area; restates known work |
| F090 | Undergraduate | Related work | Proved on paper (AI-refereed) | S0 I0: routine, expected by anyone trained in the area; routine: standard method |
| F091 | Undergraduate | Related work | Proved on paper (AI-refereed) | S0 I0: routine, expected by anyone trained in the area; routine: standard method |
| F092 | Graduate | Same theorem known | Proved on paper (AI-refereed) | S0 I1: a note for specialists, expected by them; restates known work |
| F093 | Undergraduate | Related work | Proved on paper (AI-refereed) | S0 I0: routine, expected by anyone trained in the area; routine: standard method |
| F094 | Undergraduate | Same theorem known | Proved on paper (AI-refereed) | S0 I0: routine, expected by anyone trained in the area; restates known work |
| F095 | Undergraduate | Related work | Proved on paper (AI-refereed) | S0 I0: routine, expected by anyone trained in the area; routine: standard method |
| F096 | Undergraduate | Same theorem known | Proved on paper (AI-refereed) | S0 I0: routine, expected by anyone trained in the area; restates known work |
| F097 | Not a result | Related work | Numerical evidence | not a result: observed; routine: standard method |
| F098 | Not a result | Related work | Idea | not a result: opinion; routine: standard method |
| F099 | Not a result | Related work | Idea | not a result: opinion; routine: standard method |
| F100 | Not a result | Related work | Idea | not a result: opinion; routine: standard method |
| F101 | Not a result | Related work | Idea | not a result: opinion; routine: standard method |
| F102 | Not a result | Related work | Idea | not a result: opinion; routine: standard method |
| F103 | Not a result | not ours | Numerical evidence | not a result: external; not ours |
| F104 | Not a result | Related work | Idea | not a result: opinion; routine: standard method |
| F105 | Not a result | Related work | Numerical evidence | not a result: observed (decision); routine: standard method |
| F106 | Not a result | not ours | Numerical evidence | not a result: external (search, not exhaustive); not ours |
| F107 | Not a result | not ours | Numerical evidence | not a result: external; not ours |
| F108 | Not a result | not ours | Numerical evidence | not a result: external; not ours |
| F109 | Not a result | not ours | Numerical evidence | not a result: external; not ours |
| F110 | Not a result | not ours | Numerical evidence | not a result: external; not ours |
| F111 | Graduate | not ours | Numerical evidence | S0 I1: a note for specialists, expected by them; not ours |
| F112 | Not a result | not ours | Numerical evidence | not a result: external; not ours |
| F113 | Not a result | not ours | Numerical evidence | not a result: external; not ours |
| F114 | Not a result | not ours | Numerical evidence | not a result: external; not ours |
| F115 | Undergraduate | Related work | Numerical evidence | S0 I0: routine, expected by anyone trained in the area; routine: standard method |
| F116 | Undergraduate | Related work | Numerical evidence | S0 I0: routine, expected by anyone trained in the area; routine: standard method |
| F117 | Undergraduate | Related work | Numerical evidence | S0 I0: routine, expected by anyone trained in the area; routine: standard method |
| F118 | Undergraduate | Related work | Numerical evidence | S0 I0: routine, expected by anyone trained in the area; routine: standard method |
| F119 | Undergraduate | Related work | Numerical evidence | S0 I0: routine, expected by anyone trained in the area; routine: standard method |
| F120 | Not a result | Related work | Idea | not a result: opinion; routine: standard method |
| F121 | Not a result | Related work | Numerical evidence | not a result: observed; routine: standard method |
| F122 | Not a result | Related work | Numerical evidence | not a result: observed; routine: standard method |
| F123 | Undergraduate | Related work | Lean, single kernel | S0 I0: routine, expected by anyone trained in the area; routine: standard method |
| F124 | Not a result | Related work | Numerical evidence | not a result: observed; routine: standard method |
| F125 | Not a result | Related work | Numerical evidence | not a result: observed; routine: standard method |
| F126 | Not a result | Related work | Idea | not a result: opinion; routine: standard method |
| F127 | Not a result | not ours | Numerical evidence | not a result: external; not ours |
| F128 | Not a result | not ours | Numerical evidence | not a result: external; not ours |
| F129 | Undergraduate | not ours | Numerical evidence | S0 I0: routine, expected by anyone trained in the area; not ours |
| F130 | Not a result | not ours | Numerical evidence | not a result: external; not ours |
| F131 | Not a result | not ours | Numerical evidence | not a result: external; not ours |
| F132 | Not a result | not ours | Numerical evidence | not a result: external; not ours |
| F133 | Not a result | not ours | Numerical evidence | not a result: external; not ours |
| F134 | Not a result | not ours | Numerical evidence | not a result: external; not ours |
| F135 | Not a result | Related work | Idea | not a result: opinion; routine: standard method |
| F136 | Graduate | not ours | Proved on paper (AI-refereed) | S0 I1: a note for specialists, expected by them; not ours |
| F137 | Not a result | not ours | Numerical evidence | not a result: external; not ours |
| F138 | Not a result | not ours | Numerical evidence | not a result: external (search, not exhaustive); not ours |
| F139 | Not a result | not ours | Numerical evidence | not a result: external; not ours |
| F140 | Graduate | not ours | Proved on paper (AI-refereed) | S0 I1: a note for specialists, expected by them; not ours |
| F141 | Not a result | not ours | Numerical evidence | not a result: external; not ours |
| F142 | Not a result | not ours | Numerical evidence | not a result: external; not ours |
| F143 | Not a result | not ours | Numerical evidence | not a result: external; not ours |
| F144 | Not a result | Related work | Idea | not a result: opinion; routine: standard method |
| F145 | PhD | not ours | Numerical evidence | S1 I1: a specialist would not have predicted it; not ours |
| F146 | Not a result | not ours | Numerical evidence | not a result: external; not ours |
| F147 | Undergraduate | Related work | Numerical evidence | S0 I0: routine, expected by anyone trained in the area; routine: standard method |
| F148 | Undergraduate | Related work | Proved on paper (AI-refereed) | S0 I0: routine, expected by anyone trained in the area; routine: standard method |
| F149 | Undergraduate | Related work | Proved on paper (AI-refereed) | S0 I0: routine, expected by anyone trained in the area; routine: standard method |
| F151 | Undergraduate | Related work | Proved on paper (AI-refereed) | S0 I0: routine, expected by anyone trained in the area; routine: standard method |
| F152 | Undergraduate | Related work | Proved on paper (AI-refereed) | S0 I0: routine, expected by anyone trained in the area; routine: standard method |
| F153 | Undergraduate | Related work | Proved on paper (AI-refereed) | S0 I0: routine, expected by anyone trained in the area; routine: standard method |
| F154 | Undergraduate | Related work | Proved on paper (AI-refereed) | S0 I0: routine, expected by anyone trained in the area; routine: standard method |
| F155 | Undergraduate | Related work | Proved on paper (AI-refereed) | S0 I0: routine, expected by anyone trained in the area; routine: standard method |
| F156 | Undergraduate | Related work | Proved on paper (AI-refereed) | S0 I0: routine, expected by anyone trained in the area; routine: standard method |
| F158 | Undergraduate | Same theorem known | Proved on paper (AI-refereed) | S0 I0: routine, expected by anyone trained in the area; restates known work |
| F161 | Undergraduate | Related work | Proved on paper (AI-refereed) | S0 I0: routine, expected by anyone trained in the area; routine: standard method |
| F162 | Undergraduate | Related work | Proved on paper (AI-refereed) | S0 I0: routine, expected by anyone trained in the area; routine: standard method |
| F163 | Undergraduate | Related work | Proved on paper (AI-refereed) | S0 I0: routine, expected by anyone trained in the area; routine: standard method |
| F164 | Undergraduate | Related work | Proved on paper (AI-refereed) | S0 I0: routine, expected by anyone trained in the area; routine: standard method |
| F165 | Graduate | Related work | Proved on paper (AI-refereed) | S0 I1: a note for specialists, expected by them; routine: standard method |
| F166 | Not a result | Related work | Numerical evidence | not a result: observed (open); routine: standard method |
| F167 | Not a result | Related work | Numerical evidence | not a result: observed; routine: standard method |
| F168 | Not a result | not ours | Numerical evidence | not a result: external; not ours |
| F169 | Graduate | Same theorem known | Proved on paper (AI-refereed) | S0 I1: a note for specialists, expected by them; restates known work |
| F170 | Graduate | Same theorem known | Proved on paper (AI-refereed) | S0 I1: a note for specialists, expected by them; restates known work |
| F171 | Not a result | Related work | Numerical evidence | not a result: observed; routine: standard method |
| F172 | Undergraduate | Same theorem known | Proved on paper (AI-refereed) | S0 I0: routine, expected by anyone trained in the area; restates known work |
| F173 | Graduate | Same theorem known | Proved on paper (AI-refereed) | S0 I1: a note for specialists, expected by them; restates known work |
| F174 | Undergraduate | Related work | Proved on paper (AI-refereed) | S0 I0: routine, expected by anyone trained in the area; routine: standard method |
| F175 | Undergraduate | Same theorem known | Proved on paper (AI-refereed) | S0 I0: routine, expected by anyone trained in the area; restates known work |
| F176 | Undergraduate | Same theorem known | Proved on paper (AI-refereed) | S0 I0: routine, expected by anyone trained in the area; restates known work |
| F177 | Not a result | Related work | Numerical evidence | not a result: observed (open); routine: standard method |
| F178 | Not a result | Related work | Idea | not a result: opinion; routine: standard method |
| F179 | Undergraduate | Same theorem known | Proved on paper (AI-refereed) | S0 I0: routine, expected by anyone trained in the area; restates known work |
| F180 | Graduate | Same theorem known | Proved on paper (AI-refereed) | S0 I1: a note for specialists, expected by them; restates known work |
| F181 | Not a result | Related work | Numerical evidence | not a result: observed; routine: standard method |
| F182 | Not a result | Related work | Numerical evidence | not a result: observed; routine: standard method |
| F183 | Not a result | Related work | Idea | not a result: opinion; routine: standard method |
| F184 | Undergraduate | Same theorem known | Proved on paper (AI-refereed) | S0 I0: routine, expected by anyone trained in the area; restates known work |
| F185 | Not a result | Related work | Numerical evidence | not a result: observed; routine: standard method |
| F186 | Undergraduate | Related work | Proved on paper (AI-refereed) | S0 I0: routine, expected by anyone trained in the area; routine: standard method |
| F187 | Undergraduate | Related work | Proved on paper (AI-refereed) | S0 I0: routine, expected by anyone trained in the area; routine: standard method |
| F188 | Undergraduate | Related work | Numerical evidence | S0 I0: routine, expected by anyone trained in the area; routine: standard method |
| F189 | Undergraduate | Related work | Numerical evidence | S0 I0: routine, expected by anyone trained in the area; routine: standard method |
| F190 | Undergraduate | Related work | Numerical evidence | S0 I0: routine, expected by anyone trained in the area; routine: standard method |
| F191 | Not a result | Related work | Idea | not a result: opinion; routine: standard method |
| F192 | Undergraduate | Related work | Proved on paper (AI-refereed) | S0 I0: routine, expected by anyone trained in the area; routine: standard method |
| F193 | Undergraduate | Same theorem known | Lean, single kernel | S0 I0: routine, expected by anyone trained in the area; restates known work |
| F194 | Undergraduate | Related work | Numerical evidence | S0 I0: routine, expected by anyone trained in the area; routine: standard method |
| F195 | Undergraduate | Related work | Proved on paper (AI-refereed) | S0 I0: routine, expected by anyone trained in the area; routine: standard method |
| F196 | Undergraduate | Related work | Proved on paper (AI-refereed) | S0 I0: routine, expected by anyone trained in the area; routine: standard method |
| F197 | Undergraduate | Same theorem known | Proved on paper (AI-refereed) | S0 I0: routine, expected by anyone trained in the area; restates known work |
| F198 | Undergraduate | Same theorem known | Proved on paper (AI-refereed) | S0 I0: routine, expected by anyone trained in the area; restates known work |
| F200 | Undergraduate | Related work | Proved on paper (AI-refereed) | S0 I0: routine, expected by anyone trained in the area; routine: standard method |
| F201 | Graduate | Same theorem known | Proved on paper (AI-refereed) | S0 I1: a note for specialists, expected by them; restates known work |
| F202 | Undergraduate | Related work | Numerical evidence | S0 I0: routine, expected by anyone trained in the area; routine: standard method |
| F203 | Undergraduate | Related work | Proved on paper (AI-refereed) | S0 I0: routine, expected by anyone trained in the area; routine: standard method |
| F204 | Not a result | Related work | Idea | not a result: opinion; routine: standard method |
| F205 | Undergraduate | Related work | Proved on paper (AI-refereed) | S0 I0: routine, expected by anyone trained in the area; routine: standard method |
| F206 | Undergraduate | Related work | Proved on paper (AI-refereed) | S0 I0: routine, expected by anyone trained in the area; routine: standard method |
| F207 | Undergraduate | Related work | Proved on paper (AI-refereed) | S0 I0: routine, expected by anyone trained in the area; routine: standard method |
| F208 | Not a result | not ours | Numerical evidence | not a result: external; not ours |
| F209 | Undergraduate | Related work | Numerical evidence | S0 I0: routine, expected by anyone trained in the area; routine: standard method |
| F211 | Undergraduate | Related work | Proved on paper (AI-refereed) | S0 I0: routine, expected by anyone trained in the area; routine: standard method |
| F212 | Undergraduate | Related work | Proved on paper (AI-refereed) | S0 I0: routine, expected by anyone trained in the area; routine: standard method |
| F213 | Undergraduate | Related work | Proved on paper (AI-refereed) | S0 I0: routine, expected by anyone trained in the area; routine: standard method |
| F214 | Undergraduate | Related work | Lean, single kernel | S0 I0: routine, expected by anyone trained in the area; routine: standard method |
| F215 | Undergraduate | Same theorem known | Proved on paper (AI-refereed) | S0 I0: routine, expected by anyone trained in the area; restates known work |
| F216 | Undergraduate | Same theorem known | Proved on paper (AI-refereed) | S0 I0: routine, expected by anyone trained in the area; restates known work |
| F217 | Undergraduate | Related work | Numerical evidence | S0 I0: routine, expected by anyone trained in the area; routine: standard method |
| F218 | Not a result | Related work | Idea | not a result: opinion; routine: standard method |
| F219 | Undergraduate | Related work | Lean, single kernel | S0 I0: routine, expected by anyone trained in the area; routine: standard method |
| F220 | Undergraduate | Related work | Lean, single kernel | S0 I0: routine, expected by anyone trained in the area; routine: standard method |
| F221 | Not a result | Related work | Idea | not a result: opinion; routine: standard method |
| F222 | Not a result | Related work | Numerical evidence | not a result: observed; routine: standard method |
| F223 | Not a result | Related work | Numerical evidence | not a result: observed; routine: standard method |
| F224 | Undergraduate | Related work | Lean, single kernel | S0 I0: routine, expected by anyone trained in the area; routine: standard method |
| F225 | Graduate | not ours | Numerical evidence | S0 I1: a note for specialists, expected by them; not ours |
| F226 | Not a result | not ours | Numerical evidence | not a result: external; not ours |
| F227 | Not a result | not ours | Numerical evidence | not a result: external; not ours |
| F228 | Not a result | Related work | Numerical evidence | not a result: observed; routine: standard method |
| F229 | Not a result | not ours | Numerical evidence | not a result: external; not ours |
| F230 | Not a result | Related work | Idea | not a result: opinion; routine: standard method |
| F231 | Not a result | Related work | Idea | not a result: opinion; routine: standard method |
| F232 | Undergraduate | not ours | Numerical evidence | S0 I0: routine, expected by anyone trained in the area; not ours |
| F233 | Graduate | not ours | Numerical evidence | S0 I1: a note for specialists, expected by them; not ours |
| F234 | Graduate | not ours | Numerical evidence | S0 I1: a note for specialists, expected by them; not ours |
| F235 | Not a result | not ours | Numerical evidence | not a result: external; not ours |
| F236 | Undergraduate | not ours | Numerical evidence | S0 I0: routine, expected by anyone trained in the area; not ours |
| F237 | Not a result | Related work | Numerical evidence | not a result: observed; routine: standard method |
| F238 | Not a result | not ours | Numerical evidence | not a result: external; not ours |
| F239 | Not a result | Related work | Numerical evidence | not a result: observed; routine: standard method |
| F240 | Not a result | Related work | Numerical evidence | not a result: observed; routine: standard method |
| F241 | Undergraduate | Related work | Numerical evidence | S0 I0: routine, expected by anyone trained in the area; routine: standard method |
| F242 | Not a result | Related work | Idea | not a result: opinion; routine: standard method |
| F243 | Graduate | not ours | Proved on paper (AI-refereed) | S0 I1: a note for specialists, expected by them; not ours |
| F244 | Undergraduate | not ours | Proved on paper (AI-refereed) | S0 I0: routine, expected by anyone trained in the area; not ours |
| F247 | Undergraduate | Related work | Proved on paper (AI-refereed) | S0 I0: routine, expected by anyone trained in the area; routine: standard method |
| F248 | Not a result | Related work | Numerical evidence | not a result: observed; routine: standard method |
| F249 | Undergraduate | Related work | Proved on paper (AI-refereed) | S0 I0: routine, expected by anyone trained in the area; routine: standard method |
| F250 | Not a result | not ours | Numerical evidence | not a result: external; not ours |
| F251 | Not a result | Related work | Idea | not a result: opinion; routine: standard method |
| F252 | Not a result | not ours | Numerical evidence | not a result: external (search, not exhaustive); not ours |
| F253 | Not a result | not ours | Numerical evidence | not a result: external; not ours |
| F254 | Undergraduate | not ours | Proved on paper (AI-refereed) | S0 I0: routine, expected by anyone trained in the area; not ours |
| F255 | Not a result | not ours | Numerical evidence | not a result: external; not ours |
| F256 | Undergraduate | not ours | Proved on paper (AI-refereed) | S0 I0: routine, expected by anyone trained in the area; not ours |
| F257 | Undergraduate | Related work | Numerical evidence | S0 I0: routine, expected by anyone trained in the area; routine: standard method |
| F258 | Undergraduate | Related work | Proved on paper (AI-refereed) | S0 I0: routine, expected by anyone trained in the area; routine: standard method |
| F259 | Undergraduate | Related work | Proved on paper (AI-refereed) | S0 I0: routine, expected by anyone trained in the area; routine: standard method |
| F260 | Undergraduate | Related work | Proved on paper (AI-refereed) | S0 I0: routine, expected by anyone trained in the area; routine: standard method |
| F262 | Undergraduate | Related work | Numerical evidence | S0 I0: routine, expected by anyone trained in the area; routine: standard method |
| F263 | Not a result | Related work | Numerical evidence | not a result: observed; routine: standard method |
| F264 | Undergraduate | Related work | Numerical evidence | S0 I0: routine, expected by anyone trained in the area; routine: standard method |
| F265 | Undergraduate | not ours | Numerical evidence | S0 I0: routine, expected by anyone trained in the area; not ours |
| F266 | Undergraduate | not ours | Numerical evidence | S0 I0: routine, expected by anyone trained in the area; not ours |
| F267 | Not a result | not ours | Numerical evidence | not a result: external; not ours |
| F268 | Not a result | not ours | Numerical evidence | not a result: external; not ours |
| F265′ | Undergraduate | Related work | Proved on paper (AI-refereed) | S0 I0: routine, expected by anyone trained in the area; routine: standard method |
| F266′ | Undergraduate | Related work | Proved on paper (AI-refereed) | S0 I0: routine, expected by anyone trained in the area; routine: standard method |
| F267′ | Undergraduate | Related work | Proved on paper (AI-refereed) | S0 I0: routine, expected by anyone trained in the area; routine: standard method |
| F268′ | Not a result | Related work | Numerical evidence | not a result: observed; routine: standard method |
| F271 | Undergraduate | Close prior work | Proved on paper (AI-refereed) | S0 I0: routine, expected by anyone trained in the area; beaten by the Nov 2026 preprints |
| F273 | Undergraduate | Close prior work | Proved on paper (AI-refereed) | S0 I0: routine, expected by anyone trained in the area; beaten by the Nov 2026 preprints |
| F274 | Undergraduate | Related work | Numerical evidence | S0 I0: routine, expected by anyone trained in the area; routine: standard method |
| F275 | Undergraduate | Related work | Numerical evidence | S0 I0: routine, expected by anyone trained in the area; routine: standard method |
| F276 | Undergraduate | Related work | Proved on paper (AI-refereed) | S0 I0: routine, expected by anyone trained in the area; routine: standard method |
| F277 | Undergraduate | Related work | Numerical evidence | S0 I0: routine, expected by anyone trained in the area; routine: standard method |
| F278 | Undergraduate | Related work | Proved on paper (AI-refereed) | S0 I0: routine, expected by anyone trained in the area; routine: standard method |
| F279 | Not a result | Related work | Numerical evidence | not a result: observed; routine: standard method |
| F280 | Not a result | Related work | Numerical evidence | not a result: observed; routine: standard method |
| F281 | Not a result | Related work | Numerical evidence | not a result: observed; routine: standard method |
| F281′ | Not a result | Related work | Numerical evidence | not a result: observed; routine: standard method |
| F283 | Undergraduate | Same theorem known | Proved on paper (AI-refereed) | S0 I0: routine, expected by anyone trained in the area; restates known work |
| F284 | Undergraduate | Related work | Proved on paper (AI-refereed) | S0 I0: routine, expected by anyone trained in the area; routine: standard method |
| F285 | Undergraduate | Close prior work | Proved on paper (AI-refereed) | S0 I0: routine, expected by anyone trained in the area; beaten by the Nov 2026 preprints |
| F286 | Undergraduate | Close prior work | Proved on paper (AI-refereed) | S0 I0: routine, expected by anyone trained in the area; beaten by the Nov 2026 preprints |
| F287 | Not a result | not ours | Numerical evidence | not a result: external; not ours |
| F288 | Not a result | Related work | Numerical evidence | not a result: observed; routine: standard method |
| F289 | Undergraduate | Same theorem known | Proved on paper (AI-refereed) | S0 I0: routine, expected by anyone trained in the area; restates known work |
| F290 | Not a result | Related work | Numerical evidence | not a result: observed; routine: standard method |
| F291 | PhD | not ours | Numerical evidence | S1 I1: a specialist would not have predicted it; not ours |
| F292 | Undergraduate | Related work | Numerical evidence | S0 I0: routine, expected by anyone trained in the area; routine: standard method |
| F293 | Not a result | Related work | Numerical evidence | not a result: observed; routine: standard method |
| F294 | Undergraduate | Same theorem known | Proved on paper (AI-refereed) | S0 I0: routine, expected by anyone trained in the area; restates known work |
| F295 | Not a result | Related work | Numerical evidence | not a result: observed; routine: standard method |
| F296 | Not a result | not ours | Numerical evidence | not a result: external; not ours |
| F297 | Not a result | not ours | Numerical evidence | not a result: external; not ours |
| F298 | PhD | not ours | Numerical evidence | S1 I1: a specialist would not have predicted it; not ours |
| F299 | Graduate | Related work | Proved on paper (AI-refereed) | S0 I1: a note for specialists, expected by them; routine: standard method |
| F300 | Not a result | Related work | Numerical evidence | not a result: observed; routine: standard method |
| F301 | Not a result | Related work | Numerical evidence | not a result: observed; routine: standard method |
| F302 | Undergraduate | Related work | Numerical evidence | S0 I0: routine, expected by anyone trained in the area; routine: standard method |
| F303 | Not a result | Related work | Idea | not a result: opinion; routine: standard method |
| F304 | Undergraduate | not ours | Numerical evidence | S0 I0: routine, expected by anyone trained in the area; not ours |
| F306 | Undergraduate | Related work | Proved on paper (AI-refereed) | S0 I0: routine, expected by anyone trained in the area; routine: standard method |
| F307 | Undergraduate | Related work | Proved on paper (AI-refereed) | S0 I0: routine, expected by anyone trained in the area; routine: standard method |
| F308 | Undergraduate | Related work | Numerical evidence | S0 I0: routine, expected by anyone trained in the area; routine: standard method |
| F309 | Not a result | not ours | Numerical evidence | not a result: external; not ours |
| F310 | Not a result | Related work | Numerical evidence | not a result: observed; routine: standard method |
| F311 | Not a result | Related work | Idea | not a result: opinion; routine: standard method |
| F312 | Not a result | Related work | Numerical evidence | not a result: observed (audit); routine: standard method |
| F313 | Not a result | Related work | Numerical evidence | not a result: observed (audit); routine: standard method |
| F314 | Not a result | Related work | Numerical evidence | not a result: observed (audit); routine: standard method |
| F315 | Not a result | Related work | Numerical evidence | not a result: observed (audit); routine: standard method |
| F316 | Not a result | Related work | Numerical evidence | not a result: observed (audit); routine: standard method |
| F317 | Not a result | Related work | Numerical evidence | not a result: observed (audit); routine: standard method |
| F318 | Not a result | Related work | Numerical evidence | not a result: observed (audit); routine: standard method |
| F319 | Not a result | Related work | Numerical evidence | not a result: observed (audit); routine: standard method |
| F320 | Not a result | Related work | Numerical evidence | not a result: observed (audit); routine: standard method |
| F321 | Not a result | Related work | Numerical evidence | not a result: observed (audit); routine: standard method |
| F322 | Not a result | Related work | Numerical evidence | not a result: observed (audit); routine: standard method |
| F323 | Not a result | Related work | Numerical evidence | not a result: observed (audit); routine: standard method |
| F324 | Not a result | Related work | Numerical evidence | not a result: observed (audit); routine: standard method |
| F325 | Not a result | Related work | Numerical evidence | not a result: observed (audit); routine: standard method |
| F326 | Not a result | Related work | Numerical evidence | not a result: observed (audit); routine: standard method |
| F327 | Not a result | Related work | Numerical evidence | not a result: observed (audit); routine: standard method |
| F328 | Not a result | Related work | Numerical evidence | not a result: observed (audit); routine: standard method |
| F329 | Not a result | Related work | Numerical evidence | not a result: observed (audit); routine: standard method |
| F330 | Not a result | Related work | Numerical evidence | not a result: observed (audit); routine: standard method |
| F331 | Not a result | not ours | Numerical evidence | not a result: external; not ours |
| F332 | Not a result | Related work | Numerical evidence | not a result: observed; routine: standard method |
| F333 | Undergraduate | Related work | Conjecture | S0 I0: routine, expected by anyone trained in the area; routine: standard method |
| F335 | Undergraduate | Related work | Numerical evidence | S0 I0: routine, expected by anyone trained in the area; routine: standard method |
| F336 | Graduate | not ours | Numerical evidence | S0 I1: a note for specialists, expected by them; not ours |
| F339 | Undergraduate | Same theorem known | Lean, single kernel | S0 I0: routine, expected by anyone trained in the area; restates known work |
| F340 | Undergraduate | Related work | Lean, single kernel | S0 I0: routine, expected by anyone trained in the area; routine: standard method |
| F343 | Undergraduate | Related work | Lean, single kernel | S0 I0: routine, expected by anyone trained in the area; routine: standard method |
| F344 | Not a result | Related work | Numerical evidence | not a result: observed; routine: standard method |
| F346 | Not a result | Related work | Numerical evidence | not a result: observed; routine: standard method |
| F348 | Graduate | Related work | Numerical evidence | S0 I1: a note for specialists, expected by them; routine: standard method |
| F349 | Not a result | Related work | Numerical evidence | not a result: observed; routine: standard method |
| F350 | Not a result | Related work | Numerical evidence | not a result: observed; routine: standard method |
| F351 | Not a result | Related work | Numerical evidence | not a result: observed; routine: standard method |
| F352 | Not a result | Related work | Numerical evidence | not a result: observed; routine: standard method |
| F353 | Undergraduate | Related work | Proved on paper (AI-refereed) | S0 I0: routine, expected by anyone trained in the area; routine: standard method |
| F355 | Undergraduate | Related work | Proved on paper (AI-refereed) | S0 I0: routine, expected by anyone trained in the area; routine: standard method |
| F356 | Undergraduate | Related work | Numerical evidence | S0 I0: routine, expected by anyone trained in the area; routine: standard method |
| F357 | Not a result | Related work | Numerical evidence | not a result: observed; routine: standard method |
| F358 | Not a result | not ours | Numerical evidence | not a result: external; not ours |
| F359 | Not a result | not ours | Numerical evidence | not a result: external; not ours |
| F360 | Not a result | Related work | Numerical evidence | not a result: observed; routine: standard method |
| F361 | Undergraduate | Related work | Numerical evidence | S0 I0: routine, expected by anyone trained in the area; routine: standard method |
| F362 | Undergraduate | Related work | Numerical evidence | S0 I0: routine, expected by anyone trained in the area; routine: standard method |
| F363 | Not a result | not ours | Numerical evidence | not a result: external; not ours |
| F364 | Undergraduate | Related work | Lean, single kernel | S0 I0: routine, expected by anyone trained in the area; routine: standard method |
| F365 | Undergraduate | Related work | Numerical evidence | S0 I0: routine, expected by anyone trained in the area; routine: standard method |
| F366 | Undergraduate | Related work | Lean, single kernel | S0 I0: routine, expected by anyone trained in the area; routine: standard method |
| F367 | Undergraduate | Related work | Lean, single kernel | S0 I0: routine, expected by anyone trained in the area; routine: standard method |
| F368 | Not a result | Related work | Idea | not a result: opinion; routine: standard method |
| F369 | Not a result | Related work | Numerical evidence | not a result: observed; routine: standard method |
| F370 | Undergraduate | Related work | Numerical evidence | S0 I0: routine, expected by anyone trained in the area; routine: standard method |
