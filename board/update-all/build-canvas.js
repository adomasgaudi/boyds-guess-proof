// canvas.json for the Update All batch: heights, new frames, titles, archive labels; keeps the user's layout,
// moving a frame down only when a taller frame above it would now overlap it (same gap as before).
// node build-canvas.js <live canvas.json> <out canvas.json>
'use strict';
const fs = require('fs');
const [IN, OUT] = process.argv.slice(2);
const c = JSON.parse(fs.readFileSync(IN, 'utf8'));
const B = c.boards, pg = b => b.page || 'now';
const orig = JSON.parse(JSON.stringify(B));
const log = [];
const H = {
  'Lean.dc.html': 2310, 'Lean-notes.dc.html': 870, 'Strategy.dc.html': 1970, 'Strategy-notes.dc.html': 900,
  'Timeline.dc.html': 2560, 'Timeline-notes.dc.html': 840, 'Findings-notes.dc.html': 1430, 'Record-notes.dc.html': 744,
  'Links-archive.dc.html': 250, 'Paper-notes.dc.html': 460, 'AgentTimeline-dvew-notes.dc.html': 600, 'TimelineMock-notes.dc.html': 1650, 'AgentTimelineV2-notes.dc.html': 1412,
  'ResAlpoge.dc.html': 1780, 'ResMathpoc.dc.html': 1494, 'ResTools.dc.html': 2000, 'ResTools-notes.dc.html': 820,
  'KnowLit-5zxt.dc.html': 2160, 'KnowLit-5zxt-notes.dc.html': 680, 'KnowCritique-rc69.dc.html': 2030, 'KnowCritique-rc69-notes.dc.html': 770,
  'KnowMath-aqvo.dc.html': 6896, 'KnowMath-aqvo-notes.dc.html': 1045, 'KnowExplore.dc.html': 2328, 'KnowExplore-notes.dc.html': 582,
  'Goal.dc.html': 1240, 'Goal-notes.dc.html': 1240, 'Rules.dc.html': 5960,
  'PostDraft.dc.html': 4848, 'PostDraft-notes.dc.html': 1490, 'PostDraft2.dc.html': 4948, 'PostDraft2-notes.dc.html': 1438,
  'GoalSrc-PRIOR-ART-3.dc.html': 1648, 'GoalSrc-POST-DRAFT-3.dc.html': 1648,
};
const EXTRA = JSON.parse(process.env.UA_EXTRA_H || '{}'); Object.assign(H, EXTRA);
for (const [f, h] of Object.entries(H)) { if (!B[f]) throw new Error('no board ' + f); if (B[f].h !== h) { log.push(`h ${f}: ${B[f].h} → ${h}`); B[f].h = h; } }
// titles
const T = {
  'Rules.dc.html': 'RULES AND ADVICE · all 63 (60 in force, 3 superseded), by priority, with what to do · 5 being ignored now',
};
for (const f of ['PostDraft.dc.html', 'PostDraft-notes.dc.html', 'PostDraft2.dc.html', 'PostDraft2-notes.dc.html', 'GoalSrc-PRIOR-ART-3.dc.html', 'GoalSrc-POST-DRAFT-3.dc.html'])
  if (!/^ARCHIVE/.test(B[f].title)) T[f] = 'ARCHIVE · ' + B[f].title.replace(/^NOTES · /, 'NOTES · ');
