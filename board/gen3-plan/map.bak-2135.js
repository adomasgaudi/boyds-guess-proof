try { require(require('path').join(__dirname, '../ds/hook.js')); } catch (e) { console.warn('design-system hook not loaded: ' + e.message); } // LiMA + Marks & Channels pass on every .dc.html written (board/DESIGN-SYSTEM-MAP.md)
// Map.dc.html — CORE · How it fits: one-screen mind map with the live lead at the centre.
const { C, L, MONO, a, f, hedgehog } = require('./lib');
const NOW = process.argv[2] || '18:40';
const W = 1600, H = 1100;

const box = (x, y, w, h, inner, st = '') =>
  `<div style="position: absolute; left: ${x}px; top: ${y}px; width: ${w}px; height: ${h}px; box-sizing: border-box; ${st}">${inner}</div>`;
const label = (x, y, t, col = C.muted) =>
  `<div style="position: absolute; left: ${x}px; top: ${y}px; font-size: 12px; line-height: 16px; font-weight: 600; letter-spacing: 0.06em; color: ${col}">${t}</div>`;
const line = (x1, y1, x2, y2, { w = 2, col = C.muted, dash = '' } = {}) =>
  `<line x1="${x1}" y1="${y1}" x2="${x2}" y2="${y2}" stroke="${col}" stroke-width="${w}" stroke-linecap="round"${dash ? ` stroke-dasharray="${dash}"` : ''}/>`;

// node styles
const ink = (pad = '8px 12px') => `border-radius: 6px; background: ${C.ink}; color: #ffffff; padding: ${pad}; display: flex; flex-direction: column; justify-content: center;`;
const out = (col = C.muted) => `border-radius: 6px; border: 1.5px solid ${col}; background: #ffffff; padding: 6px 12px; display: flex; flex-direction: column; justify-content: center;`;
const live = `border-radius: 6px; border: 2px solid ${C.blue}; background: ${C.paleBlue}; padding: 6px 12px; display: flex; flex-direction: column; justify-content: center;`;
const you = `border-radius: 6px; border: 2px solid ${C.verm}; background: #ffffff; padding: 6px 12px; display: flex; flex-direction: column; justify-content: center;`;
const dead = `border-radius: 6px; border: 1.5px dashed ${C.grey}; background: transparent; color: ${C.muted}; padding: 6px 12px; display: flex; flex-direction: column; justify-content: center;`;
const t = (main, sub, size = 14, subCol) => `<span style="font-size: ${size}px; line-height: ${size + 5}px; font-weight: 600">${main}</span>${sub ? `<span style="font-size: 12px; line-height: 16px; ${subCol ? `color: ${subCol}` : 'opacity: 0.8'}">${sub}</span>` : ''}`;

// Route (top): four stages, x positions
const route = [
  [300, 'Gödel question', 'closed 16:23 · no escape', dead],
  [560, 'Self-reference', 'Mandelbrot liar · known', dead],
  [820, 'Outside targets', '2 dropped by 17:07', dead],
  [1080, 'Dimitrov constant', 'live lead since 17:35', live],
];

// Right cluster: steps on the lead (time, text, sub, style)
const steps = [
  ['17:35', 'Conjecture A stated', 'kill test passed', ink()],
  ['17:54', 'Prior art: not in print', '2 Dubinin sources unread', ink()],
  ['17:56', 'Check: no counterexample', 'n ≤ 4 all orders · 5, 6 sampled', ink()],
  ['18:15', 'Proof attempt 1: stuck', 'special cases + an obstruction', ink()],
  ['18:24', 'Symmetric case proved', 'first pass on the circle inequality', ink()],
  ['now', 'Proof attempt 2', 'running', live],
  ['now', 'Dubinin sources hunt', 'running', live],
  ['–', 'Fable attempt?', 'needs your yes', you],
];

