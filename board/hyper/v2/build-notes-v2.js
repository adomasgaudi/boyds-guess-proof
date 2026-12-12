// Builds the dark notes frame for V2: out/HyperTopicsV2-notes.dc.html. Usage: node build-notes-v2.js  (after build-v2.js)
const fs = require("fs"), path = require("path");
const S = require("./stats-v2.json"), DATA = require("./hyper-topics-v2.json");
const vil = (o) => new Intl.DateTimeFormat("en-GB", Object.assign({ timeZone: "Europe/Vilnius" }, o)).format(new Date());
const NOW = vil({ hour: "2-digit", minute: "2-digit" }), TODAY = vil({ day: "numeric", month: "short" });
const pct = (x, d = 0) => (100 * x).toFixed(d) + "%";
const esc = (s) => String(s).replace(/&/g, "&amp;").replace(/</g, "&lt;").replace(/>/g, "&gt;");
const H = (t) => `<div style="font-size: 11px; line-height: 14px; font-weight: 600; letter-spacing: 0.08em; text-transform: uppercase; font-family: 'Geist Mono', monospace; color: #b5b5ba">${t}</div>`;
const P = (t) => `<div class="n" style="font-size: 13px; line-height: 19px; color: #b5b5ba">${t}</div>`;
const sec = (h, ...ps) => `<div style="display: flex; flex-direction: column; gap: 8px">${H(h)}${ps.map((p) => (p.startsWith("<table") ? p : P(p))).join("")}</div>`;
const td = "padding: 3px 6px 3px 0; border-bottom: 1px solid #26262a; vertical-align: top";
const table = (head, rows) => `<table style="border-collapse: collapse; font-size: 12px; line-height: 17px; color: #b5b5ba; width: 100%"><tr style="color: #7f7f86">${head.map((h) => `<td style="${td}">${h}</td>`).join("")}</tr>${rows.map((r) => `<tr>${r.map((c) => `<td style="${td}">${c}</td>`).join("")}</tr>`).join("")}</table>`;
const rows = DATA.rows, G = DATA.groups, AX = DATA.axes;
// group means per axis, and two example prompts per group (nearest the group's centre in 5-D)
const mean = (idx, a) => idx.reduce((s, r) => s + r.y[a], 0) / idx.length;
const gmem = G.map((g, c) => rows.filter((r) => r.cluster === c));
const gm = gmem.map((m) => [0, 1, 2, 3, 4].map((a) => mean(m, a)));
const ex = gmem.map((m, c) => m.slice().sort((p, q) => p.y.reduce((s, x, a) => s + (x - gm[c][a]) ** 2, 0) - q.y.reduce((s, x, a) => s + (x - gm[c][a]) ** 2, 0)).slice(0, 2).map((r) => `“${esc(r.text.length > 70 ? r.text.slice(0, 67).replace(/\s+\S*$/, "") + " …" : r.text)}”`));
const sw = (c) => `<span style="display: inline-block; width: 9px; height: 9px; border-radius: 2px; background: ${c}; margin-right: 6px"></span>`;
const groupTable = table(["group", "n", "two prompts nearest its centre"], G.map((g, c) => [sw(g.color) + "<b>" + esc(g.name) + "</b>" + (g.subs.length ? "<br>" + g.subs.map((s) => "↳ <i>" + esc(s.name) + "</i> " + s.count).join("<br>") : ""), g.count, ex[c].join("<br>")]));
const axisTable = table(["axis", "share of all variation", "groups explain", "+ end (highest group means)", "− end"], AX.map((a, k) => {
  const ord = G.map((g, c) => [g.name, gm[c][k]]).sort((x, y) => y[1] - x[1]);
  const f = (l) => l.map(([n, v]) => esc(n) + " " + (v >= 0 ? "+" : "−") + Math.abs(v).toFixed(2)).join(", ");
  return [`<b>${k + 1}</b> ${esc(a.short)}`, pct(a.share, 1), pct(a.eta), "<b>" + esc(a.plus) + "</b><br>" + f(ord.slice(0, 2)), "<b>" + esc(a.minus) + "</b><br>" + f(ord.slice(-2).reverse())]; }));
