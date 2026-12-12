try { require(require('path').join(__dirname, '../ds/hook.js')); } catch (e) { console.warn('design-system hook not loaded: ' + e.message); } // LiMA + Marks & Channels pass on every .dc.html written (board/DESIGN-SYSTEM-MAP.md)
const L = require('./lib');
const { C, md, esc, kicker, section, stamp, head, legend, pill, frame } = L;
const T = process.argv[2] || '18:50';

const sev = (s) => s === 'fatal' ? `width: 22px; height: 22px; background: ${C.verm};` : s === 'serious' ? `width: 16px; height: 16px; background: ${C.ink};` : `width: 10px; height: 10px; background: ${C.mute};`;
const rev = [
  ['F1', 'fatal', 'O-4 is ill-posed: Boolean ∀ is discontinuous, so no continuous quantifier.', 'fixed', 'now a theorem; reformulations listed'],
  ['F2', 'serious', 'Static circle results use no circle; ℤ/4 or ℚ/ℤ give the same.', 'fixed', 'claim reworded; a ℚ/ℤ error fixed too'],
  ['F3', 'serious', 'The Gödel verdict attacks a static foil.', 'fixed', 'verdict now "restatement of revision theory + formalization"'],
  ['F4', 'serious', 'No proof system specified.', 'fixed', 'bridge rules added; soundness only'],
  ['F5', 'serious', 'Thm 2.3 has hidden restrictions; a Kripke restatement.', 'fixed', 'one point partly rebutted'],
  ['F6', 'serious', 'Thm 2.2 contradicts itself.', 'fixed', 'split into a model + a citation'],
  ['F7', 'serious', 'Dynamic separations come from real seeds, not sentences.', 'fixed', 'relabelled trivial / restatement'],
  ['F8', 'serious', 'Thm 6.1 swaps consistency for Π₁-soundness.', 'fixed', 'labelled a Kleene/Post restatement'],
  ['F9–F23', 'minor', '15 minor findings.', 'fixed', '13 fixed, 2 already fixed earlier; F10 partly rebutted'],
];
const revHtml = `<div style="display: flex; flex-direction: column">${rev.map(([id, s, t, st, how]) => `<div style="display: grid; grid-template-columns: 30px 64px minmax(0, 1fr) 60px 330px; column-gap: 10px; align-items: center; min-height: 38px; border-bottom: 1px solid ${C.rule}"><div style="display: flex; justify-content: center"><span style="display: block; ${sev(s)}"></span></div><span style="font-family: 'IBM Plex Mono', monospace; font-size: 13px; color: ${C.mute}">${id}</span><span style="font-size: 14px; line-height: 20px">${md(t)}</span>${pill(st, 'done')}<span style="font-size: 13px; line-height: 18px; color: ${C.mute}">${md(how)}</span></div>`).join('')}</div>`;

const rethink = [
  ['Restore the geometric reading: solutions as a covering', 'done', '`math/COVER.md`; your confirmation of the picture still open'],
  ['Close the provability track, write up, time-box O-4', 'done', 'you said yes; O-4 closed negatively'],
  ['Proportional verification plus computational checks', 'done', 'adopted as a rule'],
  ['Use GL\'s unique fixed points to explain Gödel sentences', 'partly', 'noted in COVER §6'],
  ['Fill missing neighbours: half-negation, Yablo, Deutsch', 'partly', 'half-negation added; the rest pending'],
  ['Cut process overhead, board only at gates', 'no', 'you chose to keep the board live'],
  ['Re-pick Lean targets', 'open', 'Lean went to Mandelbrot and Lehmer results instead'],
  ['One outside human read of a 2-page summary', 'needs you', 'pending your decision'],
];
const rtHtml = `<div style="display: flex; flex-direction: column">${rethink.map(([t, s, n], i) => `<div style="display: grid; grid-template-columns: 28px minmax(0, 1fr) 80px 330px; column-gap: 10px; align-items: center; min-height: 38px; border-bottom: 1px solid ${C.rule}"><span style="font-family: 'IBM Plex Mono', monospace; font-size: 14px; font-weight: 500">${i + 1}</span><span style="font-size: 14px; line-height: 20px">${md(t)}</span>${pill(s === 'no' ? 'declined' : s === 'open' ? 'pending' : s, s)}<span style="font-size: 13px; line-height: 18px; color: ${C.mute}">${md(n)}</span></div>`).join('')}</div>`;

