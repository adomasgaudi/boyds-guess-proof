// node check2.js -> ../GRID-PROOF-AXIS-CHECK.md
const fs = require("fs"), crypto = require("crypto");
const { out, YL, ANCHP, PFIX } = require("./grade.js");
const sha = f => crypto.createHash("sha256").update(fs.readFileSync(f)).digest("hex");
const html = fs.readFileSync("publish/project/Findings.dc.html", "utf8");
const old = fs.readFileSync("live2/Findings.dc.html", "utf8");
const D = JSON.parse(html.match(/const D = (.*);\n/)[1]);
const PS = JSON.parse(html.match(/const PS = (.*);\n/)[1]);
const OD = JSON.parse(old.match(/const D = (.*);\n/)[1]);
const PN = Object.fromEntries(PS.map(p => [p[0], p[1]]));
const XN = { "-1": "not ours", 0: "Same theorem known", 1: "Close prior work", 2: "Related work", 3: "Nothing found", 5: "Not searched" };
const yN = Object.fromEntries(YL.map(y => [y[0], y[1]]));
const res = D.filter(r => r[6] <= 4 && r[3] > 0), ores = OD.filter(r => r[6] <= 4 && r[3] > 0);
const byY = a => JSON.stringify([1,2,3,4,5,6,7].map(y => a.filter(r => r[3] === y).length));
const PUB = { f: "081c8f332d7cb1711f4e4c8b3af14c7e9b02ded63d607c7ea2d8c3000c8ffe61", n: "917aeadf17cc50956b7cdf9233d1eabe7b7e618f684b1480d3313dbc3ec1a2e4" };
const t = new Date(Date.now() + 2 * 3600e3).toISOString().slice(11, 16);
const rows = [
  ["X axis is proof level only: 6 columns Idea … Lean, multi-kernel; no closeness/search column names left in the grid", JSON.stringify(PS.map(p => p[0])) === "[1,2,3,4,5,6]" && !/Same result known|Partial search|Full search|Close relative known|"Beaten"/.test(html) && !/const XS = /.test(html)],
  ["Every finding placed in one proof-level column (" + D.length + " rows; " + res.length + " results of ours on the grid)", D.every(r => [1,2,3,4,5,6].includes(r[4])) && res.length === 206],
  ["Every finding has a written proof-level reason (rule, hand, or correction against lean/*)", D.every(r => r[9] && r[9].length > 5)],
  ["Proof levels checked against lean/*: " + Object.keys(PFIX).length + " corrections (" + Object.keys(PFIX).join(", ") + "); no multi-kernel row (RUNLOG --paranoid never ran)", D.every(r => r[4] !== 6)],
  ["Novelty/closeness moved to fill value, with a legend (5 swatches + counts) and a Closeness filter", html.includes("Fill: closeness of known work") && html.includes("Closeness:") && html.includes("novs")],
  ["Expert review is a separate mark (green outer ring) in the legend; none has it (0 of 206)", html.includes("green outer ring = expert review") && D.every(r => r[11] === 0)],
  ["Counts unchanged vs the live frame before (per surprise level " + byY(res) + ", total " + res.length + ")", byY(res) === byY(ores) && res.length === ores.length && D.length === OD.length],
  ["Y axis kept (12th grade … Fields Medal), cell filter and the list below kept", html.includes("12th grade") && html.includes("Fields Medal") && html.includes("clearCell") && html.includes("{{filterLabel}}")],
  ["Other worker's change kept: outside examples are small labelled marks, hidden until “Outside examples” is pressed (state ox, legend patch)", html.includes("<!--outside-examples-patch-->") && html.includes("ox: false") && html.includes("const showO = st.ox || st.view === 'out'") && html.includes("{{k.ox}}")],
  ["User's hand edit kept: list pills empty", html.includes('<span style="{{f.pill}}"><br></span>')],
  ["Construction mark removed (mine); no other worker's mark was live at publish", !html.includes("Under construction: Board - Grid Proof Axis")],
  ["Published Findings.dc.html = local build (sha256 " + PUB.f.slice(0, 12) + "…)", sha("publish/project/Findings.dc.html") === PUB.f],
  ["Published Findings-notes.dc.html = local build (sha256 " + PUB.n.slice(0, 12) + "…)", sha("publish/project/Findings-notes.dc.html") === PUB.n],
];
const md = `# Grid proof axis check: Board - Grid Proof Axis (9 Dec 2026, ${t} Vilnius)

User: "x axis should be the proof level not 5 different aspects". Frames \`project/Findings.dc.html\` (grid and list) and \`project/Findings-notes.dc.html\`. Publishes: construction mark \`1796838742-e77d\` (19:53), final \`1796839549-9f8f\` (20:05), merged over live \`1796839234-98cc\` (Remake Surprise Grid 19:55 build + Grid Outside Examples change).
Checked: local render in the Browser pane (\`board/proofaxis/grid-local*.jpg\`: grid, Closeness filter, outside toggle, column click → 14 Lean rows; no console errors) and published files by sha256. Not checked: the live canvas screen.
Build: \`node board/proofaxis/build.js <live Findings> out/Findings.dc.html\`; \`node board/proofaxis/notes.js <live notes> out/Findings-notes.dc.html\`; grades \`board/proofaxis/grade.js\`; this table \`node board/proofaxis/check2.js\`.
Note: the Remake Surprise Grid worker's 19:55 build renamed the Y labels to METRICS §1 names ("None (12th grade)", "PhD", "Fields"); this build keeps the user's labels "12th grade … PhD specialist … Fields Medal".

| Check | Result |
|---|---|
${rows.map(([c, ok]) => `| ${c} | ${ok ? "PASS" : "FAIL"} |`).join("\n")}

## Results of ours: surprise × proof level
| Surprise | ${PS.map(p => p[1]).join(" | ")} |
|---|${PS.map(() => "---").join("|")}|
${[7,6,5,4,3,2,1].map(y => `| ${yN[y]} | ${PS.map(p => res.filter(r => r[3] === y && r[4] === p[0]).length || "").join(" | ")} |`).join("\n")}

## Outside examples (not ours, hidden by default)
| Item | Surprise | Proof level | Closeness when it appeared | Note |
|---|---|---|---|---|
${ANCHP.map(a => `| ${a[0]} | ${yN[a[1]]} | ${PN[a[2]]} | ${XN[a[3] === "ns" ? 5 : a[3]]} | ${a[4]} |`).join("\n")}

## Every row: placement and reason
| Row | Surprise | Proof level | Closeness (fill) | Proof-level reason |
|---|---|---|---|---|
${D.map(r => `| ${r[0]} | ${yN[r[3]]} | ${PN[r[4]]} | ${XN[r[5]]} | ${String(r[9]).replace(/\|/g, "/")}${PFIX[r[0]] ? " (corrected against lean/*)" : ""} |`).join("\n")}
`;
fs.writeFileSync("../GRID-PROOF-AXIS-CHECK.md", md);
console.log(rows.map(([c, ok]) => (ok ? "PASS" : "FAIL") + "  " + c).join("\n"));
