try { require(require('path').join(__dirname, '../ds/hook.js')); } catch (e) { console.warn('design-system hook not loaded: ' + e.message); } // LiMA + Marks & Channels pass on every .dc.html written (board/DESIGN-SYSTEM-MAP.md)
// Timeline.dc.html — DIRECTION: where the project is going and how it got here.
const { C, L, MONO, a, f, eyebrow, stamp, mark, legend, deckLinks, page } = require('./lib');
const NOW = process.argv[2] || '18:40';
const W = 1200, H = +process.argv[3] || 2000;

const hm = (s) => { const [h, m] = s.split(':').map(Number); return h * 60 + m; };
const nowMin = hm(NOW);

// Lanes and events. Times are Vilnius, from file times and the earlier Direction frame.
const lanes = [
  ['G', 'Gödel question'],
  ['S', 'Self-reference findings'],
  ['T', 'Outside targets'],
  ['D', 'Dimitrov constant (live)'],
  ['O', 'Outputs for you'],
];
const ev = [
  ['15:41', 'G', 'done', `Plan written: test Gödel with circle-valued truth, phases P0–P4`, f('PLAN.md')],
  ['16:16', 'G', 'done', `Core maths, Lawvere, review and rethink finished`, f('math/')],
  ['16:23', 'G', 'decision', `<b>Gödel question closed:</b> no truth-value scheme escapes incompleteness`, f('math/CORE.md Thm 6.1')],
  ['16:32', 'S', 'decision', `<b>New stance:</b> explore, don't prove; goals keep updating`, f('STRATEGY.md')],
  ['16:38', 'S', 'done', `Mandelbrot liar found; circle-quantifier question closed negatively`, f('explore/EXPLORE-1.md, math/O4.md')],
  ['16:45', 'S', 'dead', `Mandelbrot liar is known in other words (${a(L.grim, 'Grim 1993')})`, f('explore/PRIOR-ART-1.md')],
  ['16:51', 'T', 'dead', `Dimitrov as a Lean target dropped: ${a(L.leanEval, 'already solved on lean-eval')}`, f('dimitrov/STATUS.md')],
  ['16:55', 'S', 'done', `Product liar checked in Lean (13 statements pass)`, f('lean/RUNLOG.md')],
  ['16:57', 'O', 'done', `Post draft 1 written · not posted`, f('post/')],
  ['17:02', 'T', 'done', `New target shortlist, solved status checked first`, f('explore/TARGETS-2.md')],
  ['17:07', 'T', 'dead', `Weyl bound dropped: the hard step is already public`, f('explore/WEYL-FEASIBILITY.md')],
  ['17:35', 'D', 'decision', `<b>Dimitrov constant:</b> kill test passed, Conjecture A stated`, f('explore/DIMITROV-CONSTANT.md')],
  ['17:54', 'D', 'done', `Prior art: Conjecture A not found in print; 2 Dubinin sources unread`, f('explore/PRIOR-ART-2.md')],
  ['17:56', 'D', 'done', `Independent check: no counterexample (n ≤ 4 all orders; n = 5, 6 sampled)`, f('explore/DIMITROV-CONSTANT-CHECK.md')],
  ['18:07', 'O', 'done', `Post draft 2 (Dimitrov constant, a conjecture) · not posted`, f('post/')],
  ['18:15', 'D', 'done', `Proof attempt 1: special cases proved, an obstruction, reduction to a circle inequality · <b>stuck</b>`, f('explore/TWO-LENGTH-PROOF.md')],
  ['18:24', 'D', 'done', `First pass on the circle inequality: symmetric case proved · stuck on the rest`, f('explore/SN-ATTEMPT-PRELIM.md')],
  [NOW, 'D', 'live', `<b>Now:</b> proof attempt 2 on the circle inequality; hunt for the Dubinin sources; n = 5, 6 search finishing`, f('explore/SN-ATTEMPT.md (not written yet)')],
];

