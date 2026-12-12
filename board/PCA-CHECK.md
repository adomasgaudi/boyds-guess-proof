# Findings PCA map: check (10 Dec 2026, 02:36 Vilnius)

User, looking at the Findings grid: "create a pca analysis map of all of these".

Frames on page 1 "Live project map", directly under the Findings column:
- `project/FindingsPCA.dc.html`: 1200 × 1180 at x 2200, y 3230, interactive (Play for filters).
- `project/FindingsPCA-notes.dc.html`: 440 × 1800 at x 3440, y 3230 (dark notes: features, method, variance, groups, caveats).

Publishes: construction mark `1796862542-ceb8` + layout entry `1796862547-209a`; final frames `1796862965-362d` (over `1796862578-6f75`, which changed only type files); layout `1796862971-8c8a` (canvas.json string edits only: two board entries and order). No other frame touched.

## Numbers
- 384 points = all 376 rows the live Findings frame holds (its `D` array, sha256 `56311834…`, same as live) + its 8 outside examples (`AN`).
- 30 feature columns in 8 groups: surprise, proof level, closeness (+ not-searched flag), ours vs outside, area (source folder), kind, order found (finding number; the date has only two values), text (TF-IDF over 631 words → 8 SVD dimensions). Expert review is constant (0 for every row) and drops out.
- Each column standardised, each group scaled to equal total variance, PCA by Jacobi on the covariance.
- **PC1 23.8%, PC2 15.6%** (together 39.4%). Shuffled baseline (each group permuted independently, 20 runs): best 15.0% / 13.6%. PC1 is clear; PC2 only a little above chance.
- PC1 (across) = proof level r 0.87, surprise r 0.84 vs opinion/observed: "looser ↔ more formal and more surprising". PC2 (up) = finding number r 0.75 vs outside −0.65, external −0.61, liar wording: "earlier, liar logic and literature ↔ later, our Dimitrov-constant work".
- Six k-means groups, named by reading members: Proved: the Dimitrov-constant work 95; Early liar-logic theorems, mostly known 81; Numerics, checks and board records 72; Dead ends and corrections 56; Opinions, plans and verdicts 43; Outside literature and prior art 37.
- All eight headlines (F269 Theorem J, F342 its Lean check, F306 0.3794, F305 Theorem K, F270 two-length Dubinin, F282 convexity, F337 He Lean check, F371 doubled constant) fall in the top-right "Proved" group.

## Check loop (local preview, `node board/local-dev/server.js 8795`, Browser pane at 1200 wide)
| Check | Result |
|---|---|
| Frame renders, no console errors | PASS |
| Default: 207 dots (results of ours), outside hidden | PASS |
| "Our records, checks and opinions" toggle → 300; "Outside facts and examples" → 384 (84 dashed-orange diamonds) | PASS |
| Hover / click shows ID, text, surprise, proof level, closeness, whose, group, source, position (checked on F269, F371, F306, F338) | PASS |
| 8 headline dots ringed and named in the right strip with leader lines | PASS |
| Axis captions in plain words, top-8 loadings bars for PC1 and PC2, variance shares stated in the frame | PASS |
| Fits: content bottom 1085 px of 1180 by default, 1116 px with the longest finding open; no horizontal overflow at 1200 | PASS |
| Notes frame: content 1736 px of 1800 at 440 wide | PASS |
| Live re-read before each publish; only my two files and canvas string edits sent | PASS |
| Live canvas screen looked at | NOT CHECKED (agent browsers are not signed in to claude.ai) |

Local quirk: the stand-in runtime re-renders on hover, so a click only "keeps" a dot if the pointer rested on it first. The real board runtime does not rebuild the dots on hover.

Screenshots: `board/pca/pca-local-default.jpg`, `board/pca/pca-local-all.jpg`.

## Rebuild
```
cd board/pca
node pca.js <live Findings.dc.html> > pca.json
node build.js            # writes out/FindingsPCA.dc.html and out/FindingsPCA-notes.dc.html
```
`out/support.js` is the local stand-in with `<sc-if>` (copied from `board/hyper/test/support-test.js`); never publish it.

