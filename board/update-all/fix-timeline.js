// Timeline (DIRECTION) frame: route extended to tonight. Base: board/ds/out2/Timeline.dc.html (design-pass SVG fix).
// Event times = file times (Vilnius) of the named files; rows 1–17 kept verbatim from the 18:35 frame.
const fs = require('fs'), path = require('path'), L = require('./lib');
const name = 'Timeline.dc.html';
let h = fs.readFileSync(path.join(__dirname, '..', 'ds', 'out2', name), 'utf8');
const t = process.argv[2] || L.now();
h = L.replaceStamp(h, t, ['explore/SN-ATTEMPT.md', 'explore/REFEREE-SN.md', 'explore/PREPRINTS-CHECK.md', 'explore/KAPPA-BOUND.md', 'board/FINDINGS-AUDIT.md', 'lean/FREEZE-DOUBLED.md', 'explore/DUBININ-SOURCES-2.md', 'lean/HE-LEG.md', 'explore/REFEREE-RUZSA.md', 'lean/THEOREM-J-LEG.md', 'explore/DUBININ-EXERCISE.md', 'explore/DUBININ-EXERCISE-FABLE.md', 'post/', 'video/', 'board/QUEUE.md'], ' (event times are file times)', name);
h = L.rep(h, [["Live lead: can a two-length hedgehog inequality raise Dimitrov's constant from 0.173 to 0.223?</h1>",
  "Live lead: Dimitrov’s constant. The preprints got there first; our Theorem J is now checked in Lean; Dubinin’s exercise is still open.</h1>"]], name);