// topics against groups
const TN = { godel: "Gödel mathematics", hunt: "Hunt for a result", board: "Progress board", show: "Decks, post, paper", team: "Running the team" };
const cross = Object.keys(TN).map((t) => { const m = rows.filter((r) => r.topic === t); const by = G.map((g, c) => [g.name, m.filter((r) => r.cluster === c).length]).filter((x) => x[1] > 0).sort((a, b) => b[1] - a[1]); return "“" + TN[t] + "” (" + m.length + "): " + by.slice(0, 3).map(([n, k]) => esc(n.toLowerCase()) + " " + k).join(", ") + (by.length > 3 ? ", …" : ""); }).join("; ");
const cmp = [
  ["Word counts (TF-IDF, version 1's method), 5 principal components", "12%", "0.48", "0.33", "6 groups, but 100 of " + S.n + " in one: prompts that share no words pile up in the middle"],
  ["Word counts + word pairs, no titles, 5 components", "11%", "0.49", "0.13", "3 groups, 134 in one"],
  ["Sentence embeddings of the prompt text alone, 5 components", "23%", "0.25", "0.01", "6 groups, 60 in one: short prompts carry no subject"],
  ["<b>Sentence embeddings of “title. text”, 5 components (chosen)</b>", "<b>26.5%</b>", "0.31", "0.04", "<b>9 groups, 41 to 7 prompts; stable: the same groups come back on 90% subsets (median agreement 0.75) and with the 8 newest prompts left out (0.87)</b>"],
  ["Same embeddings, 10 or 20 components, then 5 discriminant axes fitted to seed groups", "40% / 57% before the axes", "0.34 / 0.49", "0.07 / 0.16", "sharper pictures but unstable: leaving out the 8 newest prompts changes the number of groups (5 → 7 and 10 → 7); subsets median agreement 0.62"],
];
const cmpTable = table(["representation", "variation kept", "silhouette, 5-D", "silhouette, mean of the ten 2-D views", "what the groups look like"], cmp);
const silRow = (arr) => arr.map(([k, s]) => (k === S.clK ? `<b>${k}: ${s.toFixed(3)}</b>` : `${k}: ${s.toFixed(3)}`)).join(" · ");
const bestPair = S.pairSil.slice().sort((a, b) => b.sil - a.sil)[0], worstPair = S.pairSil.slice().sort((a, b) => a.sil - b.sil)[0];

