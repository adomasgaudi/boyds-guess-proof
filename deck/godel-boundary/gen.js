// Builds the deck "Where Gödel's theorem stops": project/deck.json, project/deck.css, project/slides/*.html,
// the narration file deck/NARRATION-GODEL-BOUNDARY.md, and <clips>/<id>.tts.txt + ids.txt for Kokoro.
// Usage: node gen.js <clipsDir>
// User quotes are read from deck/GODEL-BOUNDARY-SOURCE.md at build time, so they cannot drift from the source.
const fs = require('fs'), path = require('path');
const here = __dirname, deckDir = path.join(here, '..');
const clips = process.argv[2] || path.join(here, 'clips');
fs.mkdirSync(path.join(here, 'project', 'slides'), { recursive: true });
fs.mkdirSync(clips, { recursive: true });

// ---------- user quotes, verbatim from the source file ----------
const src = fs.readFileSync(path.join(deckDir, 'GODEL-BOUNDARY-SOURCE.md'), 'utf8');
const Q = {};
for (const line of src.split(/\r?\n/)) {
  const m = line.match(/^\s*(\d+)\. \*\*User:\*\* (.*)$/); if (!m) continue;
  const all = [...m[2].matchAll(/"((?:[^"\\]|\\.)*)"/g)];
  Q[m[1]] = all[all.length - 1][1].replace(/\\"/g, '"');
}
const esc = s => s.replace(/&/g, '&amp;').replace(/</g, '&lt;').replace(/>/g, '&gt;');
const quote = (n, style = '') => `<blockquote class="you" data-q="${n}"${style ? ` style="${style}"` : ''}><span class="who">the user, in the conversation</span>${esc(Q[n])}</blockquote>`;

// ---------- helpers ----------
const out = t => `<span class="lab-out">${t}</span>`;
const conv = t => `<span class="lab-conv">${t}</span>`;
const labels = (...l) => `<div class="labels">${l.join('')}</div>`;
const a = (href, t) => `<a href="${href}">${t}</a>`;
const foot = (...l) => `<p class="foot">${l.join(' · ')}</p>`;
const SEP_INC = 'https://plato.stanford.edu/entries/goedel-incompleteness/';
const L = {
  hilbertProg: a('https://plato.stanford.edu/entries/hilbert-program/', 'Hilbert’s programme (SEP)'),
  hilbertWiki: a('https://en.wikipedia.org/wiki/Hilbert%27s_program', 'Hilbert’s program (Wikipedia)'),
  ignorabimus: a('https://en.wikipedia.org/wiki/Ignoramus_et_ignorabimus', 'Königsberg address, 1930'),
  godel: a('https://en.wikipedia.org/wiki/G%C3%B6del%27s_incompleteness_theorems', 'Gödel 1931 (Wikipedia)'),
  sepInc: a(SEP_INC, 'Gödel’s theorems (SEP)'),
  turing: a('https://doi.org/10.1112/plms/s2-42.1.230', 'Turing, On Computable Numbers'),
  halting: a('https://en.wikipedia.org/wiki/Halting_problem', 'Halting problem'),
  presburger: a('https://en.wikipedia.org/wiki/Presburger_arithmetic', 'Presburger arithmetic'),
  rcf: a('https://en.wikipedia.org/wiki/Real_closed_field', 'Tarski: real numbers'),
  tgeo: a('https://en.wikipedia.org/wiki/Tarski%27s_axioms', 'Tarski: geometry'),
  undef: a('https://en.wikipedia.org/wiki/Tarski%27s_undefinability_theorem', 'Tarski: undefinability of truth'),
  quine: a('https://doi.org/10.2307/2268308', 'Quine 1946, Concatenation as a basis for arithmetic'),
  grz: a('https://doi.org/10.1007/s11225-005-2976-1', 'Grzegorczyk 2005, Undecidability without arithmetization'),
  lucas: a('https://doi.org/10.1017/s0031819100057983', 'Lucas 1961, Minds, Machines and Gödel'),
  penrose: a('https://en.wikipedia.org/wiki/Penrose%E2%80%93Lucas_argument', 'Penrose–Lucas argument'),
  cantor: a('https://en.wikipedia.org/wiki/Cantor%27s_diagonal_argument', 'Cantor 1891, diagonal argument'),
  wComplete: a('https://en.wiktionary.org/wiki/complete', 'Wiktionary: complete'),
  wDiag: a('https://en.wiktionary.org/wiki/diagonal', 'Wiktionary: diagonal'),
  wDecide: a('https://en.wiktionary.org/wiki/decide', 'Wiktionary: decide'),
  misread: a('https://claude.ai/artifact/D4UxnxY7x1yDgGrAFaCbWj', 'deck “Gödel misread”'),
  kleene: a('https://doi.org/10.1090/S0002-9947-1943-0007371-8', 'Kleene 1943, Recursive predicates and quantifiers'),
  post: a('https://doi.org/10.1090/S0002-9904-1944-08111-1', 'Post 1944, Recursively enumerable sets'),
};
const svg = (w, h, label, body, vb) => `<svg role="img" aria-label="${label}" width="${w}" height="${h}" viewBox="${vb || `0 0 ${w} ${h}`}" xmlns="http://www.w3.org/2000/svg"><g font-family="Inter, Arial, sans-serif" font-size="26" fill="#1b1c20">${body}</g></svg>`;
const box = (x, y, w, h, fill, stroke, dash) => `<rect x="${x}" y="${y}" width="${w}" height="${h}" rx="8" fill="${fill}" stroke="${stroke}" stroke-width="3"${dash ? ' stroke-dasharray="10 8"' : ''}/>`;
const txt = (x, y, t, o = {}) => `<text x="${x}" y="${y}"${o.a ? ` text-anchor="${o.a}"` : ''}${o.s ? ` font-size="${o.s}"` : ''}${o.w ? ` font-weight="${o.w}"` : ''}${o.f ? ` fill="${o.f}"` : ''}${o.m ? ' font-family="IBM Plex Mono, monospace"' : ''}>${t}</text>`;
const arrow = (x1, y1, x2, y2, c = '#575a63') => `<line x1="${x1}" y1="${y1}" x2="${x2}" y2="${y2}" stroke="${c}" stroke-width="4" marker-end="url(#ah)"/>`;
const defs = `<defs><marker id="ah" viewBox="0 0 10 10" refX="9" refY="5" markerWidth="7" markerHeight="7" orient="auto-start-reverse"><path d="M0,0 L10,5 L0,10 z" fill="#575a63"/></marker></defs>`;
const BL = '#0072b2', BLD = '#0b4a86', BLL = '#e3eef8', VE = '#d55e00', VED = '#a84a00', VEL = '#fdf1e6', MU = '#575a63', RU = '#d8d6cf';

