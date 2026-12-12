// Adds beaten status, progress history and verification levels to build.js (run once).
const fs = require("fs");
let s = fs.readFileSync(__dirname + "/build.js", "utf8");
const rep = (a, b) => { if (!s.includes(a)) throw new Error("missing: " + a.slice(0, 60)); s = s.replace(a, b); };

// 1. data after R
rep("function card(r) {", `const BEAT = {
  1: ["NOT BEATEN", "ok", "No newer multi-length hedgehog inequality found (literature search 8 Dec 2026; some of Dubinin's pages unread)."],
  2: ["NOT BEATEN", "ok", "Best known for reciprocal α if correct: above shou's 0.3723 (Zenodo v2, 12 Nov 2026) by about 2%. It supersedes our own 0.329 (Thm R′) and 0.37807 (Thm R) from 8 Dec."],
  3: ["NOT BEATEN", "ok", "No comparable bound that depends on κ was found (open web only)."],
  4: ["NOT BEATEN", "ok", "A corollary of Theorem J; no rival statement found."],
  5: ["NOT BEATEN", "ok", "No rival found, but a specialist may know it already."],
  6: ["NOT OURS", "out", "He's 0.3466 (Zenodo v1, 14 Nov 2026) beats Smyth's 0.2812 (1971) and Dubickas's 0.3096 for non-reciprocal α. Unrefereed."],
  7: ["MATCHES, DOES NOT BEAT", "known", "0.3466 for all α is already reached on paper by He + shou (Nov 2026); He + our row 2 is a second, independent route to it. A finished Lean proof would add machine checking, not a bigger number."],
  8: ["KNOWN", "known", "Grim said it in 1993; nothing to beat."],
  9: ["KNOWN", "known", "A restatement of Kleene and Post; nothing to beat."],
  10: ["UNKNOWN", "known", "Never checked for novelty."]
};
// verification: levels done (0 paper, 1 AI referee, 2 Lean statement, 3 Lean proof one kernel, 4 several kernels, 5 human)
const VER = {
  1: [[0, 1, 2, 3], "Lean proof, single kernel only. Lean's default kernel accepted it through lake comparator in no-sandbox mode (8 Dec, 22:06, 14 theorems, 1,705 s). Axioms: propext, Classical.choice and Quot.sound only, no sorry. Multi-kernel lake check --paranoid was not run. The statement was frozen by the same session that proved it."],
  2: [[0, 1], "No Lean. Proved on paper from Theorem J and Dimitrov's reduction, refereed by an AI agent, certificates recomputed by script."],
  3: [[0], "No Lean. Proved on paper from Theorem J, with numerical checks. No referee yet."],
  4: [[0, 1], "No Lean. Proved on paper, refereed by an AI agent together with Theorem J."],
  5: [[0, 1], "No Lean. Proved on paper, refereed by an AI agent."],
  6: [[0, 1, 2, 3], "Lean proof, single kernel only. lake build plus lake comparator in no-sandbox mode passed (8 Dec, 16 names, 8 min 32 s). Axioms: the standard three, no sorry, 618 lines. lake check --paranoid was not run (HE-LEG.md)."],
  7: [[2], "Statement only. Frozen in Lean (Challenge/DoubledSZ.lean). The proof is not assembled: 44 of 76 ported files built at 01:30 on 9 Dec."],
  8: [[0, 2, 3], "Lean proof, single kernel only. lake comparator passed (no-sandbox, 42 s, 13 theorems), and a deliberately broken statement was rejected. lake check passed: the whole project with Mathlib was replayed in the default kernel (48 min 55 s). Axioms: the standard three. lake check --paranoid was started, but no result is recorded."],
  9: [[0], "No Lean. Proved on paper."],
  10: [[0], "No Lean. Proved on paper."]
};
const LEV = ["paper proof", "AI referee", "Lean statement", "Lean proof, 1 kernel", "several kernels", "human read"];
function beatTag(n) {
  const [t, k] = BEAT[n];
  const st = k === "ok" ? \`border: 1.5px solid \${C.ink}; color: \${C.ink}\` : k === "out" ? \`border: 1.5px dashed \${C.orange}; color: \${C.orangeTx}; background: \${C.orangeT}\` : \`border: 1px solid \${C.line2}; color: \${C.fg2}\`;
  return \`<span style="\${mono}; font-size: 11px; font-weight: 600; letter-spacing: 0.04em; padding: 3px 7px; white-space: nowrap; \${st}">\${t}</span>\`;
}
function checkMatrix() {
  const head = LEV.map(l => \`<div style="font-size: 12px; line-height: 15px; color: \${C.fg2}; text-align: center">\${l}</div>\`).join("");
  const rows = R.map(r => {
    const done = VER[r.n][0];
    const cells = LEV.map((_, i) => {
      const on = done.includes(i);
      const mark = on ? (i >= 2 ? \`<span style="width: 16px; height: 16px; background: \${C.ink}"></span>\` : \`<span style="width: 16px; height: 16px; box-sizing: border-box; border: 2px solid \${C.ink}"></span>\`) : \`<span style="width: 16px; height: 2px; background: \${C.soft}"></span>\`;
      return \`<div style="display: flex; justify-content: center; align-items: center; height: 26px">\${mark}</div>\`;
    }).join("");
    return \`<div style="\${mono}; font-size: 13px; font-weight: 600; color: \${C.fg2}">\${r.n}</div><div style="font-size: 13px; line-height: 26px; white-space: nowrap; overflow: hidden; text-overflow: ellipsis">\${r.t}</div>\${cells}\`;
  }).join("");
  return \`<div style="display: grid; grid-template-columns: 28px 300px repeat(6, minmax(0, 1fr)); column-gap: 8px; row-gap: 2px; align-items: center">
<span></span><span></span>\${head}\${rows}</div>
<div style="font-size: 13px; line-height: 19px; color: \${C.fg2}">Filled square = machine-checked step, outline square = checked by argument (on paper, AI referee), grey dash = not done. <b style="color: \${C.ink}">No result has a multi-kernel check or a human reader.</b> Every Lean proof was accepted by Lean's one default kernel only. Lean ships extra independent checkers (lean4lean, nanoda, leanchecker-paranoid and others, run by <span style="\${mono}">lake check --paranoid</span>), but none of them has a recorded result for this project. The comparator ran in "no-sandbox" mode, because its sandbox needs Linux: the kernel check is the same, but the build code was not confined.</div>\`;
}
function progress() {
  // one row per entry; x = constant c (aligned position)
  const E = [
    ["All α", null],
    ["Dimitrov · 2019", 0.1733, "known", "proof of the conjecture"],
    ["ours, Thm D · 8 Dec 2026", 0.2114, "beaten", "hedgehog alone; beaten Nov 2026"],
    ["ours, Cor G · 8 Dec 2026", 0.2812, "beaten", "with Smyth; beaten Nov 2026"],
    ["He + shou · Nov 2026", 0.3466, "out", "best now (He + our row 2 also gives it)"],
    ["Non-reciprocal α", null],
    ["Smyth · 1971", 0.2812, "known", "via Mahler measure"],
    ["Dubickas", 0.3096, "known", "cited in PREPRINTS-CHECK"],
    ["He · 14 Nov 2026", 0.3466, "out", "best now; we checked it in Lean (row 6)"],
    ["Reciprocal α", null],
    ["Dimitrov · 2019", 0.1733, "known", ""],
    ["ours, Thm R′ · 8 Dec 2026", 0.329, "beaten", "beaten by shou"],
    ["shou · 12 Nov 2026", 0.3723, "out", "L2-height method"],
    ["ours, Thm R · 8 Dec 2026", 0.3781, "ours-old", "first version"],
    ["ours, row 2 · 8 Dec 2026", 0.3794, "ours", "best known, if correct"]
  ];
  const L = 230, W = 640, max = 0.75, X = v => L + v / max * W;
  let y = 8, out = "";
  for (const [lab, v, k, note] of E) {
    if (v === null) { out += \`<text x="0" y="\${y + 22}" font-size="12" font-weight="600" fill="\${C.fg2}" letter-spacing="0.06em" style="\${mono}">\${lab.toUpperCase()}</text>\`; y += 30; continue; }
    const cy = y + 12;
    let dot;
    if (k === "ours") dot = \`<circle cx="\${X(v)}" cy="\${cy}" r="7" fill="\${C.blue}"/>\`;
    else if (k === "ours-old") dot = \`<circle cx="\${X(v)}" cy="\${cy}" r="6" fill="#fff" stroke="\${C.blue}" stroke-width="2"/>\`;
    else if (k === "beaten") dot = \`<circle cx="\${X(v)}" cy="\${cy}" r="6" fill="#fff" stroke="\${C.blue}" stroke-width="2"/><line x1="\${X(v) - 9}" y1="\${cy + 9}" x2="\${X(v) + 9}" y2="\${cy - 9}" stroke="\${C.red}" stroke-width="2"/>\`;
    else if (k === "out") dot = \`<circle cx="\${X(v)}" cy="\${cy}" r="7" fill="\${C.orangeT}" stroke="\${C.orange}" stroke-width="2" stroke-dasharray="3 2"/>\`;
    else dot = \`<circle cx="\${X(v)}" cy="\${cy}" r="6" fill="\${C.fg3}"/>\`;
    out += \`<line x1="\${L}" y1="\${cy}" x2="\${X(v)}" y2="\${cy}" stroke="\${C.line}" stroke-width="1"/><text x="\${L - 12}" y="\${cy + 4}" text-anchor="end" font-size="13" fill="\${C.ink}">\${lab}</text>\${dot}<text x="\${X(v) + 14}" y="\${cy + 4}" font-size="12" fill="\${C.ink}" style="\${mono}">\${v.toFixed(4)}</text><text x="\${X(v) + 76}" y="\${cy + 4}" font-size="12" fill="\${C.fg2}">\${note}</text>\`;
    y += 26;
  }
  const top = 4, bot = y + 4;
  const ticks = [0, 0.1, 0.2, 0.3, 0.4, 0.5, 0.6, 0.7].map(t => \`<line x1="\${X(t)}" y1="\${top}" x2="\${X(t)}" y2="\${bot}" stroke="\${C.line}" stroke-dasharray="2 4"/><text x="\${X(t)}" y="\${bot + 16}" text-anchor="middle" font-size="11" fill="\${C.fg3}" style="\${mono}">\${t.toFixed(1)}</text>\`).join("");
  const boyd = X(0.4218), ceil = X(Math.log(2));
  const lines = \`<line x1="\${boyd}" y1="\${top}" x2="\${boyd}" y2="\${bot}" stroke="\${C.ink}" stroke-width="1.5" stroke-dasharray="6 4"/><text x="\${boyd + 5}" y="\${bot + 32}" font-size="11" fill="\${C.ink}">Boyd's conjectured best, 0.4218</text>
<line x1="\${ceil}" y1="\${top}" x2="\${ceil}" y2="\${bot}" stroke="\${C.ink}" stroke-width="1.5" stroke-dasharray="2 3"/><text x="\${ceil - 4}" y="\${bot + 32}" text-anchor="end" font-size="11" fill="\${C.ink}">xⁿ − 2 ceiling, 0.693</text>\`;
  return \`<svg viewBox="0 0 1104 \${bot + 44}" width="1104" height="\${bot + 44}" style="display: block">\${ticks}\${lines}\${out}</svg>\`;
}
function card(r) {`);

