// Shared helpers for the board frames owned by the "Lean and Plan Frames" session (gen3).
// Colours follow Marks & Channels (Bertin): ink = done, blue = live/open, grey = dropped/not started,
// vermillion = needs the user, orange = outside anchors only.
const C = {
  ink: '#1b1c20', muted: '#575a63', rule: '#ebe9e3', border: '#d8d6cf', grey: '#c4c2bb',
  blue: '#0072b2', link: '#0b4a86', verm: '#c45a0c', orange: '#e69f00', bg: '#fbfaf7', paleBlue: '#e8f1f8',
};
const MONO = "'IBM Plex Mono', monospace";

const L = {
  planDeck: 'https://claude.ai/artifact/MFEsuC9LidXtp5AJcVe9pH',
  resultsDeck: 'https://claude.ai/artifact/KhLuZir7p8e9FVxVk8Kj6j',
  liarDeck: 'https://claude.ai/artifact/4HGVJrApRp8up4vDSGpw6K',
  paper: 'https://claude.ai/artifact/4Cuw8QSFQ5ZkRrg4c92j2b#page-paper',
  dimitrov: 'https://arxiv.org/abs/1912.12545',
  dimitrovBlog: 'https://galoisrepresentations.org/2020/02/10/vesselin-dimitrov-on-schinzel-zassenhaus/',
  mlgraham: 'https://github.com/mlgraham/lean-eval-dimitrov-submission',
  leanEval: 'https://github.com/leanprover/lean-eval-submissions/tree/main/results',
  dubinin84: 'https://www.mathnet.ru/eng/sm2051',
  dubinin94: 'https://www.mathnet.ru/eng/rm1153',
  akhmed: 'https://www.mathnet.ru/eng/ivm590',
  dubinin2018: 'https://doi.org/10.1007/978-3-319-70154-7_5',
  bsv: 'https://arxiv.org/abs/2205.08107',
  grim: 'https://pgrim.org/articles/self-referenceandchaosinfuzzylogic.pdf',
  grhLean: 'https://github.com/lsernau/grh-lean',
  weylChallenge: 'https://raw.githubusercontent.com/leanprover/lean-eval/main/generated/annals_dirichlet_weyl_bound/Challenge.lean',
};

const a = (href, text, extra = '') =>
  `<a href="${href}" target="_blank" rel="noopener" style="color: ${C.link}; font-weight: 600; text-decoration: underline; text-underline-offset: 2px${extra ? '; ' + extra : ''}">${text}</a>`;
// A project file. The project folder is not hosted anywhere, so a file can't be a link; shown in mono, grey.
const f = (name) => `<span style="font-family: ${MONO}; font-size: 0.9em; color: ${C.muted}">${name}</span>`;

const eyebrow = (t, color = C.muted) =>
  `<span style="font-size: 12px; line-height: 16px; font-weight: 600; letter-spacing: 0.06em; color: ${color}">${t}</span>`;

const stamp = (time, sources) =>
  `<!--stamp--><div style="font-size: 12px; line-height: 17px; color: ${C.muted}; border-bottom: 1px solid ${C.rule}; padding-bottom: 8px"><b style="color: ${C.ink}">Updated ${time} Vilnius time, 8 Dec 2026</b> · from ${sources}</div><!--/stamp-->`;

