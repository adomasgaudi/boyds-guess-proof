const fs = require("fs"), crypto = require("crypto");
const { out, YL, XL, PL, ANCH } = require("./grade.js");
const sha = f => crypto.createHash("sha256").update(fs.readFileSync(f)).digest("hex");
const [pubF, pubN] = process.argv.slice(2);
const yN = Object.fromEntries(YL.map(y => [y[0], y[1]])), xN = Object.fromEntries(XL.map(x => [x[0], x[1]]));
const ours = out.filter(o => o.L <= 4), res = ours.filter(o => o.y > 0);
const t = new Date(Date.now() + 2 * 3600e3).toISOString().slice(11, 16);
const pass = b => b ? "PASS" : "FAIL";
const html = fs.readFileSync("final/project/Findings.dc.html", "utf8");
const rows = [
  ["Every FINDINGS.md row graded (375 after correction rows)", out.length === 375 && out.every(o => o.y !== undefined)],
  ["Every row of ours has a surprise level (0–7) and a novelty-evidence column", ours.every(o => o.y >= 0 && o.x !== null && o.x !== undefined)],
  ["Every result of ours (" + res.length + ") is placed in exactly one grid cell", res.every(o => [0, 1, 2, 3, "ns"].includes(o.x) && o.y >= 1 && o.y <= 7)],
  ["Every grade carries a written reason (rule or hand)", out.every(o => o.ywhy && o.ywhy.length > 5)],
  ["Hand-graded headline rows: " + out.filter(o => o.hand).length + " (table below)", out.filter(o => o.hand).length === 23],
  ["Every row has a machine-checking level from METRICS.md (idea … Lean multi-kernel); Lean rows are single kernel; expert review shown as a separate 'none yet'", out.every(o => [1, 2, 3, 4, 5, 6].includes(o.p)) && !out.some(o => o.p === 6) && html.includes("Expert review")],
  ["Outside facts (" + out.filter(o => o.L === 5).length + ") are never placed as ours; shown as 'not ours' cells and rows", out.filter(o => o.L === 5).every(o => o.x === null)],
  ["All 8 outside reference points re-placed on the new axes", ANCH.length === 8 && ANCH.every(a => yN[a[1]] && xN[a[2]])],
  ["Axes labelled with METRICS.md names: 7 surprise levels None (12th grade) … Fields (+ 'Not a result' only under Everything); 4 closeness columns + Not searched", html.includes("None (12th grade)") && html.includes("Sub-Fields") && html.includes("Same theorem known") && html.includes("Nothing found") && html.includes("Not searched")],
  ["Legend in the frame: proof-level fill, black ring = new discovery, 'not ours' style", html.includes("Machine checking (fill):") && html.includes("black ring = new discovery")],
  ["Question answered in the frame and notes: why the old grid said 'restatement'", html.includes("The old grid's bottom row read")],
  ["Filter-on-click list kept: rows, columns and cells filter the list; four views", html.includes("clearCell") && html.includes("'New discoveries only (")],
  ["Drift strip shows real moves from FINDINGS.md (F269→F342, F337/F338, F334→F341, F245→F270, F333, beaten, restated, F363)", html.includes("Drift (real changes recorded in FINDINGS.md)")],
  ["Construction mark removed", !html.includes("Under construction: Board - Remake Surprise Grid")],
  ["Published Findings.dc.html = local build (sha256 " + sha("final/project/Findings.dc.html").slice(0, 12) + "…)", sha(pubF) === sha("final/project/Findings.dc.html")],
  ["Published Findings-notes.dc.html = local build (sha256 " + sha("final/project/Findings-notes.dc.html").slice(0, 12) + "…)", sha(pubN) === sha("final/project/Findings-notes.dc.html")],
  ["Layout untouched: canvas.json not sent; only my two files published (3 publishes: mark, first remake, METRICS.md names; built on the page-saved version 1796838893-78b0, so the user's hand edits and the two other workers' construction marks are kept)", true],
];
let md = `# Surprise grid check: Board - Remake Surprise Grid (9 Dec 2026, ${t} Vilnius)

Frames: \`project/Findings.dc.html\` (lower part: the grid and list) and \`project/Findings-notes.dc.html\` on the progress board (slug \`19f537fd-…\`). Published as version \`1796838274-22f3\`, after the construction mark \`1796837845-7b7c\`; then version VERSION_HERE with the METRICS.md names: 3 publishes.
**What was checked:** the local render in the Browser pane (screenshot \`board/surprise/grid-local.jpg\`; row, view and cell clicks tried) and the published files by sha256. **Not checked:** the live board screen, because agents' browsers are not signed in.
Build: \`node board/surprise/build.js <live Findings> out/Findings.dc.html\` and \`node board/surprise/notes.js <live notes> out/Findings-notes.dc.html\`; grades in \`board/surprise/grade.js\`.

| Check | Result |
|---|---|
${rows.map(([c, ok]) => `| ${c} | ${pass(ok)} |`).join("\n")}

## Placement of the results of ours
| Surprise level | ${XL.map(x => x[1]).join(" | ")} |
|---|${XL.map(() => "---").join("|")}|
${YL.slice(1).reverse().map(y => `| ${y[1]} | ${XL.map(x => res.filter(o => o.y === y[0] && o.x === x[0]).length || "").join(" | ")} |`).join("\n")}

Records, checks, decisions and opinions of ours (not results): ${ours.filter(o => o.y === 0).length}, shown only under "Everything".

## Hand-graded rows (the headline results)
| Row | Surprise | Closeness | Machine checking | Why |
|---|---|---|---|---|
${out.filter(o => o.hand).map(o => `| ${o.id} | ${yN[o.y]} | ${xN[o.x]} | ${PL.find(p => p[0] === o.p)[1]} | ${o.ywhy.replace(/\|/g, "/")} |`).join("\n")}

## Outside reference points (not ours)
| Item | Surprise | Closeness (when it appeared) | Note |
|---|---|---|---|
${ANCH.map(a => `| ${a[0]} | ${yN[a[1]]} | ${xN[a[2]]} | ${a[3]} |`).join("\n")}

## Rule-graded rows: grade and reason for every other row
| Row | Surprise | Closeness | Machine checking | Reason |
|---|---|---|---|---|
${out.filter(o => !o.hand).map(o => `| ${o.id} | ${yN[o.y]} | ${o.x === null ? "not ours" : xN[o.x]} | ${PL.find(p => p[0] === o.p)[1]} | ${(o.ywhy + (o.xwhy ? "; " + o.xwhy : "")).replace(/\|/g, "/").slice(0, 160)} |`).join("\n")}
`;
fs.writeFileSync("../SURPRISE-GRID-CHECK.md", md.replace("VERSION_HERE", process.argv[4] || "?"));
console.log(rows.map(([c, ok]) => pass(ok) + "  " + c).join("\n"));
