// Builds the dark notes frame for "Prompts on a hyperbolic disk". Usage: node build-notes.js "<HH:MM>"  (after build-frame.js)
const fs = require("fs"), path = require("path");
const S = require("./stats.json");
const T = (() => { const p = new Intl.DateTimeFormat("en-GB", { timeZone: "Europe/Vilnius", hour: "2-digit", minute: "2-digit", day: "numeric", month: "short" }).formatToParts(new Date()); const g = (t) => p.find((x) => x.type === t).value; return { hm: g("hour") + ":" + g("minute"), day: g("day") + " " + g("month") }; })(); const NOW = process.argv[2] || T.hm;
const pct = (x, d = 1) => (100 * x).toFixed(d) + "%";
const best = S.looPairs.slice().sort((a, b) => b.acc - a.acc)[0], worst = S.looPairs.slice().sort((a, b) => a.acc - b.acc)[0];
const H = (t) => `<div style="font-size: 11px; line-height: 14px; font-weight: 600; letter-spacing: 0.08em; text-transform: uppercase; font-family: 'Geist Mono', monospace; color: #b5b5ba">${t}</div>`;
const P = (t) => `<div class="n" style="font-size: 13px; line-height: 19px; color: #b5b5ba">${t}</div>`;
const sec = (h, ...ps) => `<div style="display: flex; flex-direction: column; gap: 8px">${H(h)}${ps.map(P).join("")}</div>`;
const compTable = `<table style="border-collapse: collapse; font-size: 12px; line-height: 17px; color: #b5b5ba; width: 100%"><tr style="color: #7f7f86"><td style="padding: 2px 6px 2px 0">component</td><td style="padding: 2px 6px">share</td><td style="padding: 2px 6px">shuffled, mean / best of 20</td></tr>${S.shares.map((s, k) => `<tr style="border-top: 1px solid #26262a"><td style="padding: 3px 6px 3px 0" class="mono">PC${k + 1}</td><td style="padding: 3px 6px" class="mono"><b>${pct(s, 2)}</b></td><td style="padding: 3px 6px" class="mono">${S.shufMean[k] ? S.shufMean[k].mean.toFixed(2) + "% / " + S.shufMean[k].max.toFixed(2) + "%" : "–"}</td></tr>`).join("")}</table>`;
const html = `<!doctype html>
<html lang="en">
<head>
<meta charset="utf-8">
<title>Notes · Prompts on a hyperbolic disk</title>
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
.n ul,.n ol{margin:0;padding-left:18px}
.n *{max-width:100%}

/* notes style dark-1 */
.nx, .nx *{scrollbar-color:#3a3a40 #0f0f10}
.nx a{color:#60a5fa}
.nx b, .nx strong{color:#f2f2f2}
.nx code, .nx .mono{color:#f2f2f2; font-family: 'Geist Mono', monospace}
</style>
</helmet>
<div data-ds="lima-mc-1" data-notes-style="dark-1" class="nx" style="width: 100%; min-height: 1840px; box-sizing: border-box; padding: 24px 28px; background: #0f0f10; font-family: Geist, 'Helvetica Neue', system-ui, sans-serif; color: #b5b5ba; display: flex; flex-direction: column; gap: 18px; background-image: repeating-linear-gradient(135deg, #3a3a40 0 2px, transparent 2px 9px); background-size: 100% 16px; background-repeat: no-repeat; padding-top: 40px; box-shadow: inset 0 0 0 1px #26262a">
<div style="display: flex; flex-direction: column; gap: 4px; border-bottom: 1px solid #26262a; padding-bottom: 10px">
<div style="font-family: 'Geist Mono', monospace; font-size: 12px; line-height: 16px; font-weight: 500; letter-spacing: 0.08em; text-transform: uppercase; color: #b5b5ba">◀ Notes for the frame on the left</div>
<div style="font-size: 16px; line-height: 22px; font-weight: 600; color: #f2f2f2">Your prompts on a hyperbolic disk</div>
<div style="font-size: 11px; line-height: 15px; color: #b5b5ba">Written ${NOW} Vilnius time, ${T.day} 2026, by the "Board - Hyperbolic Topic Map" session, from all ${S.prompts} prompts in the orchestrator log (${S.firstTime} to ${S.lastTime}, 8 Dec). Check: <span class="mono">board/HYPERBOLIC-PCA-CHECK.md</span>.</div>
</div>
${sec("What it shows",
  `Every prompt you typed to the orchestrator, one mark each, labelled "Category - Name", coloured by the same five topics as the Record by topic frame. Marks are placed by the words of the prompt. The view shows two of the first five principal components at a time; the ten buttons pick the pair, and the marks glide to their new places over 1.8 seconds.`,
  `This is a rough map. The five components together carry <b>${pct(S.sum5)}</b> of the variation in wording; no single direction carries more than ${pct(S.shares[0])}. Short prompts ("or archive", "empty") have few words, so their places say little.`)}
${sec("How to use it (Play mode)",
  `<b>Buttons</b> PC1×PC2 … PC4×PC5: choose the pair; the percentage is the share the two carry together. ◀ ▶ step through them; "Tour all ten" steps every 4.5 seconds until stopped.`,
  `<b>Point</b> at a mark: the panel shows its label, time (Vilnius), kind, topic, the prompt text (cut at 300 characters) and the sessions the orchestrator started after it. <b>Click</b> keeps it there and gives a link to where its result can be seen; click again to let go.`,
  `Labels are drawn only where they fit without covering another mark, starting from the centre; every mark names itself on hover. Labels hide while the marks move.`)}
${sec("The hyperbolic disk",
  `A Poincaré disk model of the hyperbolic plane (curvature −1). A prompt with coordinates w = (PCi, PCj) is drawn at <span class="mono">z = tanh(s·|w| / 2) · w / |w|</span> inside the unit disk, so its hyperbolic distance from the centre, <span class="mono">2·artanh|z|</span>, equals <span class="mono">s·|w|</span>. This is the exponential map at the centre: directions are kept exactly, and distance from the centre is kept up to the factor s = ${S.scale.toFixed(2)}, chosen so the 85th percentile of |w| over all ten pairs lands at hyperbolic distance 2.6.`,
  `What that buys: the crowded middle is spread out, and the far-out prompts are pulled in toward the rim instead of squeezing everything else. Distances between two prompts that are both away from the centre are not kept (no flat map can be both faithful and hyperbolic).`,
  `Grey rings: hyperbolic distance 1, 2, 3, 4 from the centre. Grey arcs: geodesics (circles meeting the rim at right angles) crossing each axis at distance 1, 2, 3. Mark size shrinks with the disk's own scale factor (1 − |z|²), as hyperbolic size does near the rim.`,
  `Topic centres (+): the mean of the topic's prompts in the flat plane, then the same map (not the hyperbolic centre of mass). In motion, each mark travels on a straight line across the screen with an eased start and stop, which always stays inside the disk.`)}