// Marks
const mark = {
  done: `<span style="display: inline-block; flex-shrink: 0; width: 12px; height: 12px; background: ${C.ink}"></span>`,
  proved: `<span style="display: inline-block; flex-shrink: 0; width: 12px; height: 12px; background: ${C.ink}"></span>`,
  observed: `<span style="display: inline-block; flex-shrink: 0; width: 12px; height: 12px; box-sizing: border-box; border: 2px solid ${C.ink}; border-radius: 50%"></span>`,
  live: `<span style="display: inline-block; flex-shrink: 0; width: 12px; height: 12px; border-radius: 50%; background: ${C.blue}"></span>`,
  open: `<span style="display: inline-block; flex-shrink: 0; width: 12px; height: 12px; border-radius: 50%; background: ${C.blue}"></span>`,
  dead: `<span style="display: inline-block; flex-shrink: 0; width: 12px; height: 12px; background: ${C.grey}"></span>`,
  you: `<span style="display: inline-block; flex-shrink: 0; width: 12px; height: 12px; transform: rotate(45deg) scale(0.85); background: ${C.verm}"></span>`,
  idle: `<span style="display: inline-block; flex-shrink: 0; width: 12px; height: 12px; box-sizing: border-box; border: 2px dashed ${C.grey}"></span>`,
  decision: `<span style="display: inline-block; flex-shrink: 0; width: 12px; height: 12px; background: ${C.blue}"></span>`,
};
const legend = (items) =>
  `<div style="display: flex; flex-wrap: wrap; gap: 8px 18px; font-size: 12px; line-height: 16px; color: ${C.muted}">${items
    .map(([k, t]) => `<span style="display: flex; align-items: center; gap: 6px">${mark[k]}${t}</span>`)
    .join('')}</div>`;

const deckLinks = (title = 'PRESENTATIONS AND PAPER') =>
  `<div style="display: flex; flex-direction: column; gap: 10px; padding: 16px 20px; background: ${C.paleBlue}; border-radius: 6px">${eyebrow(title, C.link)}<div style="display: grid; grid-template-columns: repeat(4, minmax(0, 1fr)); gap: 12px">${[
    [L.planDeck, 'Gödel × Monodromy: the plan', '16 slides · the starting plan (history)'],
    [L.resultsDeck, 'Truth on a Circle: the results', '23 slides · the Gödel phase'],
    [L.liarDeck, 'The liar in the Mandelbrot set', '20 slides · the best finished result'],
    [L.paper, 'Research paper draft', 'page 6 of this board · not submitted'],
  ]
    .map(([h, t, s]) => `<div style="display: flex; flex-direction: column; gap: 2px"><span style="font-size: 16px; line-height: 22px">▶ ${a(h, t)}</span><span style="font-size: 12px; line-height: 16px; color: ${C.muted}">${s}</span></div>`)
    .join('')}</div></div>`;

const page = ({ title, w, h, body, pad = '40px 48px', gap = 28 }) => `<!doctype html>
<html lang="en">
<head>
<meta charset="utf-8">
<title>${title}</title>
<script src="./support.js"></script>
</head>
<body>
<x-dc>
<helmet>
<link rel="stylesheet" href="https://fonts.googleapis.com/css2?family=Inter:wght@400;500;600;700&amp;family=IBM+Plex+Mono:wght@400;500&amp;display=swap">
<style>
body{margin:0}
a:hover{opacity:0.8}
</style>
</helmet>
<div data-root style="width: ${w}px; height: ${h}px; overflow: hidden; box-sizing: border-box; padding: ${pad}; background: ${C.bg}; font-family: Inter, 'Helvetica Neue', system-ui, sans-serif; color: ${C.ink}; display: flex; flex-direction: column; gap: ${gap}px">
${body}
</div>
</x-dc>
<script type="text/x-dc" data-dc-script data-props='{"$preview":{"width":${w},"height":${h}}}'>
class Component extends DCLogic {
renderVals() { return {}; }
}
</script>
</body>
</html>
`;

// Hedgehog picture: n long spikes (length 1) and n short (length b), alternating, or at given angles.
function hedgehog({ size = 160, n = 4, b = 0.62, angles = null, stroke = 3 }) {
  const r = size / 2 - 6;
  const cx = size / 2, cy = size / 2;
  const sp = [];
  for (let k = 0; k < 2 * n; k++) {
    const long = k % 2 === 0;
    const th = angles ? angles[k] : (Math.PI * k) / n - Math.PI / 2;
    const len = (long ? 1 : b) * r;
    sp.push(`<path d="M ${cx} ${cy} L ${(cx + len * Math.cos(th)).toFixed(1)} ${(cy + len * Math.sin(th)).toFixed(1)}" stroke="${long ? C.ink : C.blue}" stroke-width="${stroke}" stroke-linecap="round"/>`);
  }
  return `<svg width="${size}" height="${size}" viewBox="0 0 ${size} ${size}" role="img" aria-label="Alternating two-length hedgehog with ${n} long and ${n} short spikes" style="display: block; flex-shrink: 0"><circle cx="${cx}" cy="${cy}" r="${r}" fill="none" stroke="${C.border}" stroke-dasharray="3 4"/>${sp.join('')}<circle cx="${cx}" cy="${cy}" r="3" fill="${C.ink}"/></svg>`;
}