const lines = h.split('\n');
// ---- events (lane: 0 Gödel, 1 self-ref, 2 outside targets, 3 Dimitrov, 4 Lean, 5 outputs; kind d/t/x/r)
const old = [[1,'15:41',0,'d'],[2,'16:16',0,'d'],[3,'16:23',0,'t'],[4,'16:32',1,'t'],[5,'16:38',1,'d'],[6,'16:45',1,'x'],[7,'16:51',2,'x'],[8,'16:55',4,'d'],[9,'16:57',5,'d'],[10,'17:02',2,'d'],[11,'17:07',2,'x'],[12,'17:35',3,'t'],[13,'17:54',3,'d'],[14,'17:56',3,'d'],[15,'18:07',5,'d'],[16,'18:15',3,'d'],[17,'18:24',3,'d']];
const NEW = [
  [18,'18:43',3,'t','<b>Theorem J claimed:</b> a multi-length hedgehog inequality (ours; one agent’s proof)','explore/SN-ATTEMPT.md'],
  [19,'19:02',3,'d','Referee and stress test: no error found in Theorem J (both AI)','explore/REFEREE-SN.md, STRESS-SN.md'],
  [20,'19:22',3,'t','<b>Not ours, first:</b> two Nov 2026 preprints (He; shou) already double Dimitrov’s constant to 0.3466; our all-α constants superseded','explore/PREPRINTS-CHECK.md'],
  [21,'19:57',3,'d','Theorem K; every reciprocal α gets n·log house ≥ 0.3794 (ours, given Theorem J)','explore/KAPPA-BOUND.md'],
  [22,'20:00',3,'d','Findings audit: 6 outside facts had been tagged as ours; 4 rows superseded','board/FINDINGS-AUDIT.md'],
  [23,'20:02',5,'d','Post drafts 3 and 4 (honest, after the preprints) · not posted','post/POST-DRAFT-4.md'],
  [24,'20:21',4,'d','Doubled-constant statements frozen in Lean (by a non-prover)','lean/FREEZE-DOUBLED.md'],
  [25,'20:48',3,'d','Dubinin’s sources: Theorem J not in his book or chapter; his Exercise 4.4(7) = Conjecture A for two + two spikes, open','explore/DUBININ-SOURCES-2.md'],
  [26,'20:54',4,'d','He’s inequality (not ours) checked in Lean by us','lean/HE-LEG.md'],
  [27,'21:21',3,'d','Corollary RZ refereed: Theorem J extends Delaygue’s Ruzsa case (AI referee)','explore/REFEREE-RUZSA.md'],
  [28,'21:43',5,'d','Decks “Theorem J, simply” (19:59) and “How it fits, tonight” (21:43)','deck/'],
  [29,'21:51',5,'d','Post draft 5: a video with voiceover · not posted','post/POST-DRAFT-5.md'],
  [30,'22:06',4,'t','<b>Theorem J checked in Lean:</b> no sorry, standard axioms, comparator PASS (statement frozen by its prover)','lean/THEOREM-J-LEG.md'],
  [31,'22:35',5,'d','Two explainer videos on Conjecture A (mathematics only) · not posted','video/chalk, video/spacetime'],
  [32,'22:59',3,'d','Dubinin’s exercise: two attacks end without proof or counterexample; a reduction (“Claim E”) and partial results','explore/DUBININ-EXERCISE(-FABLE).md'],
];
const nowT = t;
const all = old.map(o => ({ n: o[0], t: o[1], lane: o[2], k: o[3] })).concat(NEW.map(e => ({ n: e[0], t: e[1], lane: e[2], k: e[3] })));
all.push({ n: 33, t: nowT, lane: 3, k: 'r' });
const mins = s => { const [a, b] = s.split(':').map(Number); return a * 60 + b; };
const T0 = mins('15:30'), T1 = mins('23:30'), X0 = 190, X1 = 1086;
const X = s => X0 + (mins(s) - T0) / (T1 - T0) * (X1 - X0);
const LANES = [['Gödel question', 0], ['Self-reference findings', 0], ['Outside targets', 0], ['Dimitrov constant (live)', 1], ['Lean checks', 0], ['Outputs for you', 0]];
const LY = i => 53 + i * 42;
const FILL = { d: '#0b0b0c', t: '#2563eb', x: '#d9d9dc', r: '#2563eb' };
let svg = `<svg width="1104" height="318" viewBox="0 0 1104 318" role="img" aria-label="Timeline of the project by workstream, 15:30 to now, Vilnius time" style="display: block">`;
for (let m = T0; m <= T1; m += 60) { const x = X0 + (m - T0) / (T1 - T0) * (X1 - X0); const lab = `${String(Math.floor(m / 60)).padStart(2, '0')}:00`.replace(/^(\d\d):00$/, (a) => a); svg += `<line x1="${x}" y1="24" x2="${x}" y2="284" stroke="#e6e6e8"/><text x="${x}" y="18" font-size="11" font-family="Geist Mono, monospace" fill="#4b4b4f" text-anchor="middle">${String(Math.floor(m / 60)).padStart(2, '0')}:${String(m % 60).padStart(2, '0')}</text>`; }
const xn = X(nowT);
svg += `<line x1="${xn}" y1="24" x2="${xn}" y2="284" stroke="#2563eb" stroke-width="2" stroke-dasharray="4 3"/><text x="${xn}" y="300" font-size="11" font-weight="600" font-family="Geist, sans-serif" fill="#2563eb" text-anchor="middle">now ${nowT}</text>`;
LANES.forEach(([lab, live], i) => {
  const ev = all.filter(e => e.lane === i); if (!ev.length) return;
  const a = X(ev[0].t), b = X(ev[ev.length - 1].t);
  svg += `<text x="0" y="${LY(i) + 4}" font-size="13" font-weight="${live ? 700 : 500}" font-family="Geist, sans-serif" fill="${live ? '#2563eb' : '#0b0b0c'}">${lab}</text>`;
  svg += `<line x1="${a}" y1="${LY(i)}" x2="${b}" y2="${LY(i)}" stroke="${live ? '#2563eb' : '#4b4b4f'}" stroke-width="${live ? 6 : 3}" stroke-linecap="round" opacity="${live ? 0.5 : 0.35}"/>`;
});
const last = {};
for (const e of all) {
  const x = X(e.t); let y = LY(e.lane) - 8;
  const p = last[e.lane]; if (p && x - p.x < 17 && p.y === y) y += 17;
  last[e.lane] = { x, y: LY(e.lane) - 8 };
  if (y !== LY(e.lane) - 8) last[e.lane].y = -1;
  svg += e.k === 'r'
    ? `<circle cx="${x}" cy="${y + 8}" r="9" fill="${FILL.r}"/>`
    : `<rect x="${x - 8}" y="${y}" width="16" height="16" fill="${FILL[e.k]}"/>`;
  svg += `<text x="${x}" y="${y + 11.5}" font-size="9" font-weight="700" font-family="Geist, sans-serif" fill="#ffffff" text-anchor="middle">${e.n}</text>`;
}
svg += `</svg>`;
const si = lines.findIndex(l => l.startsWith('<svg width="1104"'));
lines[si] = svg;
// ---- rows: keep 1–17, replace row 18 (5 lines) with new rows
const r18 = lines.findIndex(l => l.includes('text-align: right">18</span>'));
if (r18 < 0) throw new Error('row 18');
const start = r18 - 1, end = start + 5; // div line + 4 spans
const tail = lines[end - 1].endsWith('</div></div>') ? '</div>' : '';
const row = (n, tm, k, txt, srcTxt) => `<div style="display: grid; grid-template-columns: 26px 52px minmax(0, 1fr) 330px; column-gap: 10px; align-items: baseline; padding: 5px 0; border-bottom: 1px solid #e6e6e8${k === 't' || k === 'r' ? '; background: #eff6ff' : ''}">\n<span style="font-size: 12px; font-weight: 700; color: ${k === 't' || k === 'r' ? '#2563eb' : '#0b0b0c'}; text-align: right">${n}</span>\n<span style="font-family: 'Geist Mono', monospace; font-size: 12px; color: #4b4b4f">${tm}</span>\n<span style="font-size: 14px; line-height: 20px">${txt}</span>\n<span style="font-size: 12px; line-height: 17px; text-align: right"><span style="font-family: 'Geist Mono', monospace; font-size: 0.9em; color: #4b4b4f">${srcTxt}</span></span></div>`;
const newRows = NEW.map(e => row(e[0], e[1], e[3], e[4], e[5]))
  .concat([row(33, 'now', 'r', '<b>Now:</b> two new decks being built (Gödel misread, many-valued truth); this board update; the next Lean steps wait in the queue', 'board/QUEUE.md')]);
