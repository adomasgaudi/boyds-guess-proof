# Grid proof axis check: Board - Grid Proof Axis (9 Dec 2026, 20:08 Vilnius)

User: "x axis should be the proof level not 5 different aspects". Frames `project/Findings.dc.html` (grid and list) and `project/Findings-notes.dc.html`. Publishes: construction mark `1796838742-e77d` (19:53), final `1796839549-9f8f` (20:05), merged over live `1796839234-98cc` (Remake Surprise Grid 19:55 build + Grid Outside Examples change).
Checked: local render in the Browser pane (`board/proofaxis/grid-local*.jpg`: grid, Closeness filter, outside toggle, column click → 14 Lean rows; no console errors) and published files by sha256. Not checked: the live canvas screen.
Build: `node board/proofaxis/build.js <live Findings> out/Findings.dc.html`; `node board/proofaxis/notes.js <live notes> out/Findings-notes.dc.html`; grades `board/proofaxis/grade.js`; this table `node board/proofaxis/check2.js`.
Note: the Remake Surprise Grid worker's 19:55 build renamed the Y labels to METRICS §1 names ("None (12th grade)", "PhD", "Fields"); this build keeps the user's labels "12th grade … PhD specialist … Fields Medal".

| Check | Result |
|---|---|
| X axis is proof level only: 6 columns Idea … Lean, multi-kernel; no closeness/search column names left in the grid | PASS |
| Every finding placed in one proof-level column (375 rows; 206 results of ours on the grid) | PASS |
| Every finding has a written proof-level reason (rule, hand, or correction against lean/*) | PASS |
| Proof levels checked against lean/*: 6 corrections (F076, F220, F364, F366, F214, F269); no multi-kernel row (RUNLOG --paranoid never ran) | PASS |
| Novelty/closeness moved to fill value, with a legend (5 swatches + counts) and a Closeness filter | PASS |
| Expert review is a separate mark (green outer ring) in the legend; none has it (0 of 206) | PASS |
| Counts unchanged vs the live frame before (per surprise level [0,172,32,2,0,0,0], total 206) | PASS |
| Y axis kept (12th grade … Fields Medal), cell filter and the list below kept | PASS |
| Other worker's change kept: outside examples are small labelled marks, hidden until “Outside examples” is pressed (state ox, legend patch) | PASS |
| User's hand edit kept: list pills empty | PASS |
| Construction mark removed (mine); no other worker's mark was live at publish | PASS |
| Published Findings.dc.html = local build (sha256 081c8f332d7c…) | PASS |
| Published Findings-notes.dc.html = local build (sha256 917aeadf17cc…) | PASS |

## Results of ours: surprise × proof level
| Surprise | Idea | Conjecture | Numerical evidence | Proved on paper | Lean, single kernel | Lean, multi-kernel |
|---|---|---|---|---|---|---|
| Fields Medal |  |  |  |  |  |  |
| Sub-Fields Medal |  |  |  |  |  |  |
| Professional |  |  |  |  |  |  |
| PhD specialist |  |  |  |  | 2 |  |
| Graduate |  |  | 3 | 27 | 2 |  |
| Undergraduate |  | 2 | 44 | 116 | 10 |  |
| 12th grade |  |  |  |  |  |  |

## Outside examples (not ours, hidden by default)
| Item | Surprise | Proof level | Closeness when it appeared | Note |
|---|---|---|---|---|
| RH proof (Alpöge–Claude, Lean) | Fields Medal | Lean, single kernel | Nothing found | Nov 2026; Lean, certified by the Lean FRO (kernel count not stated) |
| 4D Poincaré disproof (claim) | Fields Medal | Lean, single kernel | Nothing found | Dec 2026; only the existence part passed an outside Lean build |
| FLT in Lean (AI lab) | Professional | Lean, single kernel | Same theorem known | Sep 2026; Wiles's theorem is known, the formalization is the news |
| 722-paper release | Professional | Proved on paper | Not searched | Oct 2026; papers, 3 withdrawn; novelty never assessed |
| easy Erdős by AI | PhD specialist | Proved on paper | Related work | Tao: “lowest hanging fruit”; proofs on paper |
| Abramsky 2015: liar cycles as cohomology | PhD specialist | Proved on paper | Nothing found | published paper; new when published |
| Lean kernel bug (lean4#14576) | Professional | Numerical evidence | Nothing found | a soundness bug shown by a reproducing example; news to Lean users |
| Grim 1993: the emphatic liar | Graduate | Proved on paper | Nothing found | published paper; expected by a dynamicist, new to logicians |

## Every row: placement and reason
| Row | Surprise | Proof level | Closeness (fill) | Proof-level reason |
|---|---|---|---|---|
| F001 | Undergraduate | Proved on paper | Related work | proved on paper, no AI referee yet |
| F002 | Undergraduate | Proved on paper | Related work | proved on paper, no AI referee yet |
| F003 | Undergraduate | Proved on paper | Same theorem known | proved on paper, no AI referee yet |
| F004 | Undergraduate | Proved on paper | Same theorem known | a known theorem: proved in the cited source |
| F005 | Undergraduate | Proved on paper | Same theorem known | proved on paper, no AI referee yet |
| F006 | Undergraduate | Proved on paper | Same theorem known | proved on paper, no AI referee yet |
| F007 | Undergraduate | Proved on paper | Related work | proved on paper, no AI referee yet |
| F008 | Professional | Proved on paper | not ours | a known theorem: proved in the cited source |
| F009 | Undergraduate | Proved on paper | Related work | proved on paper, no AI referee yet |
| F010 | Undergraduate | Proved on paper | Same theorem known | proved on paper, no AI referee yet |
| F011 | Undergraduate | Numerical evidence | Related work | computed or observed only |
| F012 | Undergraduate | Proved on paper | Same theorem known | proved on paper, no AI referee yet |
| F013 | Undergraduate | Proved on paper | Same theorem known | a known theorem: proved in the cited source |
| F014 | Undergraduate | Proved on paper | Related work | proved on paper, no AI referee yet |
| F015 | Graduate | Proved on paper | Same theorem known | proved on paper, no AI referee yet |
| F016 | Undergraduate | Proved on paper | Related work | proved on paper, no AI referee yet |
| F017 | Undergraduate | Proved on paper | Same theorem known | proved on paper, no AI referee yet |
| F018 | Undergraduate | Proved on paper | Related work | proved on paper, no AI referee yet |
| F019 | Graduate | Proved on paper | Same theorem known | proved on paper, no AI referee yet |
| F020 | Undergraduate | Proved on paper | Related work | proved on paper, no AI referee yet |
| F021 | Undergraduate | Numerical evidence | Related work | computed or observed only |
| F022 | Undergraduate | Proved on paper | Related work | proved on paper, no AI referee yet |
| F023 | Undergraduate | Numerical evidence | Related work | computed or observed only |
| F024 | Undergraduate | Proved on paper | Related work | proved on paper, no AI referee yet |
| F025 | Undergraduate | Proved on paper | Related work | proved on paper, no AI referee yet |
| F026 | Undergraduate | Proved on paper | Related work | proved on paper, no AI referee yet |
| F027 | Undergraduate | Numerical evidence | Related work | computed or observed only |
| F028 | Undergraduate | Proved on paper | Related work | proved on paper, no AI referee yet |
| F029 | Undergraduate | Proved on paper | Same theorem known | proved on paper, no AI referee yet |
| F030 | Not a result | Numerical evidence | Related work | computed or observed only |
| F031 | Undergraduate | Proved on paper | Same theorem known | proved on paper, no AI referee yet |
| F032 | Undergraduate | Proved on paper | Same theorem known | a known theorem: proved in the cited source |
| F033 | Undergraduate | Proved on paper | Related work | proved on paper, no AI referee yet |
| F034 | Undergraduate | Proved on paper | Same theorem known | a known theorem: proved in the cited source |
| F035 | Graduate | Proved on paper | Not searched | proved on paper, no AI referee yet |
| F036 | Undergraduate | Proved on paper | Related work | proved on paper, no AI referee yet |
| F037 | Undergraduate | Numerical evidence | Related work | computed or observed only |
| F038 | Not a result | Numerical evidence | not ours | computed or observed only |
| F039 | Not a result | Numerical evidence | not ours | computed or observed only |
| F040 | Not a result | Numerical evidence | not ours | computed or observed only |
| F041 | Undergraduate | Proved on paper | Same theorem known | proved on paper, no AI referee yet |
| F042 | Undergraduate | Proved on paper | Related work | proved on paper, no AI referee yet |
| F043 | Undergraduate | Numerical evidence | Related work | computed or observed only |
| F044 | Undergraduate | Proved on paper | Same theorem known | proved on paper, no AI referee yet |
| F045 | Undergraduate | Proved on paper | Related work | proved on paper, no AI referee yet |
| F046 | Undergraduate | Proved on paper | Same theorem known | proved on paper, no AI referee yet |
| F047 | Undergraduate | Numerical evidence | Related work | computed or observed only |
| F048 | Undergraduate | Proved on paper | Same theorem known | proved on paper, no AI referee yet |
| F049 | Undergraduate | Proved on paper | Related work | proved on paper, no AI referee yet |
| F050 | Undergraduate | Numerical evidence | Related work | computed or observed only |
| F051 | Not a result | Numerical evidence | Related work | computed or observed only |
| F052 | Undergraduate | Proved on paper | Related work | proved on paper, no AI referee yet |
| F053 | Undergraduate | Proved on paper | Related work | proved on paper, no AI referee yet |
| F054 | Undergraduate | Proved on paper | Same theorem known | a known theorem: proved in the cited source |
| F055 | Not a result | Numerical evidence | Related work | computed or observed only |
| F056 | Undergraduate | Numerical evidence | not ours | computed or observed only |
| F057 | Not a result | Numerical evidence | Related work | computed or observed only |
| F058 | Undergraduate | Proved on paper | Same theorem known | a known theorem: proved in the cited source |
| F059 | Not a result | Idea | Related work | an idea, decision or opinion |
| F060 | Not a result | Numerical evidence | Related work | computed or observed only |
| F061 | Graduate | Proved on paper | not ours | a known theorem: proved in the cited source |
| F062 | Not a result | Numerical evidence | not ours | computed or observed only |
| F063 | Not a result | Numerical evidence | not ours | computed or observed only |
| F064 | Not a result | Numerical evidence | not ours | computed or observed only |
| F065 | Undergraduate | Numerical evidence | not ours | computed or observed only |
| F066 | Not a result | Numerical evidence | not ours | computed or observed only |
| F067 | Undergraduate | Numerical evidence | Related work | computed or observed only |
| F068 | Undergraduate | Numerical evidence | Related work | computed or observed only |
| F069 | Undergraduate | Numerical evidence | Related work | computed or observed only |
| F070 | Not a result | Numerical evidence | not ours | computed or observed only |
| F071 | Undergraduate | Numerical evidence | Related work | computed or observed only |
| F072 | Undergraduate | Proved on paper | Same theorem known | a known theorem: proved in the cited source |
| F073 | Undergraduate | Proved on paper | Related work | proved on paper, no AI referee yet |
| F074 | Undergraduate | Numerical evidence | Related work | computed or observed only |
| F075 | Not a result | Numerical evidence | Related work | computed or observed only |
| F076 | Undergraduate | Conjecture | Related work | Lean statements only (sorry bodies, type-check): nothing proved, so stated, not proved (corrected against lean/*) |
| F077 | Undergraduate | Proved on paper | Related work | proved on paper, no AI referee yet |
| F078 | Not a result | Idea | Related work | an idea, decision or opinion |
| F079 | Undergraduate | Proved on paper | Same theorem known | proved on paper, no AI referee yet |
| F080 | Undergraduate | Proved on paper | Related work | proved on paper, no AI referee yet |
| F081 | Undergraduate | Proved on paper | Related work | proved on paper, no AI referee yet |
| F082 | Undergraduate | Proved on paper | Related work | proved on paper, no AI referee yet |
| F083 | Undergraduate | Proved on paper | Same theorem known | proved on paper, no AI referee yet |
| F084 | Undergraduate | Numerical evidence | Related work | computed or observed only |
| F085 | Undergraduate | Proved on paper | Related work | proved on paper, no AI referee yet |
| F086 | Undergraduate | Proved on paper | Related work | proved on paper, no AI referee yet |
| F087 | Undergraduate | Proved on paper | Related work | proved on paper, no AI referee yet |
| F088 | Undergraduate | Proved on paper | Related work | proved on paper, no AI referee yet |
| F089 | Undergraduate | Proved on paper | Same theorem known | proved on paper, no AI referee yet |
| F090 | Undergraduate | Proved on paper | Related work | proved on paper, no AI referee yet |
| F091 | Undergraduate | Proved on paper | Related work | proved on paper, no AI referee yet |
| F092 | Graduate | Proved on paper | Same theorem known | proved on paper, no AI referee yet |
| F093 | Undergraduate | Proved on paper | Related work | proved on paper, no AI referee yet |
| F094 | Undergraduate | Proved on paper | Same theorem known | a known theorem: proved in the cited source |
| F095 | Undergraduate | Proved on paper | Related work | proved on paper, no AI referee yet |
| F096 | Undergraduate | Proved on paper | Same theorem known | a known theorem: proved in the cited source |
| F097 | Not a result | Numerical evidence | Related work | computed or observed only |
| F098 | Not a result | Idea | Related work | an idea, decision or opinion |
| F099 | Not a result | Idea | Related work | an idea, decision or opinion |
| F100 | Not a result | Idea | Related work | an idea, decision or opinion |
| F101 | Not a result | Idea | Related work | an idea, decision or opinion |
| F102 | Not a result | Idea | Related work | an idea, decision or opinion |
| F103 | Not a result | Numerical evidence | not ours | computed or observed only |
| F104 | Not a result | Idea | Related work | an idea, decision or opinion |
| F105 | Not a result | Numerical evidence | Related work | computed or observed only |
| F106 | Not a result | Numerical evidence | not ours | computed or observed only |
| F107 | Not a result | Numerical evidence | not ours | computed or observed only |
| F108 | Not a result | Numerical evidence | not ours | computed or observed only |
| F109 | Not a result | Numerical evidence | not ours | computed or observed only |
| F110 | Not a result | Numerical evidence | not ours | computed or observed only |
| F111 | Graduate | Numerical evidence | not ours | computed or observed only |
| F112 | Not a result | Numerical evidence | not ours | computed or observed only |
| F113 | Not a result | Numerical evidence | not ours | computed or observed only |
| F114 | Not a result | Numerical evidence | not ours | computed or observed only |
| F115 | Undergraduate | Numerical evidence | Related work | computed or observed only |
| F116 | Undergraduate | Numerical evidence | Related work | computed or observed only |
| F117 | Undergraduate | Numerical evidence | Related work | computed or observed only |
| F118 | Undergraduate | Numerical evidence | Related work | computed or observed only |
| F119 | Undergraduate | Numerical evidence | Related work | computed or observed only |
| F120 | Not a result | Idea | Related work | an idea, decision or opinion |
| F121 | Not a result | Numerical evidence | Related work | computed or observed only |
| F122 | Not a result | Numerical evidence | Related work | computed or observed only |
| F123 | Undergraduate | Lean, single kernel | Related work | Lean, no sorry, standard axioms; one kernel (no multi-kernel replay recorded) |
| F124 | Not a result | Numerical evidence | Related work | computed or observed only |
| F125 | Not a result | Numerical evidence | Related work | computed or observed only |
| F126 | Not a result | Idea | Related work | an idea, decision or opinion |
| F127 | Not a result | Numerical evidence | not ours | computed or observed only |
| F128 | Not a result | Numerical evidence | not ours | computed or observed only |
| F129 | Undergraduate | Numerical evidence | not ours | computed or observed only |
| F130 | Not a result | Numerical evidence | not ours | computed or observed only |
| F131 | Not a result | Numerical evidence | not ours | computed or observed only |
| F132 | Not a result | Numerical evidence | not ours | computed or observed only |
| F133 | Not a result | Numerical evidence | not ours | computed or observed only |
| F134 | Not a result | Numerical evidence | not ours | computed or observed only |
| F135 | Not a result | Idea | Related work | an idea, decision or opinion |
| F136 | Graduate | Proved on paper | not ours | a known theorem: proved in the cited source |
| F137 | Not a result | Numerical evidence | not ours | computed or observed only |
| F138 | Not a result | Numerical evidence | not ours | computed or observed only |
| F139 | Not a result | Numerical evidence | not ours | computed or observed only |
| F140 | Graduate | Proved on paper | not ours | a known theorem: proved in the cited source |
| F141 | Not a result | Numerical evidence | not ours | computed or observed only |
| F142 | Not a result | Numerical evidence | not ours | computed or observed only |
| F143 | Not a result | Numerical evidence | not ours | computed or observed only |
| F144 | Not a result | Idea | Related work | an idea, decision or opinion |
| F145 | PhD specialist | Numerical evidence | not ours | computed or observed only |
| F146 | Not a result | Numerical evidence | not ours | computed or observed only |
| F147 | Undergraduate | Numerical evidence | Related work | computed or observed only |
| F148 | Undergraduate | Proved on paper | Related work | proved on paper, no AI referee yet |
| F149 | Undergraduate | Proved on paper | Related work | proved on paper, no AI referee yet |
| F150 | Graduate | Proved on paper | Related work | proved on paper, no AI referee yet |
| F151 | Undergraduate | Proved on paper | Related work | proved on paper, no AI referee yet |
| F152 | Undergraduate | Proved on paper | Related work | proved on paper, no AI referee yet |
| F153 | Undergraduate | Proved on paper | Related work | proved on paper, no AI referee yet |
| F154 | Undergraduate | Proved on paper | Related work | proved on paper, no AI referee yet |
| F155 | Undergraduate | Proved on paper | Related work | proved on paper, no AI referee yet |
| F156 | Undergraduate | Proved on paper | Related work | proved on paper, no AI referee yet |
| F157 | Graduate | Proved on paper | Not searched | proved on paper, no AI referee yet |
| F158 | Undergraduate | Proved on paper | Same theorem known | a known theorem: proved in the cited source |
| F159 | Graduate | Proved on paper | Related work | proved on paper, no AI referee yet |
| F160 | Graduate | Proved on paper | Related work | proved on paper, no AI referee yet |
| F161 | Undergraduate | Proved on paper | Related work | proved on paper, no AI referee yet |
| F162 | Undergraduate | Proved on paper | Related work | proved on paper, no AI referee yet |
| F163 | Undergraduate | Proved on paper | Related work | proved on paper, no AI referee yet |
| F164 | Undergraduate | Proved on paper | Related work | proved on paper, no AI referee yet |
| F165 | Graduate | Proved on paper | Related work | proved on paper, no AI referee yet |
| F166 | Not a result | Numerical evidence | Related work | computed or observed only |
| F167 | Not a result | Numerical evidence | Related work | computed or observed only |
| F168 | Not a result | Numerical evidence | not ours | computed or observed only |
| F169 | Graduate | Proved on paper | Same theorem known | proved on paper, no AI referee yet |
| F170 | Graduate | Proved on paper | Same theorem known | proved on paper, no AI referee yet |
| F171 | Not a result | Numerical evidence | Related work | computed or observed only |
| F172 | Undergraduate | Proved on paper | Same theorem known | proved on paper, no AI referee yet |
| F173 | Graduate | Proved on paper | Same theorem known | proved on paper, no AI referee yet |
| F174 | Undergraduate | Proved on paper | Related work | proved on paper, no AI referee yet |
| F175 | Undergraduate | Proved on paper | Same theorem known | a known theorem: proved in the cited source |
| F176 | Undergraduate | Proved on paper | Same theorem known | proved on paper, no AI referee yet |
| F177 | Not a result | Numerical evidence | Related work | computed or observed only |
| F178 | Not a result | Idea | Related work | an idea, decision or opinion |
| F179 | Undergraduate | Proved on paper | Same theorem known | proved on paper, no AI referee yet |
| F180 | Graduate | Proved on paper | Same theorem known | proved on paper, no AI referee yet |
| F181 | Not a result | Numerical evidence | Related work | computed or observed only |
| F182 | Not a result | Numerical evidence | Related work | computed or observed only |
| F183 | Not a result | Idea | Related work | an idea, decision or opinion |
| F184 | Undergraduate | Proved on paper | Same theorem known | proved on paper by us (before the audit relabelled it) |
| F185 | Not a result | Numerical evidence | Related work | computed or observed only |
| F186 | Undergraduate | Proved on paper | Related work | proved on paper, no AI referee yet |
| F187 | Undergraduate | Proved on paper | Related work | proved on paper, no AI referee yet |
| F188 | Undergraduate | Numerical evidence | Related work | computed or observed only |
| F189 | Undergraduate | Numerical evidence | Related work | computed or observed only |
| F190 | Undergraduate | Numerical evidence | Related work | computed or observed only |
| F191 | Not a result | Idea | Related work | an idea, decision or opinion |
| F192 | Undergraduate | Proved on paper | Related work | proved on paper, no AI referee yet |
| F193 | Undergraduate | Lean, single kernel | Same theorem known | Lean, no sorry, standard axioms; one kernel (no multi-kernel replay recorded) |
| F194 | Undergraduate | Numerical evidence | Related work | computed or observed only |
| F195 | Undergraduate | Proved on paper | Related work | proved on paper, no AI referee yet |
| F196 | Undergraduate | Proved on paper | Related work | proved on paper, no AI referee yet |
| F197 | Undergraduate | Proved on paper | Same theorem known | proved on paper, no AI referee yet |
| F198 | Undergraduate | Proved on paper | Same theorem known | proved on paper, no AI referee yet |
| F199 | Graduate | Proved on paper | Related work | proved on paper, no AI referee yet |
| F200 | Undergraduate | Proved on paper | Related work | proved on paper, no AI referee yet |
| F201 | Graduate | Proved on paper | Same theorem known | a known theorem: proved in the cited source |
| F202 | Undergraduate | Numerical evidence | Related work | computed or observed only |
| F203 | Undergraduate | Proved on paper | Related work | proved on paper, no AI referee yet |
| F204 | Not a result | Idea | Related work | an idea, decision or opinion |
| F205 | Undergraduate | Proved on paper | Related work | proved on paper, no AI referee yet |
| F206 | Undergraduate | Proved on paper | Related work | proved on paper, no AI referee yet |
| F207 | Undergraduate | Proved on paper | Related work | proved on paper, no AI referee yet |
| F208 | Not a result | Numerical evidence | not ours | computed or observed only |
| F209 | Undergraduate | Numerical evidence | Related work | computed or observed only |
| F210 | Graduate | Proved on paper | Related work | proved on paper, no AI referee yet |
| F211 | Undergraduate | Proved on paper | Related work | proved on paper, no AI referee yet |
| F212 | Undergraduate | Proved on paper | Related work | proved on paper, no AI referee yet |
| F213 | Undergraduate | Proved on paper | Related work | proved on paper, no AI referee yet |
| F214 | Undergraduate | Lean, single kernel | Related work | the identity is checked in Lean (one kernel); the 10×10 charpoly only by exact computation (corrected against lean/*) |
| F215 | Undergraduate | Proved on paper | Same theorem known | a known theorem: proved in the cited source |
| F216 | Undergraduate | Proved on paper | Same theorem known | a known theorem: proved in the cited source |
| F217 | Undergraduate | Numerical evidence | Related work | computed or observed only |
| F218 | Not a result | Idea | Related work | an idea, decision or opinion |
| F219 | Undergraduate | Lean, single kernel | Related work | Lean, no sorry, standard axioms; one kernel (no multi-kernel replay recorded) |
| F220 | Undergraduate | Numerical evidence | Related work | a compile record only: exit 0, but axioms were not printed, so not counted as a Lean check (corrected against lean/*) |
| F221 | Not a result | Idea | Related work | an idea, decision or opinion |
| F222 | Not a result | Numerical evidence | Related work | computed or observed only |
| F223 | Not a result | Numerical evidence | Related work | computed or observed only |
| F224 | Undergraduate | Lean, single kernel | Related work | Lean, no sorry, standard axioms; one kernel (no multi-kernel replay recorded) |
| F225 | Graduate | Numerical evidence | not ours | computed or observed only |
| F226 | Not a result | Numerical evidence | not ours | computed or observed only |
| F227 | Not a result | Numerical evidence | not ours | computed or observed only |
| F228 | Not a result | Numerical evidence | Related work | computed or observed only |
| F229 | Not a result | Numerical evidence | not ours | computed or observed only |
| F230 | Not a result | Idea | Related work | an idea, decision or opinion |
| F231 | Not a result | Idea | Related work | an idea, decision or opinion |
| F232 | Undergraduate | Numerical evidence | not ours | computed or observed only |
| F233 | Graduate | Numerical evidence | not ours | computed or observed only |
| F234 | Graduate | Numerical evidence | not ours | computed or observed only |
| F235 | Not a result | Numerical evidence | not ours | computed or observed only |
| F236 | Undergraduate | Numerical evidence | not ours | computed or observed only |
| F237 | Not a result | Numerical evidence | Related work | computed or observed only |
| F238 | Not a result | Numerical evidence | not ours | computed or observed only |
| F239 | Not a result | Numerical evidence | Related work | computed or observed only |
| F240 | Not a result | Numerical evidence | Related work | computed or observed only |
| F241 | Undergraduate | Numerical evidence | Related work | computed or observed only |
| F242 | Not a result | Idea | Related work | an idea, decision or opinion |
| F243 | Graduate | Proved on paper | not ours | proved on paper, no AI referee yet |
| F244 | Undergraduate | Proved on paper | not ours | proved on paper, no AI referee yet |
| F245 | Graduate | Numerical evidence | Nothing found | computed or observed only |
| F246 | Graduate | Numerical evidence | Nothing found | computed or observed only |
| F247 | Undergraduate | Proved on paper | Related work | proved on paper, no AI referee yet |
| F248 | Not a result | Numerical evidence | Related work | computed or observed only |
| F249 | Undergraduate | Proved on paper | Related work | proved on paper, no AI referee yet |
| F250 | Not a result | Numerical evidence | not ours | computed or observed only |
| F251 | Not a result | Idea | Related work | an idea, decision or opinion |
| F252 | Not a result | Numerical evidence | not ours | computed or observed only |
| F253 | Not a result | Numerical evidence | not ours | computed or observed only |
| F254 | Undergraduate | Proved on paper | not ours | proved on paper, no AI referee yet |
| F255 | Not a result | Numerical evidence | not ours | computed or observed only |
| F256 | Undergraduate | Proved on paper | not ours | a known theorem: proved in the cited source |
| F257 | Undergraduate | Numerical evidence | Related work | computed or observed only |
| F258 | Undergraduate | Proved on paper | Related work | proved on paper, no AI referee yet |
| F259 | Undergraduate | Proved on paper | Related work | proved on paper, no AI referee yet |
| F260 | Undergraduate | Proved on paper | Related work | proved on paper, no AI referee yet |
| F261 | Graduate | Proved on paper | Not searched | proved on paper, no AI referee yet |
| F262 | Undergraduate | Numerical evidence | Related work | computed or observed only |
| F263 | Not a result | Numerical evidence | Related work | computed or observed only |
| F264 | Undergraduate | Numerical evidence | Related work | computed or observed only |
| F265 | Undergraduate | Numerical evidence | not ours | computed or observed only |
| F266 | Undergraduate | Numerical evidence | not ours | computed or observed only |
| F267 | Not a result | Numerical evidence | not ours | computed or observed only |
| F268 | Not a result | Numerical evidence | not ours | computed or observed only |
| F265′ | Undergraduate | Proved on paper | Related work | proved on paper, no AI referee yet |
| F266′ | Undergraduate | Proved on paper | Related work | proved on paper, no AI referee yet |
| F267′ | Undergraduate | Proved on paper | Related work | proved on paper, no AI referee yet |
| F268′ | Not a result | Numerical evidence | Related work | computed or observed only |
| F269 | PhD specialist | Lean, single kernel | Nothing found | proved on paper (SN-ATTEMPT §3.2); the same theorem is Lean-checked, one kernel (F342, lean/THEOREM-J-LEG.md) (corrected against lean/*) |
| F270 | Graduate | Proved on paper | Nothing found | proved on paper, AI-refereed |
| F271 | Undergraduate | Proved on paper | Close prior work | proved on paper by us (before the audit relabelled it) |
| F272 | Graduate | Proved on paper | Nothing found | proved on paper, AI-refereed |
| F273 | Undergraduate | Proved on paper | Close prior work | proved on paper by us (before the audit relabelled it) |
| F274 | Undergraduate | Numerical evidence | Related work | computed or observed only |
| F275 | Undergraduate | Numerical evidence | Related work | computed or observed only |
| F276 | Undergraduate | Proved on paper | Related work | proved on paper, no AI referee yet |
| F277 | Undergraduate | Numerical evidence | Related work | computed or observed only |
| F278 | Undergraduate | Proved on paper | Related work | proved on paper, no AI referee yet |
| F279 | Not a result | Numerical evidence | Related work | computed or observed only |
| F280 | Not a result | Numerical evidence | Related work | computed or observed only |
| F281 | Not a result | Numerical evidence | Related work | computed or observed only |
| F281′ | Not a result | Numerical evidence | Related work | computed or observed only |
| F282 | Graduate | Proved on paper | Nothing found | proved on paper, AI-refereed |
| F283 | Undergraduate | Proved on paper | Same theorem known | a known theorem: proved in the cited source |
| F284 | Undergraduate | Proved on paper | Related work | proved on paper, no AI referee yet |
| F285 | Undergraduate | Proved on paper | Close prior work | proved on paper by us (before the audit relabelled it) |
| F286 | Undergraduate | Proved on paper | Close prior work | proved on paper by us (before the audit relabelled it) |
| F287 | Not a result | Numerical evidence | not ours | computed or observed only |
| F288 | Not a result | Numerical evidence | Related work | computed or observed only |
| F289 | Undergraduate | Proved on paper | Same theorem known | a known theorem: proved in the cited source |
| F290 | Not a result | Numerical evidence | Related work | computed or observed only |
| F291 | PhD specialist | Numerical evidence | not ours | computed or observed only |
| F292 | Undergraduate | Numerical evidence | Related work | computed or observed only |
| F293 | Not a result | Numerical evidence | Related work | computed or observed only |
| F294 | Undergraduate | Proved on paper | Same theorem known | a known theorem: proved in the cited source |
| F295 | Not a result | Numerical evidence | Related work | computed or observed only |
| F296 | Not a result | Numerical evidence | not ours | computed or observed only |
| F297 | Not a result | Numerical evidence | not ours | computed or observed only |
| F298 | PhD specialist | Numerical evidence | not ours | computed or observed only |
| F299 | Graduate | Proved on paper | Related work | proved on paper, no AI referee yet |
| F300 | Not a result | Numerical evidence | Related work | computed or observed only |
| F301 | Not a result | Numerical evidence | Related work | computed or observed only |
| F302 | Undergraduate | Numerical evidence | Related work | computed or observed only |
| F303 | Not a result | Idea | Related work | an idea, decision or opinion |
| F304 | Undergraduate | Numerical evidence | not ours | computed or observed only |
| F305 | Graduate | Proved on paper | Nothing found | proved on paper, no AI referee yet |
| F306 | Undergraduate | Proved on paper | Related work | proved on paper, no AI referee yet |
| F307 | Undergraduate | Proved on paper | Related work | proved on paper, no AI referee yet |
| F308 | Undergraduate | Numerical evidence | Related work | computed or observed only |
| F309 | Not a result | Numerical evidence | not ours | computed or observed only |
| F310 | Not a result | Numerical evidence | Related work | computed or observed only |
| F311 | Not a result | Idea | Related work | an idea, decision or opinion |
| F312 | Not a result | Numerical evidence | Related work | computed or observed only |
| F313 | Not a result | Numerical evidence | Related work | computed or observed only |
| F314 | Not a result | Numerical evidence | Related work | computed or observed only |
| F315 | Not a result | Numerical evidence | Related work | computed or observed only |
| F316 | Not a result | Numerical evidence | Related work | computed or observed only |
| F317 | Not a result | Numerical evidence | Related work | computed or observed only |
| F318 | Not a result | Numerical evidence | Related work | computed or observed only |
| F319 | Not a result | Numerical evidence | Related work | computed or observed only |
| F320 | Not a result | Numerical evidence | Related work | computed or observed only |
| F321 | Not a result | Numerical evidence | Related work | computed or observed only |
| F322 | Not a result | Numerical evidence | Related work | computed or observed only |
| F323 | Not a result | Numerical evidence | Related work | computed or observed only |
| F324 | Not a result | Numerical evidence | Related work | computed or observed only |
| F325 | Not a result | Numerical evidence | Related work | computed or observed only |
| F326 | Not a result | Numerical evidence | Related work | computed or observed only |
| F327 | Not a result | Numerical evidence | Related work | computed or observed only |
| F328 | Not a result | Numerical evidence | Related work | computed or observed only |
| F329 | Not a result | Numerical evidence | Related work | computed or observed only |
| F330 | Not a result | Numerical evidence | Related work | computed or observed only |
| F331 | Not a result | Numerical evidence | not ours | computed or observed only |
| F332 | Not a result | Numerical evidence | Related work | computed or observed only |
| F333 | Undergraduate | Conjecture | Related work | a conjecture with numerical support |
| F334 | Graduate | Proved on paper | Nothing found | proved on paper, AI-refereed |
| F335 | Undergraduate | Numerical evidence | Related work | computed or observed only |
| F336 | Graduate | Numerical evidence | not ours | computed or observed only |
| F337 | Graduate | Lean, single kernel | Same theorem known | Lean, no sorry, standard axioms; one kernel (no multi-kernel replay recorded) |
| F338 | Graduate | Lean, single kernel | Same theorem known | Lean, no sorry, standard axioms; one kernel (no multi-kernel replay recorded) |
| F339 | Undergraduate | Lean, single kernel | Same theorem known | Lean, no sorry, standard axioms; one kernel (no multi-kernel replay recorded) |
| F340 | Undergraduate | Lean, single kernel | Related work | Lean, no sorry, standard axioms; one kernel (no multi-kernel replay recorded) |
| F341 | Graduate | Proved on paper | Nothing found | proved on paper, AI-refereed |
| F342 | PhD specialist | Lean, single kernel | Nothing found | Lean, no sorry, standard axioms; one kernel (no multi-kernel replay recorded) |
| F343 | Undergraduate | Lean, single kernel | Related work | Lean, no sorry, standard axioms; one kernel (no multi-kernel replay recorded) |
| F344 | Not a result | Numerical evidence | Related work | computed or observed only |
| F345 | Graduate | Proved on paper | Not searched | proved on paper, no AI referee yet |
| F346 | Not a result | Numerical evidence | Related work | computed or observed only |
| F347 | Graduate | Proved on paper | Not searched | proved on paper, no AI referee yet |
| F348 | Graduate | Numerical evidence | Related work | computed or observed only |
| F349 | Not a result | Numerical evidence | Related work | computed or observed only |
| F350 | Not a result | Numerical evidence | Related work | computed or observed only |
| F351 | Not a result | Numerical evidence | Related work | computed or observed only |
| F352 | Not a result | Numerical evidence | Related work | computed or observed only |
| F353 | Undergraduate | Proved on paper | Related work | proved on paper, no AI referee yet |
| F354 | Graduate | Proved on paper | Not searched | proved on paper, no AI referee yet |
| F355 | Undergraduate | Proved on paper | Related work | proved on paper, no AI referee yet |
| F356 | Undergraduate | Numerical evidence | Related work | computed or observed only |
| F357 | Not a result | Numerical evidence | Related work | computed or observed only |
| F358 | Not a result | Numerical evidence | not ours | computed or observed only |
| F359 | Not a result | Numerical evidence | not ours | computed or observed only |
| F360 | Not a result | Numerical evidence | Related work | computed or observed only |
| F361 | Undergraduate | Numerical evidence | Related work | computed or observed only |
| F362 | Undergraduate | Numerical evidence | Related work | computed or observed only |
| F363 | Not a result | Numerical evidence | not ours | computed or observed only |
| F364 | Undergraduate | Proved on paper | Related work | an AI statement referee read the five frozen Lean statements: AI-refereed, not a Lean proof (corrected against lean/*) |
| F365 | Undergraduate | Numerical evidence | Related work | computed or observed only |
| F366 | Undergraduate | Lean, single kernel | Related work | binds He-leg names that are Lean-checked (F337, F338); comparator PASS, one kernel (corrected against lean/*) |
| F367 | Undergraduate | Lean, single kernel | Related work | Lean, no sorry, standard axioms; one kernel (no multi-kernel replay recorded) |
| F368 | Not a result | Idea | Related work | an idea, decision or opinion |
| F369 | Not a result | Numerical evidence | Related work | computed or observed only |
| F370 | Undergraduate | Numerical evidence | Related work | computed or observed only |