// --- time-axis SVG: position = time, lane = workstream, mark = outcome
function axis() {
  const w = W - 96, left = 190, right = w - 24, t0 = hm('15:30'), t1 = Math.max(nowMin + 10, hm('18:40'));
  const X = (t) => left + ((t - t0) / (t1 - t0)) * (right - left);
  const laneH = 46, top = 30;
  const Y = (k) => top + lanes.findIndex((l) => l[0] === k) * laneH + laneH / 2;
  let s = `<svg width="${w}" height="${top + lanes.length * laneH + 34}" viewBox="0 0 ${w} ${top + lanes.length * laneH + 34}" role="img" aria-label="Timeline of the project by workstream, 15:30 to now, Vilnius time" style="display: block">`;
  for (let t = hm('15:30'); t <= t1; t += 30) {
    s += `<line x1="${X(t)}" y1="${top - 6}" x2="${X(t)}" y2="${top + lanes.length * laneH}" stroke="${C.rule}"/>`;
    s += `<text x="${X(t)}" y="${top - 12}" font-size="11" font-family="IBM Plex Mono, monospace" fill="${C.muted}" text-anchor="middle">${String(Math.floor(t / 60)).padStart(2, '0')}:${String(t % 60).padStart(2, '0')}</text>`;
  }
  // now line
  s += `<line x1="${X(nowMin)}" y1="${top - 6}" x2="${X(nowMin)}" y2="${top + lanes.length * laneH}" stroke="${C.blue}" stroke-width="2" stroke-dasharray="4 3"/><text x="${X(nowMin)}" y="${top + lanes.length * laneH + 16}" font-size="11" font-weight="600" font-family="Inter, sans-serif" fill="${C.blue}" text-anchor="middle">now ${NOW}</text>`;
  // lane spans
  const spans = { G: ['15:41', '16:23', C.ink], S: ['16:32', '16:55', C.ink], T: ['16:47', '17:07', C.grey], D: ['17:35', NOW, C.blue], O: ['16:57', '18:07', C.muted] };
  lanes.forEach(([k, name]) => {
    const y = Y(k);
    s += `<text x="0" y="${y + 4}" font-size="13" font-weight="${k === 'D' ? 700 : 500}" font-family="Inter, sans-serif" fill="${k === 'D' ? C.blue : C.ink}">${name}</text>`;
    const [a0, a1, col] = spans[k];
    s += `<line x1="${X(hm(a0))}" y1="${y}" x2="${X(hm(a1))}" y2="${y}" stroke="${col}" stroke-width="${k === 'D' ? 6 : 3}" stroke-linecap="round" opacity="${k === 'O' ? 0.35 : 0.5}"/>`;
  });
  let last = {};
  ev.forEach(([t, k, st], i) => {
    const x = X(hm(t));
    let y = Y(k);
    if (last[k] !== undefined && hm(t) - last[k].t <= 4) { y = last[k].y === Y(k) ? Y(k) + 17 : Y(k); }
    last[k] = { t: hm(t), y };
    const fill = st === 'dead' ? C.grey : st === 'live' ? C.blue : st === 'decision' ? C.blue : C.ink;
    if (st === 'live') s += `<circle cx="${x}" cy="${y}" r="13" fill="none" stroke="${C.blue}" stroke-width="2"/>`;
    s += st === 'done' || st === 'dead' || st === 'decision'
      ? `<rect x="${x - 8}" y="${y - 8}" width="16" height="16" fill="${fill}"/>`
      : `<circle cx="${x}" cy="${y}" r="8" fill="${fill}"/>`;
    s += `<text x="${x}" y="${y + 3.5}" font-size="9" font-weight="700" font-family="Inter, sans-serif" fill="#ffffff" text-anchor="middle">${i + 1}</text>`;
  });
  return s + `</svg>`;
}

const evRows = ev
  .map(([t, k, st, txt, src], i) => `<div style="display: grid; grid-template-columns: 26px 52px minmax(0, 1fr) 330px; column-gap: 10px; align-items: baseline; padding: 5px 0; border-bottom: 1px solid ${C.rule}${k === 'D' ? `; background: ${C.paleBlue}` : ''}">
<span style="font-size: 12px; font-weight: 700; color: ${st === 'dead' ? C.muted : k === 'D' ? C.blue : C.ink}; text-align: right">${i + 1}</span>
<span style="font-family: ${MONO}; font-size: 12px; color: ${C.muted}">${t === NOW ? 'now' : t}</span>
<span style="font-size: 14px; line-height: 20px${st === 'dead' ? `; color: ${C.muted}` : ''}">${st === 'dead' ? '✕ ' : ''}${txt}</span>
<span style="font-size: 12px; line-height: 17px; text-align: right">${src}</span></div>`)
  .join('\n');

// Next steps on the live lead (from board/STATUS.md and explore/PRIOR-ART-2.md)
const next = [
  ['live', 'Proof attempt 2 on the circle inequality (S<sub>n</sub>)', 'running · result goes to ' + f('explore/SN-ATTEMPT.md')],
  ['live', `Find open copies of Dubinin's 2014 book §4.4 and ${a(L.dubinin2018, 'his 2018 unsolved-problems chapter')}`, 'running · ' + f('explore/DUBININ-SOURCES.md') + ' · if paywalled, needs a human with library access'],
  ['live', 'Counterexample search for n = 5, 6', 'finishing · ' + f('explore/DIMITROV-CONSTANT-CHECK.md') + ' still has empty result slots'],
  ['live', 'Paper rebuilt around the Dimitrov conjecture', 'running · ' + a(L.paper, 'paper page')],
  ['you', 'A proof attempt on Fable (two Opus attempts got stuck at the same step)', '<b style="color: ' + C.verm + '">needs your yes</b> · Fable is costly'],
  ['idle', 'Post draft 2: add the two attempts and the n = 5, 6 range', 'no agent assigned'],
];
const nextRows = next
  .map(([k, t, s]) => `<div style="display: grid; grid-template-columns: 20px minmax(0, 1fr) 470px; column-gap: 10px; align-items: center; min-height: 34px; border-bottom: 1px solid ${C.rule}">${mark[k]}<span style="font-size: 15px; line-height: 21px">${t}</span><span style="font-size: 13px; line-height: 18px; color: ${C.muted}">${s}</span></div>`)
  .join('');