lines.splice(start, 5, newRows.join('\n') + tail);
h = lines.join('\n');
// ---- next steps block
{
  const a = h.indexOf('<div style="display: flex; flex-direction: column; margin-top: 4px">');
  const b = h.indexOf('\n', a);
  const MK = { run: 'border-radius: 50%; background: #2563eb', you: 'transform: rotate(45deg) scale(0.85); background: #b91c1c', none: 'box-sizing: border-box; border: 2px dashed #d9d9dc' };
  const nx = (k, txt, st) => `<div style="display: grid; grid-template-columns: 20px minmax(0, 1fr) 470px; column-gap: 10px; align-items: center; min-height: 34px; border-bottom: 1px solid #e6e6e8"><span style="display: inline-block; flex-shrink: 0; width: 12px; height: 12px; ${MK[k]}"></span><span style="font-size: 15px; line-height: 21px">${txt}</span><span style="font-size: 13px; line-height: 18px; color: #4b4b4f">${st}</span></div>`;
  const src = s => `<span style="font-family: 'Geist Mono', monospace; font-size: 0.9em; color: #4b4b4f">${s}</span>`;
  h = h.slice(0, a) + '<div style="display: flex; flex-direction: column; margin-top: 4px">' + [
    nx('none', 'Port the other 76 files of the public Lean proof of Dimitrov’s theorem', 'queued, first in line · ' + src('board/QUEUE.md') + ' #1'),
    nx('none', 'Independent check that the frozen Lean statements say what is meant (Theorem J’s freezer was its prover)', 'queued · ' + src('board/QUEUE.md') + ' #2'),
    nx('none', 'Bring FINDINGS, paper and state files up to tonight', 'queued · ' + src('board/QUEUE.md') + ' #3'),
    nx('none', 'Referee Theorem K', 'queued · ' + src('board/QUEUE.md') + ' #4'),
    nx('none', 'Then in Lean: weighted equalisation, unequal arms, Theorem R → the doubled constant', 'waits for the port · ' + src('lean/THEOREM-J-LEG.md') + ' closing plan'),
    nx('none', 'Dubinin’s exercise: rigorous second-order bounds near the equality cases, or the missing split formula', 'nobody on it · ' + src('explore/DUBININ-EXERCISE.md')),
    nx('you', 'A human specialist to check Theorem J and the preprints: no human has checked any of it', 'needs you · ' + src('explore/PREPRINTS-CHECK.md')),
  ].join('') + '</div>' + h.slice(b);
}
// ---- outside targets heading: mark as history
h = L.rep(h, [['OUTSIDE TARGETS CONSIDERED AT 17:01', 'OUTSIDE TARGETS CONSIDERED AT 17:01 (history)']], name);
// ---- decks
{
  const deck = (url, title, sub) => `<div style="display: flex; flex-direction: column; gap: 2px"><span style="font-size: 16px; line-height: 22px">▶ <a href="${url}" target="_blank" rel="noopener" style="color: #1e3a8a; font-weight: 600; text-decoration: underline; text-underline-offset: 2px">${title}</a></span><span style="font-size: 12px; line-height: 16px; color: #4b4b4f">${sub}</span></div>`;
  const a = h.indexOf('<div style="display: grid; grid-template-columns: repeat(4, minmax(0, 1fr)); gap: 12px">');
  const b = h.indexOf('</div></div>\n', a);
  if (a < 0 || b < 0) throw new Error('decks');
  h = h.slice(0, a) + '<div style="display: grid; grid-template-columns: repeat(3, minmax(0, 1fr)); gap: 12px">' +
    deck('https://claude.ai/artifact/AeRL22MH57i4dcVdypBmGP', 'How it fits, tonight', '13 slides, voiced · the whole route, 21:40') +
    deck('https://claude.ai/artifact/BQSUc6fDTo1PM2AeeGtqaU', 'Theorem J, simply', '13 slides, voiced · ours, checked by AI and Lean only') +
    deck('https://claude.ai/artifact/YCz9kiWEEX2tUBrt65xEkR', 'Claude Science for this project', 'outside facts: Anthropic product information') +
    deck('https://claude.ai/artifact/KhLuZir7p8e9FVxVk8Kj6j', 'Truth on a Circle: the results', '23 slides · the Gödel phase') +
    deck('https://claude.ai/artifact/4HGVJrApRp8up4vDSGpw6K', 'The liar in the Mandelbrot set', '20 slides · first-phase result') +
    deck('https://claude.ai/artifact/MFEsuC9LidXtp5AJcVe9pH', 'Gödel × Monodromy: the plan', '16 slides · the starting plan (history)') + h.slice(b);
}
L.save(name, h);
h = L.rep(h, [['height: 1900px;', 'height: 2560px;'], ['"height":1900}', '"height":2560}']], name);
L.save(name, h);