${sec("The five components", compTable,
  `<b>Shuffled</b>: all words of all prompts pooled and dealt back at random into prompts of the same lengths, 20 times. Every real component carries more than the best shuffled run, so each of the five is some structure, though weak.`,
  `What the ends seem to mean (opinion, from the heaviest words, also printed under the disk): PC1 decks, voiceover and maths against board upkeep, archive and handoffs; PC2 design system and board style against agents and tasks; PC3 starting agent work against findings, replies and labels; PC4 updating findings and labels against replies and sessions; PC5 archive and sessions against graphs and replies.`)}
${sec("Does using five directions help?",
  `Guessing each prompt's topic from the nearest topic centre (leaving the prompt out): with all five components <b>${pct(S.loo5, 0)}</b> right; with the best single pair (${best.pair}) ${pct(best.acc, 0)}, the worst pair (${worst.pair}) ${pct(worst.acc, 0)}; always guessing the biggest topic ${pct(S.baseRate, 0)}. So the extra directions do separate the topics a little better than any one flat view: computed here, on these ${S.prompts} prompts only.`)}
${sec("Labels, kinds and links",
  `<b>Topics and labels</b> were written by hand from each prompt's words (and, for a screenshot, from what the orchestrator did next). Earlier labels follow <span class="mono">board/REQUEST-LABELS.json</span> where they cover the same prompt. The label words are added once to the prompt's text before the analysis; without them the five shares are (${S.sharesNoLabels.map((x) => (100 * x).toFixed(1)).join(", ")}%) and the marks move, so the labels shape the picture somewhat. ${S.cnt.board} prompts are about the board, ${S.cnt.team} about running the team, ${S.cnt.show} decks, posts and paper, ${S.cnt.hunt} the hunt for a result, ${S.cnt.godel} Gödel mathematics.`,
  `<b>Kind</b>, by a fixed rule: triangle (A) = the orchestrator started at least one session before your next prompt (${S.kinds.A}); circle (Q) = a question mark and no session (${S.kinds.Q}); square (D) = everything else, an instruction, rule or correction (${S.kinds.D}). The log ties sessions to the prompt before them, so a session started late can land on the next prompt.`,
  `<b>Links</b>: a deck, the post's resources page or the live status app where one came of the prompt; otherwise the board (or its research, post or paper page). ${S.noLink} prompts have no page of their own (questions, rules, hooks, installs).`)}
${sec("Sources and rebuild",
  `Prompts: the orchestrator log <span class="mono">bdff118c-….jsonl</span>, your typed messages only; system notes, other sessions' messages and the log's own summary note are left out, and a screenshot sent alone within 3 minutes is joined to the prompt next to it. Scripts in <span class="mono">board/hyper/</span>: <span class="mono">extract.js</span> → <span class="mono">labels.js</span> → <span class="mono">pca.js</span> (Jacobi on the prompt-by-prompt matrix) → <span class="mono">check-pca.js</span> (second implementation, power iteration on the word-by-word matrix: same shares to 6 decimals, scores correlate 1.000000) → <span class="mono">build-frame.js</span>, <span class="mono">build-notes.js</span>.`,
  `Seen only in a local preview with a stand-in for the board's runtime, not on the live canvas yet (the board takes no publishes before about 02:00 Vilnius).`)}
</div>
</x-dc>
<script type="text/x-dc" data-dc-script data-props='{"$preview":{"width":640,"height":1840}}'>
class Component extends DCLogic {
renderVals() { return {}; }
}
</script>
</body>
</html>
`;
fs.writeFileSync(path.join(__dirname, "out", "HyperTopics-notes.dc.html"), html);
if (fs.existsSync(path.join(__dirname, "test", "support-test.js"))) fs.writeFileSync(path.join(__dirname, "test", "HyperTopics-notes-test.html"), html.replace('<script src="./support.js"></script>', () => "<script>" + fs.readFileSync(path.join(__dirname, "test", "support-test.js"), "utf8") + "</script>"));
console.log("notes", html.length);
