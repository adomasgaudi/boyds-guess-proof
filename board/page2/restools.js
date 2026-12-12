try { require(require('path').join(__dirname, '../ds/hook.js')); } catch (e) { console.warn('design-system hook not loaded: ' + e.message); } // LiMA + Marks & Channels pass on every .dc.html written (board/DESIGN-SYSTEM-MAP.md)
const L = require('./lib');
const { C, md, esc, kicker, section, stamp, head, legend, box, pill, frame } = L;
const T = process.argv[2] || '18:45';

const m = { P: `width: 14px; height: 14px; background: ${C.ink};`, V: `width: 14px; height: 14px; box-sizing: border-box; border: 2px solid ${C.ink};`, S: `width: 14px; height: 14px; background: ${C.grey};` };
const who = [
  ['P', '[Anthropic · FLT](https://www.anthropic.com/research/formalizing-fermats-last-theorem) (Sep 2026)', 'Dozens of Claude agents, [Prove2Me](https://arxiv.org/abs/2608.28433) statement graph; [Buzzard](https://xenaproject.wordpress.com/2026/09/04/flt-anthropic-has-beaten-me-to-it/) reran the comparator'],
  ['P', '[Lean FRO · verified kernels](https://leodemoura.github.io/blog/2026-10-15-lean-now-ships-with-verified-kernels/)', 'con-leche and others ship in `lake check --paranoid`'],
  ['P', '[Erdős-problem community](https://arxiv.org/abs/2601.07421)', 'GPT-5.2 Pro for the argument → Aristotle for the Lean proof'],
  ['P', '[Google DeepMind](https://arxiv.org/abs/2605.22763)', 'Agents under Lean compiler feedback; 9/353 open Erdős problems'],
  ['P', 'Research harnesses', '[LeanMarathon](https://arxiv.org/abs/2606.05400), [Paper2Lean](https://arxiv.org/abs/2611.26272), [Numina Fuse](https://arxiv.org/abs/2610.33860): construct / audit / prove / repair roles'],
  ['P', '[Terence Tao](https://academy.openai.com/public/blogs/terence-tao-ai-is-ready-for-primetime-in-math-and-theoretical-physics-2026-03-06)', 'ChatGPT for code, search, testing ideas; Lean to keep AI honest'],
  ['V', '[Harmonic · Aristotle](https://arxiv.org/abs/2510.01346)', 'Fills sorrys, autoformalizes; most formalized Erdős solutions'],
  ['V', '[Math, Inc. · Gauss](https://www.math.inc/gauss)', 'Strong PNT, sphere packing; needs human scaffolding; closed beta'],
  ['V', '[Axiom · AxiomProver](https://eweek.com/news/axiomprover-solves-open-math-conjecture)', 'Cloud Lean infrastructure (AXLE)'],
];
const whoHtml = `<div style="display: flex; flex-direction: column">${who.map(([k, n, s]) => `<div style="display: grid; grid-template-columns: 22px 290px minmax(0, 1fr); column-gap: 10px; align-items: baseline; padding: 7px 0; border-bottom: 1px solid ${C.rule}"><span style="display: block; ${m[k]}"></span><span style="font-size: 15px; line-height: 21px; font-weight: 500">${md(n)}</span><span style="font-size: 14px; line-height: 20px; color: ${C.mute}">${md(s)}</span></div>`).join('')}</div>`;

// ladder: bar = what it catches; right = where this project stands
const ladder = [
  [60, 'lake build', 'misses a sorry inside a dependency', 'done', 'every build'],
  [100, '#print axioms', '⊆ propext, Classical.choice, Quot.sound', 'done', '29 declarations clean'],
  [140, 'lean4checker --fresh', 'replays the .oleans', 'no', 'not run (`lake check` covers it)'],
  [200, 'lake check', 'replays everything in Lean\'s kernel', 'done', 'PASS, 49 min, no sandbox'],
  [240, 'lake check --paranoid', 'five kernels · rechecks the proof, not the statement', 'open', 'run logged, no result yet'],
  [280, 'lake comparator + Challenge file', 'gold standard · catches a wrong statement', 'done', 'PASS 13/13, no sandbox; a changed statement is rejected'],
];
const ladderHtml = `<div style="display: flex; flex-direction: column">${ladder.map(([w, cmd, note, s, us], i) => `<div style="display: grid; grid-template-columns: 300px minmax(0, 1fr) 80px 260px; column-gap: 14px; align-items: center; min-height: 40px; border-bottom: 1px solid ${C.rule}"><span style="display: block; height: 14px; width: ${w}px; background: ${i === ladder.length - 1 ? C.ink : C.mute}"></span><div style="display: flex; flex-direction: column"><span style="font-family: 'IBM Plex Mono', monospace; font-size: 14px; line-height: 19px; font-weight: 500">${esc(cmd)}</span><span style="font-size: 13px; line-height: 18px; color: ${C.mute}">${md(note)}</span></div>${pill(s === 'no' ? 'not run' : s === 'open' ? 'pending' : s, s)}<span style="font-size: 13px; line-height: 18px; color: ${C.mute}">${md(us)}</span></div>`).join('')}</div>
<span style="font-size: 13px; line-height: 19px; color: ${C.mute}">Bar length = what it catches ([Lean reference](https://lean-lang.org/doc/reference/latest/ValidatingProofs/)). "No sandbox": the sandbox needs Linux; this PC has no WSL, so every pass here is the weaker one (\`lean/RUNLOG.md\`).</span>`;

