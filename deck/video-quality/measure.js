// Objective measures for the explainer-quality rubric.
// Usage: node measure.js <subsDir>   (subsDir holds <id>.en.json3 + <id>.info.json from yt-dlp)
// Writes measured.json next to this file. Our own decks are read from the repo (list in OURS below).
// With no subsDir, the YouTube rows already in measured.json are kept and only our own rows are re-measured.
const fs = require('fs'), path = require('path'), cp = require('child_process');
const ROOT = path.resolve(__dirname, '..', '..');
const subsDir = process.argv[2];

const YT = {
  ver: ['HeQX2HjkcNo', 'cUzklzVXJwo', '094y1Z2wpJg'],
  vs: ['s86-Z-CbaHA', 'SrU9YDoXE88', 'ffUnNaQTfZE'],
  np: ['O4ndIDcDSGc', 'FFftmWSzgmk', 'd6c6uIyieoo'],
  pbs: ['UKxQTvqcpSg', 'tJevBNQsKtU', 'PHiyQID7SBs'],
  mp: ['gxJ4M7tyLRE', 'DxQK1WDYI_k', 'Rh0pYtQG5wI'],
  '3b': ['sD0NjbwqlYw', 'spUNpyF58BY', 'd-o3eB9sfls'],
  rb: ['b7OIbMCIfs4', 'CbYFanAGsSM', 'f0GdyeOOotc', 'Sj_GSBaUE1o'],
  sc: ['wrwgIjBUYVc', 'pYeRS5a3HbE', '3NnZzRb7L58', 'twPaOtfpneo'],
};
// dur: seconds (number), or {clips: dir} to sum mp4 clip lengths, or {mp4: file}; est = duration not measured
const OURS = [
  { id: 'boyd', title: 'Boyd’s guess: the progress', short: 'Boyd deck', kind: 'deck', narr: 'deck/NARRATION-BOYD.md', dur: { clips: 'deck/boyd/clips' }, slides: 'deck/boyd/project/slides', url: 'https://claude.ai/artifact/YDbPTWD1assoJs1PF3JVaJ' },
  { id: 'dubinin', title: 'Dubinin’s hedgehog bound (remade)', short: 'Dubinin deck', kind: 'deck', narr: 'deck/NARRATION-DUBININ.md', dur: 17.2 * 60, slides: 'deck/dubinin/project/slides', url: 'https://claude.ai/artifact/W5MUpUHNy3so2G4GiMPWLx' },
  { id: 'doubled', title: 'The doubled constant: progress and reach', short: 'Doubled deck', kind: 'deck', narr: 'deck/NARRATION-DOUBLED-IMPACT.md', dur: null, speed: 0.95, slides: 'deck/doubled-impact/project/slides', url: 'https://claude.ai/artifact/WpZFGgTfrnYaDWRr6mxiPd' },
  { id: 'revision', title: 'Revision theory', short: 'Revision deck', kind: 'deck', narr: 'deck/NARRATION-REVISION-THEORY.md', dur: { clips: 'deck/revision-theory/clips' }, slides: 'deck/revision-theory/project/slides', url: 'https://claude.ai/artifact/9sfieAFaG5we2diS2jNLzF' },
  { id: 'path', title: 'The Gödel path', short: 'Path deck', kind: 'deck', narr: 'deck/NARRATION-GODEL-PATH.md', dur: null, slides: 'deck/godel-path/project/slides', url: 'https://claude.ai/artifact/JE1XEtRWtXkbYExtELtPTU' },
  { id: 'liar', title: 'Mandelbrot and the liar', short: 'Liar deck', kind: 'deck', narr: 'deck/NARRATION-MANDELBROT-LIAR.md', dur: { clips: 'deck/mandelbrot-liar/clips' }, slides: 'deck/mandelbrot-liar/project/slides', url: 'https://claude.ai/artifact/4HGVJrApRp8up4vDSGpw6K' },
  { id: 'theoremj', title: 'Theorem J', short: 'Theorem J deck', kind: 'deck', narr: 'deck/NARRATION-THEOREM-J.md', dur: null, slides: null, url: 'https://claude.ai/artifact/BQSUc6fDTo1PM2AeeGtqaU' },
  { id: 'results', title: 'Truth on a circle: the results', short: 'Results deck', kind: 'deck', narr: 'deck/NARRATION-RESULTS.md', dur: { clips: 'deck/results-deck/clips' }, slides: 'deck/results-deck/project/slides', url: 'https://claude.ai/artifact/KhLuZir7p8e9FVxVk8Kj6j' },
  { id: 'plan', title: 'Gödel × Monodromy: the plan', short: 'Plan deck', kind: 'deck', narr: 'deck/NARRATION.md', dur: { clips: 'deck/plan/clips' }, slides: 'deck/plan/project/slides', url: 'https://claude.ai/artifact/MFEsuC9LidXtp5AJcVe9pH' },
  { id: 'manyvalued', title: 'Many-valued truth', short: 'Many-valued deck', kind: 'deck', narr: 'deck/NARRATION-MANY-VALUED.md', dur: { clips: 'deck/many-valued/clips' }, slides: 'deck/many-valued/project/slides' },
  { id: 'boundary', title: 'Gödel’s boundary', short: 'Boundary deck', kind: 'deck', narr: 'deck/NARRATION-GODEL-BOUNDARY.md', dur: null, slides: 'deck/godel-boundary/project/slides' },
  { id: 'lehmer', title: 'Lehmer’s question (video, v2)', short: 'Lehmer video', kind: 'video', narr: 'video/lehmer/narration.json', dur: { mp4: 'video/lehmer/lehmer.mp4' } },
  { id: 'lehmer1', title: 'Lehmer’s question (video, v1)', short: 'Lehmer v1', kind: 'video', narr: 'video/lehmer/narration-v1.json', dur: { mp4: 'video/lehmer/lehmer-v1.mp4' } },
  { id: 'chalk', title: 'Dimitrov on brown paper (video)', short: 'Chalk video', kind: 'video', narr: 'video/chalk/narration.json', dur: { mp4: 'video/chalk/chalk-dimitrov.mp4' } },
  { id: 'lehmer3', title: 'Lehmer’s question (video, v3)', short: 'Lehmer v3', kind: 'video', narr: 'video/lehmer3/narration.json', dur: { mp4: 'video/lehmer3/lehmer-v3.mp4' } },
  { id: 'lehmer8', title: 'Lehmer’s question (video, v8: after five review rounds)', short: 'Lehmer v8', kind: 'video', narr: 'video/lehmer8/narration.json', dur: { mp4: 'video/lehmer8/lehmer-v8.mp4' } },
  { id: 'lehmer10', title: 'Lehmer’s question (video, v10: scenes 9–11 cut)', short: 'Lehmer v10', kind: 'video', narr: 'video/lehmer10/narration.json', dur: { mp4: 'video/lehmer10/lehmer-v10.mp4' }, url: 'https://claude.ai/artifact/NWgYBunz1J1PHQBQPccDua#mahler3' },
  { id: 'spacetime', title: 'The hedgehog, Space Time manner (video)', short: 'Spacetime video', kind: 'video', narr: 'video/spacetime/narration.json', dur: { mp4: 'video/spacetime/spacetime-hedgehog.mp4' } },
];