let svg = '';
// route arrows
for (let i = 0; i < route.length - 1; i++) svg += line(route[i][0] + 200, 176, route[i + 1][0], 176, { col: C.grey });
svg += line(1180, 206, 880, 380, { w: 3, col: C.blue }); // live stage -> centre
// centre -> right cluster
svg += line(950, 530, 1130, 530, { w: 4, col: C.blue });
// left cluster -> centre (what the lead grew out of)
svg += line(470, 500, 650, 520, { w: 2, col: C.grey, dash: '6 6' });
// centre -> outputs
svg += line(800, 680, 800, 800, { w: 2, col: C.muted });
// ops -> centre
svg += line(470, 880, 690, 650, { w: 2, col: C.grey, dash: '6 6' });

const stepNodes = steps
  .map(([tm, m, s, st], i) => {
    const y = 300 + i * 60;
    return `<div style="position: absolute; left: 1130px; top: ${y + 14}px; width: 54px; font-family: ${MONO}; font-size: 12px; color: ${C.muted}">${tm}</div>` +
      box(1184, y, 360, 52, t(m, s, 14, st === live ? C.blue : st === you ? C.verm : null), st);
  })
  .join('');

const body = `
<div style="position: absolute; left: 64px; top: 40px; font-size: 26px; line-height: 32px; font-weight: 600">How it fits</div>
<div style="position: absolute; left: 64px; top: 76px; width: 640px; font-size: 13px; line-height: 18px; color: ${C.muted}">Size = importance · black = done · blue = live · dashed grey = closed or dropped · vermillion = needs you</div>
<!--stamp--><div style="position: absolute; left: 700px; top: 40px; width: 836px; font-size: 12px; line-height: 17px; color: ${C.muted}; text-align: right"><b style="color: ${C.ink}">Updated ${NOW} Vilnius time, 8 Dec 2026</b> · from ${f('board/STATUS.md')}, ${f('explore/TWO-LENGTH-PROOF.md')} (18:15), ${f('explore/SN-ATTEMPT-PRELIM.md')} (18:24), ${f('explore/DIMITROV-CONSTANT-CHECK.md')}, ${f('explore/PRIOR-ART-2.md')}, ${f('math/CORE.md')}, ${f('lean/RUNLOG.md')}</div><!--/stamp-->

<svg width="${W}" height="${H}" viewBox="0 0 ${W} ${H}" style="position: absolute; left: 0; top: 0" aria-hidden="true">${svg}</svg>

${label(64, 168, 'HOW WE GOT HERE →')}
${route.map(([x, m, s, st]) => box(x, 146, 200, 60, t(m, s, 15, st === live ? C.blue : null), st)).join('')}

<!-- centre -->
<div style="position: absolute; left: 640px; top: 370px; width: 320px; height: 320px; box-sizing: border-box; border: 5px solid ${C.blue}; border-radius: 50%; background: #ffffff; display: flex; flex-direction: column; align-items: center; justify-content: center; text-align: center; gap: 4px; padding: 24px">
${hedgehog({ size: 84, n: 4, b: 0.6, stroke: 2.5 })}
<span style="font-size: 13px; line-height: 16px; font-weight: 600; letter-spacing: 0.06em; color: ${C.blue}">LIVE LEAD</span>
<b style="font-size: 26px; line-height: 30px">Dimitrov's constant</b>
<span style="font-size: 22px; line-height: 28px; font-family: ${MONO}">0.173 → 0.223?</span>
<span style="font-size: 13px; line-height: 17px; color: ${C.muted}">conjecture, unproved<br>2 proof attempts stuck at one step</span>
</div>

${label(64, 300, 'SETTLED · what it grew out of')}
${box(64, 328, 406, 92, t('No escape from Gödel', 'no truth-value scheme escapes incompleteness · CORE Thm 6.1', 20), ink('10px 16px'))}
${box(64, 432, 406, 72, t('Liar = z² + c, checked in Lean', 'best finished result · known in other words (' + `<a href="${L.grim}" target="_blank" rel="noopener" style="color: #ffffff; text-decoration: underline">Grim 1993</a>)`, 16), ink())}
${box(64, 516, 300, 52, t('Circle-valued truth = revision theory', 'a restatement', 13), out())}
${box(64, 580, 260, 48, t('Circle quantifier (O-4): closed', '', 13), dead)}
${box(64, 640, 320, 48, t('Dimitrov in Lean: done by others', '', 13) , dead)}

${label(1130, 272, 'ON THE LEAD · Vilnius time', C.blue)}
${stepNodes}

${label(64, 760, 'OPERATIONS')}
${box(64, 788, 300, 56, t('Agents · 9 working', 'per ' + f('board/STATUS.md'), 16, C.muted), out(C.ink))}
${box(64, 852, 300, 56, t('Lean · 13 statements pass', 'product liar · ' + f('lean/RUNLOG.md'), 15, C.muted), out(C.ink))}
${box(64, 916, 300, 48, t('Needs you · see the Needs-you frame', '', 14, null), you)}

${label(560, 812, 'OUTPUTS FOR YOU · nothing posted or submitted')}
<div style="position: absolute; left: 560px; top: 840px; width: 520px; display: grid; grid-template-columns: 1fr 1fr; gap: 10px 20px; font-size: 15px; line-height: 21px">
<span>▶ ${`<a href="${L.planDeck}" target="_blank" rel="noopener" style="color: ${C.link}; font-weight: 600">Deck: the plan</a>`}<br><span style="font-size: 12px; color: ${C.muted}">history · 16 slides</span></span>
<span>▶ ${`<a href="${L.resultsDeck}" target="_blank" rel="noopener" style="color: ${C.link}; font-weight: 600">Deck: the results</a>`}<br><span style="font-size: 12px; color: ${C.muted}">the Gödel phase · 23 slides</span></span>
<span>▶ ${`<a href="${L.liarDeck}" target="_blank" rel="noopener" style="color: ${C.link}; font-weight: 600">Deck: the Mandelbrot liar</a>`}<br><span style="font-size: 12px; color: ${C.muted}">best finished result · 20 slides</span></span>
<span>▶ ${`<a href="${L.paper}" target="_blank" rel="noopener" style="color: ${C.link}; font-weight: 600">Paper draft</a>`}<br><span style="font-size: 12px; color: ${C.muted}">page 6 · being rebuilt around the lead</span></span>
<span style="grid-column: span 2">Post drafts 1 and 2 are on page 5 · <b>not posted</b> · draft 2 is about this lead</span>
</div>

${label(1130, 812, 'SOURCES TO READ', C.muted)}
<div style="position: absolute; left: 1130px; top: 840px; width: 414px; display: flex; flex-direction: column; gap: 6px; font-size: 14px; line-height: 19px">
<span>${`<a href="${L.dimitrov}" target="_blank" rel="noopener" style="color: ${C.link}; font-weight: 600">Dimitrov 2019</a>`} · the theorem we would improve</span>
<span>${`<a href="${L.dubinin84}" target="_blank" rel="noopener" style="color: ${C.link}; font-weight: 600">Dubinin 1984</a>`} · the one-length hedgehog bound</span>
<span>${`<a href="${L.dubinin2018}" target="_blank" rel="noopener" style="color: ${C.link}; font-weight: 600">Dubinin 2018 chapter</a>`} · unread, paywalled</span>
<span>${`<a href="${L.mlgraham}" target="_blank" rel="noopener" style="color: ${C.link}; font-weight: 600">Lean proof of Dimitrov</a>`} · by others, public</span>
</div>
`;

process.stdout.write(`<!doctype html>
<html lang="en">
<head>
<meta charset="utf-8">
<title>Overview map</title>
<script src="./support.js"></script>
</head>
<body>
<x-dc>
<helmet>
<link rel="stylesheet" href="https://fonts.googleapis.com/css2?family=Inter:wght@400;500;600;700&amp;family=IBM+Plex+Mono:wght@400;500&amp;display=swap">
<style>
body{margin:0}
</style>
</helmet>
<div data-root style="position: relative; width: ${W}px; height: ${H}px; overflow: hidden; background: ${C.bg}; font-family: Inter, 'Helvetica Neue', system-ui, sans-serif; color: ${C.ink}">
${body}
</div>
</x-dc>
<script type="text/x-dc" data-dc-script data-props='{"$preview":{"width":${W},"height":${H}}}'>
class Component extends DCLogic {
renderVals() { return {}; }
}
</script>
</body>
</html>
`);