// ---------- slides: id, html, narration (spoken: no numbers, no formulas) ----------
const S = [];

S.push({ id: 'cover', cls: 'cover', html: `${process.env.UC ? `
<p class="uc-mark" style="position:absolute;left:128px;top:48px;margin:0;font:500 22px 'IBM Plex Mono',monospace;color:#575a63;border:2px dashed #575a63;padding:4px 14px">${process.env.UC}</p>` : ''}
<div class="cover-text">
<p class="eyebrow">One conversation · known mathematics · updated 9 Dec 2026</p>
<h1>Where Gödel’s theorem stops</h1>
<p class="lede">Which systems it covers, which it does not, and the question left open.</p>
${labels(out('outside mathematics · cited'), conv('nothing here is our result'))}
</div>
<div class="cover-fig">${svg(820, 700, 'Venn diagram. A large box of all theories. Inside, two overlapping circles: checkable theories, and theories that can describe step-by-step symbol handling. Only the overlap is shaded and marked always incomplete, Gödel 1931. Everything outside the overlap may be complete.', `${defs}
${box(10, 10, 800, 680, '#fbfaf7', MU)}
${txt(36, 56, 'all theories', { f: MU, m: 1 })}
<circle cx="300" cy="360" r="220" fill="${BLL}" fill-opacity="0.6" stroke="${BL}" stroke-width="4"/>
<circle cx="520" cy="360" r="220" fill="${BLL}" fill-opacity="0.6" stroke="${BL}" stroke-width="4"/>
<path d="M410,169.5 A220,220 0 0 1 410,550.5 A220,220 0 0 1 410,169.5 z" fill="${VE}" fill-opacity="0.85"/>
${txt(200, 300, 'checkable', { a: 'middle', w: 600, f: BLD })}
${txt(200, 336, 'proofs verified', { a: 'middle', s: 22, f: BLD })}
${txt(200, 364, 'by a machine', { a: 'middle', s: 22, f: BLD })}
${txt(625, 290, 'describes', { a: 'middle', w: 600, f: BLD })}
${txt(625, 322, 'step-by-step', { a: 'middle', w: 600, f: BLD })}
${txt(625, 354, 'symbol handling', { a: 'middle', w: 600, f: BLD })}
${txt(410, 350, 'always', { a: 'middle', w: 700, f: '#fff' })}
${txt(410, 384, 'incomplete', { a: 'middle', w: 700, f: '#fff' })}
${txt(410, 640, 'outside the orange: a complete theory is possible', { a: 'middle', s: 24, f: MU })}`)}</div>`,
  say: `This deck follows a conversation about Gödel's incompleteness theorem. The objection: Gödel never showed that no system can prove everything. Each claim is tested against known mathematics. Nothing here is a new result of ours.` });

S.push({ id: 'objection', html: `
<p class="eyebrow">The objection</p>
<h2>Hilbert asked for one checkable system. Gödel said no.</h2>
${labels(out('history · cited'))}
${quote(1, 'width:1560px')}
<div class="fig">${svg(1664, 300, 'Timeline from 1920 to 1952. Early 1920s: Hilbert’s programme. 1929: Presburger, addition alone is complete. 1930: Hilbert, we must know, we will know. 1931: Gödel’s incompleteness theorems. 1933: Tarski, truth cannot be defined inside arithmetic. 1936: Turing, stopping cannot be decided. 1948 to 1951: Tarski, the real numbers and geometry are complete. 1951: Gödel’s Gibbs lecture.', `
<line x1="40" y1="150" x2="1630" y2="150" stroke="#1b1c20" stroke-width="4"/>
${[[1920, 'Hilbert’s programme', 'one checkable system for all truths', 0], [1929, 'Presburger', 'addition alone: complete', 1], [1930, 'Hilbert', '“Wir müssen wissen …”', 0], [1931, 'Gödel', 'no checkable system can', 1, VE], [1933, 'Tarski', 'truth not definable', 0], [1936, 'Turing', 'stopping undecidable', 1], [1948, 'Tarski', 'reals, geometry: complete', 0], [1951, 'Gibbs lecture', 'Gödel: mind or unsolvable', 1]].map(([y, n, d, up, c]) => {
  const x = 210 + [1920, 1929, 1930, 1931, 1933, 1936, 1948, 1951].indexOf(y) * 190; // evenly spaced, in order
  return `<circle cx="${x}" cy="150" r="${c ? 14 : 10}" fill="${c || BL}"/><line x1="${x}" y1="${up ? 82 : 160}" x2="${x}" y2="${up ? 140 : 182}" stroke="${MU}" stroke-width="2"/>${txt(x, up ? 28 : 236, `${y === 1920 ? '1920s' : y === 1948 ? '1948–51' : y} · ${n}`, { a: 'middle', s: 22, w: 600, f: c ? VED : '#1b1c20' })}${txt(x, up ? 62 : 268, d, { a: 'middle', s: 21, f: MU })}`; }).join('')}`)}</div>
${foot(L.hilbertProg, L.godel, L.ignorabimus)}`,
  say: `The objection is on the screen, in the user's words. David Hilbert hoped for axioms that a machine could check, and that would prove every true statement of arithmetic. Kurt Gödel, a young logician in Vienna, showed that this is impossible. Complete systems do exist. What cannot exist is a complete system that can also be checked.` });

