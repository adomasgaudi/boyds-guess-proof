// Checks the built deck. Usage: node check.js <clipsDir> <conversationLogText>
// Prints one line per test and ALL PASS / FAIL.
const fs = require('fs'), path = require('path');
const [clips, logTxt] = process.argv.slice(2);
const here = __dirname, deck = JSON.parse(fs.readFileSync(path.join(here, 'project/deck.json'), 'utf8'));
const Q = JSON.parse(fs.readFileSync(path.join(here, 'quotes.json'), 'utf8'));
const assets = fs.existsSync(path.join(here, 'assets.json')) ? JSON.parse(fs.readFileSync(path.join(here, 'assets.json'), 'utf8')) : {};
const log = logTxt ? fs.readFileSync(logTxt, 'utf8') : '';
const unesc = s => s.replace(/&lt;/g, '<').replace(/&gt;/g, '>').replace(/&quot;/g, '"').replace(/&amp;/g, '&');
const NUM = /\b(\d+|zero|one|two|three|four|five|six|seven|eight|nine|ten|eleven|twelve|thirteen|fourteen|fifteen|sixteen|seventeen|eighteen|nineteen|twenty|thirty|forty|fifty|sixty|seventy|eighty|ninety|hundreds?|thousands?|millions?|billions?|first|second|third|fourth|fifth|sixth|seventh|eighth|ninth|tenth|once|twice|thrice|half|double|triple|dozens?|single|both|century|centuries|decades?)\b|\d/i;
const META = /\b(like a|as if|imagine|price|pays?|escape[sd]?|caught|recipe|ladder|gap|outrun|defeats?|wall|door|trap|mirror|map of|journey|battle|weapon|key to|bridge|picture this|think of)\b/i;
let fails = 0; const say = (ok, msg) => { if (!ok) fails++; console.log((ok ? 'PASS ' : 'FAIL ') + msg); };
// quotes: source map vs log, and slides vs source map
for (const [n, q] of Object.entries(Q)) if (log) say(log.includes(q), `quote ${n} occurs verbatim in the conversation log`);
let quoted = new Set();
for (const id of deck.order) {
  const h = fs.readFileSync(path.join(here, 'project/slides', id + '.html'), 'utf8');
  for (const m of h.matchAll(/<blockquote class="you" data-q="(\d+)"[^>]*><span class="who">[^<]*<\/span>([\s\S]*?)<\/blockquote>/g)) {
    quoted.add(m[1]); say(unesc(m[2]) === Q[m[1]], `${id}: quote ${m[1]} equals the source character for character`); }
  const a = assets[id];
  const tile = h.match(/<img class="vo"[^>]*>/);
  say(!!tile && !!a && tile[0].includes(`/_blob/${a.mp4}`) && tile[0].includes(`/_blob/${a.png}`), `${id}: narration tile with this deck's clip`);
  say(!!tile && /data-video-sound="on"/.test(tile[0]) && /data-video-loop="off"/.test(tile[0]) && !/data-video-start/.test(tile[0]), `${id}: autoplay attributes`);
  const tts = fs.readFileSync(path.join(clips, id + '.tts.txt'), 'utf8');
  const aside = (h.match(/<aside>([\s\S]*?)<\/aside>/) || [])[1] || '';
  say(unesc(aside).trim() === tts.trim(), `${id}: speaker notes = narration`);
  const nm = tts.match(NUM); say(!nm, `${id}: narration speaks no number${nm ? ' (found "' + nm[0] + '")' : ''}`);
  const vis = h.replace(/<aside>[\s\S]*?<\/aside>/, '').replace(/<blockquote[\s\S]*?<\/blockquote>/g, '').replace(/<p class="(foot|meta)">[\s\S]*?<\/p>/g, '')
    .replace(/aria-label="[^"]*"/g, '').replace(/alt="[^"]*"/g, '').replace(/<text[^>]*>[^<]{1,2}<\/text>/g, '').replace(/<[^>]+>/g, ' ');
  const words = unesc(vis).split(/\s+/).filter(w => /[\p{L}\d]/u.test(w)).length;
  const lim = id === 'sources' ? 90 : 60;
  say(words <= lim, `${id}: ${words} visible words (limit ${lim}; excludes the user quote, footer source links, and one- or two-character table cells in diagrams)`);
  const mm = (tts + ' ' + vis).match(META); say(!mm, `${id}: no metaphor words${mm ? ' (found "' + mm[0] + '")' : ''}`);
  if (fs.existsSync(path.join(clips, id + '.mp4'))) say(fs.statSync(path.join(clips, id + '.mp4')).size > 100000, `${id}: clip mp4 exists`);
  else say(false, `${id}: clip mp4 exists`);
}
say(quoted.size === 13 || [...Object.keys(Q)].filter(k => !quoted.has(k)).every(k => Q[k] === 'elaborate'), `quotes shown: ${[...quoted].sort((a, b) => a - b).join(',')} (missing only repeated "elaborate" turns)`);
say(deck.order[deck.order.length - 1] === 'question', 'deck ends on the open question');
console.log(fails ? `FAIL (${fails})` : 'ALL PASS');