// ---------- text statistics ----------
const words = t => t.match(/[A-Za-z0-9]+(?:['’][A-Za-z]+)?/g) || [];
function syll(w) {
  w = w.toLowerCase().replace(/[^a-z]/g, ''); if (!w) return 1; if (w.length <= 3) return 1;
  w = w.replace(/(?:[^laeiouy]es|ed|[^laeiouy]e)$/, '').replace(/^y/, '');
  const m = w.match(/[aeiouy]{1,2}/g); return m ? m.length : 1;
}
const count = (t, re) => (t.match(re) || []).length;
const SLOP = {
  'not X but Y': [/\bnot (?:just|only|merely|simply)\b/gi, /\bnot [^.?!,;]{1,40}, but\b/gi, /\b(?:isn['’]t|aren['’]t|wasn['’]t|is not|are not) [^.?!]{1,50}[.;,] (?:it['’]s|it is|they are|they['’]re|that is|that['’]s)\b/gi, /\bno longer just\b/gi],
  'colon reveal': [/: [^.?!:]{1,45}[.!](?=\s|$)/g],
  'announcer': [/\b(?:here is|here['’]s) (?:the|a|what|where|why|how)\b/gi, /\bthis is where\b/gi, /\bthe (?:key|catch|twist|trick|point|punchline|upshot) (?:is|here)\b/gi, /\blet that sink in\b/gi, /\bthat is the (?:whole|entire) (?:point|idea|story)\b/gi, /\bin short\b/gi, /\bput simply\b/gi, /\bsimply put\b/gi],
  'fragment beat': null, // sentences of 1–3 words ending in a full stop, counted below
  'And that / And this opener': [/(?:^|[.?!]\s+)(?:And|So) (?:that|this|here)\b/g],
  'stock word': [/\b(?:crucial|crucially|profound|profoundly|elegant|elegantly|remarkable|remarkably|landscape|tapestry|journey|delve|testament|quietly|pivotal|intricate|underscore[sd]?|seamless|robust|striking|strikingly|deeply|at its core|at the heart of|rich|powerful|beautifully|precisely this)\b/gi],
  'triad': [/\b[\w’'-]+, [\w’'-]+(?: [\w’'-]+)?,? (?:and|or) [\w’'-]+\b/g],
};
function measure(text, durS, firstQTime) {
  const W = words(text), n = W.length, min = durS / 60, lower = ' ' + text.toLowerCase().replace(/[’]/g, "'") + ' ';
  const per100 = c => +(c / n * 100).toFixed(3);
  const m = { dur_min: +(durS / 60).toFixed(2), wpm: +(n / min).toFixed(1) };
  m.you_rate = per100(count(lower, /\b(?:you|your|you're|you've|you'll|you'd|yourself|yours)\b/g));
  m.i_rate = per100(count(lower, /\b(?:i|i'm|i've|i'll|i'd|me|my|we|we're|we've|we'll|us|our|let's)\b/g));
  m.turn_rate = per100(count(lower, /\b(?:but|however|yet|except|although|though|actually|instead|turns out|turned out)\b/g));
  m.cause_rate = per100(count(lower, /\b(?:because|so|therefore|which means|that's why|that is why|since|hence|thus)\b/g));
  m.imagine_rate = per100(count(lower, /\b(?:imagine|picture|suppose|think of|let's say|as if|like|pretend|what if)\b/g));
  m.contr_rate = per100(count(lower, /\b(?:\w+n't|\w+'(?:re|ve|ll|d|m)|(?:it|that|there|what|let|he|she|here|who|where|how)'s)\b/g));
  m.spoken_rate = per100(count(lower, /\b(?:well|okay|ok|you know|i mean|kind of|sort of|basically|really|pretty|just|of course|oh|hey|wow|anyway|in fact|by the way|maybe|probably|i guess|i think|seems)\b/g));
  m.long_pct = +(W.filter(w => syll(w) >= 3).length / n * 100).toFixed(2);
  m.year_rate = +((count(text, /\b(?:1[0-9]{3}|20[0-2][0-9])\b/g) + count(lower, /\b(?:seventeen|eighteen|nineteen) (?:hundred|oh|ten|eleven|twelve|thirteen|fourteen|fifteen|sixteen|seventeen|eighteen|nineteen|twenty|thirty|forty|fifty|sixty|seventy|eighty|ninety)\b/g)) / min * 10).toFixed(2);
  const punct = count(text, /[.?!](?=\s|$)/g);
  const out = { m, n, punctuated: punct >= n / 34 };
  if (out.punctuated) {
    const S = text.replace(/\b(?:Dr|Mr|Mrs|Ms|Prof|St|vs|etc|e\.g|i\.e)\./g, x => x.slice(0, -1)).split(/(?<=[.?!])["”']?\s+/).map(s => s.trim()).filter(s => words(s).length);
    const L = S.map(s => words(s).length), mean = L.reduce((a, b) => a + b, 0) / L.length;
    const sd = Math.sqrt(L.reduce((a, b) => a + (b - mean) ** 2, 0) / L.length);
    m.sent_mean = +mean.toFixed(2); m.sent_cv = +(sd / mean).toFixed(3);
    m.short_pct = +(L.filter(x => x <= 5).length / L.length * 100).toFixed(1);
    m.conj_open = +(S.filter(x => /^(?:And|But|So|Now|Well|Or|Because|Then|Okay|OK)\b/.test(x)).length / S.length * 100).toFixed(1);
    const q = S.filter(s => /\?["”']?$/.test(s)).length;
    m.q_per_min = +(q / min).toFixed(3);
    const sy = W.reduce((a, w) => a + syll(w), 0);
    m.fk_grade = +(0.39 * mean + 11.8 * sy / n - 15.59).toFixed(2);
    if (firstQTime != null) m.t_first_q = +firstQTime.toFixed(1);
    else { const i = text.indexOf('?'); if (i >= 0) m.t_first_q = +(words(text.slice(0, i)).length / n * durS).toFixed(1); }
    const slop = {}; let tot = 0;
    for (const k in SLOP) {
      let c = 0;
      if (SLOP[k]) for (const re of SLOP[k]) c += count(text, re);
      else c = S.filter(s => words(s).length <= 3 && /\.$/.test(s)).length;
      slop[k] = c; tot += c;
    }
    m.slop_rate = +(tot / S.length * 100).toFixed(1);
    out.slop = slop; out.sentences = S.length; out.questions = q;
    out.longest = S.slice().sort((a, b) => words(b).length - words(a).length)[0].slice(0, 400);
  }
  return out;
}

// ---------- YouTube ----------
function ytText(id) {
  const j = JSON.parse(fs.readFileSync(path.join(subsDir, id + '.en.json3'), 'utf8'));
  const ev = j.events.filter(e => e.segs).map(e => ({ t: e.tStartMs / 1000, d: (e.dDurationMs || 0) / 1000, s: e.segs.map(x => x.utf8).join('') }))
    .map(e => ({ ...e, s: e.s.replace(/\[[^\]]*\]/g, ' ').replace(/\([^)]*(?:music|applause|laugh)[^)]*\)/gi, ' ').replace(/[♪>]+/g, ' ').replace(/^\s*-\s+/, '').replace(/\s+/g, ' ').trim() })).filter(e => e.s);
  return ev;
}
function fmtT(s) { s = Math.round(s); return Math.floor(s / 60) + ':' + String(s % 60).padStart(2, '0'); }
const result = [];
const SC = JSON.parse(fs.readFileSync(path.join(__dirname, 'scene-change.json'), 'utf8'));
if (subsDir) for (const g in YT) for (const id of YT[g]) {
  if (!fs.existsSync(path.join(subsDir, id + '.en.json3'))) { console.error('missing', id); continue; }
  const info = JSON.parse(fs.readFileSync(path.join(subsDir, id + '.info.json'), 'utf8'));
  const ev = ytText(id), text = ev.map(e => e.s).join(' ').replace(/\s+/g, ' ');
  const end = Math.min(info.duration, ev[ev.length - 1].t + (ev[ev.length - 1].d || 3));
  const fq = ev.find(e => e.s.includes('?'));
  const r = measure(text, end, fq ? fq.t + (fq.d || 2) : null);
  const manual = Object.keys(info.subtitles || {}).some(k => k.startsWith('en'));
  const heat = info.heatmap || [];
  let peak = null; if (heat.length) { const h = heat.filter(x => x.start_time > 30).sort((a, b) => b.value - a.value)[0]; if (h) peak = fmtT(h.start_time); }
  result.push({ id, group: g, title: info.title.replace(/ - Numberphile$/, ''), url: 'https://www.youtube.com/watch?v=' + id, duration_s: info.duration, views: info.view_count, upload: info.upload_date,
    source: (manual ? 'creator captions' : 'auto captions') + (r.punctuated ? '' : ', unpunctuated: no sentence measures'), chapters: (info.chapters || []).map(c => fmtT(c.start_time) + ' ' + c.title), replay_peak: peak,
    words: r.n, sentences: r.sentences, slop: r.slop, m: r.m });
  fs.mkdirSync(path.join(subsDir, 'txt'), { recursive: true });
  fs.writeFileSync(path.join(subsDir, 'txt', id + '.txt'), ev.map(e => '[' + fmtT(e.t) + '] ' + e.s).join('\n'));
}

// ---------- ours ----------
function ffdur(f) { try { return parseFloat(cp.execFileSync('ffprobe', ['-v', 'error', '-show_entries', 'format=duration', '-of', 'csv=p=0', f]).toString()); } catch (e) { return 0; } }
function narrText(o) {
  const raw = fs.readFileSync(path.join(ROOT, o.narr), 'utf8'); let parts = [], cues = 0;
  if (o.narr.endsWith('.json')) {
    const j = JSON.parse(raw); for (const sc of j.scenes) for (const l of sc.lines) { parts.push(l.say.replace(/\[([^\]]+)\]\(\/[^)]*\/\)/g, '$1')); cues++; }
    return { text: parts.join(' '), cues, slides: j.scenes.length };
  }
  const secs = raw.split(/^## /m).slice(1).filter(s => /^\d+\s*[·.]/.test(s));
  for (const s of secs) { let body = s.split('\n').slice(1).join(' '); cues += Math.max(1, count(body, /\{\d+\}/g)); parts.push(body.replace(/\{\d+\}/g, ' ').replace(/\[([^\]]+)\]\(\/[^)]*\/\)/g, '$1').replace(/[*_`>#]/g, ' ')); }
  return { text: parts.join(' ').replace(/\s+/g, ' ').trim(), cues, slides: secs.length };
}
function screenWords(dir) {
  if (!dir || !fs.existsSync(path.join(ROOT, dir))) return null;
  const fsx = fs.readdirSync(path.join(ROOT, dir)).filter(f => f.endsWith('.html')); if (!fsx.length) return null; let tot = 0;
  for (const f of fsx) { const h = fs.readFileSync(path.join(ROOT, dir, f), 'utf8').replace(/<(style|script|audio|video|aside)[\s\S]*?<\/\1>/gi, ' ').replace(/<!--[\s\S]*?-->/g, ' ').replace(/<[^>]+>/g, ' ').replace(/&[a-z#0-9]+;/gi, ' '); tot += words(h).filter(w => /[A-Za-z]/.test(w)).length; }
  return +(tot / fsx.length).toFixed(1);
}
const oursRaw = [];
for (const o of OURS) {
  if (!fs.existsSync(path.join(ROOT, o.narr))) { console.error('missing', o.narr); continue; }
  const nt = narrText(o); let dur = null, est = false;
  if (typeof o.dur === 'number') dur = o.dur;
  else if (o.dur && o.dur.mp4) dur = ffdur(path.join(ROOT, o.dur.mp4));
  else if (o.dur && o.dur.clips && fs.existsSync(path.join(ROOT, o.dur.clips))) { dur = fs.readdirSync(path.join(ROOT, o.dur.clips)).filter(f => f.endsWith('.mp4')).reduce((a, f) => a + ffdur(path.join(ROOT, o.dur.clips, f)), 0) || null; }
  oursRaw.push({ o, nt, dur, est });
}
// decks with no local clips: estimate from the median pace of the measured decks
const known = oursRaw.filter(x => x.dur && x.o.kind === 'deck').map(x => words(x.nt.text).length / (x.dur / 60)).sort((a, b) => a - b);
const medPace = known[Math.floor(known.length / 2)];
for (const x of oursRaw) {
  if (!x.dur) { x.dur = words(x.nt.text).length / medPace * 60; x.est = true; }
  const r = measure(x.nt.text, x.dur, null);
  if (x.est) delete r.m.wpm;
  r.m.sec_visual = +(x.dur / x.nt.cues).toFixed(1);
  const sw = screenWords(x.o.slides); if (sw != null) r.m.screen_words = sw;
  result.push({ id: x.o.id, group: 'ours', title: x.o.title, short: x.o.short, url: x.o.url || '', duration_s: Math.round(x.dur), source: 'narration file' + (x.est ? ', length estimated from the median pace of our other decks' : '') + '; Kokoro synthetic voice', kind: x.o.kind, slides: x.nt.slides, cues: x.nt.cues, words: r.n, sentences: r.sentences, slop: r.slop, longest: r.longest, m: r.m });
}
for (const r of result) if (SC[r.id]) r.m.scene_change = SC[r.id].share;
if (!subsDir) { const old = JSON.parse(fs.readFileSync(path.join(__dirname, 'measured.json'), 'utf8')).filter(r => r.group !== 'ours'); result.unshift(...old); }
fs.writeFileSync(path.join(__dirname, 'measured.json'), JSON.stringify(result, null, 1));
const cols = ['wpm', 'sent_mean', 'sent_cv', 'short_pct', 'q_per_min', 't_first_q', 'you_rate', 'i_rate', 'turn_rate', 'cause_rate', 'imagine_rate', 'fk_grade', 'long_pct', 'year_rate', 'slop_rate', 'contr_rate', 'spoken_rate', 'conj_open', 'scene_change', 'sec_visual', 'screen_words'];
console.log(['id'.padEnd(12), 'grp', ...cols.map(c => c.slice(0, 7).padStart(8))].join(' '));
for (const r of result) console.log([r.id.slice(0, 12).padEnd(12), r.group.padEnd(4), ...cols.map(c => (r.m[c] == null ? '–' : String(r.m[c])).padStart(8))].join(' '));
