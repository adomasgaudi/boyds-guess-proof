// Strategy (RESULTS) frame: tonight's state of the Dimitrov-constant lead.
// Base: board/ds/out2/Strategy.dc.html (live + the design-pass SVG font fix).
// Sources: explore/PREPRINTS-CHECK.md, explore/KAPPA-BOUND.md, lean/THEOREM-J-LEG.md, lean/HE-LEG.md,
// explore/DUBININ-EXERCISE.md, explore/DUBININ-EXERCISE-FABLE.md, explore/DUBININ-SOURCES-2.md, explore/REFEREE-RUZSA.md,
// board/FINDINGS-AUDIT.md, FINDINGS.md F269–F357.
const fs = require('fs'), path = require('path'), L = require('./lib');
const name = 'Strategy.dc.html';
let h = fs.readFileSync(path.join(__dirname, '..', 'ds', 'out2', name), 'utf8');
const t = process.argv[2] || L.now();
h = L.replaceStamp(h, t, ['explore/PREPRINTS-CHECK.md', 'explore/KAPPA-BOUND.md', 'lean/THEOREM-J-LEG.md', 'lean/HE-LEG.md', 'explore/DUBININ-EXERCISE.md', 'explore/DUBININ-EXERCISE-FABLE.md', 'explore/DUBININ-SOURCES-2.md', 'explore/REFEREE-RUZSA.md', 'board/FINDINGS-AUDIT.md', 'FINDINGS.md'], ' F269–F357; earlier outcomes from <span style="font-family: \'Geist Mono\', monospace; font-size: 0.9em; color: #4b4b4f">math/</span>, <span style="font-family: \'Geist Mono\', monospace; font-size: 0.9em; color: #4b4b4f">review/</span>', name);

h = L.rep(h, [
  ['No theorem that matters yet. The live lead is a conjecture.</h1>',
   'Two outside preprints doubled Dimitrov’s constant. Ours: Theorem J, now checked in Lean, and a slightly better bound for reciprocal α.</h1>'],
  ['THE LIVE LEAD · DIMITROV\'S CONSTANT · CONJECTURE, NOT PROVED</span>',
   'THE LIVE LEAD · DIMITROV\'S CONSTANT · WHAT IS OURS, WHAT IS NOT · no human has checked any of it</span>'],
], name);

