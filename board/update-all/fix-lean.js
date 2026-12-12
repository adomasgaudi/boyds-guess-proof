// Lean frame: tonight's Lean legs (Theorem J, He). Sources: lean/THEOREM-J-LEG.md (22:06), lean/HE-LEG.md (20:54), lean/RUNLOG.md, lean/comparator.json, lean/GodelMonodromy.lean
const L = require('./lib');
const name = 'Lean.dc.html';
let h = L.load(name);
const t = process.argv[2] || L.now();
h = L.replaceStamp(h, t, ['lean/THEOREM-J-LEG.md', 'lean/HE-LEG.md', 'lean/RUNLOG.md', 'lean/comparator.json', 'lean/FROZEN.sha256', 'lean/GodelMonodromy.lean', 'lean/Challenge/*.lean', 'tooling/ADOPTION.md', 'board/QUEUE.md'], '', name);

const MK = {
  done: 'background: #0b0b0c;', open: 'border: 2px solid #d9d9dc;', red: 'background: #b91c1c;', blue: 'background: #2563eb;',
  out: 'border: 2px dashed #e69f00;'
};
const row = (k, txt) => `<div style="display: grid; grid-template-columns: 22px minmax(0, 1fr); column-gap: 10px; align-items: center; min-height: 27px"><span style="display: block; flex-shrink: 0; width: 12px; height: 12px; box-sizing: border-box; ${MK[k]}"></span><span style="font-size: 15px; line-height: 21px">${txt}</span></div>`;
const OURS = '<b style="font-size: 11px; letter-spacing: 0.06em; color: #2563eb">OURS</b> ';
const NOT = '<b style="font-size: 11px; letter-spacing: 0.06em; color: #b45309">NOT OURS</b> ';

// headline
h = L.rep(h, [[
  '13 frozen statements pass the comparator · 3 proof files compile</h1>',
  'Theorem J and He’s inequality now checked in Lean · 14 statements pass the comparator · 3 steps to the doubled constant still open</h1>'
]], name);

// verification list: replace the whole block of rows
const vStart = h.indexOf('<span style="font-size: 12px; line-height: 16px; font-weight: 600; letter-spacing: 0.06em; color: #4b4b4f">VERIFICATION');
const vEnd = h.indexOf('<div style="display: flex; flex-direction: column; gap: 8px"><span style="font-size: 12px; line-height: 16px; font-weight: 600; letter-spacing: 0.06em; color: #4b4b4f">FILES');
if (vStart < 0 || vEnd < 0) throw new Error('verification block not found');
const newV = '<span style="font-size: 12px; line-height: 16px; font-weight: 600; letter-spacing: 0.06em; color: #4b4b4f">VERIFICATION · lean/RUNLOG.md, lean/THEOREM-J-LEG.md, lean/HE-LEG.md</span>' + [
  row('blue', OURS + 'Theorem J (multi-length hedgehog inequality) proved in Lean: <code>theorem_J</code>, no sorry, only the 3 standard axioms, 22:06 · statement frozen 21:07 by the same session that proved it'),
  row('out', NOT + 'He Qijun’s Theorem 1.1, Lemma 2.1, Corollary 4.3 (unrefereed Zenodo note) checked in Lean by us: 618 lines, no sorry, 20:54 · the theorem is his, the check is ours'),
  row('out', NOT + 'Public Lean proof of Dimitrov’s theorem (mlgraham, Apache-2.0): 10 of 86 files ported to our Lean 4.36 in 27 min, 8 lines changed'),
  row('done', 'lake comparator (no-sandbox): PASS, 14 theorems incl. theorem_J (22:06, 28 min) · He’s 3 names PASS with a scratch config, not yet listed in comparator.json'),
  row('done', 'Frozen in lean/Challenge/: 13 starter + ProductLiar statements, 4 doubled-constant statements (DoubledSZ, frozen 20:20 by a non-prover), theorem_J (frozen 21:07) · FROZEN.sha256: 8 files unchanged'),
  row('done', 'Axioms of every declaration: only the 3 standard ones (check_all 22:06)'),
  row('red', 'check_all step 4 fails: STATEMENTS.md metadata lacks the He leg’s names (bookkeeping, not a proof gap)'),
  row('open', 'Not in Lean yet: Theorem R, the reciprocal leg and <code>house_ge_doubled</code> (frozen with sorry); 76 more files of the public proof to port first'),
  row('open', 'No independent check yet that the frozen statements say what a number theorist means (referee queued)'),
  row('open', 'LehmerParadox.lean compiles on its own but is not imported or frozen'),
  row('red', 'lake check: PASS in 49 min (afternoon, before tonight’s legs) · the --paranoid run has no result in RUNLOG yet')
].join('') + '</div>\n';
h = h.slice(0, vStart) + newV + h.slice(vEnd);

