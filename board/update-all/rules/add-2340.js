// Adds the user's rules given after the 21:52 Rules refresh (ORCHESTRATION-RULES.md 22:35 and 23:15; memory explanation-and-narration-style 23:16; video correction ~22:30). Run once.
const fs = require('fs');
const R = require('./rules-data.js'), HOW = require('./how.js');
const f = p => { const x = R.find(x => x.r.startsWith(p)); if (!x) throw new Error('missing ' + p); return x; };
Object.assign(f('One clean widget per reply'), { q: f('One clean widget per reply').q + ' · too much text and no obvious widget to click', w: '19:05, 19:09, 19:57, 22:35', said: 5, why: 'Reminded again at 22:35 about a sub-orchestrator\'s report ("too much text and no obvious widget to click"); rule added to ORCHESTRATION-RULES.md.', src: 'silence-means-unread; ORCHESTRATION-RULES.md (22:35); log 19:05, 19:09, 19:57' });
R.push(
 { t: 'TOP', r: 'One agent per task; 5 is a ceiling, not a target', q: "your orchestrators should only be delegating and they shouldn't always start 5 agents just because they can. 5 is the limit. 1 agent per task", w: '23:15', said: 1, s: 'NEW', why: 'Added to ORCHESTRATION-RULES.md at 23:15; not yet tested.', src: 'ORCHESTRATION-RULES.md (23:15)' },
 { t: 'DECKS · POST · PAPER', r: 'Explain at 12th-grade level, technical, with history and etymology; no metaphors or analogies', q: 'more 12th grader level but not childish, technical and use historical and etymological exlanations intuitive not metaphors or analogies', w: '23:16', said: 1, s: 'NEW', why: 'In the brief of the many-valued-truth deck, running; not yet seen by you.', src: 'explanation-and-narration-style (23:16)' },
 { t: 'DECKS · POST · PAPER', r: 'Narration easy on the ear: even pace, no numbers or formulas spoken', q: "make sure it easy on the ears and pace the cadnece and no numbers - i can't do math without looking", w: '23:16', said: 1, s: 'NEW', why: 'In the brief of the many-valued-truth deck, running; not yet heard by you.', src: 'explanation-and-narration-style (23:16)' },
 { t: 'DECKS · POST · PAPER', r: 'Videos state only the mathematics: nothing about me, Claude, agents or tokens', q: 'remove the info about me and claude from it and tokens, should just state the math', w: '22:30', said: 1, s: 'OK', why: 'Both explainer videos re-made math-only (video/chalk/CHECK.md, video/spacetime/CHECK.md test 6).', src: 'video/chalk/CHECK.md; video/spacetime/CHECK.md' },
);
HOW['One agent per task'] = ['ORCH', 'Start exactly one agent for each task that is given and ready. Never start agents just to fill the five slots. Orchestrators read only what they need to brief, then delegate.'];
HOW['Explain at 12th-grade level'] = ['DECK', 'Explain directly, technically, at 12th-grade level: who found it, when, and where the word comes from. No metaphors, no analogies, not childish.'];
HOW['Narration easy on the ear'] = ['DECK', 'Spoken text: short sentences, even pace, no numbers or formulas (they go on the slide or screen).'];
HOW['Videos state only the mathematics'] = ['DECK', 'In videos, captions and voiced posts: only the mathematics. Nothing about the user, Claude, AI agents, how the work was done, tokens or cost.'];
fs.writeFileSync(__dirname + '/rules-data.js', 'module.exports = ' + JSON.stringify(R, null, 1) + ';\n');
fs.writeFileSync(__dirname + '/how.js', 'module.exports = ' + JSON.stringify(HOW, null, 1) + ';\n');
console.log(R.length, 'rules');