// ---- number line
const X = v => 40 + (v - 0.15) / 0.30 * 902;
const C = { ours: '#0b0b0c', conj: '#ffffff', out: '#e69f00', sup: '#d9d9dc' };
const pts = [
  // value, label, sub, kind, position (above1, above2, below1, below2)
  [0.17329, '0.1733', 'Dimitrov 2019 · proved', 'out', 'a1'],
  [0.2114, '0.2114', 'ours · superseded', 'sup', 'b1'],
  [0.2228, '0.2228', 'ours · if Conjecture A holds', 'conj', 'a2'],
  [0.2812, '0.2812', 'Smyth · non-reciprocal α only', 'out', 'b2'],
  [0.3096, '0.3096', 'Dubickas · non-reciprocal α', 'out', 'a1'],
  [0.34657, '0.3466', 'He + shou preprints · all α', 'out', 'b1'],
  [0.37233, '0.3723', 'shou · reciprocal α', 'out', 'a2'],
  [0.3794, '0.3794', 'ours · reciprocal α (Theorem J)', 'ours', 'b2'],
  [0.4218, '0.4218', 'smallest found · x¹² − x⁸ + 1', 'conj', 'a1'],
];
const Y = { a1: [52, 66], a2: [24, 38], b1: [130, 144], b2: [158, 172] };
let svg = `<svg width="1052" height="196" viewBox="0 0 1052 196" role="img" aria-label="Number line of lower bounds for n times log of the house of an algebraic integer: ours versus outside results" style="display: block">`;
svg += `<g transform="translate(0,12)"><line x1="40" y1="94" x2="942" y2="94" stroke="#4b4b4f" stroke-width="1.5"/>`;
for (let v = 0.15; v <= 0.4501; v += 0.05) { const x = X(v); svg += `<line x1="${x}" y1="90" x2="${x}" y2="98" stroke="#4b4b4f"/><text x="${x}" y="110" font-size="11" font-family="Geist Mono, monospace" fill="#8a8a90" text-anchor="middle">${v.toFixed(2)}</text>`; }
svg += `<rect x="${X(0.34657)}" y="88" width="${X(0.45) - X(0.34657)}" height="12" fill="#e69f00" opacity="0.18"/>`;
for (const [v, lab, sub, k, pos] of pts) {
  const x = X(v), [y1, y2] = Y[pos], above = pos[0] === 'a';
  svg += `<line x1="${x}" y1="${above ? y2 + 4 : 102}" x2="${x}" y2="${above ? 86 : y1 - 12}" stroke="#cfcfd3"/>`;
  const stroke = k === 'conj' ? '#2563eb' : (k === 'out' ? '#b45309' : '#0b0b0c');
  svg += k === 'out'
    ? `<rect x="${x - 7}" y="87" width="14" height="14" fill="${C.out}" stroke="${stroke}" stroke-width="1" transform="rotate(45 ${x} 94)"/>`
    : `<circle cx="${x}" cy="94" r="${k === 'ours' ? 9 : 7}" fill="${C[k]}" stroke="${stroke}" stroke-width="${k === 'conj' ? 2.5 : 1}"/>`;
  svg += `<text x="${x}" y="${y1}" font-size="14" font-weight="600" font-family="Geist, sans-serif" fill="${k === 'sup' ? '#8a8a90' : '#0b0b0c'}" text-anchor="middle"${k === 'sup' ? ' text-decoration="line-through"' : ''}>${lab}</text>`;
  svg += `<text x="${x}" y="${y2}" font-size="12" font-family="Geist, sans-serif" fill="#4b4b4f" text-anchor="middle">${sub}</text>`;
}
svg += `</g><text x="40" y="12" font-size="12" font-family="Geist, sans-serif" fill="#4b4b4f">Lower bounds c in  n · log(house of α) ≥ c  (α an algebraic integer of degree n, not a root of unity). Further right = stronger.</text></svg>`;
{
  const lines = h.split('\n');
  const i = lines.findIndex(l => l.startsWith('<svg width="1052" height="150"'));
  if (i < 0) throw new Error('number line not found');
  lines[i] = svg;
  // legend = next non-empty line starting with the legend div
  const j = lines.findIndex((l, k) => k > i && l.startsWith('<div style="display: flex; flex-wrap: wrap; gap: 8px 18px'));
  const sw = (style, txt) => `<span style="display: flex; align-items: center; gap: 6px"><span style="display: inline-block; flex-shrink: 0; width: 12px; height: 12px; box-sizing: border-box; ${style}"></span>${txt}</span>`;
  lines[j] = `<div style="display: flex; flex-wrap: wrap; gap: 8px 18px; font-size: 12px; line-height: 16px; color: #4b4b4f">` +
    sw('background: #0b0b0c; border-radius: 50%', '<b>ours</b>, proved (on paper by AI, AI-refereed; Theorem J itself also in Lean)') +
    sw('border: 2.5px solid #2563eb; border-radius: 50%', 'open: conjecture or only computed') +
    sw('background: #e69f00; border: 1px solid #b45309; transform: rotate(45deg)', '<b>not ours</b>: published or preprint results of others') +
    sw('background: #d9d9dc; border-radius: 50%', 'ours, superseded') + `</div>`;
  // rows
  const r = lines.findIndex((l, k) => k > j && l.startsWith('<div style="display: flex; flex-direction: column"><div style="display: grid; grid-template-columns: 20px minmax(0, 1fr) 210px 200px'));
  const MK = { ours: 'background: #0b0b0c', open: 'border: 2.5px solid #2563eb; border-radius: 50%', out: 'background: #e69f00; border: 1px solid #b45309; transform: rotate(45deg)', sup: 'background: #d9d9dc' };
  const row = (k, txt, lab, srcTxt) => `<div style="display: grid; grid-template-columns: 20px minmax(0, 1fr) 210px 200px; column-gap: 12px; align-items: center; min-height: 30px; padding: 3px 0; border-bottom: 1px solid #e6e6e8"><span style="display: inline-block; flex-shrink: 0; width: 12px; height: 12px; box-sizing: border-box; ${MK[k]}"></span><span style="font-size: 14px; line-height: 19px">${txt}</span><span style="font-size: 12px; line-height: 16px; color: #4b4b4f">${lab}</span><span style="font-size: 12px; line-height: 16px; text-align: right"><span style="font-family: 'Geist Mono', monospace; font-size: 0.9em; color: #4b4b4f">${srcTxt}</span></span></div>`;
  lines[r] = `<div style="display: flex; flex-direction: column">` + [
    row('ours', '<b>Theorem J</b>: a multi-length form of Dubinin’s hedgehog capacity bound', 'ours · checked in Lean 22:06 (statement frozen by its own prover)', 'THEOREM-J-LEG'),
    row('ours', 'Every reciprocal non-cyclotomic α: n·log house ≥ <b>0.3794</b>, about 2 % above shou’s 0.3723, by an unrelated method', 'ours · proved given Theorem J · AI-checked', 'KAPPA-BOUND §3 · F306'),
    row('ours', 'Theorem K: the reciprocal bound grows like ¼·log(1/κ) when few conjugates leave the circle', 'ours · proved given J · low interest · no referee yet', 'KAPPA-BOUND · F305–F311'),
    row('ours', 'Corollary RZ: Theorem J extends Delaygue’s 2026 case of Ruzsa’s conjecture', 'ours · AI-refereed, correct given J', 'REFEREE-RUZSA · F341'),
    row('out', '<b>Not ours:</b> two Nov 2026 Zenodo preprints (He; shou, AI-written) give <b>(log 2)/2 = 0.3466</b> for all α, twice Dimitrov’s constant', 'not ours · unrefereed · our AI check found no error', 'PREPRINTS-CHECK'),
    row('out', '<b>Not ours:</b> He’s inequality and non-reciprocal bound 2^(1/(2n)), checked by us in Lean', 'not ours · our Lean check 20:54', 'HE-LEG · F337–F338'),
    row('sup', 'Our all-α constants 0.2114 and 0.2812 (also 0.329, 0.1947) are below 0.3466', 'ours · superseded', 'FINDINGS-AUDIT'),
    row('open', 'Dubinin’s Exercise 4.4(7) (= Conjecture A for two long + two short spikes): <b>still open</b>; one attack restated it exactly and proved pieces, the Fable attack reduced it to a length-free “Claim E”', 'ours · open · no proof, no counterexample', 'DUBININ-EXERCISE(-FABLE)'),
    row('open', 'Conjecture A in general: no counterexample for n ≤ 4 (every order); special cases proved', 'ours · conjecture', 'DIMITROV-CONSTANT-CHECK · F351'),
    row('ours', 'Obstruction: the standard tool (dissymmetrization) cannot reach the configurations that matter', 'ours · proved', 'TWO-LENGTH-PROOF Thm 5'),
    row('open', 'Is Theorem J new? Not in Dubinin’s book or open-problems chapter (readable pages), not in either preprint', 'cited search · zbMATH/MathSciNet not reached', 'DUBININ-SOURCES-2 · F336'),
  ].join('') + `</div>`;
  h = lines.join('\n');
}