const html = `<!doctype html>
<html lang="en">
<head>
<meta charset="utf-8">
<title>Notes · Prompts on a hyperbolic disk, V2</title>
<script src="./support.js"></script>
</head>
<body>
<x-dc>
<helmet>
<link rel="stylesheet" href="https://fonts.googleapis.com/css2?family=Geist:wght@400;500;600;700&amp;family=Geist+Mono:wght@400;500;600&amp;display=swap">
<style>
body{margin:0}
.n p{margin:0}
.n a{color:#60a5fa}
.n *{max-width:100%}
/* notes style dark-1 */
.nx, .nx *{scrollbar-color:#3a3a40 #0f0f10}
.nx a{color:#60a5fa}
.nx b, .nx strong{color:#f2f2f2}
.nx code, .nx .mono{color:#f2f2f2; font-family: 'Geist Mono', monospace}
</style>
</helmet>
<div data-ds="lima-mc-1" data-notes-style="dark-1" class="nx" style="width: 100%; height: 1840px; overflow-y: auto; box-sizing: border-box; padding: 24px 28px; background: #0f0f10; font-family: Geist, 'Helvetica Neue', system-ui, sans-serif; color: #b5b5ba; display: flex; flex-direction: column; gap: 18px; background-image: repeating-linear-gradient(135deg, #3a3a40 0 2px, transparent 2px 9px); background-size: 100% 16px; background-repeat: no-repeat; padding-top: 40px; box-shadow: inset 0 0 0 1px #26262a">
<div style="display: flex; flex-direction: column; gap: 4px; border-bottom: 1px solid #26262a; padding-bottom: 10px">
<div style="font-family: 'Geist Mono', monospace; font-size: 12px; line-height: 16px; font-weight: 500; letter-spacing: 0.08em; text-transform: uppercase; color: #b5b5ba">◀ Notes for the frame on the left</div>
<div style="font-size: 16px; line-height: 22px; font-weight: 600; color: #f2f2f2">Your prompts on a hyperbolic disk, version 2</div>
<div style="font-size: 11px; line-height: 15px; color: #b5b5ba">Written ${NOW} Vilnius time, ${TODAY} 2026, by the "Board - Hyperbolic Topics V2" session, from all ${S.n} prompts in the orchestrator log (${S.first} to ${S.last}). Check: <span class="mono">board/HYPERBOLIC-V2-CHECK.md</span>. Version 1 stays as it was, next to this one.</div>
</div>
${sec("What it shows",
  `Every prompt you typed to the orchestrator, one mark each, placed so that prompts about the same thing sit together. The coloured areas are the <b>${S.clK} groups</b> found in five dimensions; their names were written after reading every prompt in each. Three groups split into sub-groups (dashed outlines, names in italics). Colour can switch to the five topics of version 1.`,
  `Your request, verbatim: “the point of pca is to see the groupings. so * allow panning * add clear group areas * 5dimentions allow to switch via x and y axis not combinatorics and also they should be usefull dimentions that clarly show interesting groupings just because we have the final 5 cats doesn't mean there aren't more - add more categories and groupings that the 5 dimentions would reveal * add hyperbolic strength 3 levels - this one is pretty strong”. Then: “don't show text by default only groupings and on hover show text of each one” and “add tutorials too”.`)}
${sec("How to use it (Play mode)",
  `<b>X axis, Y axis</b>: any of the five axes for across and for up, 25 choices; the same axis on both draws the prompts on the diagonal. <b>Strength</b>: Mild (default), Medium, Strong. Every change glides over 1.8 seconds.`,
  `<b>Drag</b> the disk to slide around it: a true hyperbolic move, the point you hold stays under the pointer and everything else follows along the curved geometry. <b>Wheel</b> or <b>+ −</b> zooms (1× to 8×); the wheel zooms at the pointer. <b>Reset view</b> glides back.`,
  `<b>Point</b> at a mark to read the prompt (label, time, group, topic, text, sessions started). <b>Click</b> keeps it, with a link to what came of it. <b>Click a group</b> in the list to glide to it and fade the others; click again to clear. <b>? Tutorial</b> shows one popup per control.`)}
${sec("How the five axes and the groups were made",
  `1. <b>Meaning, not words.</b> Each prompt, with its short title in front (“Board - Too long. this one is clearly too long …”), was turned into a 384-number sentence embedding by the open model all-MiniLM-L6-v2, run on this PC (nothing uploaded). Titles are the hand labels of version 1, plus 17 new ones written the same way for the prompts typed since.`,
  `2. <b>Five axes</b> = the five main directions (principal components) of those embeddings. Together they carry <b>${pct(S.share5, 1)}</b> of the variation (version 1's five carried 12%); one by one: ${S.shares.map((x) => pct(x, 1)).join(", ")}.`,
  `3. <b>Groups</b>: Ward clustering in those five axes; the number of groups is the one with the best mean silhouette for 3 to 15: ${silRow(S.clSil)} → <b>${S.clK}</b>.`,
  `4. <b>Sub-groups</b>: inside every group of at least 12 prompts, Ward split into 2 to 4 parts of at least 3 prompts each; the best split is kept only if its silhouette inside the group is at least 0.30. Kept: ${S.subInfo.filter((x) => x.kept).length} (silhouettes ${S.subInfo.filter((x) => x.kept).map((x) => x.sil.toFixed(2)).join(", ")}); rejected: ${S.subInfo.filter((x) => !x.kept).map((x) => (x.sil == null ? "no split with parts of 3" : x.sil.toFixed(2))).join(", ")}.`)}