const gb = (n) => n === 0 ? `display: block; height: 2px; width: 24px; background: ${C.grey};` : `display: block; height: 14px; width: ${n * 60}px; background: ${n === 3 ? C.verm : C.mute};`;
const gaps = [
  ['Agent ↔ Lean feedback', 3, '[lean-lsp-mcp](https://github.com/oOo0oOo/lean-lsp-mcp) still waits on your OK'],
  ['Statement author ≠ prover', 2, 'statements frozen and hash-checked, but written after the proofs by the prover; your 10-minute audit pending'],
  ['Verification ladder', 1, 'all passes so far are no-sandbox; `--paranoid` result missing'],
  ['Lehmer Lean file', 1, 'checks on its own, but not frozen or imported by the Lean root yet'],
  ['Blueprint', 1, '`STATEMENTS.md` links each Lean name to its paper section; no full blueprint (not worth it at 556 lines)'],
  ['Project state', 0, 'done: `STATEMENTS.md` graph, 29 declarations, generated'],
  ['Known vs new split', 0, 'done: a Side column + `lean/GUIDE.md`'],
  ['native_decide', 0, 'banned'],
];
const gapHtml = `<div style="display: flex; flex-direction: column">${gaps.map(([a, n, note]) => `<div style="display: grid; grid-template-columns: 230px 200px minmax(0, 1fr); column-gap: 14px; align-items: center; min-height: 38px; border-bottom: 1px solid ${C.rule}"><span style="font-size: 15px; line-height: 21px">${esc(a)}</span><span style="${gb(n)}"></span><span style="font-size: 13px; line-height: 18px; color: ${C.mute}">${md(note)}</span></div>`).join('')}</div>`;

const died = `<div style="display: grid; grid-template-columns: repeat(2, minmax(0, 1fr)); gap: 16px">
<div style="padding: 16px 18px; border: 1px solid ${C.grey}; border-radius: 6px; display: flex; flex-direction: column; gap: 6px">${pill('dropped 16:51', 'dead')}<span style="font-size: 16px; line-height: 22px; font-weight: 600">First Lean proof of Dimitrov's theorem</span><span style="font-size: 14px; line-height: 20px; color: ${C.mute}">${md('Already solved on lean-eval, accepted 2026-09-19 ([results file](https://raw.githubusercontent.com/leanprover/lean-eval-submissions/refs/heads/main/results/bogatyy.json)). Its *constant* became our live lead.')}</span></div>
<div style="padding: 16px 18px; border: 1px solid ${C.grey}; border-radius: 6px; display: flex; flex-direction: column; gap: 6px">${pill('dropped 17:07', 'dead')}<span style="font-size: 16px; line-height: 22px; font-weight: 600">Annals Weyl bound from the machine-checked GRH</span><span style="font-size: 14px; line-height: 20px; color: ${C.mute}">${md('The hard step is already public ([rh-implies-lindelof](https://github.com/AIOvernight/rh-implies-lindelof), [grh-lean](https://github.com/lsernau/grh-lean)): about a page of glue, no news value.')}</span></div>
</div>
<span style="font-size: 14px; line-height: 20px">${md('**Lesson, now a rule:** before proposing any benchmark target, check [lean-eval-submissions](https://github.com/leanprover/lean-eval-submissions) `results/<login>.json` and the GRH-consequence trackers.').replace('**Lesson, now a rule:**', '<b>Lesson, now a rule:</b>')}</span>`;

const you = [
  ['Read the frozen statements and definitions (`lean/Challenge/`, `Defs/`)', '≈ 10 min; closes the author ≠ prover gap'],
  ['Allow [lean-lsp-mcp](https://github.com/oOo0oOo/lean-lsp-mcp)', 'biggest proving speed-up; installs uv; search queries leave the PC'],
  ['WSL + bubblewrap for sandboxed checks', 'admin rights, ≈ 11 GB, ≈ 25 min'],
  ['[lean4-skills](https://github.com/cameronfreer/lean4-skills), external provers', 'low value now; not recommended'],
];
const youHtml = `<div style="display: flex; flex-direction: column">${you.map(([t, n], i) => `<div style="display: grid; grid-template-columns: 28px minmax(0, 1fr) 420px; column-gap: 10px; align-items: center; min-height: 38px; border-bottom: 1px solid ${C.rule}"><span style="font-family: 'IBM Plex Mono', monospace; font-size: 15px; font-weight: 500; color: ${C.vermDk}">${i + 1}</span><span style="font-size: 15px; line-height: 21px">${md(t)}</span><span style="font-size: 13px; line-height: 18px; color: ${C.mute}">${md(n)}</span></div>`).join('')}</div>`;

const body = [
  stamp(T, '`research/TOOLS.md` (16:31); project state from `tooling/ADOPTION.md` (17:00), `lean/RUNLOG.md` (17:56), `dimitrov/STATUS.md` (16:51), `explore/WEYL-FEASIBILITY.md` (17:07)'),
  head('RESEARCH REPORT · 3 of 3', 'Lean + Mathlib + frontier agents · project state beats more agents', 'The common failure is a wrong statement, not a false proof. Most of the checking stack is now adopted here.'),
  section('WHO USES WHAT', legend([[m.P, 'practitioner report'], [m.V, 'vendor claim']]) + whoHtml),
  section('VERIFICATION LADDER · Lean v4.36.0 · right: where this project stands', ladderHtml),
  section('THIS PROJECT VS BEST PRACTICE · bar = size of the gap that is left', gapHtml),
  section('TWO OUTSIDE TARGETS THAT DIED', died),
  section('WAITING ON YOU · decisions from `tooling/ADOPTION.md`', youHtml),
].join('\n');

process.stdout.write(frame({ title: 'Agentic math tools', h: +(process.argv[3] || 2080), body, gap: 30 }));