S.push({ id: 'videos', html: `
<p class="eyebrow">The popular reading</p>
<h2>Videos often drop the words “in this system”</h2>
${labels(out('other people’s videos · cited'))}
<table class="tbl" style="width:1500px">
<tr><th>video</th><th>at</th><th>says</th></tr>
<tr><td>Veritasium</td><td>${a('https://www.youtube.com/watch?v=HeQX2HjkcNo&t=9s', '0:09')}</td><td class="bad">true statements that can never be proven</td></tr>
<tr><td>Big Think</td><td>${a('https://www.youtube.com/watch?v=x4mdVIh4G4k&t=290s', '4:50')}</td><td class="bad">truths that could never be proven</td></tr>
<tr><td>Numberphile</td><td>${a('https://www.youtube.com/watch?v=O4ndIDcDSGc&t=567s', '9:27')}</td><td class="ok">unprovable <b>within that system</b></td></tr>
<tr><td>TED-Ed</td><td>${a('https://www.youtube.com/watch?v=I4pQbo5MQOs&t=197s', '3:17')}</td><td class="ok">unprovable <b>within a given set of axioms</b></td></tr>
</table>
<p class="body">More: ${L.misread}.</p>
${foot('Paraphrased; checked against captions in <span class="meta">deck/GODEL-VIDEO-CLAIMS.md</span>')}`,
  say: `Popular videos often drop a condition. Some say there are truths that can never be proven, full stop. The careful ones add: within that system. Against the loose reading, the objection was right. The deck called Gödel misread covers these videos.` });

S.push({ id: 'threshold', html: `
<p class="eyebrow">What the theorem covers</p>
<h2>A condition, not “our system”</h2>
${labels(out('Gödel 1931 · cited'))}
${quote(2)}
<div class="fig">${svg(1664, 380, 'Three condition boxes, never proves a contradiction, proofs checkable by a machine, can describe step-by-step symbol handling, all feed one arrow into a result box: some true sentence it cannot prove. Below, the systems that meet the conditions: set theory, type theory, any future system with addition and multiplication of whole numbers.', `${defs}
${[['never proves a', 'contradiction'], ['proofs checkable', 'by a machine'], ['can describe step-by-step', 'symbol handling']].map(([l1, l2], i) => `${box(20, 20 + i * 110, 470, 90, BLL, BL)}${txt(255, 58 + i * 110, l1, { a: 'middle', f: BLD })}${txt(255, 92 + i * 110, l2, { a: 'middle', f: BLD, w: 600 })}${arrow(492, 65 + i * 110, 860, 175)}`).join('')}
${box(870, 115, 560, 120, VEL, VE)}
${txt(1150, 165, 'some true sentence', { a: 'middle', w: 700, f: VED, s: 30 })}
${txt(1150, 205, 'it cannot prove', { a: 'middle', w: 700, f: VED, s: 30 })}
${txt(20, 372, 'meets the conditions: set theory · type theory · any system with + and × on whole numbers', { f: MU, s: 24 })}`)}</div>
${foot(L.godel, L.sepInc)}`,
  say: `The theorem has conditions. The system never proves a contradiction. A machine can check its proofs. And it can describe step-by-step handling of symbols, for example arithmetic with addition and multiplication. Set theory and type theory meet these conditions. For any such system, Gödel's proof builds a true sentence that the system cannot prove.` });

S.push({ id: 'grid', html: `
<p class="eyebrow">What the theorem does not cover</p>
<h2>Only one corner is ruled out</h2>
${labels(out('Presburger 1929 · Tarski 1948–51 · cited'))}
<div class="split" style="grid-template-columns: 1fr 1060px; gap:48px">
<div class="col">${quote(3)}<p class="body">Complete: settles every sentence in its own language.</p></div>
<div class="fig">${svg(1060, 600, 'A two by two grid. Columns: can describe step-by-step symbol handling, yes or no. Rows: checkable, yes or no. Checkable and describes: always incomplete, Gödel. Checkable and does not describe: complete theories exist, Presburger arithmetic with addition only, Tarski’s real numbers and geometry. Not checkable and describes: complete, take every truth as an axiom, but proofs cannot be checked. Not checkable and does not describe: complete, trivially.', `
${txt(410, 34, 'describes symbol handling', { a: 'middle', w: 600, f: MU, s: 24 })}${txt(820, 34, 'does not', { a: 'middle', w: 600, f: MU, s: 24 })}
${txt(100, 190, 'checkable', { a: 'middle', w: 600, f: MU, s: 24 })}${txt(100, 450, 'not', { a: 'middle', w: 600, f: MU, s: 24 })}
${box(200, 56, 420, 260, VE, VE)}${txt(410, 160, 'always incomplete', { a: 'middle', w: 700, f: '#fff', s: 30 })}${txt(410, 200, 'Gödel 1931', { a: 'middle', f: '#fff' })}
${box(630, 56, 410, 260, BLL, BL)}${txt(835, 120, 'complete exists', { a: 'middle', w: 700, f: BLD, s: 30 })}${txt(835, 170, 'Presburger 1929: +', { a: 'middle', f: BLD })}${txt(835, 208, 'only, no ×', { a: 'middle', f: BLD })}${txt(835, 256, 'Tarski: reals, geometry', { a: 'middle', f: BLD })}
${box(200, 326, 420, 260, BLL, BL, 1)}${txt(410, 400, 'complete exists', { a: 'middle', w: 700, f: BLD, s: 30 })}${txt(410, 450, 'every truth an axiom', { a: 'middle', f: BLD })}${txt(410, 490, 'no machine can check', { a: 'middle', f: BLD })}${txt(410, 528, 'its proofs', { a: 'middle', f: BLD })}
${box(630, 326, 410, 260, '#fbfaf7', RU, 1)}${txt(835, 460, 'complete, trivially', { a: 'middle', f: MU })}`)}</div></div>
${foot(L.presburger, L.rcf, L.tgeo)}`,
  say: `Complete means the theory settles every sentence in its own language. Mojżesz Presburger showed that arithmetic with addition alone is complete. Alfred Tarski showed the same for the real numbers and for geometry. Drop checking, and completeness is easy: take every truth as an axiom. Only the corner where all the conditions hold is ruled out.` });

