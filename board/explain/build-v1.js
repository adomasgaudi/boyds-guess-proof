// Builds ResultsExplained.dc.html and ResultsExplained-notes.dc.html into ./out
// Usage: node build.js <HH:MM> <frameHeight> <notesHeight>
const fs = require("fs"), path = require("path");
const [, , STAMP = "19:40", H = "4400", NH = "1500"] = process.argv;
const OUT = path.join(__dirname, "out");

const C = { ink: "#0b0b0c", fg2: "#4b4b4f", fg3: "#8a8a90", line: "#e6e6e8", line2: "#cfcfd3", rail: "#fafafa", soft: "#d9d9dc",
  blue: "#2563eb", blueT: "#eff6ff", orange: "#ea580c", orangeT: "#fff7ed", orangeTx: "#9a3412", red: "#b91c1c", redT: "#fee2e2" };
const mono = "font-family: 'Geist Mono', monospace";

// ---------- pictures ----------
const lehmer = [[0.8501, 0], [0.4569, 0.8895], [-0.2923, 0.9563], [-0.7344, 0.6787], [-0.9433, 0.3319], [-0.9433, -0.3319], [-0.2923, -0.9563], [-0.7344, -0.6787], [0.4569, -0.8895], [1.1763, 0]];
function circlePlot(pts, title, sub, hiFn) {
  const S = 110, cx = 160, cy = 150;
  const dots = pts.map(([x, y]) => {
    const hi = hiFn(x, y);
    return `<circle cx="${(cx + x * S).toFixed(1)}" cy="${(cy - y * S).toFixed(1)}" r="${hi ? 6.5 : 5}" fill="${hi ? C.blue : C.ink}"/>`;
  }).join("");
  return `<div style="display: flex; flex-direction: column; gap: 6px; min-width: 0">
<div style="font-size: 15px; font-weight: 600">${title}</div>
<div style="font-size: 13px; line-height: 18px; color: ${C.fg2}">${sub}</div>
<svg viewBox="0 0 320 300" width="320" height="300" style="display: block">
<line x1="20" y1="${cy}" x2="300" y2="${cy}" stroke="${C.line}" stroke-width="1"/>
<line x1="${cx}" y1="10" x2="${cx}" y2="290" stroke="${C.line}" stroke-width="1"/>
<circle cx="${cx}" cy="${cy}" r="${S}" fill="none" stroke="${C.line2}" stroke-width="1.5"/>
<text x="${cx + S + 4}" y="${cy + 16}" font-size="11" fill="${C.fg3}" style="${mono}">1</text>
${dots}
</svg>
</div>`;
}
const x8 = Array.from({ length: 8 }, (_, k) => { const r = Math.pow(2, 1 / 8), a = 2 * Math.PI * k / 8; return [r * Math.cos(a), r * Math.sin(a)]; });

// timeline: year on aligned position
function timeline() {
  const ev = [[1857, "Kronecker", "on the circle ⇒ root of unity", 0], [1933, "Lehmer", "asks how small the push off can be", 1], [1965, "Schinzel & Zassenhaus", "conjecture: at least 1 + c/n", 0],
    [1984, "Dubinin", "hedgehog capacity inequality", 1], [2019, "Dimitrov", "proves it: c = 0.1733", 1], [2026, "He, shou (Nov)", "preprints roughly double c", 0]];
  const x0 = 70, x1 = 1030, y0 = 1840, y1 = 2030, X = y => x0 + (y - y0) / (y1 - y0) * (x1 - x0);
  const marks = ev.map(([y, who, what, up]) => {
    const x = X(y), ty = up ? 26 : 92, ly = up ? 50 : 62, an = y === 2026 ? "end" : y === 1857 ? "start" : "middle", tx = y === 2026 ? x + 8 : y === 1857 ? x - 8 : x;
    return `<line x1="${x}" y1="${ly}" x2="${x}" y2="58" stroke="${C.ink}" stroke-width="1"/><circle cx="${x}" cy="58" r="5" fill="${y === 2026 ? C.orange : C.ink}"/>
<text x="${tx}" y="${ty}" text-anchor="${an}" font-size="13" font-weight="600" fill="${C.ink}">${who} · ${y}</text>
<text x="${tx}" y="${ty + 16}" text-anchor="${an}" font-size="12" fill="${C.fg2}">${what}</text>`;
  }).join("");
  const ticks = [1850, 1900, 1950, 2000].map(y => `<text x="${X(y)}" y="140" text-anchor="middle" font-size="11" fill="${C.fg3}" style="${mono}">${y}</text><line x1="${X(y)}" y1="56" x2="${X(y)}" y2="126" stroke="${C.line}"/>`).join("");
  return `<svg viewBox="0 0 1104 150" width="1104" height="150" style="display: block">${ticks}<line x1="${x0}" y1="58" x2="${x1}" y2="58" stroke="${C.line2}" stroke-width="2"/>${marks}</svg>`;
}

