try { require(require('path').join(__dirname, '../ds/hook.js')); } catch (e) { console.warn('design-system hook not loaded: ' + e.message); } // LiMA + Marks & Channels pass on every .dc.html written (board/DESIGN-SYSTEM-MAP.md)
// Map.dc.html — CORE · How it fits: one-screen mind map, rebuilt 2026-12-08 ~21:50 Vilnius by "Board - Map Refresh".
// Every node is checked against its source in board/MAP-CHECK.md. Old version: map.bak-2135.js.
// Usage: node map.js HH:MM > out/Map.dc.html   (explanations live in project/Map-notes.dc.html, not here)
const { C, L, MONO, f, hedgehog } = require('./lib');
const NOW = process.argv[2] || '21:50';
const W = 1600, H = 1100;
const U = {
  fitsDeck: 'https://claude.ai/artifact/AeRL22MH57i4dcVdypBmGP',
  thmjDeck: 'https://claude.ai/artifact/BQSUc6fDTo1PM2AeeGtqaU',
  he: 'https://zenodo.org/records/24225091',
  shou: 'https://zenodo.org/records/24143384',
};

const box = (x, y, w, h, inner, st = '') =>
  `<div style="position: absolute; left: ${x}px; top: ${y}px; width: ${w}px; height: ${h}px; box-sizing: border-box; ${st}">${inner}</div>`;
const label = (x, y, t, col = C.muted, w = 0) =>
  `<div style="position: absolute; left: ${x}px; top: ${y}px;${w ? ` width: ${w}px;` : ''} font-size: 12px; line-height: 16px; font-weight: 600; letter-spacing: 0.06em; color: ${col}">${t}</div>`;
const line = (x1, y1, x2, y2, { w = 2, col = C.muted, dash = '' } = {}) =>
  `<line x1="${x1}" y1="${y1}" x2="${x2}" y2="${y2}" stroke="${col}" stroke-width="${w}" stroke-linecap="round"${dash ? ` stroke-dasharray="${dash}"` : ''}/>`;
const lk = (href, txt, col = C.link) => `<a href="${href}" target="_blank" rel="noopener" style="color: ${col}; font-weight: 600">${txt}</a>`;

// node styles: ink = ours, done · blue = ours, running · orange outline = outside (not ours) · dashed grey = closed / overtaken · vermillion = needs you
const flex = 'display: flex; flex-direction: column; justify-content: center;';
const ink = (pad = '6px 12px') => `border-radius: 6px; background: ${C.ink}; color: #ffffff; padding: ${pad}; ${flex}`;
const out = (col = C.muted) => `border-radius: 6px; border: 1.5px solid ${col}; background: #ffffff; padding: 6px 12px; ${flex}`;
const live = `border-radius: 6px; border: 2px solid ${C.blue}; background: ${C.paleBlue}; padding: 3px 10px; ${flex}`;
const fable = `border-radius: 6px; border: 2px solid ${C.blue}; background: ${C.paleBlue}; box-shadow: inset 6px 0 0 ${C.orange}; padding: 3px 10px 3px 16px; ${flex}`;
const outside = `border-radius: 6px; border: 2px solid ${C.orange}; background: #ffffff; padding: 3px 10px; ${flex}`;
const you = `border-radius: 6px; border: 2px solid ${C.verm}; background: #ffffff; padding: 8px 12px; ${flex}`;
const dead = `border-radius: 6px; border: 1.5px dashed ${C.grey}; background: transparent; color: ${C.muted}; padding: 3px 10px; ${flex}`;
const t = (main, sub, size = 14, subCol) => `<span style="font-size: ${size}px; line-height: ${size + 5}px; font-weight: 600">${main}</span>${sub ? `<span style="font-size: 12px; line-height: 16px; ${subCol ? `color: ${subCol}` : 'opacity: 0.8'}">${sub}</span>` : ''}`;
const tag = (txt, col) => `<span style="font-size: 10px; line-height: 12px; font-weight: 700; letter-spacing: 0.08em; color: ${col}">${txt}</span>`;