S.push({ id: 'forever', html: `
<p class="eyebrow">Nothing is unprovable forever</p>
<h2>Each checkable list misses a truth. No list is the last.</h2>
${labels(out('Gödel 1931 · cited'))}
${quote(6, 'width:1560px')}
<div class="fig">${svg(1664, 380, 'A staircase of axiom lists. List L cannot prove its sentence G. The next list, L plus G, proves G but cannot prove its own new sentence G prime. The next, L plus G plus G prime, proves both but misses G double prime. The stairs continue with no last step.', `${defs}
${[0, 1, 2].map(i => { const x = 20 + i * 520, y = 250 - i * 95; return `${box(x, y, 400, 100, BLL, BL)}${txt(x + 200, y + 42, ['list L', 'L + G', 'L + G + G′'][i], { a: 'middle', w: 600, f: BLD, m: 1 })}${txt(x + 200, y + 80, i ? `proves ${['', 'G', 'G, G′'][i]}` : 'any checkable list', { a: 'middle', s: 22, f: BLD })}<rect x="${x + 300}" y="${y - 70}" width="150" height="56" rx="8" fill="${VEL}" stroke="${VE}" stroke-width="3" stroke-dasharray="8 6"/>${txt(x + 375, y - 32, ['G', 'G′', 'G″'][i], { a: 'middle', w: 700, f: VED, m: 1 })}${i < 2 ? arrow(x + 404, y + 50, x + 516, y - 20) : ''}`; }).join('')}
${txt(1460, 80, '… no last step', { f: MU, s: 26 })}
${txt(1080, 360, 'dashed = true, unprovable from that list', { f: VED, s: 22 })}`)}</div>
${foot(L.godel, L.sepInc)}`,
  say: `No statement is shown unprovable for ever. Gödel's sentence is unprovable from a given list of axioms. Add it, and the longer list proves it, but misses a new sentence. Any list produced by a rule is checkable, so this repeats. There is no last axiom.` });

S.push({ id: 'checkable', html: `
<p class="eyebrow">Why not a checkable one?</p>
<h2>Turing: checkable + complete would decide stopping</h2>
${labels(out('Turing 1936 · cited'))}
<div class="split" style="grid-template-columns: 560px 1fr; gap:56px">
<div class="col">${quote(4)}${quote(5)}
<p class="ety"><b>decide</b> · Latin <i>dēcīdere</i>, to cut off.</p></div>
<div class="fig">${svg(1040, 600, 'A chain of four boxes joined by arrows. Proofs checkable, so a machine can list every provable statement. Program stops is a statement of arithmetic. So a complete checkable system would decide, for every program, whether it stops. Turing 1936: no method decides this, so the chain breaks; the last box is crossed out. Below: in the system where every truth is an axiom, every proof is one line, this is an axiom, and checking it needs the answer already.', `${defs}
${[['proofs checkable', '→ theorems can be listed'], ['“program p stops”', 'is arithmetic'], ['complete + checkable', '→ decides stopping for every p']].map(([h, d], i) => `${box(20, 20 + i * 130, 1000, 100, BLL, BL)}${txt(50, 62 + i * 130, h, { w: 700, f: BLD })}${txt(50, 98 + i * 130, d, { f: BLD })}${arrow(520, 122 + i * 130, 520, 146 + i * 130)}`).join('')}
${box(20, 410, 1000, 90, VEL, VE)}${txt(50, 466, 'Turing 1936: no method decides stopping', { w: 700, f: VED })}
${txt(20, 570, 'every truth an axiom → proof = “this is an axiom”: needs the answer', { f: MU, s: 24 })}`)}</div></div>
${foot(L.turing, L.halting, L.wDecide)}`,
  say: `Why can a checkable system not be complete? Alan Turing answered this. If a machine can check proofs, it can list every theorem. Whether a program stops is a statement of arithmetic. So a complete, checkable system would decide stopping for every program, and Turing proved that nothing can. Decide comes from the Latin for "to cut off". Hilbert called this the decision problem.` });

S.push({ id: 'recipe', html: `
<p class="eyebrow">Gödel’s construction</p>
<h2>From any checkable list to its unprovable truth</h2>
${labels(out('Gödel 1931 · Tarski 1933 · cited'))}
<div class="split" style="grid-template-columns: 1fr 360px; gap:48px">
<div class="fig">${svg(1240, 560, 'Four steps in a row. Step 1: sentences and proofs become whole numbers. Step 2: p is a proof of sentence n from the list becomes a statement of arithmetic; this step needs the list to be checkable. Step 3: a sentence G says the sentence with my number has no proof from the list. Step 4: if the list proved G, it would prove something false; so it does not, and G is true. Below, a side branch: the list of all truths fails at step 2, since arithmetic cannot define is true, Tarski 1933.', `${defs}
${[['1', 'code', 'sentences, proofs', '→ whole numbers'], ['2', 'arithmetise', '“p proves n from L”', 'needs L checkable'], ['3', 'self-reference', 'G: “sentence #g', 'has no proof from L”'], ['4', 'conclude', 'L proves G → false', 'so G true, unproved']].map(([n, h, l1, l2], i) => `${box(10 + i * 308, 20, 288, 250, i === 2 ? VEL : BLL, i === 2 ? VE : BL)}${txt(30 + i * 308, 68, n, { s: 40, w: 700, f: i === 2 ? VED : BLD, m: 1 })}${txt(80 + i * 308, 66, h, { w: 700, f: i === 2 ? VED : BLD, s: 26 })}${txt(30 + i * 308, 150, l1, { s: 22, f: '#1b1c20', m: 1 })}${txt(30 + i * 308, 186, l2, { s: 22, f: '#1b1c20', m: 1 })}${i < 3 ? arrow(300 + i * 308, 145, 316 + i * 308, 145) : ''}`).join('')}
${box(318, 360, 600, 140, '#fbfaf7', MU, 1)}${txt(340, 410, 'L = all truths: step 2 fails', { w: 600 })}${txt(340, 450, 'arithmetic cannot define “is true”', { s: 24, f: MU })}
${arrow(464, 272, 464, 356)}`)}</div>
<div class="col">${quote(7)}</div></div>
${foot(L.godel, L.undef)}`,
  say: `Here is Gödel's construction. Code every sentence and every proof as a whole number. Because the list is checkable, "this is a proof from the list" becomes a statement of arithmetic. Then build a sentence, G, that says: I have no proof from the list. If the list proved G, it would prove a falsehood. So it does not, and G is true. The list of all truths avoids this, because, as Tarski proved, arithmetic cannot define its own truth.` });

