# Page 2 frames ("Research: AI and math today"): how they are built

Last run 2026-12-08 ~18:40 Vilnius, published as version 1796747667-1967.

- Generators (static markup, no sc-for, so a frame can be measured locally): `resalpoge.js`, `resmathpoc.js`, `restools.js`, `knowlit.js`, `knowcrit.js`, `knowmath.js`, shared helpers in `lib.js`.
  Run: `node <gen>.js <HH:MM Vilnius> <frame height> > out/<File>.dc.html`, then publish `out/*` as `project/<File>.dc.html` (patch mode).
- Inputs: `MATH-FACTS.md` and `LIT-TOOLS-FACTS.md` (fact sheets compiled 18:35 from the project files), `math-rows.json` (the 48 core results parsed from the 17:33 Math record frame), `urls.json`.
- Measure: open `out/<file>` in the built-in browser, set body width 1200, read `[data-root]` scrollHeight with min-height 0. Local runs ~5–10% taller than the live canvas.
- Heights requested in `board/LAYOUT-REQUESTS.md` (ResAlpoge 1760, KnowLit 1870, KnowMath 5780, and moves below them). Until applied, those three are cut at the bottom.
- Not checked on the live canvas: Claude in Chrome showed only a grey canvas for ~2 min after load (18:36–18:40). Checked locally only.
- Gaps the fact sheets found (not fixed here, not my files): `explore/SN-ATTEMPT.md` does not exist yet; `DIMITROV-CONSTANT-CHECK.md` has unfilled placeholders; `lean/RUNLOG.md` --paranoid row still `__PARANOID__`; `LehmerParadox.lean` not imported by the Lean root; MANDELBROT-LIAR §6 says ProductLiar is not imported (stale).