// Route (top)
const RW = 220, route = [
  [300, 'Gödel question', 'closed · no escape', dead],
  [552, 'Self-reference', 'Mandelbrot liar · known', dead],
  [804, 'Outside targets', '2 dropped by 17:07', dead],
  [1056, 'Dimitrov constant', 'lead since 17:35', out(C.ink)],
  [1308, 'Lean check, doubled', 'the plan since 19:32', live.replace('3px 10px', '6px 12px')],
];

// Right column: what happened on the lead (file save times, Vilnius). [time, main, sub, style]
const steps = [
  ['17:35', 'Two-length conjecture stated', 'would lift 0.173 to 0.223', ink('3px 10px')],
  ['18:24', 'Symmetric case proved', 'first step on the circle inequality', ink('3px 10px')],
  ['18:43', 'Theorem J written', 'a multi-length hedgehog bound', ink('3px 10px')],
  ['19:02', 'AI referee: no error found', 'one lemma was already in a public proof', ink('3px 10px')],
  ['19:12', 'Numerical attack: nothing breaks', 'no counterexample anywhere tried', ink('3px 10px')],
  ['19:22', 'Two preprints double the constant', 'He Qijun and shou · (log 2)/2 = 0.347', outside],
  ['19:32', 'New plan: check it in Lean', 'our Theorem J as the reciprocal leg', ink('3px 10px')],
  ['19:57', 'Reciprocal bound 0.3794', 'proved, given Theorem J', ink('3px 10px')],
  ['20:48', "Dubinin's book asks our question", 'four-spike case, no answer given', outside],
  ['20:54', "He's leg proved in Lean", '3 frozen statements, standard axioms', ink('3px 10px')],
  ['21:21', 'Ruzsa extension refereed', 'correct · one fixable gap', ink('3px 10px')],
  ['21:29', 'Theorem J compiles in Lean', 'standard axioms only', ink('3px 10px')],
  ['now', "Proof attempt on Dubinin's question", 'Opus · running', live],
  ['now', 'Second attempt, same question', 'Fable · running', fable],
  ['–', 'Rest of the reciprocal leg in Lean', 'not started', dead],
];
const isOut = (st) => st === outside;
const subColOf = (st) => (st === live || st === fable ? C.blue : st === outside ? C.muted : null);

let svg = '';
for (let i = 0; i < route.length - 1; i++) svg += line(route[i][0] + RW, 176, route[i + 1][0], 176, { col: C.grey });
svg += line(1418, 206, 900, 330, { w: 3, col: C.blue });          // live plan stage -> centre
svg += line(960, 450, 1130, 450, { w: 4, col: C.blue });          // centre -> timeline
svg += line(470, 640, 650, 520, { w: 2, col: C.ink });            // ours -> centre
svg += line(470, 380, 660, 400, { w: 2, col: C.grey, dash: '6 6' }); // settled -> centre
svg += line(800, 610, 800, 664, { w: 2, col: C.orange });         // outside -> centre

const stepNodes = steps.map(([tm, m, s, st], i) => {
  const y = 300 + i * 44;
  return `<div style="position: absolute; left: 1130px; top: ${y + 11}px; width: 50px; font-family: ${MONO}; font-size: 12px; color: ${C.muted}">${tm}</div>` +
    box(1180, y, 364, 39, `<span style="font-size: 13px; line-height: 17px; font-weight: 600">${m}</span><span style="font-size: 11px; line-height: 15px; ${subColOf(st) ? `color: ${subColOf(st)}` : 'opacity: 0.8'}">${isOut(st) ? 'OUTSIDE · ' : ''}${s}</span>`, st);
}).join('');