// 2. card: add beaten + verification under "Why care"
rep(`<div style="font-size: 14px; line-height: 20px; color: \${C.fg2}"><b style="color: \${C.ink}">Why care.</b> \${r.care}</div>`,
`<div style="font-size: 14px; line-height: 20px; color: \${C.fg2}"><b style="color: \${C.ink}">Why care.</b> \${r.care}</div>
<div style="display: grid; grid-template-columns: 112px minmax(0, 1fr); column-gap: 10px; row-gap: 8px; align-items: start; font-size: 13px; line-height: 19px; color: \${C.fg2}; background: \${C.rail}; border: 1px solid \${C.line}; padding: 10px 12px">
<span style="\${mono}; font-size: 11px; letter-spacing: 0.06em; text-transform: uppercase; padding-top: 2px">Beaten?</span><span>\${beatTag(r.n)} \${BEAT[r.n][2]}</span>
<span style="\${mono}; font-size: 11px; letter-spacing: 0.06em; text-transform: uppercase; padding-top: 2px">Checked by</span><span>\${VER[r.n][1]}</span>
</div>`);

// 3. replace race section with progress chart
rep(`\${sec("The race for c: who has which constant")}
\${bars()}
<div style="font-size: 13px; line-height: 19px; color: \${C.fg2}">Bar length = the constant c. Dimitrov's covers every α. The November 2026 preprints split the problem: <b style="color: \${C.ink}">reciprocal</b> α, whose roots come in pairs α and 1/α, and <b style="color: \${C.ink}">non-reciprocal</b> α. Both preprints are unrefereed, and so is ours.</div>`,
`\${sec("Progress on the same constant: who reached which c, and when")}
<div style="font-size: 14px; line-height: 21px">The problem splits in two. <b>Reciprocal</b> α have roots in pairs α and 1/α (Latin <i>reciprocus</i>, going back and forth); <b>non-reciprocal</b> α do not. A bound for every α is the smaller of the two. One row per published value: position = the constant c, further right is better.</div>
\${progress()}
<div style="display: flex; flex-wrap: wrap; gap: 8px 22px; font-size: 12px; color: \${C.fg2}; align-items: center">
<span style="display: flex; align-items: center; gap: 6px"><svg width="16" height="16"><circle cx="8" cy="8" r="7" fill="\${C.blue}"/></svg>ours, current</span>
<span style="display: flex; align-items: center; gap: 6px"><svg width="16" height="16"><circle cx="8" cy="8" r="6" fill="#fff" stroke="\${C.blue}" stroke-width="2"/></svg>ours, earlier version</span>
<span style="display: flex; align-items: center; gap: 6px"><svg width="20" height="20"><circle cx="10" cy="10" r="6" fill="#fff" stroke="\${C.blue}" stroke-width="2"/><line x1="1" y1="19" x2="19" y2="1" stroke="\${C.red}" stroke-width="2"/></svg>ours, beaten</span>
<span style="display: flex; align-items: center; gap: 6px"><svg width="16" height="16"><circle cx="8" cy="8" r="7" fill="\${C.orangeT}" stroke="\${C.orange}" stroke-width="2" stroke-dasharray="3 2"/></svg>not ours, Nov 2026 preprint (unrefereed)</span>
<span style="display: flex; align-items: center; gap: 6px"><svg width="16" height="16"><circle cx="8" cy="8" r="6" fill="\${C.fg3}"/></svg>published before 2026</span>
</div>
<div style="font-size: 13px; line-height: 19px; color: \${C.fg2}">How ours relates: Theorem J (row 1) is the tool; rows 2 and 3 are built on it. Row 2 improves on shou's reciprocal 0.3723. Our all-α values from the same day (0.2114, 0.2812) were overtaken within the month by He + shou's 0.3466. He's non-reciprocal 0.3466 is now the bottleneck for all α, so our reciprocal gain does not raise the all-α number.</div>`);