// decks: six, in two rows of three
const deck = (url, title, sub) => `<div style="display: flex; flex-direction: column; gap: 2px"><span style="font-size: 16px; line-height: 22px">▶ <a href="${url}" target="_blank" rel="noopener" style="color: #1e3a8a; font-weight: 600; text-decoration: underline; text-underline-offset: 2px">${title}</a></span><span style="font-size: 12px; line-height: 16px; color: #4b4b4f">${sub}</span></div>`;
{
  const a = h.indexOf('<div style="display: grid; grid-template-columns: repeat(4, minmax(0, 1fr)); gap: 12px">');
  const b = h.indexOf('</div></div>\n', a);
  if (a < 0 || b < 0) throw new Error('decks block');
  h = h.slice(0, a) + '<div style="display: grid; grid-template-columns: repeat(3, minmax(0, 1fr)); gap: 12px">' +
    deck('https://claude.ai/artifact/BQSUc6fDTo1PM2AeeGtqaU', 'Theorem J, simply', '13 slides, voiced · ours, checked only by AI and Lean') +
    deck('https://claude.ai/artifact/AeRL22MH57i4dcVdypBmGP', 'How it fits, tonight', '13 slides, voiced · the whole map, 21:40') +
    deck('https://claude.ai/artifact/YCz9kiWEEX2tUBrt65xEkR', 'Claude Science for this project', 'outside facts: Anthropic product information') +
    deck('https://claude.ai/artifact/KhLuZir7p8e9FVxVk8Kj6j', 'Truth on a Circle: the results', '23 slides · the Gödel phase') +
    deck('https://claude.ai/artifact/4HGVJrApRp8up4vDSGpw6K', 'The liar in the Mandelbrot set', '20 slides · the best finished result of the first phase') +
    deck('https://claude.ai/artifact/MFEsuC9LidXtp5AJcVe9pH', 'Gödel × Monodromy: the plan', '16 slides · the starting plan (history)') +
    h.slice(b);
}
L.save(name, h);
h = require('fs').readFileSync(require('path').join(L.OUT, name), 'utf8');
h = L.rep(h, [['height: 1690px;', 'height: 1970px;'], ['"height":1690}', '"height":1970}']], name);
L.save(name, h);