const body = `
<div style="position: absolute; left: 64px; top: 40px; font-size: 26px; line-height: 32px; font-weight: 600">How it fits</div>
<div style="position: absolute; left: 64px; top: 76px; width: 620px; font-size: 13px; line-height: 18px; color: ${C.muted}">Black = ours, done · blue = ours, running · <b style="color: ${C.ink}">orange outline = outside, not ours</b> · dashed grey = closed or overtaken · vermillion = needs you · ours is checked by AI only, no human referee</div>
<!--stamp--><div style="position: absolute; left: 700px; top: 40px; width: 836px; font-size: 12px; line-height: 17px; color: ${C.muted}; text-align: right"><b style="color: ${C.ink}">Updated ${NOW} Vilnius time, 8 Dec 2026</b> · from ${f('explore/REFEREE-SN.md')}, ${f('explore/STRESS-SN.md')}, ${f('explore/PREPRINTS-CHECK.md')}, ${f('explore/NEXT-TARGET.md')}, ${f('explore/KAPPA-BOUND.md')}, ${f('board/FINDINGS-AUDIT.md')}, ${f('explore/DUBININ-SOURCES-2.md')}, ${f('lean/HE-LEG.md')}, ${f('lean/THEOREM-J-LEG.md')}, ${f('explore/REFEREE-RUZSA.md')}, ${f('board/STATUS.md')}, ${f('board/MAP-CHECK.md')} · <b style="color: ${C.ink}">notes ▶</b></div><!--/stamp-->

<svg width="${W}" height="${H}" viewBox="0 0 ${W} ${H}" style="position: absolute; left: 0; top: 0" aria-hidden="true">${svg}</svg>

${label(64, 168, 'HOW WE GOT HERE →')}
${route.map(([x, m, s, st]) => box(x, 146, RW, 60, t(m, s, 15, st.includes(C.blue) ? C.blue : null), st)).join('')}

<!-- centre -->
<div style="position: absolute; left: 640px; top: 290px; width: 320px; height: 320px; box-sizing: border-box; border: 5px solid ${C.blue}; border-radius: 50%; background: #ffffff; display: flex; flex-direction: column; align-items: center; justify-content: center; text-align: center; gap: 3px; padding: 26px">
${hedgehog({ size: 64, n: 4, b: 0.6, stroke: 2.5 })}
<span style="font-size: 12px; line-height: 16px; font-weight: 600; letter-spacing: 0.06em; color: ${C.blue}">THE PLAN NOW</span>
<b style="font-size: 21px; line-height: 25px">Check the doubled constant in Lean</b>
<span style="font-size: 22px; line-height: 28px; font-family: ${MONO}">0.173 → 0.347</span>
<span style="font-size: 12px; line-height: 16px; color: ${C.muted}">Dimitrov's (log 2)/4 → (log 2)/2,<br>from two outside preprints</span>
<span style="font-size: 12px; line-height: 16px; color: ${C.ink}"><b>He's leg ✓ · Theorem J ✓</b><br>rest of the reciprocal leg: not done</span>
</div>

${label(64, 272, 'SETTLED · the Gödel phase')}
${box(64, 300, 406, 56, t('No escape from Gödel', 'no truth-value scheme escapes incompleteness · proved', 17), ink('6px 14px'))}
${box(64, 364, 406, 56, t('Liar = z² + c, checked in Lean', 'best finished result · known in other words (' + lk(L.grim, 'Grim 1993', '#ffffff') + ')', 15), ink())}
${box(64, 428, 406, 40, t('Circle-valued truth = revision theory', '', 13) + '<span style="font-size: 11px; line-height: 14px; opacity: 0.8">a restatement of known work</span>', out().replace('6px 12px', '2px 12px'))}
${box(64, 476, 198, 40, t('Circle quantifier', 'closed', 13), dead)}
${box(272, 476, 198, 40, t('Dimitrov in Lean', 'done by others first', 13), dead)}

${label(64, 540, 'OURS ON THE LEAD · AI-checked, no human referee', C.ink, 406)}
${box(64, 568, 406, 76, t('Theorem J', 'a multi-length hedgehog inequality · passed an AI referee and a numerical attack · compiles in Lean · not found in the literature checked', 19), ink('6px 14px'))}
${box(64, 652, 406, 54, t('Reciprocal bound 0.3794', "about 2% above shou's 0.372, by another method · much more when most conjugates lie on the circle", 15), ink())}
${box(64, 714, 406, 52, t('Ruzsa extension', "widens Delaygue's case of Ruzsa's conjecture · refereed correct, one fixable gap · footnote-sized", 14, C.muted), out(C.ink))}
${box(64, 774, 406, 46, t('Overtaken: 0.211 and 0.281 for every α', "beaten by He's (log 2)/2 · no longer new", 13), dead)}

${label(64, 844, 'NEEDS YOU', C.verm)}
${box(64, 870, 406, 96, `<span style="font-size: 13px; line-height: 19px; font-weight: 600">A human expert to check Theorem J</span><span style="font-size: 13px; line-height: 19px">Post draft 4 · not posted, only you post</span><span style="font-size: 13px; line-height: 19px">A Fable referee of Theorem J · waits for your yes</span>`, you)}
<div style="position: absolute; left: 64px; top: 984px; width: 406px; font-size: 12px; line-height: 17px; color: ${C.muted}">Machine-checked in Lean so far: the liar, He's inequality and its bound, Theorem J. Who is working now: the Record frame.</div>

${label(520, 640, "OUTSIDE · other people's results, not ours", C.muted)}
${box(520, 668, 560, 54, t(lk(U.he, 'He Qijun', C.link) + ', preprint, 14 Nov 2026', "non-reciprocal α: house(α) ≥ 2^(1/(2n)) · unrefereed · we proved it in Lean", 14, C.muted), outside.replace('3px 10px', '4px 12px'))}
${box(520, 730, 560, 54, t(lk(U.shou, 'shou', C.link) + ', preprint, Nov 2026', 'reciprocal α: 0.372 · with He, doubles Dimitrov\'s constant · unrefereed, AI found no error', 14, C.muted), outside.replace('3px 10px', '4px 12px'))}
${box(520, 792, 560, 54, t("Dubinin's 2014 book, Exercise 4.4(7)", 'asks our two-length conjecture with four spikes · no answer given · still open', 14, C.muted), outside.replace('3px 10px', '4px 12px'))}
${box(520, 854, 560, 40, t(lk(L.dimitrov, 'Dimitrov 2019', C.link) + " · the theorem: (log 2)/4 = 0.173 · " + lk(L.mlgraham, 'its public Lean proof', C.link), '', 13), outside.replace('3px 10px', '4px 12px'))}

${label(520, 916, 'DECKS AND DRAFTS · nothing posted or submitted')}
<div style="position: absolute; left: 520px; top: 942px; width: 560px; display: grid; grid-template-columns: 1fr 1fr; gap: 8px 20px; font-size: 15px; line-height: 21px">
<span>▶ ${lk(U.fitsDeck, 'Deck: how it fits, tonight')}</span>
<span>▶ ${lk(U.thmjDeck, 'Deck: Theorem J explained')}</span>
<span>▶ ${lk(L.resultsDeck, 'Deck: the Gödel results')}</span>
<span>▶ ${lk(L.liarDeck, 'Deck: the Mandelbrot liar')}</span>
<span>▶ ${lk(L.paper, 'Paper draft')} <span style="font-size: 12px; color: ${C.muted}">page 6</span></span>
<span style="font-size: 13px">Post drafts on page 5 · <b>not posted</b></span>
</div>

${label(1130, 272, 'ON THE LEAD · file times, Vilnius', C.blue)}
${stepNodes}
<div style="position: absolute; left: 1130px; top: 970px; width: 414px; font-size: 12px; line-height: 17px; color: ${C.muted}">Orange-edged steps are outside facts. The Fable attempt has an orange stripe (Fable stands out).</div>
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