// ledger: two stacked bars (by kind, by status)
const stack = (parts, unit) => `<div style="display: flex; gap: 2px">${parts.map(([n, col, lbl]) => `<div style="display: flex; flex-direction: column; gap: 4px; width: ${n * unit - 2}px"><span style="display: block; height: 18px; background: ${col}"></span><span style="font-size: 12px; line-height: 15px; color: ${C.mute}; white-space: nowrap; overflow: visible">${n} ${esc(lbl)}</span></div>`).join('')}</div>`;
const byStatus = [[17, C.blue, 'open'], [12, C.ink, 'accepted'], [6, C.mute, 'mitigated'], [3, C.grey, 'to verify'], [2, C.rule, 'closed']];
const byKind = [[13, C.ink, 'framing'], [10, C.mute, 'definition'], [7, C.grey, 'trusted code'], [4, '#8a8c93', 'policy'], [3, C.rule, 'axiom'], [3, '#dedcd5', 'metatheory']];
const ledgerHtml = `<div style="display: flex; flex-direction: column; gap: 14px"><div style="display: grid; grid-template-columns: 90px minmax(0, 1fr); align-items: start"><span style="font-size: 13px; color: ${C.mute}">by status</span>${stack(byStatus, 24)}</div><div style="display: grid; grid-template-columns: 90px minmax(0, 1fr); align-items: start"><span style="font-size: 13px; color: ${C.mute}">by kind</span>${stack(byKind, 24)}</div></div>`;

const assume = [
  ['W5', 'Escaping incompleteness needs a change of logic, not of semantics.'],
  ['D5', 'Connectives on the circle decide the logic; quantifiers still open.'],
  ['D1', 'Truth values are points of the circle.'],
  ['S1', 'The circle earns its place only if a theorem uses winding or continuity.'],
  ['W8', 'Proving in Lean that the system fails a Gödel hypothesis risks a type mismatch.'],
  ['T4', 'The Foundation library\'s Gödel formalization matches the standard theorems.'],
];
const asHtml = `<div style="display: grid; grid-template-columns: repeat(2, minmax(0, 1fr)); gap: 8px 32px">${assume.map(([k, t]) => `<div style="display: grid; grid-template-columns: 36px minmax(0, 1fr); column-gap: 6px; align-items: baseline"><span style="font-family: 'IBM Plex Mono', monospace; font-size: 13px; color: ${C.mute}">${k}</span><span style="font-size: 14px; line-height: 20px">${md(t)}</span></div>`).join('')}</div>`;

const methods = [
  ['Build passing is the weakest check; only the comparator caught every fake', 'done', 'comparator PASS; a changed statement is rejected'],
  ['Statement author must not be the prover; freeze statements first', 'partly', 'frozen, but after proving; your audit pending'],
  ['No custom notation in statement files; plain-words docstrings', 'done', 'every Challenge statement has one'],
  ['Second-kernel step: `lake check --paranoid`', 'partly', 'plain `lake check` PASS; paranoid result missing'],
  ['Give Lean agents lean-lsp-mcp', 'needs you', ''],
  ['Ledger → statement graph', 'done', '`lean/STATEMENTS.md`, 29 declarations'],
  ['Split known results from the new argument; readable write-up', 'done', 'Side column, GUIDE, paper draft'],
  ['Check novelty before claiming', 'done', 'two prior-art passes'],
];
const mHtml = `<div style="display: flex; flex-direction: column">${methods.map(([t, s, n]) => `<div style="display: grid; grid-template-columns: minmax(0, 1fr) 80px 330px; column-gap: 12px; align-items: center; min-height: 36px; border-bottom: 1px solid ${C.rule}"><span style="font-size: 14px; line-height: 20px">${md(t)}</span>${pill(s, s)}<span style="font-size: 13px; line-height: 18px; color: ${C.mute}">${md(n)}</span></div>`).join('')}</div>
<span style="font-size: 13px; line-height: 18px; color: ${C.mute}">${md('From the [Adem B10 video notes](https://www.youtube.com/watch?v=vthcxnTMSe4) and the three research reports on this page.')}</span>`;

const body = [
  stamp(T, '`review/REVIEW-1-lit-core.md` (16:30), `review/REVIEW-1-response.md` (16:39), `rethink/RETHINK-1.md` (16:19) with status from `HANDOFF.md`, `ledger/LEDGER.md` (16:33), `audit/ADVICE-AUDIT-1.md` (16:42), `tooling/ADOPTION.md`, `lean/RUNLOG.md`. No newer review or rethink exists'),
  head('KNOWLEDGE ARCHIVE · CRITIQUE, ASSUMPTIONS, METHODS', 'Review: 23 findings, all answered · most of our theorems are restatements, and now say so', 'The outside review found 1 fatal, 7 serious and 15 minor problems; 21 were fixed, 2 had been fixed already, none rejected.'),
  section('REVIEW-1 AND THE RESPONSE · square size = severity', legend([[sev('fatal'), 'fatal'], [sev('serious'), 'serious'], [sev('minor'), 'minor']]) + revHtml),
  section('RETHINK-1 · 8 proposals · status now', rtHtml),
  section('ASSUMPTION LEDGER · 40 rows', ledgerHtml, 14),
  section('MOST LOAD-BEARING ASSUMPTIONS', asHtml),
  section('METHODS LEARNED · and whether we use them', mHtml),
  `<span style="font-size: 13px; line-height: 19px; color: ${C.mute}">${md('Advice audit (`audit/ADVICE-AUDIT-1.md`): of 41 pieces of advice, 17 followed, 18 partly, 3 not (all board items), 3 can\'t tell.')}</span>`,
].join('\n');

process.stdout.write(frame({ title: 'Critique, assumptions, methods', h: +(process.argv[3] || 1990), body, gap: 30 }));