// constants bar chart: length = c
function bars() {
  const rows = [["Dimitrov 2019 · all α", 0.1733, "known"], ["He, Nov 2026 · non-reciprocal α", 0.3466, "out"], ["shou, Nov 2026 · reciprocal α", 0.3723, "out"], ["ours · reciprocal α (row 2)", 0.3794, "ours"]];
  const L = 230, W = 560, max = 0.7, X = v => L + v / max * W;
  const rr = rows.map(([lab, v, k], i) => {
    const y = 14 + i * 40, fill = k === "ours" ? C.blue : k === "out" ? C.orangeT : C.soft, st = k === "out" ? `stroke="${C.orange}" stroke-width="1.5" stroke-dasharray="5 3"` : "";
    return `<text x="${L - 12}" y="${y + 18}" text-anchor="end" font-size="13" fill="${C.ink}">${lab}</text><rect x="${L}" y="${y + 4}" width="${(v / max * W).toFixed(1)}" height="22" fill="${fill}" ${st}/><text x="${X(v) + 8}" y="${y + 20}" font-size="13" fill="${C.ink}" style="${mono}">${v.toFixed(4)}</text>`;
  }).join("");
  const ceil = X(Math.log(2));
  const ticks = [0, 0.1, 0.2, 0.3, 0.4, 0.5, 0.6, 0.7].map(t => `<line x1="${X(t)}" y1="10" x2="${X(t)}" y2="174" stroke="${C.line}"/><text x="${X(t)}" y="190" text-anchor="middle" font-size="11" fill="${C.fg3}" style="${mono}">${t.toFixed(1)}</text>`).join("");
  return `<svg viewBox="0 0 1000 200" width="1000" height="200" style="display: block">${ticks}${rr}
<line x1="${ceil}" y1="6" x2="${ceil}" y2="174" stroke="${C.ink}" stroke-width="1.5" stroke-dasharray="4 4"/><text x="${ceil + 6}" y="22" font-size="12" fill="${C.ink}">ceiling 0.693</text><text x="${ceil + 6}" y="38" font-size="12" fill="${C.fg2}">xⁿ − 2 never beats it</text></svg>`;
}

function hedgehog() {
  const spikes = [[0, 1.0], [50, 0.62], [115, 0.88], [170, 0.45], [230, 0.95], [290, 0.7]];
  const cx = 150, cy = 140, R = 115;
  const sp = spikes.map(([a, l]) => { const t = a * Math.PI / 180; return `<line x1="${cx}" y1="${cy}" x2="${(cx + R * l * Math.cos(t)).toFixed(1)}" y2="${(cy - R * l * Math.sin(t)).toFixed(1)}" stroke="${C.ink}" stroke-width="3"/>`; }).join("");
  return `<svg viewBox="0 0 300 280" width="300" height="280" style="display: block"><circle cx="${cx}" cy="${cy}" r="${R}" fill="none" stroke="${C.line2}" stroke-width="1" stroke-dasharray="3 4"/>${sp}<circle cx="${cx}" cy="${cy}" r="4" fill="${C.ink}"/>
<text x="150" y="274" text-anchor="middle" font-size="11" fill="${C.fg3}">drawing, not to scale: six spikes, six lengths</text></svg>`;
}