${sec("Why this one: candidates compared",
  cmpTable,
  `Silhouette: +1 = every prompt much nearer its own group than the next, 0 = on the border, negative = nearer another group. A high silhouette alone misleads (first row: one huge middle group). Chosen: the representation with usable group sizes whose groups do not change when a few prompts are added or removed; agreement is the adjusted Rand index (1 = same groups, 0 = chance). The discriminant axes draw cleaner pictures, but their groups moved when 8 prompts were added while this file was being made, so they were rejected. Rotating the components (varimax) helped no candidate. All rows: <span class="mono">board/hyper/v2/compare.out</span>, <span class="mono">stability.out</span>.`)}
${sec("The five axes",
  axisTable,
  `“Groups explain” = share of the axis's spread accounted for by which group a prompt is in (η²); version 1's axes were not built to separate anything and carried under 3% each. Best 2-D view for the groups: axes ${bestPair.a + 1} × ${bestPair.b + 1} (silhouette ${bestPair.sil.toFixed(2)}); weakest: ${worstPair.a + 1} × ${worstPair.b + 1} (${worstPair.sil.toFixed(2)}).`)}
${sec("The groups",
  groupTable,
  `The five topics of version 1 split across the groups: ${cross}. Groups the data shows on its own, beyond the five topics: <b>short nudges and replies</b> (how you want to be answered, “try again”, “not clear”), <b>agent views and update-all</b>, <b>go-aheads</b>, <b>plans and big asks</b>, and <b>slide decks</b> apart from the rest of the presentation work.`)}
${sec("The hyperbolic disk and the three strengths",
  `A Poincaré disk (curvature −1). A prompt at w = (axis x, axis y) is drawn at <span class="mono">z = tanh(s·|w| / 2) · w / |w|</span>, so its hyperbolic distance from the centre is s·|w|. Strength sets s: the 85th percentile of |w| over all twenty two-axis views lands at distance <b>1.3</b> (Mild), <b>2.0</b> (Medium) or <b>2.6</b> (Strong, the strength of version 1). Directions from the centre and distances from the centre are exact; other distances are not.`,
  `Dragging applies a disk automorphism (a Möbius map z ↦ (z + c) / (c̄z + 1)), the hyperbolic version of sliding a map; the grid of rings and geodesics moves with it. Zoom only magnifies the picture. Mark size shrinks toward the rim as the disk's own scale does.`)}
${sec("Caveats",
  `<b>Why version 1 showed no groups</b> (you asked at 00:19 whether it was the hyperbolic map): it was not the disk. Version 1 placed prompts by shared words; most prompts share almost none, so each axis carried under 3% of the variation and most prompts formed one lump in the middle (100 of ${S.n} in one group, table above). Here the axes come from meaning and the groups explain ${AX.slice(0, 2).map((a) => pct(a.eta)).join(" and ")} of the first two axes. The strengths only squeeze or loosen the picture; they do not create or remove groups.`,
  `<b>Titles help.</b> Many prompts are a few words (“or archive”, “still not fixed”); the hand title gives them their subject. Without titles the groups are lopsided (60 of ${S.n} in one, table above). So the groups mix what you wrote with how version 1 titled it.`,
  `<b>Areas</b> are the outline of each group's core: members within 2.2 times the group's median distance from its middle (on screen); far members stay coloured but outside the area. Areas are drawn under the marks and never catch the pointer; a mark is found by distance, so every mark can be pointed at and clicked. Two pairs of identical prompts (“Try again”, “still robotic voice”) sit 7 px apart so both can be reached.`,
  `Times are Vilnius. A prompt counts as “started a task” if the orchestrator started at least one session before your next prompt; “asked” if it has a question mark and started none; otherwise “decided”.`)}
</div>
</x-dc>
<script type="text/x-dc" data-dc-script data-props='{"$preview":{"width":640,"height":1840}}'>
class Component extends DCLogic { renderVals() { return {}; } }
</script>
</body>
</html>
`;
fs.writeFileSync(path.join(__dirname, "..", "out", "HyperTopicsV2-notes.dc.html"), html);
console.log("notes", html.length);