// 4. checking matrix after the progress section, before tool section
rep(`\${sec("The tool: hedgehogs and capacity")}`, `\${sec("How each result was checked")}
\${checkMatrix()}

\${sec("The tool: hedgehogs and capacity")}`);

// 5. notes: verification + progress sources
rep(`\${nsec("The pictures",`, `\${nsec("Beaten and history", \`Dates and values from <span style="\${mono}">explore/PREPRINTS-CHECK.md</span> (shou: Zenodo 24143384, version 2 dated 12 Nov 2026; He: Zenodo 24225091, v1 published 14 Nov 2026), <span style="\${mono}">explore/KAPPA-BOUND.md</span> (0.379 at κ = ½, 8 Dec about 20:00) and <span style="\${mono}">RESULTS.md</span>. Smyth 1971 and Dubickas 0.3096 as cited there (no year given for that Dubickas value). Boyd's conjectured optimum 0.4218 is recomputed in PREPRINTS-CHECK. Theorem R (0.37807, SN-ATTEMPT) came first; row 2 (0.3794, KAPPA-BOUND) supersedes it.\`)}
\${nsec("Verification levels", \`From <span style="\${mono}">lean/RUNLOG.md</span>, <span style="\${mono}">lean/HE-LEG.md</span>, <span style="\${mono}">lean/THEOREM-J-LEG.md</span>, <span style="\${mono}">lean/ASSEMBLY.md</span>. No new checks were run. Single kernel: Lean's default kernel (comparator, lake check). Multi-kernel: <span style="\${mono}">lake check --paranoid</span> replays in leanchecker-paranoid, lean4lean, nanoda, con-leche and con-ron. Its RUNLOG row still holds the placeholder "__PARANOID__", so no result exists. HE-LEG says it was not run for the He file. Theorem J's file does not mention it. Sandbox: bwrap needs Linux, so every comparator run used --inadvisably-no-sandbox.\`)}
\${nsec("The pictures",`);

fs.writeFileSync(__dirname + "/build.js", s);
console.log("patched");