S.push({ id: 'numbers', html: `
<p class="eyebrow">Forget numbers</p>
<h2>The argument does not need numbers</h2>
${labels(out('Gödel · Quine · Grzegorczyk · Turing · cited'))}
${quote(8, 'width:1560px')}
<div class="fig">${svg(1664, 330, 'Three source boxes: Gödel 1931, whole numbers with addition and multiplication; Quine 1946 and Grzegorczyk 2005, strings of symbols and joining; Turing 1936, procedures. All three arrows lead to one box: the system can describe rule-following on written symbols, step by step. A proof is exactly that.', `${defs}
${[['Gödel 1931', 'whole numbers, + and ×'], ['Quine 1946 · Grzegorczyk 2005', 'strings and joining, no numbers'], ['Turing 1936', 'procedures']].map(([h, d], i) => `${box(20 + i * 550, 10, 520, 110, BLL, BL)}${txt(280 + i * 550, 56, h, { a: 'middle', w: 700, f: BLD })}${txt(280 + i * 550, 94, d, { a: 'middle', f: BLD })}${arrow(280 + i * 550, 122, 832, 196)}`).join('')}
${box(332, 200, 1000, 110, VEL, VE)}${txt(832, 246, 'what every version needs: describe rule-following', { a: 'middle', w: 700, f: VED })}${txt(832, 286, 'on written symbols, step by step = what a proof is', { a: 'middle', f: VED })}`)}</div>
${foot(L.quine, L.grz, L.turing)}`,
  say: `The objection: numbers may not be the foundation of the world. The argument does not need them. Gödel used numbers only as codes. Willard Van Orman Quine and Andrzej Grzegorczyk did the same with strings of symbols. Turing used procedures. Every version needs only this: the system can describe following rules on written symbols. That is what a proof is.` });

S.push({ id: 'values', html: `
<p class="eyebrow">Truth values</p>
<h2>New truth values do not remove incompleteness</h2>
${labels(out('known · Kleene 1943 · Post 1944'), conv('our wording · proved on paper'))}
<div class="fig">${svg(1664, 520, 'Left: four truth-value schemes stacked: true or false; three values, Kleene; a continuum from 0 to 1, Łukasiewicz; values on a circle, this project. All four arrows lead to one box: its theorems form a list a machine can write. A second box: the true statements of the form program p never stops cannot be listed by any machine, Kleene and Post. Result box: so some such truth is missed. Footnote: needs checkable proofs, and every proved statement of that form true.', `${defs}
${[['true / false', ''], ['three values', 'Kleene'], ['0 to 1', 'Łukasiewicz'], ['a circle', 'this project']].map(([h, d], i) => `${box(20, 20 + i * 108, 420, 88, i === 3 ? VEL : BLL, i === 3 ? VE : BL, i === 3)}${txt(44, 72 + i * 108, h, { w: 700, f: i === 3 ? VED : BLD })}${txt(416, 72 + i * 108, d, { a: 'end', s: 22, f: i === 3 ? VED : BLD })}${arrow(442, 64 + i * 108, 596, 230)}`).join('')}
${box(600, 160, 500, 130, BLL, BL)}${txt(850, 214, 'a machine lists', { a: 'middle', w: 700, f: BLD })}${txt(850, 254, 'its theorems', { a: 'middle', f: BLD })}
${box(1150, 20, 494, 130, '#fbfaf7', MU)}${txt(1397, 74, 'true “p never stops”:', { a: 'middle', s: 23, f: '#1b1c20' })}${txt(1397, 112, 'no machine can list them', { a: 'middle', w: 700, s: 23, f: '#1b1c20' })}
${arrow(1397, 152, 1397, 296)}${arrow(1102, 226, 1240, 300)}
${box(1150, 300, 494, 110, VE, VE)}${txt(1397, 366, 'a true one is missed', { a: 'middle', w: 700, f: '#fff' })}
${txt(20, 500, 'needs: checkable, proves no false “p never stops”', { f: MU, s: 24 })}`)}</div>
${foot(L.kleene, L.post, '<span class="meta">RESULTS.md row 9</span>')}`,
  say: `This project asked whether truth values on a circle, in place of true and false, could avoid Gödel's limit. They cannot, and neither can any other scheme. The proved statements of a checkable system form a list a machine can write. Stephen Kleene and Emil Post showed that the true statements saying "this program never stops" cannot be listed that way. So, if the system proves only true statements of that kind, it misses some. This is known mathematics in our wording, proved on paper.` });

S.push({ id: 'silent', html: `
<p class="eyebrow">A theory without counting</p>
<h2>Complete, by saying less</h2>
${labels(out('Tarski 1948–51 · cited'), conv('physics question: open'))}
${quote(9, 'width:1560px')}
<div class="fig">${svg(1664, 340, 'Two number lines. Top: the real numbers with plus, times and less-than; the whole numbers are not marked, because the theory cannot single them out. Label: Tarski, complete and decidable. Bottom: the same line with the whole numbers marked as dots, after adding the single notion x is a whole number. Label: incomplete.', `
${txt(10, 40, 'reals with +, ×, <', { w: 700, f: BLD })}${txt(1650, 40, 'complete, decidable (Tarski)', { a: 'end', w: 700, f: BLD })}
<line x1="10" y1="90" x2="1650" y2="90" stroke="${BL}" stroke-width="6"/>
${txt(830, 140, 'cannot say “x is a whole number”', { a: 'middle', f: MU, s: 24 })}
${txt(10, 220, '+ “x is a whole number”', { w: 700, f: VED })}${txt(1650, 220, 'incomplete', { a: 'end', w: 700, f: VED })}
<line x1="10" y1="270" x2="1650" y2="270" stroke="${MU}" stroke-width="3"/>
${Array.from({ length: 21 }, (_, k) => `<circle cx="${30 + k * 80}" cy="270" r="10" fill="${VE}"/>`).join('')}
${txt(830, 326, 'written in symbols, yet unable to talk about symbols', { a: 'middle', f: MU, s: 24 })}`)}</div>
${foot(L.rcf, L.tgeo)}`,
  say: `The objection: a theory with no numbers and no text might be complete. Such theories exist. Tarski's theory of the real numbers is complete because it cannot pick out the whole numbers. Add that notion, and incompleteness returns. So the choice is completeness, or describing step-by-step processes. Whether physics needs the latter is open.` });

