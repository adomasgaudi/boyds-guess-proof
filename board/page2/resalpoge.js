try { require(require('path').join(__dirname, '../ds/hook.js')); } catch (e) { console.warn('design-system hook not loaded: ' + e.message); } // LiMA + Marks & Channels pass on every .dc.html written (board/DESIGN-SYSTEM-MAP.md)
const L = require('./lib');
const { C, md, kicker, section, stamp, head, legend, box, pill, frame } = L;
const T = process.argv[2] || '18:40';

const mk = (k, s) => {
  const b = `display: block; width: ${s}px; height: ${s}px; box-sizing: border-box;`;
  return k === 'V' ? b + `background: ${C.ink};` : k === 'R' ? b + `background: ${C.paper}; border: 2px solid ${C.ink};` : b + `background: ${C.grey};`;
};
const WIKI = 'https://en.wikipedia.org/wiki/Levent_Alp%C3%B6ge';
const ev = [
  ['07-19', 'R', 16, 'Jacobian conjecture: explicit 3-variable counterexample', 'others checked the arithmetic within days · [VnExpress](https://e.vnexpress.net/news/tech/personalities/meet-levent-alpoge-the-elusive-princeton-phd-tackling-longstanding-math-problems-with-ai-5151996.html)'],
  ['08-12', 'R', 12, 'Hadamard matrices: 12 open orders below 2000', `[Wikipedia](${WIKI})`],
  ['08-15', 'R', 16, 'Euler blow-up with smooth forcing, with Buckmaster', `priority dispute with OpenAI · [SciAm profile](https://www.scientificamerican.com/article/who-is-levent-alpoege-the-reclusive-genius-behind-ais-math-conquest/)`],
  ['08-19', 'R', 12, 'Carathéodory conjecture: C^∞ counterexample', `[Wikipedia](${WIKI})`],
  ['08-23', 'U', 12, 'Hopf S⁶: complex structure claimed', `unresolved · [Wikipedia](${WIKI})`],
  ['11-20', 'V', 28, 'RH and GRH: a 17.4 M-line Lean proof, made with Claude', 'about 6 weeks · no human-readable paper · [his note](https://alpo.ge/remark.pdf)'],
  ['11-21', 'V', 28, 'Lean FRO + Mathlib certify it', 'comparator · several kernels · 3 standard axioms · [Lean blog](https://leanprover-community.github.io/blog/posts/riemann-hypothesis/) · [Sutherland](https://math.mit.edu/~drew/grh/)'],
  ['11-25', 'V', 16, 'Shrunk to 300k (readable) and 76k (compact) lines', 'Lib/ vs New/ split · GUIDE.md · [lsernau/grh-lean](https://github.com/lsernau/grh-lean)'],
  ['12-07', 'U', 20, 'abc, Vojta and more claimed', 'statements only · every proof is sorry · [maccus.fr](https://maccus.fr/en/abc-conjecture-claude/)'],
];
const timeline = `<div style="position: relative; display: flex; flex-direction: column">
<div style="position: absolute; left: 127px; top: 8px; bottom: 8px; width: 2px; background: #d8d6cf"></div>
${ev.map(([d, k, s, t, sub]) => `<div style="display: grid; grid-template-columns: 96px 64px minmax(0, 1fr); align-items: center; min-height: 50px; padding: 5px 0">
<span style="font-family: 'IBM Plex Mono', monospace; font-size: 13px; color: ${C.mute}">2026-${d}</span>
<div style="display: flex; justify-content: center; position: relative"><span style="${mk(k, s)}"></span></div>
<div style="display: flex; flex-direction: column; gap: 2px; min-width: 0"><span style="font-size: ${s >= 24 ? 17 : 15}px; line-height: 22px;${s >= 24 ? ' font-weight: 600;' : ''}">${md(t)}</span><span style="font-size: 13px; line-height: 18px; color: ${C.mute}">${md(sub)}</span></div>
</div>`).join('\n')}
</div>`;

// Scale: lines of Lean, log scale. Ours from wc -l on lean/GodelMonodromy + lean/Challenge (18:30).
const scale = [
  ['RH proof as released (11-20)', 17374215, C.ink],
  ['readable edition grh/', 300000, C.ink],
  ['compact edition grh-compact/', 76000, C.ink],
  ['abc statements-only release (12-07)', 7424, C.grey],
  ['this project, all Lean (18:30)', 556, C.blue],
];
const lg = (n) => Math.log10(n);
const maxW = 640;
const scaleRows = scale.map(([t, n, col]) => `<div style="display: grid; grid-template-columns: 290px ${maxW + 10}px minmax(0, 1fr); align-items: center; column-gap: 12px; min-height: 30px">
<span style="font-size: 14px; line-height: 19px">${md(t)}</span>
<span style="display: block; height: 16px; width: ${Math.round(maxW * (lg(n) - 2) / (lg(2e7) - 2))}px; background: ${col}"></span>
<span style="font-family: 'IBM Plex Mono', monospace; font-size: 13px; color: ${C.mute}">${n.toLocaleString('en-US')}</span></div>`).join('');

