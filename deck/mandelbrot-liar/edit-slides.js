// Text edits for the 9 Dec 2026 update of "The liar in the Mandelbrot set". Run once on a fresh copy of orig/.
// Each [old, new] must match exactly once.
const fs = require('fs'), path = require('path');
const dir = path.join(__dirname, 'project', 'slides');
const E = {
  cover: [
    ['<p class="lede">Give “this sentence is false” a degree of truth, let it mention itself twice, and revising its value is the map z ↦ z² + c.</p>',
     '<p class="lede">Give “this sentence is false” a degree of truth and let it mention itself twice: revising it is z ↦ z² + c.</p>'],
    ['<p class="meta">For a third-year mathematics student · 2026-12-08</p>',
     '<p class="meta">Known result (Grim 1993, in other words) · Lean-checked, single kernel · no expert review · updated 2026-12-09</p>'],
  ],
  origin: [
    ['<p class="stept">“Prove Gödel’s incompleteness theorem false” using the looping, rotational aspect of imaginary numbers.</p>',
     '<p class="stept">“Prove Gödel’s incompleteness theorem false” with rotating, imaginary truth values.</p>'],
    ['<p class="stept" style="transform:translate(9px, -6px)">Incompleteness is a proven theorem. The sharp question: what does a “rotating” notion of truth give up?</p>',
     '<p class="stept">Incompleteness is proved. Better question: what does rotating truth give up?</p>'],
    ['<p class="stept">Check everything in Lean 4. Stay sceptical of every proof, our own included.</p>',
     '<p class="stept">Check everything in Lean. Distrust every proof, ours included.</p>'],
    ['<p class="stept">Gödel side: a clear no. Following truth values into the complex plane: this picture.</p>',
     '<p class="stept">Gödel: a clear no. The liar: this picture.</p>'],
  ],
  liar: [
    ['<p class="body"><b>Revision</b>: guess a truth value for σ, read off what σ then says, and use that as the next guess. Repeat.</p>',
     '<p class="body"><b>Revision</b>: guess a value, read what σ then says, use it as the next guess.</p>'],
    ['<p class="body">If σ is true, what it says is false. If σ is false, what it says is true. The revision never settles.</p>',
     '<p class="body">True gives false, false gives true. It never settles.</p>'],
  ],
  degrees: [
    ['<p class="body">Worked: if A has value 0.6, then “A and A” has value 0.36. Saying it twice makes it weaker.</p>',
     '<p class="body">A = 0.6 gives “A and A” = 0.36: saying it twice weakens it.</p>'],
    ['<p class="note">This last row is a <b>choice</b>. We come back to it at the end.</p>',
     '<p class="note">The last row is a <b>choice</b> (see the end).</p>'],
  ],
  map: [
    ['<p class="body">The constant c has value p. If σ has value x, the sentence says:</p>',
     '<p class="body">c has value p, σ has value x. Then σ says:</p>'],
  ],
  fixed: [
    ['<table class="nums"><tr><th>p</th><th>x*</th></tr>\n<tr><td>0.25</td><td>0.828</td></tr><tr><td>0.5</td><td>0.732</td></tr><tr><td>0.75</td><td>0.667</td></tr><tr><td>1</td><td>0.618</td></tr></table>\n', ''],
    ['<p class="body">At p = 1: x² + x − 1 = 0, so x* = (√5 − 1)/2 = 1/φ.</p>',
     '<p class="body">At p = 1: x* = (√5 − 1)/2 = 1/φ ≈ 0.618.</p>'],
  ],
  settle: [
    ['<p class="body">Start at x₀ = 0.05 and apply x ↦ 1 − ½x² again and again:</p>',
     '<p class="body">x ↦ 1 − ½x², from x₀ = 0.05:</p>'],
    ['<p class="body">The values swing above and below, closing in on x* = √3 − 1 ≈ 0.732.</p>',
     '<p class="body">Swings shrink onto x* = √3 − 1 ≈ 0.732.</p>'],
  ],
  threshold: [
    ['<p class="body">A fixed point attracts nearby values when the slope there has size less than 1.</p>',
     '<p class="body">x* attracts when |slope| &lt; 1 there.</p>'],
    ['<p class="body">Worked: p = ¾ gives 1 − √4 = <b>−1</b>, exactly on the edge.</p>',
     '<p class="body">p = ¾ gives 1 − √4 = <b>−1</b>: the edge.</p>'],
    ['<p class="body">Below ¾ the slope is between −1 and 0. Above ¾ it is below −1: nearby values are pushed away, alternately up and down.</p>',
     '<p class="body">Above ¾, nearby values are pushed away, alternately up and down.</p>'],
  ],
  flip: [
    ['<p class="body">Start just next to x* ≈ 0.636: the staircase spirals <b>out</b>, onto a square.</p>',
     '<p class="body">From next to x* ≈ 0.636 the staircase spirals <b>out</b> onto a square.</p>'],
    ['<p class="body">The square is a <b>2-cycle</b>: f(a) = b and f(b) = a, with</p>',
     '<p class="body">A <b>2-cycle</b>: f(a) = b, f(b) = a, with</p>'],
    ['<p class="body">Worked, p = 0.9: √0.6 ≈ 0.775, so a ≈ 0.125 and b ≈ 0.986. Check: 1 − 0.9 · 0.125² ≈ 0.986.</p>',
     '<p class="body">p = 0.9: a ≈ 0.125, b ≈ 0.986.</p>'],
  ],
  classical: [
    ['<p class="body">Every start except 1/φ ends in the Boolean flip false, true, false, true.</p>',
     '<p class="body">Every start except 1/φ ends in false, true, false, true.</p>'],
    ['<p class="body"><span class="kb">Blue</span> starts below 1/φ: even stages go to 0, false.</p>',
     '<p class="body"><span class="kb">Blue</span>: below 1/φ, even stages → 0.</p>'],
    ['<p class="body"><span class="ko">Orange</span> starts above 1/φ: even stages go to 1, true.</p>',
     '<p class="body"><span class="ko">Orange</span>: above 1/φ, even stages → 1.</p>'],
    ['<p class="body">The chart shows even stages x₀, x₂, x₄, … only. The dashed line is 1/φ ≈ 0.618, the consistent value, now unstable.</p>',
     '<p class="body">Even stages only. Dashed: 1/φ ≈ 0.618, now unstable.</p>'],
  ],
  conj: [
    ['<p class="body">Lean theorem <span class="code">conj</span>: −p·f(x) = (−p·x)² + (−p).</p>',
     '<p class="body">Lean: <span class="code">conj</span>.</p>'],
  ],
  mandel: [
    ['<p class="body">Iterate z ↦ z² + c from z₀ = 0. If the values stay bounded, c is in the set (black).</p>',
     '<p class="body">z ↦ z² + c from z₀ = 0. Bounded: c is in (black).</p>'],
    ['<p class="body">Squares on the picture: <b>vermillion</b> c = −1, <b>orange</b> c = 1.</p>\n', ''],
  ],
  centre: [
    ['<p class="body">At c = −1 the 2-cycle is {0, −1}: that is x = 0, 1, false and true.</p>',
     '<p class="body">At c = −1 the 2-cycle is {0, −1}: false and true.</p>'],
    ['<p class="body">Its multiplier, the slope of two steps:</p>',
     '<p class="body">Multiplier (slope of two steps):</p>'],
    ['<p class="body">Multiplier 0 means <b>superattracting</b>: errors shrink quadratically. It is the most stable kind of cycle, and it marks the centre of the bulb.</p>',
     '<p class="body">Multiplier 0: <b>superattracting</b>, the bulb’s centre.</p>'],
  ],
  teller: [
    ['<p class="body">τ: “τ is true and τ is true.” Its value map is x ↦ x², so z ↦ z² with c = 0.</p>',
     '<p class="body">τ: “τ is true and τ is true.” Map: z ↦ z², c = 0.</p>'],
    ['<p class="body"><span class="kb">Inside</span> |z| &lt; 1: zₙ → 0, false. <span class="ko">Outside</span> |z| &gt; 1: escapes. On |z| = 1 it stays on the circle.</p>',
     '<p class="body"><span class="kb">Inside</span>: → 0, false. <span class="ko">Outside</span>: escapes.</p>'],
    ['<p class="body">So the boundary between the two fates, the Julia set, is exactly the unit circle: the circle of truth values the project began with.</p>',
     '<p class="body">The boundary, the Julia set, is the unit circle.</p>'],
  ],
  identity: [
    ['<p class="body">For p ≤ ¾, B = (px − ½)² + (¾ − p) ≥ 0, so two steps only stop at x*.</p>',
     '<p class="body">p ≤ ¾: B = (px − ½)² + (¾ − p) ≥ 0.</p>'],
    ['<p class="body">And f∘f is increasing on [0, 1], so even stages move monotonically to a limit.</p>',
     '<p class="body">f∘f is increasing: even stages are monotone.</p>'],
  ],
  proved: [
    ['<h2>What is proved, and how it was checked</h2>', '<h2>What is proved, and how it was checked</h2>'],
    ['<tr><td>Lean 4 + Mathlib, no sorry</td><td>conj (the change of variables); two_step (the identity); for every p in [0, 1] and every start in [0, 1]: below_threshold (p ≤ ¾ converges to x*), above_threshold (¾ &lt; p ≤ 1 ends in the 2-cycle), classical_liar_low / high (p = 1 phases)</td></tr>',
     '<tr><td>Lean, single kernel</td><td>conj, two_step, and for all p, x₀ in [0, 1]: below_threshold, above_threshold, classical_liar_low / high</td></tr>'],
    ['<tr><td>On paper</td><td>the p = 1 cycle is superattracting; the truth-teller is z ↦ z² with the unit circle as Julia set</td></tr>',
     '<tr><td>On paper</td><td>superattraction at p = 1; the truth-teller’s circle</td></tr>'],
    ['<tr><td>Computed</td><td>200 starts × 13 values of p, no disagreement with the theorems; next doubling at p ≈ 1.2496 (theory 1.25), outside [0, 1]</td></tr></table>',
     '<tr><td>Computed</td><td>200 starts × 13 values of p agree</td></tr>\n<tr><td>Expert review</td><td>none</td></tr></table>'],
    ['<p class="foot">One file, lean/GodelMonodromy/ProductLiar.lean. Axioms: propext, Classical.choice, Quot.sound. Caveat: statements and proofs were written by the same session; no independent check yet.</p>',
     '<p class="foot">lean/GodelMonodromy/ProductLiar.lean, standard axioms only. Default kernel only; multi-kernel replay not run. Same session wrote statements and proofs.</p>'],
  ],
  prior: [
    ['<p class="eyebrow">The honest caveat, part 1</p>', '<p class="eyebrow">Novelty: known</p>'],
    ['<h2>Not new: this is Grim’s “Emphatic Liar” from 1993</h2>', '<h2>Known result: Grim’s “Emphatic Liar”, 1993</h2>'],
    ['<p class="tlt">This project: the whole p-family as the Mandelbrot set’s real slice</p>',
     '<p class="tlt">This project: the same system, re-derived and checked in Lean</p>'],
    ['<p class="body">Flip y = 1 − x: Grim’s (1 − x)² becomes y ↦ 1 − y², our p = 1 map. He credits Hellerstein for the golden ratio.</p>',
     '<p class="body">y = 1 − x turns Grim’s (1 − x)² into our p = 1 map.</p>'],
    ['<p class="body">Everything about z² + c on the real segment, its bulbs and centres, is standard complex dynamics.</p>',
     '<p class="body">z² + c on the real segment is standard dynamics.</p>'],
    ['<h3>What is left</h3><p class="body">The arrangement: the p-family as M’s real slice, the circle as the truth-teller’s Julia set. Not found in print; search not exhaustive.</p>',
     '<h3>Ours</h3><p class="body">Only the Lean check and this picture. No expert review.</p>'],
    ['<p class="foot">Project rating on its absolute scale: note level, a remark for about ten specialists. Sources: explore/PRIOR-ART-1.md; FINDINGS F136–F138, F169.</p>',
     '<p class="foot">Label: known (Grim 1993, in other words). Sources: explore/PRIOR-ART-1.md; RESULTS.md row 8.</p>'],
  ],
  choice: [
    ['<p class="eyebrow">The honest caveat, part 2</p>', '<p class="eyebrow">The modelling choice</p>'],
  ],
  takeaway: [
    ['<p class="state">Write the liar twice, give it a bias p and a numerical truth value, and revision is z ↦ z² + c on the segment from 0 to −1. The classical liar is the most stable oscillation in its family: the centre of the period-2 bulb.</p>',
     '<p class="state">The doubled liar with a degree of truth is z ↦ z² + c on [−1, 0]. The classical liar is the centre of the period-2 bulb.</p>'],
    ['<div class="tags"><p class="tag">checked in Lean</p><p class="tag">known pieces: Grim 1993</p><p class="tag">rests on “A and A” = x²</p></div>',
     '<div class="tags"><p class="tag">known: Grim 1993</p><p class="tag">Lean, single kernel</p><p class="tag">no expert review</p><p class="tag">rests on “A and A” = x²</p></div>'],
  ],
};
for (const [id, list] of Object.entries(E)) {
  const f = path.join(dir, id + '.html');
  let s = fs.readFileSync(f, 'utf8');
  for (const [a, b] of list) {
    const n = s.split(a).length - 1;
    if (n !== 1) throw new Error(`${id}: ${n} matches for ${a.slice(0, 60)}`);
    s = s.replace(a, () => b);
  }
  fs.writeFileSync(f, s);
}
console.log('edited', Object.keys(E).length, 'slides');