S.push({ id: 'minds', html: `
<p class="eyebrow">Gödel’s own view</p>
<h2>Minds exceed machines, or unsolvable problems exist</h2>
${labels(out('Gödel 1951 · Hilbert 1930 · Lucas · Penrose · cited'))}
<div class="fig">${svg(1664, 470, 'A fork. Gödel, Gibbs lecture 1951: from the incompleteness theorems, at least one of two holds. Left branch: the human mind surpasses every finite machine; Gödel believed this one. Right branch: absolutely unsolvable problems in arithmetic exist. Below: Hilbert 1930, we must know, we will know. Lucas 1961 and Penrose 1989 argued from Gödel that minds beat machines; most scholars reject the argument.', `${defs}
${box(532, 10, 600, 90, BLL, BL)}${txt(832, 50, 'Gödel, Gibbs lecture, 1951', { a: 'middle', w: 700, f: BLD })}${txt(832, 84, 'at least one holds', { a: 'middle', f: BLD, s: 24 })}
${arrow(700, 102, 420, 170)}${arrow(964, 102, 1244, 170)}
${box(80, 174, 680, 120, VEL, VE)}${txt(420, 222, 'the mind surpasses', { a: 'middle', w: 700, f: VED })}${txt(420, 260, 'every finite machine', { a: 'middle', w: 700, f: VED })}
${txt(420, 330, 'Gödel’s belief', { a: 'middle', f: VED, s: 24 })}
${box(904, 174, 680, 120, BLL, BL)}${txt(1244, 222, 'absolutely unsolvable', { a: 'middle', w: 700, f: BLD })}${txt(1244, 260, 'arithmetic problems exist', { a: 'middle', w: 700, f: BLD })}
${txt(80, 410, 'Hilbert, Königsberg 1930: “Wir müssen wissen, wir werden wissen.”', { s: 26 })}
${txt(80, 452, 'Lucas 1961, Penrose 1989: via Gödel, minds beat machines. Most scholars reject it.', { s: 24, f: MU })}`)}</div>
${foot(L.sepInc, L.ignorabimus, L.lucas, L.penrose)}`,
  say: `Gödel drew this conclusion in his Gibbs lecture: either the human mind surpasses every finite machine, or some problems of arithmetic are absolutely unsolvable. He believed the former. Hilbert had said at Königsberg: we must know, we will know. Later, John Lucas and Roger Penrose argued from Gödel that minds exceed machines. Most scholars reject that argument.` });

S.push({ id: 'right', html: `
<p class="eyebrow">The verdict, in the conversation</p>
<h2>Mostly right, with one miss</h2>
${labels(conv('the conversation’s answer'))}
${quote(11)}
<table class="tbl" style="width:1500px">
<tr><th style="color:${BLD}">right</th><th style="color:${VED}">not right</th></tr>
<tr><td>no statement is shown unprovable forever</td><td rowspan="3">“better axioms could prove everything”: for checkable axioms that cover whole numbers, procedures or proofs, ruled out</td></tr>
<tr><td>complete systems exist</td></tr>
<tr><td>the theorem is conditional; the limit is on formal systems</td></tr>
</table>
${foot('Turn “so was i right?” in the source conversation')}`,
  say: `So was the objection right? Mostly. No statement is shown unprovable for ever. Complete systems exist. The limit is on formal systems, not on reality. What was wrong: better axioms cannot prove everything, if they are checkable and cover whole numbers, procedures, or proofs.` });

S.push({ id: 'complete', html: `
<p class="eyebrow">Two meanings of “complete”</p>
<h2>Complete in its own words, or complete for all of reality</h2>
${labels(conv('the conversation’s distinction'), out('Tarski · cited'))}
${quote(12, 'width:1560px')}
<div class="split" style="grid-template-columns: 1fr 1fr; gap:48px">
<div class="fig">${svg(800, 300, 'Left: a box labelled own vocabulary, completely filled in blue: every question asked in the theory’s own words is settled. Tarski’s reals are complete in this sense.', `${box(10, 10, 780, 200, BLL, BL)}${txt(400, 100, 'every question in its own vocabulary', { a: 'middle', w: 700, f: BLD })}${txt(400, 140, 'settled', { a: 'middle', f: BLD })}${txt(10, 260, 'technical: Tarski’s reals are complete', { s: 24, f: MU })}`)}</div>
<div class="fig">${svg(800, 300, 'Right: a larger box labelled all of reality. The blue region of Tarski’s theory covers only part of it; an orange part labelled counting, procedures, proofs lies outside. Under this meaning Tarski’s theory is not complete.', `${box(10, 10, 780, 200, '#fbfaf7', MU)}${box(24, 24, 400, 172, BLL, BL)}${txt(224, 118, 'Tarski’s reals', { a: 'middle', w: 700, f: BLD })}${box(440, 24, 336, 172, VEL, VE, 1)}${txt(608, 100, 'counting,', { a: 'middle', w: 700, f: VED })}${txt(608, 138, 'procedures, proofs', { a: 'middle', w: 700, f: VED })}${txt(10, 260, 'the user’s sense: all of reality, so not complete', { s: 24, f: MU })}`)}</div></div>
<p class="ety" style="margin-top:-40px"><b>complete</b> · Latin <i>complēre</i>, to fill up.</p>
${foot(L.wComplete, L.rcf)}`,
  say: `Then the word itself. Complete comes from the Latin for "to fill up". In logic, a theory is complete if it settles every question in its own vocabulary. The user meant a theory of all of reality. In that sense, Tarski's theory is not complete, because counting is part of reality. A theory of everything must cover counting and proofs, and then Gödel's argument applies.` });

