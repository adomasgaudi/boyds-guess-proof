// node verify-findings.js <Findings.dc.html (local build or live copy)>  -> PASS/FAIL lines (findings audit, 2026-12-08)
const fs = require("fs"), path = require("path");
const ROOT = path.resolve(__dirname, "../..");
const html = fs.readFileSync(process.argv[2], "utf8");
const D = JSON.parse(html.match(/const D = (\[.*?\]);\n/s)[1].replace(/\\u0027/g, "'"));
const by = Object.fromEntries(D.map(r => [r[0], r]));
let bad = 0;
const ok = (c, msg) => { console.log((c ? "PASS " : "FAIL ") + msg); if (!c) bad++; };
// 1. F227 is an outside fact, not ours
ok(by.F227 && by.F227[5] === 2, "F227 shown as outside fact (class " + (by.F227 && by.F227[5]) + ")");
// 2. every row that a correction tagged external is outside; every row of FINDINGS.md is present
const md = fs.readFileSync(path.join(ROOT, "FINDINGS.md"), "utf8");
const nRows = (md.match(/^\| F\d{3} /gm) || []).length;
ok(D.length === nRows, `all ${nRows} rows present (frame has ${D.length})`);
for (const m of md.matchAll(/Audit sets (F\d{3}′?): kind `([^`]+)`, S(\d) I(\d)/g)) {
  const r = by[m[1]]; const want = /external/.test(m[2]) ? 2 : /restatement/.test(m[2]) ? 1 : 0;
  ok(r && r[5] === want && r[3] === +m[3] && r[4] === +m[4], `${m[1]} shows corrected kind/rating (${m[2].slice(0, 30)}, S${m[3]} I${m[4]})`);
}
// 3. no outside fact styled as ours: ours rows whose text reads like a fact about other people's work must be a correction row or mixed with our own work
const OUT_RX = /lean-eval|AnnalsChallenge|Zenodo|preprint|Mathlib (already|has)|public (Lean|GRH|Dimitrov)|ChatAndBuild|accepted (Lean )?(proofs|entries|solutions)/i;
const sus = D.filter(r => r[5] < 2 && OUT_RX.test(r[1]) && !/^(Audit|Corrects|Re-rates|Flags)/.test(r[1]));
console.log("INFO ours rows mentioning outside work (each read by hand in FINDINGS-AUDIT.md):", sus.map(r => r[0]).join(", "));
const REVIEWED = fs.readFileSync(path.join(__dirname, "FINDINGS-REVIEW.md"), "utf8") + (fs.existsSync(path.join(ROOT, "board/FINDINGS-AUDIT.md")) ? fs.readFileSync(path.join(ROOT, "board/FINDINGS-AUDIT.md"), "utf8") : "");
for (const r of sus) ok(new RegExp("\\b" + r[0] + "\\b").test(REVIEWED), `${r[0]} (ours, mentions outside work) is accounted for in FINDINGS-AUDIT.md`);
// 4. top view: present, at most 5, each ours and not superseded, each backed by existing files
const topIds = [...html.matchAll(/<span style="[^"]*font-size: 12px; line-height: 16px; color: #4b4b4f">(F\d{3}′?)<\/span><span style="[^"]*">S(\d) I(\d)<\/span>/g)].map(m => [m[1], +m[2], +m[3]]);
ok(/New discoveries of ours/.test(html) && topIds.length >= 1 && topIds.length <= 5, "top view present with " + topIds.length + " rows: " + topIds.map(t => t[0]).join(", "));
const ST = JSON.parse(fs.readFileSync(path.join(__dirname, "../gen3/status.json"), "utf8"));
for (const [id, s, i] of topIds) {
  const r = by[id];
  ok(r && r[5] === 0 && !r[6], `${id} is ours and not superseded`);
  ok(r && r[3] === s && r[4] === i, `${id} top-view rating S${s} I${i} matches its row`);
  const files = [r[2], ...["proof", "check", "novelty"].map(k => ST[id][k][2])].join("; ").match(/[\w./-]+\.(md|js|tex|log|json)/g) || [];
  const missing = files.filter(f => !fs.existsSync(path.join(ROOT, f)));
  ok(files.length > 0 && !missing.length, `${id} backed by files (${[...new Set(files)].length} found${missing.length ? ", missing " + missing.join(" ") : ""})`);
  // survives prior art: the row must not be named as superseded / known in the prior-art files
  const pa = ["explore/PREPRINTS-CHECK.md", "explore/PRIOR-ART-1.md", "explore/PRIOR-ART-2.md", "explore/PRIOR-ART-3.md", "explore/REFEREE-SN.md"].map(f => fs.readFileSync(path.join(ROOT, f), "utf8")).join("\n");
  const killed = new RegExp(id + "[^\\n]{0,80}(superseded|already known|not new)", "i").test(pa);
  ok(!killed, `${id} not named as superseded or known in the prior-art files`);
}
// 4b. labels (user, 20:05: "update labels so i can clearly see whats new novel discoveries that we've made")
const LBL = ["NEW · OUR DISCOVERY", "OURS · NOVELTY NOT YET CHECKED", "OURS · BEATEN BY NEWER WORK", "OURS · ROUTINE", "OURS · RESTATES KNOWN WORK", "NOT OURS · OUTSIDE FACT"];
ok(D.every(r => Number.isInteger(r[7]) && r[7] >= 0 && r[7] <= 5), "every row carries one of the six labels");
ok(LBL.every(l => html.includes(l)), "all six label texts appear in the frame");
ok(/this\.state = \{ s: null, i: null, view: 'novel' \}/.test(html), "frame opens on the new-discoveries view");
ok(by.F227[7] === 5 && by.F271[7] === 2 && by.F273[7] === 2, "F227 labelled outside fact; F271 and F273 labelled beaten");
ok(D.every(r => (r[5] === 2) === (r[7] === 5)), "outside facts, and only they, carry the outside label");
const nov = D.filter(r => r[7] === 0);
ok(nov.length > 0 && nov.every(r => ST[r[0]] && ST[r[0]].novelty[1] && r[5] === 0 && !r[6]), "every NEW row is ours, not beaten, and has a recorded novelty search (" + nov.map(r => r[0]).join(", ") + ")");
for (const r of nov) {
  const e = ST[r[0]];
  const files = [r[2], e.proof[2], e.check[2], e.novelty[2]].join("; ").match(/[\w./-]+\.(md|js|tex|log|json|lean)/g) || [];
  const missing = files.filter(f => !fs.existsSync(path.join(ROOT, f)));
  ok(files.length && !missing.length, `NEW ${r[0]} backed by existing files${missing.length ? " (missing " + missing.join(" ") + ")" : ""}`);
}
const unlabelled = D.filter(r => r[5] === 0 && !r[6] && r[3] + r[4] >= 1 && /proved|lean/.test(r[2].split(" · ").slice(0, 2).join(" ")) && !/negative|opinion/.test(r[2].split(" · ").slice(0, 2).join(" ")) && !ST[r[0]]);
ok(!unlabelled.length, "every proved result of ours with W ≥ 1 is judged new or novelty-unchecked in status.json" + (unlabelled.length ? ": missing " + unlabelled.map(r => r[0]).join(", ") : ""));
ok(topIds.every(t => by[t[0]][7] === 0), "the top box shows NEW rows only");
// 5. ranking: top view sorted by S + I
ok(topIds.every((t, k) => k === 0 || topIds[k - 1][1] + topIds[k - 1][2] >= t[1] + t[2]), "top view ranked by S + I");
// 6. no ours row outranks the top view without being in status.json (a candidate missed)
const minW = Math.min(...topIds.map(t => t[1] + t[2]));
const missed = D.filter(r => r[5] === 0 && !r[6] && r[3] + r[4] > minW && !ST[r[0]]);
ok(!missed.length, "no ours row above the top view's lowest W is missing from it" + (missed.length ? ": " + missed.map(r => r[0]).join(", ") : ""));
console.log(bad ? `${bad} FAIL` : "ALL PASS");
process.exit(bad ? 1 : 0);
