// Builds out/RecordTopics.dc.html and out/Paper.dc.html + specs by exact unique removals.
const fs = require('fs');
const moved = new Date().toLocaleTimeString('en-GB', { timeZone: 'Europe/Vilnius', hour: '2-digit', minute: '2-digit' });
const NOTE = ' · <b style="color: #1b1c20">notes ▶</b>';
function run(name, forTitle, reps, sections) {
  let s = fs.readFileSync(`live/${name}.dc.html`, 'utf8');
  for (const [a, b] of reps) {
    const n = s.split(a).length - 1;
    if (n !== 1) { console.error(name, 'fragment found', n, 'times:', a.slice(0, 80)); process.exit(1); }
    s = s.replace(a, () => b);
  }
  fs.writeFileSync(`out/${name}.dc.html`, s);
  fs.writeFileSync(`specs/${name}.json`, JSON.stringify({ for: `${name}.dc.html`, forTitle, moved, sections }, null, 1));
  console.log(name, 'ok,', reps.length, 'replacements');
}
// ---------- RecordTopics ----------
const prov = "from the Record's 96 rows (board/gen2/build-record.js), your messages in the orchestrator log and each agent's brief";
const kick = 'companion to the Record frame';
const sub = `Every row of the Record, placed by the words in its full text: your message for what you asked or decided, the agent's brief for an agent task. The two axes together carry only <b>7.1%</b> of the variation in wording, a little more than shuffled text gives. Read the picture as a rough map, not as clean clusters.`;
const cats = [
  'The original question and its tools: plan, core maths, Lean, literature, reviews, ledger.',
  'Looking for something new: goal, strategy, explorations, targets, prior art, research on the field, the Dimitrov lead.',
  'The canvas itself: frames, layout, design rules, scrolling and height, links, merges, the Record.',
  'What is made for other people: slide decks and their voiceover, LinkedIn post drafts, the write-up and paper.',
  'How the agents are run: language, which model, how many agents, handoffs, audits, cost.'];
const catNames = ['Gödel mathematics', 'Hunt for a result', 'Progress board', 'Decks, post, paper', 'Running the team'];
const hover = '· hover a mark in Play for its row';
const axes = [
  `<b>PC1</b>, left to right: from mathematics (words like <i>math, lawvere, core, lean, verdict</i>) to board work (<i>frame, scroll, board, long, canva</i>). This is the clearest split: the board rows sit on the right.`,
  `<b>PC2</b>, bottom to top: from internal notes and frames (<i>frame, math, core, finding, paper</i>) to what is shown to others (<i>voice, natural, kokoro, voiceover, post</i>). It lifts the voiceover and post rows; most rows stay near the middle.`,
  `Gödel mathematics and the hunt for a result share their vocabulary and overlap on the left. Running the team has no words of its own and sits in the middle.`];
const strong = [
  `From its position on these two axes alone, a row's category is guessed right 48% of the time (always guessing the largest category: 26%).`,
  `Letting the computer cluster the rows into five groups (k-means) matches these hand-made categories on 53% of rows.`,
  `96 short texts and 552 words: weak structure is expected. The categories are a reading aid chosen by hand, not something the analysis proved.`];
const method = `Method: TF-IDF word weights (words in at least 3 and at most half of the rows), each row scaled to length 1, principal components computed in Node by eigen-decomposition (board/topics/pca.js). Categories assigned by hand from the full texts (board/topics/categories.js). Orchestrator decisions with no message of yours behind them are placed by their one-line text only.`;
run('RecordTopics', 'RECORD · BY TOPIC · Five topics', [
  [` · ${prov}`, ''],
  [`board/RECORD-TOPICS.md</span></div><!--/stamp-->`, `board/RECORD-TOPICS.md</span>${NOTE}</div><!--/stamp-->`],
  [`RECORD · BY TOPIC · ${kick}</span>`, 'RECORD · BY TOPIC</span>'],
  [`\n<p style="margin: 0; font-size: 15px; line-height: 22px; color: #3a3c42; max-width: 980px">${sub}</p>`, ''],
  ...cats.map(c => [`\n<span style="font-size: 13px; line-height: 18px; color: #3a3c42">${c}</span>`, '']),
  [`\n<span>${hover}</span>`, ''],
  [`<div style="display: flex; flex-direction: column; gap: 8px"><span style="font-size: 12px; font-weight: 600; letter-spacing: 0.06em; color: #575a63">WHAT THE AXES MEAN</span>
<p style="margin: 0; font-size: 14px; line-height: 20px">${axes[0]}</p>
<p style="margin: 0; font-size: 14px; line-height: 20px">${axes[1]}</p>
<p style="margin: 0; font-size: 14px; line-height: 20px; color: #3a3c42">${axes[2]}</p></div>
`, ''],
  [`\n<ul style="margin: 0; padding-left: 18px; font-size: 14px; line-height: 20px">
<li>${strong[0]}</li>
<li>${strong[1]}</li>
<li>${strong[2]}</li></ul>`, ''],
  [`<p style="margin: 0; font-size: 12px; line-height: 18px; color: #575a63">${method}</p>\n`, ''],
], [
  { h: 'What it says', items: [sub, axes[2]] },
  { h: 'How to read it', items: [...cats.map((c, i) => `<b>${catNames[i]}</b>: ${c}`), hover, 'WHAT THE AXES MEAN', axes[0], axes[1]] },
  { h: 'Sources and method', items: [prov, method] },
  { h: 'Caveats', items: strong },
  { h: 'Links', items: [kick] },
]);
// ---------- Paper (banner only) ----------
const todo = 'red <span style="color:#b3261e;font-weight:700">[TODO]</span> marks gaps and items that need the author';
const dag = '<span style="color:#b3261e">†</span> marks a reference the project has not read';
run('Paper', 'Paper · Spike lengths in Dimitrov’s proof (working draft)', [
  ['WORKING DRAFT · not submitted, not posted · generated', 'WORKING DRAFT · generated'],
  [`18:54 Vilnius time · ${todo} · ${dag}</div>`, `18:54 Vilnius time${NOTE}</div>`],
], [
  { h: 'How to read it', items: [todo, dag] },
  { h: 'Caveats', items: ['not submitted, not posted'] },
]);