S.push({ id: 'laws', html: `
<p class="eyebrow">“Accounts for” splits again</p>
<h2>Stating the laws, versus deriving every fact</h2>
${labels(conv('the conversation’s claim'))}
<div class="fig">${svg(1664, 520, 'Left: a box, the laws, marked: a final correct set, Gödel does not forbid it. Arrows labelled derivation lead right to fact boxes, each ticked. One fact box, will this machine, built in that world, ever stop?, has no arrow reaching it and is marked no derivation. Caption: a complete description may exist; a complete proof method for every fact cannot, as long as reality contains anything that computes.', `${defs}
${box(20, 150, 440, 170, BLL, BL)}${txt(240, 210, 'the laws', { a: 'middle', w: 700, f: BLD, s: 32 })}${txt(240, 252, 'a final, correct set:', { a: 'middle', f: BLD, s: 24 })}${txt(240, 284, 'Gödel does not forbid it', { a: 'middle', f: BLD, s: 24 })}
${['fact: derived', 'fact: derived', 'fact: derived'].map((f, i) => `${arrow(462, 235, 900, 50 + i * 110)}${box(910, 15 + i * 110, 300, 80, '#fbfaf7', BL)}${txt(1060, 65 + i * 110, f, { a: 'middle', f: BLD })}`).join('')}
${txt(640, 116, 'derivation', { f: MU, s: 22 })}
${box(910, 350, 720, 110, VEL, VE, 1)}${txt(1270, 396, '“will this machine, built in that world,', { a: 'middle', f: VED })}${txt(1270, 434, 'ever stop?” · no derivation', { a: 'middle', f: VED, w: 700 })}
<line x1="462" y1="260" x2="700" y2="380" stroke="${VE}" stroke-width="4" stroke-dasharray="10 8"/>
${txt(20, 506, 'description of reality: may be complete · proof method for every fact: cannot be, if reality computes', { f: MU, s: 24 })}`)}</div>
${foot('Source conversation, turn on “completely complete”', L.halting)}`,
  say: `"Accounts for" also splits. Stating the final laws of the world: Gödel does not forbid it. Deriving every fact from them: that is what fails. Even with the exact laws, the question "will this machine, built in that world, ever stop?" may have no derivation. The user disagreed.` });

S.push({ id: 'diagonal', html: `
<p class="eyebrow">The diagonal argument</p>
<h2>A method M that answers everything is wrong about D</h2>
${labels(out('Cantor 1891 · Turing 1936 · cited'))}
<div class="split" style="grid-template-columns: 560px 1fr; gap:56px">
<div class="col">${quote(13)}
<p class="ety"><b>diagonal</b> · Greek <i>diagōnios</i>, from angle to angle.</p></div>
<div class="fig">${svg(1040, 620, 'A table. Rows are machines m1 to m5, columns are their descriptions d1 to d5. Each cell says S, stops, or R, runs forever. The diagonal cells, where a machine meets its own description, are highlighted. A last row, D, holds the opposite of each diagonal cell, so D differs from every machine in the table. Giving D its own description: if M says D stops, D runs forever; if M says D runs, D stops.', (() => {
  const g = [['S', 'R', 'S', 'S', 'R'], ['R', 'R', 'S', 'R', 'S'], ['S', 'S', 'S', 'R', 'R'], ['R', 'S', 'R', 'S', 'S'], ['S', 'R', 'R', 'S', 'R']];
  let s = ''; const x0 = 140, y0 = 70, c = 120, r = 78;
  for (let j = 0; j < 5; j++) s += txt(x0 + j * c + c / 2, 50, `d${j + 1}`, { a: 'middle', m: 1, f: MU });
  for (let i = 0; i < 5; i++) { s += txt(70, y0 + i * r + 50, `m${i + 1}`, { a: 'middle', m: 1, f: MU });
    for (let j = 0; j < 5; j++) s += `<rect x="${x0 + j * c}" y="${y0 + i * r}" width="${c}" height="${r}" fill="${i === j ? VE : '#fbfaf7'}" stroke="${RU}" stroke-width="2"/>` + txt(x0 + j * c + c / 2, y0 + i * r + 50, g[i][j], { a: 'middle', m: 1, w: 600, f: i === j ? '#fff' : '#1b1c20' }); }
  const yD = y0 + 5 * r + 24; s += txt(70, yD + 50, 'D', { a: 'middle', m: 1, w: 700, f: BLD });
  for (let j = 0; j < 5; j++) s += `<rect x="${x0 + j * c}" y="${yD}" width="${c}" height="${r}" fill="${BLL}" stroke="${BL}" stroke-width="3"/>` + txt(x0 + j * c + c / 2, yD + 50, g[j][j] === 'S' ? 'R' : 'S', { a: 'middle', m: 1, w: 700, f: BLD });
  s += txt(760, 120, 'S = stops', { m: 1, s: 22, f: MU }) + txt(760, 156, 'R = runs forever', { m: 1, s: 22, f: MU }) + txt(760, 230, 'D = flipped', { s: 24, f: BLD, w: 700 }) + txt(760, 264, 'diagonal', { s: 24, f: BLD, w: 700 });
  s += txt(0, 610, 'D on its own description: M says “stops” → D runs; M says “runs” → D stops.', { s: 24, f: VED });
  return s; })(), '0 0 1040 620').replace('width="1040" height="620"', 'width="940" height="560"')}</div></div>
${foot(L.cantor, L.halting, L.wDiag)}`,
  say: `The argument behind that claim is the diagonal argument, from the Greek for "from angle to angle". Georg Cantor introduced it. Suppose a method, M, answers every question about machines by fixed rules. Build a machine, D, that asks M whether a machine stops on its own description, then does the opposite. Give D its own description. Whatever M says, D does the other. M is wrong.` });

S.push({ id: 'assumptions', html: `
<p class="eyebrow">Assumptions</p>
<h2>Four assumptions, one weak</h2>
${labels(conv('the conversation’s analysis'))}
<div class="quad big">
<div class="card"><p class="ph">1 · M follows fixed rules</p><p class="pc">Rule-free insight: untouched.</p></div>
<div class="card weak"><p class="ph">2 · unbounded time and memory</p><p class="pc">Weak: finite machines stop or repeat.</p></div>
<div class="card"><p class="ph">3 · M is built inside the world</p><p class="pc">Outside methods: untouched.</p></div>
<div class="card"><p class="ph">4 · M answers about machines using M</p><p class="pc">Forbid it: M misses facts.</p></div>
</div>
<p class="body">Survives anyway: <b>a predictor inside the world cannot fully predict itself.</b></p>
${foot('Source conversation, last answer')}`,
  say: `The argument rests on these assumptions. The method follows fixed rules. Machines have unlimited time and memory; this is the weak assumption, because a finite machine either stops or repeats a state. The method is built inside the world. And it answers questions about machines that use it. Even in a finite world, a predictor inside it cannot fully predict itself.` });

