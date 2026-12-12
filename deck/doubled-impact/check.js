// Checks the doubled-constant deck. Usage: node check.js <clipsDir>
const fs = require('fs'), path = require('path');
const [clips] = process.argv.slice(2);
const here = __dirname, deck = JSON.parse(fs.readFileSync(path.join(here, 'project/deck.json'), 'utf8'));
const assets = fs.existsSync(path.join(here, 'assets.json')) ? JSON.parse(fs.readFileSync(path.join(here, 'assets.json'), 'utf8')) : {};
const unesc = s => s.replace(/&lt;/g, '<').replace(/&gt;/g, '>').replace(/&quot;/g, '"').replace(/&amp;/g, '&');
const NUM = /\b(\d+|zero|one|two|three|four|five|six|seven|eight|nine|ten|eleven|twelve|twenty|thirty|forty|fifty|sixty|hundreds?|thousands?|millions?|first|second|third|fourth|fifth|once|twice|half|double|triple|dozens?|single|both|century|centuries|decades?|seventh|eighth|ninth)\b|\d/i;
const META = /\b(like a|as if|imagine|price|pays?|escape[sd]?|caught|recipe|ladder|gap|outrun|defeats?|wall|door|trap|mirror|map of|journey|battle|weapon|key to|bridge|picture this|think of|floor|chain|travel)\b/i;
let fails = 0; const say = (ok, msg) => { if (!ok) fails++; console.log((ok ? 'PASS ' : 'FAIL ') + msg); };
for (const id of deck.order) {
  const h = fs.readFileSync(path.join(here, 'project/slides', id + '.html'), 'utf8');
  const a = assets[id], tile = h.match(/<img class="vo"[^>]*>/);
  say(!!tile && !!a && tile[0].includes(`/_blob/${a.mp4}`) && tile[0].includes(`/_blob/${a.png}`), `${id}: narration tile with this slide's clip`);
  say(!!tile && /data-video-sound="on"/.test(tile[0]) && /data-video-loop="off"/.test(tile[0]) && !/data-video-start/.test(tile[0]), `${id}: autoplay attributes`);
  const notes = fs.readFileSync(path.join(clips, id + '.notes.txt'), 'utf8');
  const tts = fs.readFileSync(path.join(clips, id + '.tts.txt'), 'utf8');
  const aside = (h.match(/<aside>([\s\S]*?)<\/aside>/) || [])[1] || '';
  say(unesc(aside).trim() === unesc(notes).trim(), `${id}: speaker notes = narration`);
  const nm = tts.match(NUM); say(!nm, `${id}: narration speaks no number${nm ? ' (found "' + nm[0] + '")' : ''}`);
  const vis = h.replace(/<aside>[\s\S]*?<\/aside>/, '').replace(/<p class="(src|footer|uc-mark)"[\s\S]*?<\/p>/g, '')
    .replace(/aria-label="[^"]*"/g, '').replace(/alt="[^"]*"/g, '').replace(/<[^>]+>/g, ' ');
  const words = unesc(vis).split(/\s+/).filter(w => /[\p{L}\d]/u.test(w)).length;
  say(words <= 60, `${id}: ${words} visible words (limit 60; source line and footer excluded)`);
  const mm = (tts + ' ' + vis).match(META); say(!mm, `${id}: no metaphor words${mm ? ' (found "' + mm[0] + '")' : ''}`);
  const mp4 = path.join(clips, id + '.mp4'); say(fs.existsSync(mp4) && fs.statSync(mp4).size > 100000, `${id}: clip mp4 exists`);
}
say(!fs.readFileSync(path.join(here, 'project/slides/cover.html'), 'utf8').includes('uc-mark'), 'construction mark removed');
console.log(fails ? `FAIL (${fails})` : 'ALL PASS');