// ---------- ratings ----------
const IMP = ["nobody", "specialists", "the field", "headlines"], DIF = ["routine", "solid", "hard", "major"];
function scale(n, words, label, dashed) {
  const sq = [1, 2, 3, 4].map(i => `<span style="display: inline-block; width: 18px; height: 12px; box-sizing: border-box; ${i <= n ? `background: ${C.ink}` : `border: 1px solid ${C.line2}`}${dashed && i <= n ? `; background: repeating-linear-gradient(90deg, ${C.ink} 0 3px, #fff 3px 5px)` : ""}"></span>`).join("");
  return `<div style="display: grid; grid-template-columns: 86px 88px minmax(0, 1fr); align-items: center; column-gap: 10px"><span style="${mono}; font-size: 11px; letter-spacing: 0.06em; text-transform: uppercase; color: ${C.fg2}">${label}</span><span style="display: flex; gap: 3px">${sq}</span><span style="font-size: 13px; font-weight: 600">${words[n - 1]}</span></div>`;
}
function tag(text, kind) {
  const s = {
    ours: `background: ${C.blue}; color: #fff`, out: `border: 1.5px dashed ${C.orange}; color: ${C.orangeTx}; background: ${C.orangeT}`,
    known: `border: 1px solid ${C.line2}; color: ${C.fg2}`, lean: `background: ${C.ink}; color: #fff`, ai: `border: 1.5px solid ${C.ink}; color: ${C.ink}`,
    paper: `border: 1px solid ${C.line2}; color: ${C.ink}`, no: `border: 1.5px solid ${C.red}; color: ${C.red}; background: ${C.redT}`
  }[kind];
  return `<span style="${mono}; font-size: 11px; font-weight: 600; letter-spacing: 0.04em; padding: 3px 7px; white-space: nowrap; ${s}">${text}</span>`;
}

const R = [
  { n: 1, t: "Theorem J", area: "Potential theory · Schinzel–Zassenhaus", tags: [["OURS · NEW", "ours"], ["LEAN-CHECKED", "lean"]],
    what: "Dubinin's hedgehog inequality bounds the capacity of a hedgehog whose spikes all have the same length. Theorem J allows each spike its own length. In Dimitrov's proof the spikes really do have different lengths, so treating them all as the longest one wastes room.",
    care: "It is the engine behind rows 2 to 5. A new inequality in an old area, with every step checked by a computer, is unusual.",
    imp: 2, impW: "a handful of potential theorists and number theorists; it feeds the race for c", dif: 2, difW: "a careful extension of a known Jensen-formula proof, not a new method",
    caveat: "The same AI session wrote the Lean statement and the proof: a human must confirm the statement says what we claim." },
  { n: 2, t: "Reciprocal bound 0.3794", area: "Schinzel–Zassenhaus, reciprocal case", tags: [["OURS · NEW", "ours"], ["PROVED GIVEN J", "paper"], ["AI-REFEREED", "ai"]],
    what: "For reciprocal α, where the roots come in pairs α and 1/α, we get n·log house(α) ≥ 0.3794. Dimitrov had 0.1733 for all α. A November preprint by shou reached 0.3723 by another route.",
    care: "In this kind of maths, records are the numbers people compare. Ours is the best known for this case, if both proofs hold.",
    imp: 2, impW: "specialists who track the constant; only about 2% past an unrefereed preprint", dif: 2, difW: "Theorem J plus a computed optimisation, certificates recomputed",
    caveat: "Both 0.3794 and shou's 0.3723 are unrefereed." },
  { n: 3, t: "Theorem K", area: "Schinzel–Zassenhaus, refined", tags: [["OURS · NEW", "ours"], ["PROVED GIVEN J", "paper"]],
    what: "Suppose only a small share κ of the roots leave the unit circle. Then the bound grows like ¼·log(1/κ). With 10% of the roots off the circle the constant is 0.629; with 1% it is 1.170.",
    care: "It says how the push off the circle depends on how many roots are pushed. That is a law with a shape, not just one number.",
    imp: 2, impW: "specialists; novelty checked only on the open web", dif: 2, difW: "follows from Theorem J with a short argument and numerical checks",
    caveat: "No AI referee has read it. zbMATH and MathSciNet were not searched." },
  { n: 4, t: "Two-length Dubinin inequality", area: "Potential theory", tags: [["OURS · NEW", "ours"], ["AI-REFEREED", "ai"]],
    what: "This is the special case of Theorem J with spikes of two lengths. It is exactly right (sharp) when the two lengths are equal.",
    care: "It is a clean statement to quote, but it is a corollary.",
    imp: 1, impW: "a corollary; few would cite it alone", dif: 1, difW: "drops out of Theorem J", caveat: "" },
  { n: 5, t: "Hedgehog log capacity is convex", area: "Potential theory", tags: [["OURS · NEW", "ours"], ["AI-REFEREED", "ai"]],
    what: "Change the spike lengths on a log scale, and the log of the hedgehog's capacity bends one way only (convex). That makes it well behaved for optimisation.",
    care: "It is a tool rather than a destination. A specialist may already know it.",
    imp: 1, impW: "possibly folklore among specialists", dif: 1, difW: "a short argument", caveat: "" },
  { n: 6, t: "He Qijun's inequality, checked in Lean", area: "Schinzel–Zassenhaus, non-reciprocal case", tags: [["NOT OURS · OUTSIDE", "out"], ["LEAN-CHECKED", "lean"]],
    what: "In November 2026 He Qijun posted a proof that house(α) ≥ 2^(1/(2n)) for non-reciprocal α, so c = 0.3466, twice Dimitrov's. We wrote that proof out in Lean: 618 lines, no gaps.",
    care: "The theorem is He's. What we added is a computer check of a brand-new, unrefereed record, which a referee or the author could use.",
    imp: 2, impW: "Lean community and the field's referees; credit for the theorem is He's", dif: 3, difW: "formalising a fresh preprint end to end is real work",
    caveat: "We checked the proof as written; the result is not ours." },
  { n: 7, t: "Doubled Dimitrov constant, (log 2)/2 for all α", area: "Schinzel–Zassenhaus", tags: [["STATEMENT ONLY", "known"], ["NOT PROVED IN LEAN", "no"]],
    what: "Join row 2 (reciprocal α) and row 6 (non-reciprocal α) and you get c = 0.3466 for every α, double Dimitrov's 2019 constant, checked by computer end to end.",
    care: "If finished, this is the strongest single claim: a full machine-checked proof of a 2026 record.",
    imp: 3, impW: "if finished; would be noticed by the field and the Lean community", dif: 3, difW: "porting 76 files; stopped with 44 building",
    caveat: "Unfinished. The ratings describe what it would be if finished, so they are drawn hatched.", dashed: true },
  { n: 8, t: "The liar in the Mandelbrot set", area: "Logic meets dynamics", tags: [["KNOWN · RESTATEMENT", "known"], ["LEAN-CHECKED", "lean"]],
    what: "Give \"this sentence is false\" a probability of being true and apply the rule twice. You get z² + c, the formula that draws the Mandelbrot set. The classical liar sits at the centre of its period-2 bulb.",
    care: "It is a striking picture that links a 2,400-year-old paradox to a famous fractal, but Patrick Grim said it in other words in 1993.",
    imp: 1, impW: "known; good for a video, not for a paper", dif: 1, difW: "a short calculation, then a Lean file", caveat: "" },
  { n: 9, t: "No truth-value scheme escapes incompleteness", area: "Mathematical logic", tags: [["KNOWN · RESTATEMENT", "known"], ["PROVED ON PAPER", "paper"]],
    what: "Truth values can be more than true and false: a circle of values, a whole interval. Gödel's 1931 incompleteness still holds, because it is about what can be proved, not about how many truth values there are.",
    care: "It answers the question the project started with. The answer is no.",
    imp: 1, impW: "a restatement of Kleene and Post", dif: 1, difW: "standard argument", caveat: "" },
  { n: 10, t: "Sharp Lipschitz threshold", area: "Mathematical logic", tags: [["OURS · NOVELTY UNCHECKED", "ours"], ["PROVED ON PAPER", "paper"]],
    what: "This finds the exact point where truth operators that stretch distances (expanding quantifiers) stop having a well-behaved model of the whole number line (an ω-model).",
    care: "It is a precise threshold in a corner of logic, and nobody has searched for it in the literature yet.",
    imp: 1, impW: "a niche in the logic of truth; could rise to specialists if new", dif: 2, difW: "a real proof, on paper only", caveat: "Never checked for novelty." }
];

function card(r) {
  return `<div style="display: grid; grid-template-columns: 40px minmax(0, 1fr) 330px; column-gap: 20px; padding: 18px 0; border-top: 1px solid ${C.line}">
<div style="${mono}; font-size: 22px; font-weight: 600; color: ${r.tags[0][1] === "ours" ? C.blue : r.tags[0][1] === "out" ? C.orange : C.fg3}">${r.n}</div>
<div style="display: flex; flex-direction: column; gap: 8px; min-width: 0">
<div style="display: flex; flex-wrap: wrap; align-items: baseline; gap: 6px 12px"><span style="font-size: 18px; font-weight: 600">${r.t}</span><span style="font-size: 12px; color: ${C.fg3}">${r.area}</span></div>
<div style="display: flex; flex-wrap: wrap; gap: 6px">${r.tags.map(([a, b]) => tag(a, b)).join("")}</div>
<div style="font-size: 15px; line-height: 22px">${r.what}</div>
<div style="font-size: 14px; line-height: 20px; color: ${C.fg2}"><b style="color: ${C.ink}">Why care.</b> ${r.care}</div>
${r.caveat ? `<div style="font-size: 13px; line-height: 18px; color: ${C.red}">${r.caveat}</div>` : ""}
</div>
<div style="display: flex; flex-direction: column; gap: 10px; padding-left: 16px; border-left: 1px solid ${C.line}">
${scale(r.imp, IMP, "Impact", r.dashed)}<div style="font-size: 12px; line-height: 16px; color: ${C.fg2}; padding-left: 96px">${r.impW}</div>
${scale(r.dif, DIF, "Difficulty", r.dashed)}<div style="font-size: 12px; line-height: 16px; color: ${C.fg2}; padding-left: 96px">${r.difW}</div>
</div></div>`;
}

const sec = (t) => `<div style="${mono}; font-size: 12px; font-weight: 600; letter-spacing: 0.08em; text-transform: uppercase; color: ${C.fg2}; border-bottom: 1px solid ${C.line2}; padding-bottom: 6px">${t}</div>`;
const p = (t) => `<p style="margin: 0; font-size: 15px; line-height: 23px">${t}</p>`;

const legend = `<div style="display: flex; flex-wrap: wrap; gap: 10px 28px; font-size: 12px; line-height: 16px; color: ${C.fg2}; align-items: center">
<span style="display: flex; align-items: center; gap: 6px"><span style="display: flex; gap: 3px">${[1, 2, 3, 4].map(i => `<span style="width: 12px; height: 9px; ${i <= 2 ? `background: ${C.ink}` : `border: 1px solid ${C.line2}; box-sizing: border-box`}"></span>`).join("")}</span>length = rating, 1 to 4</span>
<span><b style="color: ${C.ink}">Impact</b>: nobody · specialists · the field · headlines</span>
<span><b style="color: ${C.ink}">Difficulty</b>: routine · solid · hard · major</span>
<span style="display: flex; align-items: center; gap: 6px"><span style="width: 24px; height: 9px; background: repeating-linear-gradient(90deg, ${C.ink} 0 3px, #fff 3px 5px)"></span>hatched = if finished</span>
<span style="display: flex; align-items: center; gap: 6px"><span style="width: 12px; height: 12px; background: ${C.blue}"></span>ours</span>
<span style="display: flex; align-items: center; gap: 6px"><span style="width: 12px; height: 12px; box-sizing: border-box; border: 1.5px dashed ${C.orange}; background: ${C.orangeT}"></span>not ours</span>
</div>`;

const body = `
<!--stamp--><div style="font-size: 12px; line-height: 17px; color: ${C.fg2}; border-bottom: 1px solid ${C.line}; padding-bottom: 8px"><b style="color: ${C.ink}">Updated ${STAMP} Vilnius time, 9 Dec 2026</b> · from <span style="${mono}; font-size: 0.9em">godel-monodromy/RESULTS.md</span> and the files it cites · <b style="color: ${C.ink}">notes ▶</b></div><!--/stamp-->
<div style="display: flex; flex-direction: column; gap: 6px">
<h1 style="margin: 0; font-size: 30px; line-height: 36px; font-weight: 600">How close can a root get to the circle? The 10 results in plain words</h1>
<div style="font-size: 15px; line-height: 22px; color: ${C.fg2}">Rows 1 to 7 are one story from number theory. Rows 8 to 10 are the logic the project started with. Each result has two ratings: who would notice it (impact) and how hard it was (difficulty).</div>
</div>
<div style="border: 1.5px solid ${C.red}; background: ${C.redT}; color: ${C.red}; padding: 10px 14px; font-size: 15px; font-weight: 600">No human mathematician has checked any of this. The ratings are our own judgement.</div>

${sec("The question behind rows 1 to 7")}
${p(`Take a polynomial with whole-number coefficients that starts with x to some power, such as x² − x − 1. Its roots are called <b>algebraic integers</b>: "algebra" is from the Arabic <i>al-jabr</i>, "restoring", in al-Khwarizmi's book of about 820. Plot all the roots in the plane and draw the circle of radius 1. The <b>house</b> of α, named after the box-shaped symbol written over α, is the distance of the farthest root from the centre.`)}
${p(`In 1857 <b>Leopold Kronecker</b> proved that if every root lies on or inside the circle, the roots are roots of unity: the corners of a regular polygon, the "circle-cutting" or <i>cyclotomic</i> numbers, from Greek <i>kyklos</i> (circle) and <i>tomē</i> (cut). Any other algebraic integer must have a root outside the circle. How far outside?`)}
<div style="display: grid; grid-template-columns: repeat(3, minmax(0, 1fr)); gap: 24px; align-items: start">
${circlePlot(lehmer, "Lehmer's polynomial, 1933", "x¹⁰ + x⁹ − x⁷ − x⁶ − x⁵ − x⁴ − x³ + x + 1. Eight roots sit exactly on the circle. One is pushed out to 1.1763 and its partner in to 0.8501 (blue).", (x, y) => Math.abs(Math.hypot(x, y) - 1) > 0.01)}
${circlePlot(x8, "x⁸ − 2", "All eight roots sit just outside, at 2^(1/8) = 1.0905. As the degree n grows they creep towards the circle.", () => true)}
<div style="display: flex; flex-direction: column; gap: 10px; padding-top: 4px">
<div style="font-size: 15px; font-weight: 600">The conjecture</div>
<div style="font-size: 14px; line-height: 21px">In 1965 <b>Andrzej Schinzel</b> and <b>Hans Zassenhaus</b> conjectured that the house is at least 1 + c/n for some fixed c &gt; 0, where n is the degree. Written with logarithms: <span style="${mono}; font-size: 13px">n · log house(α) ≥ c</span>.</div>
<div style="font-size: 14px; line-height: 21px">For x⁸ − 2 the left side is exactly log 2 = 0.693, whatever the degree, so c can never be bigger than that. The open question was whether any c &gt; 0 works at all.</div>
<div style="font-size: 14px; line-height: 21px">In 2019 <b>Vesselin Dimitrov</b> proved that it does, with c = (log 2)/4 = 0.1733. That closed a 54-year-old conjecture, and since then the race has been to raise c.</div>
</div>
</div>
${timeline()}

${sec("The race for c: who has which constant")}
${bars()}
<div style="font-size: 13px; line-height: 19px; color: ${C.fg2}">Bar length = the constant c. Dimitrov's covers every α. The November 2026 preprints split the problem: <b style="color: ${C.ink}">reciprocal</b> α, whose roots come in pairs α and 1/α, and <b style="color: ${C.ink}">non-reciprocal</b> α. Both preprints are unrefereed, and so is ours.</div>

${sec("The tool: hedgehogs and capacity")}
<div style="display: grid; grid-template-columns: 300px minmax(0, 1fr); gap: 32px; align-items: start">
${hedgehog()}
<div style="display: flex; flex-direction: column; gap: 12px">
${p(`Dimitrov's proof turns the question about roots into a question about a shape: a <b>hedgehog</b>, a set made of straight spikes coming out of one point. Vladimir Dubinin studied these shapes in the 1980s, and the name is his.`)}
${p(`Every such shape has a <b>capacity</b>, a number that measures how large it is from far away. The word comes from electrostatics: put an electric charge on a metal shape, and its capacity says how much charge it holds before reaching a fixed voltage. Michael Fekete (1923) and Gábor Szegő turned the idea into a tool for polynomials. Roughly, if a shape has capacity less than 1, only finitely many polynomials can have all their roots near it, and that is how bounds on the house appear.`)}
${p(`Dubinin's inequality bounds the capacity of a hedgehog whose spikes are all the same length. Dimitrov's hedgehogs have spikes of many lengths. <b>Theorem J</b> is the inequality for many lengths.`)}
</div>
</div>

${sec("The ten results")}
${legend}
<div style="display: flex; flex-direction: column">${R.map(card).join("")}</div>

${sec("Where this leaves things")}
${p(`<b>Best to show:</b> Theorem J with its Lean proof (row 1), and the Lean check of He's preprint (row 6). <b>Strongest single claim, if finished:</b> the doubled constant, proved by computer end to end (row 7). <b>Before posting:</b> a specialist such as Dubinin, Pritsker or Dimitrov should read Theorem J. <b>Beaten:</b> our earlier all-α constants 0.2114, 0.2812 and 0.329 are below the November preprints. <b>Still open:</b> Conjecture A (0.2228 from the hedgehog alone) and Dubinin's Exercise 4.4(7).`)}
`;

function frame(name, w, h, inner, bg, title) {
  return `<!doctype html>
<html lang="en">
<head>
<meta charset="utf-8">
<title>${title}</title>
<script src="./support.js"></script>
</head>
<body>
<x-dc>
<!--ds:lima-mc-1--><helmet>
<link rel="stylesheet" href="https://fonts.googleapis.com/css2?family=Geist:wght@400;500;600;700&amp;family=Geist+Mono:wght@400;500;600&amp;display=swap">
<style>
body{margin:0}
.nx a{color:#60a5fa}
.nx b{color:#f2f2f2}
</style>
</helmet>
${inner(h)}
</x-dc>
<script type="text/x-dc" data-dc-script data-props='{"$preview":{"width":${w},"height":${h}}}'>
class Component extends DCLogic {
renderVals() { return {}; }
}
</script>
</body>
</html>
`;
}

fs.writeFileSync(path.join(OUT, "ResultsExplained.dc.html"), frame("ResultsExplained", 1200, +H, h => `<div data-ds="lima-mc-1" style="width: 100%; min-height: ${h}px; box-sizing: border-box; padding: 32px 48px 48px; background: #ffffff; font-family: Geist, 'Helvetica Neue', system-ui, sans-serif; color: ${C.ink}; display: flex; flex-direction: column; gap: 22px">${body}</div>`, "#fff", "Results explained"));

const nsec = (t, x) => `<div style="display: flex; flex-direction: column; gap: 8px"><div style="font-size: 11px; line-height: 14px; font-weight: 600; letter-spacing: 0.08em; text-transform: uppercase; ${mono}; color: #b5b5ba">${t}</div><div style="font-size: 13px; line-height: 19px; color: #b5b5ba">${x}</div></div>`;
const notes = `
<div style="display: flex; flex-direction: column; gap: 4px; border-bottom: 1px solid #26262a; padding-bottom: 10px">
<div style="${mono}; font-size: 12px; line-height: 16px; font-weight: 500; letter-spacing: 0.08em; text-transform: uppercase; color: #b5b5ba">◀ Notes for the frame on the left</div>
<div style="font-size: 16px; line-height: 22px; font-weight: 600; color: #f2f2f2">RESULTS EXPLAINED</div>
<div style="font-size: 11px; line-height: 15px; color: #b5b5ba">Built ${STAMP} Vilnius, 9 Dec 2026, by the worker "Board - Results Explained". Your words: "explain to layman like numberphile so i can get a sense of what math this relates to and the impact or difficult is of the achievement as another board".</div>
</div>
${nsec("Sources", `Labels and numbers come from <span style="${mono}">godel-monodromy/RESULTS.md</span> (written 9 Dec from the files), which cites <span style="${mono}">explore/SN-ATTEMPT.md</span>, <span style="${mono}">explore/KAPPA-BOUND.md</span>, <span style="${mono}">explore/PROVABLE-GAIN.md</span>, <span style="${mono}">lean/HE-LEG.md</span>, <span style="${mono}">lean/THEOREM-J-LEG.md</span>, <span style="${mono}">lean/ASSEMBLY.md</span>, <span style="${mono}">explore/MANDELBROT-LIAR.md</span>, <span style="${mono}">math/CORE.md</span> and <span style="${mono}">math/O4.md</span>. History is standard: Kronecker 1857, Lehmer 1933, Schinzel–Zassenhaus 1965, Dimitrov 2019, Fekete 1923, Dubinin's hedgehog work from the 1980s.`)}
${nsec("How the ratings were set", `<b>Impact</b> asks who would notice if it holds up: nobody outside us, specialists in the area, the wider field, or the press. <b>Difficulty</b> asks how much new work it took: routine (a corollary or standard argument), solid (a careful new proof along known lines), hard (substantial new work), major (a new method). They are one judgement each, made from the files, not measured. No result here is rated "headlines" or "major".`)}
${nsec("Encoding", `Mark: one card per result. Rating → length of a row of four squares (an ordered attribute on a magnitude channel). Ownership → hue of the number and tag: blue = ours, dashed orange = not ours, grey = known. Lean / AI / paper → tag fill: solid black = Lean-checked, outline = AI-refereed, thin outline = paper, red = not proved. Hatched squares = what row 7 would be if finished. Circle plots: position = the root in the complex plane, blue = roots off the unit circle (Lehmer) or all roots (xⁿ − 2). Timeline: horizontal position = year. Bars: length = constant c, the same scale for all.`)}
${nsec("The pictures", `Lehmer roots computed numerically (10 roots; 8 have modulus 1.00000, the others 1.17628 and 0.85014). x⁸ − 2: radius 2^(1/8) = 1.09051. The hedgehog is a drawing, not computed. The timeline year for Dubinin (1984) marks the decade of his capacity work, not one paper.`)}
${nsec("Words", `<b>algebraic</b>: Arabic <i>al-jabr</i>, restoring, al-Khwarizmi about 820. <b>cyclotomic</b>: Greek <i>kyklos</i> + <i>tomē</i>, circle-cutting. <b>house</b>: named after the box symbol over α. <b>capacity</b>: from electrostatics, the charge a conductor holds. <b>reciprocal</b>: Latin <i>reciprocus</i>, going back and forth; here the roots pair up as α and 1/α. <b>monodromy</b>: Greek <i>monos</i> + <i>dromos</i>, running round once, the project's first idea. <b>Lean</b>: the proof assistant begun by Leonardo de Moura in 2013.`)}
${nsec("Not checked", `The live screen was not seen. Checked: the local render (screenshot) and the published files (sha256). See <span style="${mono}">board/RESULTS-EXPLAINED-CHECK.md</span>.`)}
`;
fs.writeFileSync(path.join(OUT, "ResultsExplained-notes.dc.html"), frame("ResultsExplained-notes", 440, +NH, h => `<div data-ds="lima-mc-1" data-notes-style="dark-1" class="nx" style="width: 100%; min-height: ${h}px; box-sizing: border-box; padding: 40px 28px 24px; background: #0f0f10; font-family: Geist, 'Helvetica Neue', system-ui, sans-serif; color: #b5b5ba; display: flex; flex-direction: column; gap: 20px; background-image: repeating-linear-gradient(135deg, #3a3a40 0 2px, transparent 2px 9px); background-size: 100% 16px; background-repeat: no-repeat; box-shadow: inset 0 0 0 1px #26262a">${notes}</div>`, "#0f0f10", "Notes · Results explained"));
console.log("built", STAMP, H, NH);