S.push({ id: 'sources', html: `
<p class="eyebrow">Sources</p>
<h2>Where each claim comes from</h2>
${labels(out('outside mathematics · cited'))}
<div class="srcs">
<p>${L.hilbertProg} · ${L.hilbertWiki} · ${L.ignorabimus}</p>
<p>${L.godel} · ${L.sepInc}</p>
<p>${L.turing} · ${L.halting}</p>
<p>${L.presburger} · ${L.rcf} · ${L.tgeo} · ${L.undef}</p>
<p>${L.quine} · ${L.grz} · ${L.kleene} · ${L.post}</p>
<p>${L.lucas} · ${L.penrose} · ${L.cantor}</p>
<p>${L.wComplete} · ${L.wDiag} · ${L.wDecide} · earlier ${L.misread}</p>
</div>
<p class="meta">Conversation: Claude Code log, 8 Dec 2026, 23:40–23:57 Vilnius · checks: deck/GODEL-BOUNDARY-CHECK.md, deck/UPDATE-BOUNDARY-CHECK.md</p>`,
  say: `These are the sources for every historical claim in this deck. Each is a link. The conversation itself is kept in the project's files, along with a record of how each claim was checked.` });

S.push({ id: 'question', html: `
<p class="eyebrow">Where the conversation stopped</p>
<h1 style="font-size:96px">Which assumption do you reject?</h1>
<div class="quad" style="margin-top:24px">
<div class="card"><p class="ph">fixed rules</p></div>
<div class="card"><p class="ph">unbounded machines</p></div>
<div class="card"><p class="ph">a method inside the world</p></div>
<div class="card"><p class="ph">questions about itself</p></div>
</div>
<p class="body">Open. Not answered here.</p>`,
  say: `The conversation ends on a question, and so does this deck. Which assumption do you reject? Fixed rules. Machines without bound. A method inside the world. Questions about itself. That question is still open.` });

// ---------- write files ----------
// deck-base.css: frozen copy of the shared base rules (taken from the many-valued deck on 8 Dec), so edits to that deck cannot change this one.
const css = fs.readFileSync(path.join(here, 'deck-base.css'), 'utf8') + `
/* added for this deck */
blockquote.you { font: 400 30px/1.35 'Inter', Arial, sans-serif; color: #1b1c20; background: #fdf1e6; border-left: 8px solid #d55e00; padding: 14px 22px; margin: 0; }
blockquote.you .who { display: block; font: 500 20px 'IBM Plex Mono', 'Courier New', monospace; color: #a84a00; text-transform: uppercase; letter-spacing: 1px; margin-bottom: 4px; }
.lab-conv { font: 500 24px 'IBM Plex Mono', 'Courier New', monospace; color: #0b4a86; border: 2px solid #0b4a86; padding: 4px 14px; }
.tbl td.bad { color: #a84a00; text-decoration: line-through; }
.tbl td.ok { color: #0b4a86; }
.quad { display: grid; grid-template-columns: 1fr 1fr; gap: 24px 40px; width: 1500px; }
.card { border: 3px solid #0072b2; background: #e3eef8; padding: 14px 22px; border-radius: 8px; }
.card.weak { border-color: #d55e00; background: #fdf1e6; }
.quad.big .ph { font-size: 38px; } .quad.big .pc { font-size: 32px; } .quad.big .card { padding: 26px 30px; }
.card .ph { margin: 0; } .card .pc { margin: 6px 0 0; }
.srcs p { font: 400 28px/1.5 'Inter', Arial, sans-serif; margin: 0 0 10px; }
.srcs a { color: #0b4a86; }
section.cover::after { content: none; }
.labels span { white-space: nowrap; }
`;
fs.writeFileSync(path.join(here, 'project', 'deck.css'), css);
const deck = { v: 5, createdOnFiles: { v: 1, at: new Date().toISOString() }, lists: 'css', format: { v: 1, shared: ['project/deck.css'] },
  title: 'Where Gödel’s theorem stops', cover: 'cover', order: S.map(s => s.id),
  sections: { s1: { description: 'The objection, what the theorem covers, and what it does not.', start: 'cover' }, s2: { description: 'Two meanings of complete, and the diagonal argument.', start: 'complete' }, s3: { description: 'Sources and the open question.', start: 'sources' } },
  faces: { inter: { family: 'Inter', href: 'https://fonts.googleapis.com/css2?family=Inter:wght@400;500;600;700&display=swap' }, 'ibm-plex-mono': { family: 'IBM Plex Mono', href: 'https://fonts.googleapis.com/css2?family=IBM+Plex+Mono:wght@400;500&display=swap' } },
  designSystems: [] };
fs.writeFileSync(path.join(here, 'project', 'deck.json'), JSON.stringify(deck, null, 1));
let assets = {}; try { assets = JSON.parse(fs.readFileSync(path.join(here, 'assets.json'), 'utf8')); } catch {}
let md = `# Narration: "Where Gödel's theorem stops"\n\nSpoken text for each slide (Kokoro af_heart). Generated by \`deck/godel-boundary/gen.js\`; edit there. No numbers are spoken: years and counts stay on the slides.\n`;
S.forEach((s, i) => {
  const tile = assets[s.id] ? `<img class="vo" src="/_blob/${assets[s.id].png}" data-video="/_blob/${assets[s.id].mp4}" data-video-sound="on" data-video-loop="off" alt="Voiceover for this slide: a voice reading the narration in the speaker notes; it starts when the slide is presented">\n` : '';
  const html = `<section id="${s.id}" class="${s.cls || 'std'}">${s.html}\n${tile}<aside>${esc(s.say)}</aside>\n</section>\n`;
  fs.writeFileSync(path.join(here, 'project', 'slides', s.id + '.html'), html);
  fs.writeFileSync(path.join(clips, s.id + '.tts.txt'), s.say + '\n');
  md += `\n## ${i + 1} · ${s.id}\n\n${s.say}\n`;
});
fs.writeFileSync(path.join(clips, 'ids.txt'), S.map(s => s.id).join('\n') + '\n');
fs.writeFileSync(path.join(deckDir, 'NARRATION-GODEL-BOUNDARY.md'), md);
fs.writeFileSync(path.join(here, 'quotes.json'), JSON.stringify(Q, null, 1));
console.log('slides', S.length, 'quotes', Object.keys(Q).length);