// Outside targets considered at 17:01 (explore/TARGETS-2.md); bar = the scout's estimated odds (opinion)
const targets = [
  ['Improve Dimitrov\'s constant', [10, 20], 'live', 'the live lead'],
  ['Weyl bound from the machine-checked GRH', [30, 40], 'dead', 'dropped 17:07: hard step public'],
  ['Unconditional Ankeny/Bach (deterministic Miller test)', [20, 30], 'idle', 'not started'],
  ['GRH ⇒ Lindelöf as a stand-alone Lean theorem', [50, 60], 'idle', 'not started'],
  ['Smyth\'s theorem in Lean', [70, 70], 'idle', 'not started · already claimed, low credit'],
  ['Lehmer–paradox dictionary', [85, 85], 'idle', 'not started · low credit'],
  ['Draft lean-eval items (e.g. Guth–Katz)', [0, 10], 'idle', 'not started'],
  ['FrontierMath-Erdős problems', [5, 10], 'idle', 'not started · odds per month'],
];
const tRows = targets
  .map(([n, [lo, hi], st, s]) => {
    const col = st === 'live' ? C.blue : st === 'dead' ? C.grey : C.border;
    return `<div style="display: grid; grid-template-columns: 20px 360px 300px minmax(0, 1fr); column-gap: 12px; align-items: center; min-height: 28px">${mark[st]}<span style="font-size: 14px; line-height: 19px${st === 'dead' ? `; color: ${C.muted}; text-decoration: line-through` : st === 'live' ? '; font-weight: 600' : ''}">${n}</span><div style="position: relative; height: 12px; background: ${C.rule}"><div style="position: absolute; left: ${lo}%; width: ${Math.max(hi - lo, 1.5)}%; top: 0; bottom: 0; background: ${col}"></div><span style="position: absolute; left: calc(${hi}% + 6px); top: -3px; font-family: ${MONO}; font-size: 11px; color: ${C.muted}">${lo === hi ? lo : lo + '–' + hi}%</span></div><span style="font-size: 13px; color: ${C.muted}">${s}</span></div>`;
  })
  .join('');

const body = `
${stamp(NOW, `${f('board/STATUS.md')}, ${f('explore/TWO-LENGTH-PROOF.md')} (18:15), ${f('explore/SN-ATTEMPT-PRELIM.md')} (18:24), ${f('explore/DIMITROV-CONSTANT-CHECK.md')}, ${f('explore/PRIOR-ART-2.md')}, ${f('explore/TARGETS-2.md')}, ${f('FINDINGS.md')} (F258–F264), file times. Project files are local, so they are named, not linked.`)}
<div style="display: flex; flex-direction: column; gap: 8px">${eyebrow('DIRECTION · where the project is going, and how it got here')}
<h1 style="margin: 0; font-size: 28px; line-height: 35px; font-weight: 600">Live lead: can a two-length hedgehog inequality raise Dimitrov's constant from 0.173 to 0.223?</h1>
<p style="margin: 0; font-size: 16px; line-height: 24px; color: ${C.muted}; max-width: 980px">The Gödel question is closed. The project now follows whatever is true and interesting. The current bet is a <b style="color: ${C.ink}">conjecture</b> (Conjecture A) that would improve ${a(L.dimitrov, "Dimitrov's 2019 theorem")} by 29%. It is unproved: two proof attempts settled special cases and got stuck at the same step. The goal itself keeps moving; the aim is something a research mathematician would stop for.</p></div>

<div style="display: flex; flex-direction: column; gap: 10px">${eyebrow('ROUTE SO FAR · 8 Dec, Vilnius time · position = time, row = workstream')}
${legend([['done', 'done'], ['decision', 'turning point'], ['dead', 'dropped or known'], ['live', 'running now']])}
${axis()}
<div style="display: flex; flex-direction: column">${evRows}</div></div>

<div style="display: flex; flex-direction: column; gap: 6px">${eyebrow('NEXT ON THE LIVE LEAD · from board/STATUS.md and the prior-art check')}
${legend([['live', 'running'], ['you', 'needs you'], ['idle', 'nobody on it']])}
<div style="display: flex; flex-direction: column; margin-top: 4px">${nextRows}</div></div>

<div style="display: flex; flex-direction: column; gap: 8px">${eyebrow('OUTSIDE TARGETS CONSIDERED AT 17:01 · bar = the scout\'s estimated odds of success (opinion, not data)')}
<div style="display: flex; flex-direction: column">${tRows}</div>
<span style="font-size: 12px; line-height: 17px; color: ${C.muted}">From ${f('explore/TARGETS-2.md')}. Two shortlist items without odds are left out. Before proposing any benchmark target, check ${a(L.leanEval, 'lean-eval results')} for solved status.</span></div>

${deckLinks('PRESENTATIONS AND PAPER · no deck covers the Dimitrov lead yet; post draft 2 (page 5) does, and the paper is being rebuilt around it')}
`;

process.stdout.write(page({ title: 'Direction', w: W, h: H, body }));