for (const [f, t] of Object.entries(T)) { log.push(`title ${f}: "${B[f].title}" → "${t}"`); B[f].title = t; }
// new frames
const add = (f, e, after) => {
  if (B[f]) { log.push(`place ${f}: editor had auto-placed it untitled at ${B[f].page || 'now'} ${B[f].x},${B[f].y}; now ${e.page || 'now'} ${e.x},${e.y} ${e.w}×${e.h}`); B[f] = e; return; }
  B[f] = e; log.push(`new ${f} on ${e.page || 'now'} at ${e.x},${e.y} ${e.w}×${e.h}`);
  const i = c.order.indexOf(after); c.order.splice(i < 0 ? c.order.length : i + 1, 0, f);
};
add('GoalSrc-KAPPA-BOUND.dc.html', { x: -8960, y: -2439, w: 1000, h: 1600, title: 'SOURCE · explore/KAPPA-BOUND.md (opened from GOAL)', is_interactive: true }, 'GoalSrc-PRIOR-ART-3.dc.html');
add('GoalSrc-POST-DRAFT-5.dc.html', { x: -8960, y: -4159, w: 1000, h: 1600, title: 'SOURCE · post/POST-DRAFT-5.md (opened from GOAL)', is_interactive: true }, 'GoalSrc-KAPPA-BOUND.dc.html');
add('GoalSrc-HE-LEG.dc.html', { x: -8960, y: 6781, w: 1000, h: 1600, title: 'SOURCE · lean/HE-LEG.md (opened from GOAL)', is_interactive: true }, 'GoalSrc-PREPRINTS-CHECK.dc.html');
add('PostDraft5.dc.html', { x: 3440, y: 0, w: 1200, h: 2360, page: 'post', title: 'Post draft 5 · video with voiceover (1:16), mathematics only + short text + resources link · complete · NOT POSTED · 2026-12-08 Vilnius', is_interactive: true }, 'PostDraft2-notes.dc.html');
add('Videos.dc.html', { x: 4680, y: 0, w: 1200, h: 1720, page: 'post', title: 'VIDEOS · two explainers of Conjecture A (5:51 and 7:08), mathematics only · NOT POSTED', is_interactive: true }, 'PostDraft5.dc.html');
add("HyperTopics.dc.html", { x: 5200, y: 3361, w: 1200, h: 1240, title: "PROMPTS ON A HYPERBOLIC DISK · all your prompts by topic, five principal components, click through the ten pairs (press Play)", is_interactive: true }, "RecordTopics.dc.html");
add("HyperTopics-notes.dc.html", { x: 6440, y: 3361, w: 640, h: 1840, title: "NOTES · PROMPTS ON A HYPERBOLIC DISK (method, the disk formula, how much each component carries)" }, "HyperTopics.dc.html");
// push-down pass: keep gaps; move a frame only if a frame above it now overlaps it
const ov = (a, b) => a.x < b.x + b.w && b.x < a.x + a.w && a.y < b.y + b.h && b.y < a.y + a.h;
const xo = (a, b) => a.x < b.x + b.w && b.x < a.x + a.w;
for (let it = 0; it < 500; it++) {
  let moved = false;
  const names = Object.keys(B);
  for (const a of names) for (const b of names) {
    if (a === b || pg(B[a]) !== pg(B[b]) || !ov(B[a], B[b])) continue;
    const [top, bot] = B[a].y <= B[b].y ? [a, b] : [b, a];
    const o1 = orig[top], o2 = orig[bot];
    const gap = (o1 && o2 && xo(o1, o2) && o2.y >= o1.y + o1.h) ? o2.y - (o1.y + o1.h) : 40;
    const ny = B[top].y + B[top].h + Math.max(gap, 40);
    if (ny > B[bot].y) { log.push(`move ${bot}: y ${B[bot].y} → ${ny} (below ${top})`); B[bot].y = ny; moved = true; }
  }
  if (!moved) break;
}
// notes frames follow their frame when it moved (they sit beside it, top-aligned)
for (const n of Object.keys(B)) { const m = n.replace(/-notes.dc.html$/, ".dc.html"); if (m === n || !B[m] || !orig[m] || !orig[n]) continue;
  if (orig[n].y === orig[m].y && B[m].y !== orig[m].y && B[n].y === orig[n].y) { B[n].y = B[m].y; log.push(`move ${n}: y ${orig[n].y} → ${B[n].y} (follows its frame)`); } }
// checks
const bad = [];
const names = Object.keys(B);
for (let i = 0; i < names.length; i++) for (let j = i + 1; j < names.length; j++) {
  const a = B[names[i]], b = B[names[j]]; if (pg(a) === pg(b) && ov(a, b)) bad.push(names[i] + ' × ' + names[j]);
}
const ord = new Set(c.order), bs = new Set(names);
const ordOk = c.order.length === names.length && names.every(n => ord.has(n));
const tall = names.filter(n => B[n].h > 8000);
fs.writeFileSync(OUT, JSON.stringify(c, null, 2));
console.log(log.join('\n'));
console.log('overlaps:', bad.length ? bad.join('; ') : 'none', '| order = boards:', ordOk, '| over 8000:', tall.join(',') || 'none');