const flow = [
  ['He picks problem + toy model', 'then steers to the real setting', false],
  ['Many Claude agents', '250,000+ pages of "slop"', false],
  ['Lean is the only output', 'no paper', true],
  ['External trust pipeline', 'pinned statement · comparator · kernels · axiom audit', true],
  ['Clean-up pass', '17.4 M → 76k lines', false],
];
const flowHtml = `<div style="display: flex; flex-wrap: wrap; align-items: center; gap: 10px">${flow.map(([t, s, hot], i) => `<div style="display: flex; flex-direction: column; gap: 2px; padding: 10px 14px; border: ${hot ? 2 : 1}px solid ${hot ? C.ink : C.mute}; border-radius: 6px; max-width: 240px"><span style="font-size: 14px; line-height: 19px; font-weight: 600">${t}</span><span style="font-size: 12px; line-height: 16px; color: ${C.mute}">${s}</span></div>${i < flow.length - 1 ? `<span style="font-size: 18px; color: ${C.mute}">→</span>` : ''}`).join('')}</div>`;

const copy = [
  ['Write Challenge files holding only the target statements', 'done', '13 statements in `lean/Challenge/`'],
  ['Check with lake comparator; allow only 3 axioms', 'done', 'comparator PASS (no sandbox: no WSL on this PC); 29 declarations clean'],
  ['Freeze statements before anyone proves', 'partly', 'frozen and hash-checked, but written after the proofs by the prover'],
  ['Split known results from the new argument, add a GUIDE', 'done', 'a Side column in `STATEMENTS.md` + `lean/GUIDE.md`, not folders'],
  ['Keep a readable account next to the Lean', 'done', '`explore/MANDELBROT-LIAR.md` and the paper draft'],
  ['Sandboxed checks, as his RH run had', 'needs you', 'WSL + bubblewrap install is your call'],
  ['Clean-up pass after proving', 'no', 'not needed at 556 lines'],
];
const copyHtml = `<div style="display: flex; flex-direction: column">${copy.map(([t, s, n]) => `<div style="display: grid; grid-template-columns: minmax(0, 1fr) 90px 400px; column-gap: 16px; align-items: center; min-height: 40px; border-bottom: 1px solid ${C.rule}"><span style="font-size: 15px; line-height: 21px">${md(t)}</span>${pill(s === 'no' ? 'not done' : s, s)}<span style="font-size: 13px; line-height: 18px; color: ${C.mute}">${md(n)}</span></div>`).join('')}</div>`;

const body = [
  stamp(T, '`research/ALPOGE.md` (16:32), `tooling/ADOPTION.md` (17:00), `lean/RUNLOG.md` (17:56), Lean line count (18:30). Research date: 8 Dec; nothing newer gathered since'),
  head('RESEARCH REPORT · 1 of 3', 'Levent Alpöge: RH in Lean with Claude · Lean is the only proof he publishes', 'Number theorist (Princeton PhD 2020, under Bhargava) · Harvard Junior Fellow · Anthropic technical staff since 2024 · [Wikipedia](' + WIKI + ')'),
  box(C.verm, 'CORRECTION TO THE ORIGINAL PROPOSAL', "The strong-PNT autoformalization is Math Inc.'s work (agent Gauss), not Alpöge's.", 'None of 12+ sources links him to it ([Math Inc. strongpnt](https://math-inc.github.io/strongpnt)). `PROPOSAL.md` and the paper draft no longer cite it.', C.vermDk),
  section('2026 · mark size = importance', legend([[mk('V', 14), 'read in a primary source'], [mk('R', 14), 'press only'], [mk('U', 14), 'unconfirmed']]) + timeline),
  section('SCALE · lines of Lean, log scale', `<div style="display: flex; flex-direction: column; gap: 2px">${scaleRows}</div>`),
  section('HOW HE WORKS', flowHtml),
  section('WHAT THIS PROJECT COPIED · status at 18:30', copyHtml),
].join('\n');

process.stdout.write(frame({ title: 'Levent Alpöge', h: +(process.argv[3] || 1640), body, gap: 30 }));