// Number line of Schinzel–Zassenhaus constants (values from explore/DIMITROV-CONSTANT.md and -CHECK.md).
function constantLine({ width = 1104 }) {
  const x0 = 40, x1 = width - 110, lo = 0.15, hi = 0.45;
  const X = (v) => x0 + ((v - lo) / (hi - lo)) * (x1 - x0);
  const pts = [
    { v: 0.1733, lab: '0.1733', t: 'proved · Dimitrov 2019', s: 'ink', row: 0 },
    { v: 0.2228, lab: '0.2228', t: 'if Conjecture A holds', s: 'blue', row: 1 },
    { v: 0.2812, lab: '0.2812', t: 'Smyth · only non-reciprocal α', s: 'grey', row: 0 },
    { v: 0.3096, lab: '0.3096', t: 'if a multi-length bound (Conj. B) holds', s: 'blueh', row: 1 },
    { v: 0.4218, lab: '0.4218', t: 'smallest value found · x¹² − x⁸ + 1', s: 'orange', row: 0 },
  ];
  const y = 70;
  let s = `<svg width="${width}" height="150" viewBox="0 0 ${width} 150" role="img" aria-label="Number line of lower bounds for n times log of the house of an algebraic integer" style="display: block">`;
  s += `<line x1="${x0}" y1="${y}" x2="${x1}" y2="${y}" stroke="${C.muted}" stroke-width="1.5"/>`;
  for (let v = 0.15; v <= 0.4501; v += 0.05) s += `<line x1="${X(v)}" y1="${y - 4}" x2="${X(v)}" y2="${y + 4}" stroke="${C.muted}"/><text x="${X(v)}" y="${y + 18}" font-size="11" font-family="IBM Plex Mono, monospace" fill="${C.muted}" text-anchor="middle">${v.toFixed(2)}</text>`;
  // gap bar: proved -> conjectured
  s += `<rect x="${X(0.1733)}" y="${y - 7}" width="${X(0.2228) - X(0.1733)}" height="14" fill="${C.blue}" opacity="0.25"/>`;
  s += `<rect x="${X(0.2228)}" y="${y - 7}" width="${X(0.4218) - X(0.2228)}" height="14" fill="${C.grey}" opacity="0.25"/>`;
  for (const p of pts) {
    const fill = p.s === 'ink' ? C.ink : p.s === 'blue' ? C.blue : p.s === 'orange' ? C.orange : p.s === 'grey' ? C.grey : '#ffffff';
    const strokeC = p.s === 'blueh' ? C.blue : C.ink;
    const ly = p.row === 0 ? y - 26 : y + 44;
    s += `<circle cx="${X(p.v)}" cy="${y}" r="8" fill="${fill}" stroke="${strokeC}" stroke-width="${p.s === 'blueh' ? 2.5 : 1}"/>`;
    s += `<text x="${X(p.v)}" y="${ly}" font-size="14" font-weight="600" font-family="Inter, sans-serif" fill="${C.ink}" text-anchor="middle">${p.lab}</text>`;
    s += `<text x="${X(p.v)}" y="${ly + 16}" font-size="12" font-family="Inter, sans-serif" fill="${C.muted}" text-anchor="middle">${p.t}</text>`;
  }
  s += `<text x="${x0}" y="14" font-size="12" font-family="Inter, sans-serif" fill="${C.muted}">Lower bounds c in  n · log(house of α) ≥ c  for algebraic integers α of degree n, not roots of unity. Further right = stronger.</text>`;
  s += `</svg>`;
  return s;
}

module.exports = { C, L, MONO, a, f, eyebrow, stamp, mark, legend, deckLinks, page, hedgehog, constantLine };