# Options added (10 Dec 2026, 02:48 Vilnius)

User: "see exported artifacts that we added here from g＠cool there is a pca example find it", then add its options to the frame.

**Example found and copied from:** the artifact **"Adomas folder PCA"** (slug `26d73157-f132-4413-917d-5623dd7db733`, version `1796829939-3c63`), the only artifact besides the board that `list_artifacts` returns for "pca". Nothing named "g＠cool" exists literally in the repo or the artifact list; this is the PCA example that was brought in. Its controls: X/Y pickers for PC1–PC4 with variance, Colour (themes / link groups), Areas (themes / folders / none), Scope (a separate PCA of one subgroup), Zoom (+ / − / upright / reset / full screen), drag-to-move, Curvature slider (hyperbolic plane), Link radius slider with a group-count sparkline, legend chips that hide a class, closest-neighbour dashed line, search, loadings cards.

**What the frame now has** (`project/FindingsPCA.dc.html`, built by `board/pca/build2.js` after `build.js`; frame grown 1180 → 1480 px tall in `canvas.json`, title updated):
- FEATURES: 8 toggles (surprise, proof level, closeness, ours vs outside, source folder, kind, order found, finding text); the PCA is recomputed in the page (Jacobi on the covariance) on every change.
- PCA ON: each group equal / each column equal; fit on all 384 rows / fit on the dots shown (the example's "Scope").
- SHOW: records and outside toggles as before; SEARCH box (fades non-matches, rings matches, up to 6 clickable IDs).
- AXES: X and Y from PC1–PC4, with each one's share.
- COLOUR: proof level, surprise, closeness, group, kind, source folder, ours/outside, order found, link groups. Legend chips hide/show a class.
- SIZE: same / surprise / proof level / closeness / text length. AREAS: none / groups / colour classes (soft hulls). LABELS: headlines / group names / both / none.
- VIEW: + / − zoom, centre on selected, reset view, drag to move; Loadings arrows (biplot, top 7); Curvature 0–4 (a tanh lens: centre large, rest pushed to a rim, grid curves); Link radius 0–0.30 with links, group count and sparkline.
- Right column: finding panel (+ all four PC scores and the closest finding in the chosen features, clickable), scree of PC1–PC8 with a shuffled-baseline tick (8 group-wise shuffles), top-5 loadings for the chosen X and Y.
- Axis captions: the hand-written ones for the default map, else named from the strongest loadings.

`pca.js` now also writes `cols` (the 30 standardised feature columns) into `pca.json`; scores and shares are unchanged (old file kept as `pca.v1.json`).

## Check loop (local preview `node board/local-dev/server.js 8795`, Browser pane 1200 wide)
| Check | Result |
|---|---|
| In-page PCA = build-time PCA (PC1 23.8%, PC2 15.6%; first scores equal to 3 dp) | PASS |
| Feature toggles: proof level + surprise off → PC1 21.4% / PC2 20.4%, captions and loadings re-named | PASS |
| Under two columns on → message instead of a map | PASS |
| Each column equal → PC1 12.8%; fit on shown dots → PC1 23.6% (207 dots) / 26.3% (291 with outside) | PASS |
| Axes PC3 × PC4, captions and loadings follow | PASS |
| Colour group + Areas groups (4 hulls), colour classes (3 hulls); legend chip hides "Proved on paper" (207 → 63 dots) | PASS |
| Curvature 2.5, link radius 0.06 → 66 groups, link-group colours, sparkline | PASS |
| Click F269 → panel, closest F282 with dashed line; Loadings arrows | PASS |
| Search "liar" → 39 matches; drag moves the view; + zooms ×1.5; Reset all options | PASS |
| Fits: content to 1347 px by default, 1437 px worst case (longest finding, everything shown, long legend) of 1480; no horizontal overflow | PASS |
| Live re-read before each publish; only `project/FindingsPCA.dc.html` and one `canvas.json` string edit sent; live sha `aaebb526…` = local | PASS |
| Live canvas screen looked at | NOT CHECKED (agent browsers are not signed in to claude.ai) |

Publishes: construction tag `1796863198-527d`; frame `1796863675-c14e`; canvas entry (h 1480, title) `1796863679-8910`.
Known limits: some headline labels are skipped when they would overlap (F337 in the default view); the stand-in runtime re-renders the whole frame, so the glide animation only shows on the real board.

# Areas added (10 Dec 2026, 12:25 Vilnius)

User, looking at the PCA map: "add areas here".

**What the frame now has** (`project/FindingsPCA.dc.html`, built by `board/pca/build2.js`; frame 1480 → 1540 px, notes 1840 → 1950 px in `canvas.json`, title mentions the areas):
- Areas **on by default**, one soft region per k-means group, each labelled on the map (label = dark text with a 3 px bar in the region's colour, placed before headline labels so it is not crowded out).
- AREAS switch: None / Groups / **Maths field** / By colour (the old "colour classes").
- **Maths field** tag per finding, from keyword rules on its text plus its source file (`board/pca/fields.js`, `node fields.js [field]` prints counts and members). All 401: logic (Gödel and truth theories) 168, potential theory (capacity, hedgehogs, Dubinin) 55, formal verification (Lean) 50, number theory (Schinzel–Zassenhaus, Mahler, Boyd) 46, dynamics (Mandelbrot and maps) 37, project, tools and literature process 32, numerics and computer checks 13. Heuristic, spot-checked by reading ~60 rows, not audited. Also a "Maths field" COLOUR option and a "Field" row in the finding panel.
- Region = convex hull of the dots of a class shown now, keeping the 85% nearest the class median (75% for fields, which overlap more), padded 14 px, corners smoothed (quadratic through hull midpoints), fill opacity 0.11 + 1.25 px stroke at 0.55, so dots stay readable. Fewer than 3 shown dots → no region.
- Area legend row: **Hide areas / Show areas** toggle (restores the last mode), title (AREAS = GROUPS / MATHS FIELD), one chip per class with count; clicking a chip hides that region only.
- Colours: dataviz reference categorical slots 1–7 (`#257de0 #f47230 #00b894 #f2a600 #ee7fac #008a17 #6a4ce2`), validator PASS on lightness, chroma, CVD (worst 11.8) and normal vision; contrast WARN for 4 light hues, covered by the direct labels and legend text. The same slots now colour dots by Group and by Maths field.

## Check loop (local preview `node board/local-dev/server.js 8795`, Browser pane 1200 wide)
| Check | Result |
|---|---|
| Default: 4 group regions (results only), labelled; with records + outside on: 6 regions, all 6 labelled | PASS |
| Maths field: 6 regions (project field has 1 dot shown → none), all labelled after adding edge fallbacks | PASS |
| Hide areas → 0 regions, "AREAS OFF"; Show areas → back to last mode; None / Groups / By colour (3 hulls) | PASS |
| Legend chip "Logic" hides that region only (6 → 5) and back | PASS |
| Feature toggle (proof level off → PC1 19.2%), regions follow the new map | PASS |
| Click F269 → panel shows Group + Field (Potential theory) | PASS |
| Fits: content to 1472 px worst case (all dots, field colour + field areas, F338 pinned) of 1540; no horizontal overflow | PASS |
| Notes: content 1922 px + 24 padding of 1950 at 440 wide; ends at y 5650, above Rules (y 5660) | PASS |
| Console: only the stand-in's pre-render `{{…}}` attribute errors, as before | PASS |
| Live re-read before each publish; sent only the two PCA files and two `canvas.json` string edits | PASS |
| Live canvas screen looked at | NOT CHECKED (agent browsers are not signed in to claude.ai) |

Publishes: tag `1796897829-3dad`; frames `1796898261-8008` (tag removed); canvas `1796898266-d190`. Screenshots: `board/pca/pca-local-areas-groups.jpg`, `board/pca/pca-local-areas-field.jpg`. Pre-change generator kept as `board/pca/build2.pre-areas.js`.
Known limits: field regions overlap a lot (the axes sort by proof level and date, not topic); a label is dropped if all 17 candidate spots collide.