// files: add rows after Smoke.lean
const fileRow = (nm, th, df, label) => `<div style="display: grid; grid-template-columns: 22px minmax(0, 1fr) 140px; column-gap: 12px; align-items: center; min-height: 31px; border-bottom: 1px solid #e6e6e8"><span style="display: block; flex-shrink: 0; width: 14px; height: 14px; box-sizing: border-box; ${label === 'not' ? 'border: 2px dashed #e69f00;' : 'background: #0b0b0c;'}"></span><span style="font-family: 'Geist Mono', monospace; font-size: 13px; line-height: 18px">${nm}</span><div style="display: flex; align-items: center; gap: 3px; flex-wrap: wrap">${'<span style="width: 5px; height: 14px; background: #2563eb"></span>'.repeat(Math.min(th, 20))}${'<span style="width: 5px; height: 14px; background: #d9d9dc"></span>'.repeat(df)}${th > 20 ? `<span style="font-size: 11px; color: #4b4b4f">&nbsp;${th}</span>` : ''}</div></div>`;
const smoke = 'Smoke.lean</span><div style="display: flex; align-items: center; gap: 3px"><span style="width: 5px; height: 14px; background: #d9d9dc"></span></div></div>';
h = L.rep(h, [[smoke, smoke +
  fileRow('GodelMonodromy/TheoremJ/Main.lean', 3, 0) +
  fileRow('GodelMonodromy/TheoremJ/PerArc.lean', 5, 0) +
  fileRow('GodelMonodromy/SchinzelZassenhaus/He.lean', 27, 4) +
  fileRow('Challenge/TheoremJ.lean', 1, 0) +
  fileRow('Challenge/DoubledSZ.lean', 4, 0) +
  fileRow('Vendor/MlgrahamDimitrov/ (10 files, not ours)', 145, 0, 'not')
]], name);

// headline statements: prepend theorem_J and He's corollary
h = L.rep(h, [['-- lean/GodelMonodromy/ProductLiar.lean · one revision step',
`-- lean/Challenge/TheoremJ.lean · OURS, proved in Lean 22:06
theorem theorem_J … (lam : ℝ) (hlam : ∀ k &lt; m, M k &lt; lam) :
    2 * π * Real.log (lam / (lam - 1))
      ≤ (1 / n) * ∑ k ∈ Finset.range m, ∫ s in (0 : ℝ)..(M k / lam), 2 / s * Real.arcsin s
-- lean/Challenge/DoubledSZ.lean · He's Corollary 4.3 (NOT OURS), proved in Lean 20:54
theorem house_ge_of_not_reciprocal (α : K) … (α_not_recip : (minpoly ℤ α).reverse ≠ minpoly ℤ α) … :
    (2 : ℝ) ^ ((1 : ℝ) / (2 * (minpoly ℤ α).natDegree)) ≤ NumberField.house α

-- lean/GodelMonodromy/ProductLiar.lean · one revision step`]], name);

// tooling row 1 and D
h = L.rep(h, [['lake comparator: PASS 13/13 · lake check: PASS (both no-sandbox) · --paranoid: pending in RUNLOG', 'lake comparator: PASS 14/14 (22:06) · lake check: PASS (afternoon) · both no-sandbox · --paranoid: pending in RUNLOG']], name);
h = L.setHeight(h, 1700, 2310, name);
L.save(name, h);
