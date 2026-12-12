try { require(require('path').join(__dirname, '../board/ds/hook.js')); } catch (e) { console.warn('design-system hook not loaded: ' + e.message); } // LiMA + Marks & Channels pass on every .dc.html written (board/DESIGN-SYSTEM-MAP.md)
// paper/build-html.js -- typesets paper/main.tex (+ refs.bib) as HTML, so the draft can be read without a LaTeX install.
// main.tex stays the source of truth: edit it, then rerun this script. Outputs:
//   paper/paper.html     standalone page (open in any browser)
//   paper/Paper.dc.html  the same body as a frame for the project's design-canvas board
// Maths is rendered at build time to inline SVG by MathJax (no fonts, scripts or network needed to view).
// It handles only the LaTeX subset main.tex uses; unknown commands are reported, not silently dropped.
// Usage:  node paper/build-html.js [path/to/node_modules containing mathjax-full@3]
//         env PAPER_SPLIT=sec:a,sec:b and PAPER_HEIGHTS=h1,h2,h3 cut the board frame into stacked parts (see below)
//         (install once with:  npm i mathjax-full@3.2.2  in any folder)
const fs = require('fs'), path = require('path');
const D = __dirname;
const NM = process.argv[2] || process.env.MATHJAX_NODE_MODULES || '';
const req = m => require(NM ? path.join(NM, m) : m);
const { mathjax } = req('mathjax-full/js/mathjax.js');
const { TeX } = req('mathjax-full/js/input/tex.js');
req('mathjax-full/js/input/tex/AllPackages.js');
const { SVG } = req('mathjax-full/js/output/svg.js');
const { liteAdaptor } = req('mathjax-full/js/adaptors/liteAdaptor.js');
const { RegisterHTMLHandler } = req('mathjax-full/js/handlers/html.js');

const adaptor = liteAdaptor(); RegisterHTMLHandler(adaptor);
const MACROS = {
  T: '\\mathbb{T}', R: '\\mathbb{R}', Z: '\\mathbb{Z}', N: '\\mathbb{N}', Q: '\\mathbb{Q}', C: '\\mathbb{C}',
  linf: '\\ell^\\infty', dinf: 'd_\\infty', code: ['\\ulcorner #1\\urcorner', 1],
};
const mj = mathjax.document('', {
  InputJax: new TeX({ packages: ['base', 'ams', 'newcommand', 'configmacros', 'mathtools'], macros: MACROS }),
  OutputJax: new SVG({ fontCache: 'none' }),
});
let mathErrors = [];
function renderMath(tex, display) {
  const node = mj.convert(tex, { display });
  let s = adaptor.outerHTML(node);
  if (/data-mjx-error|merror/.test(s)) mathErrors.push(tex);
  // strip MathJax bookkeeping attributes and the container; keep the bare <svg>
  s = s.replace(/^<mjx-container[^>]*>/, '').replace(/<\/mjx-container>$/, '')
       .replace(/ data-[a-z-]+="[^"]*"/g, '').replace(/<title[^>]*>.*?<\/title>/g, '');
  s = s.replace('<svg ', `<svg aria-label="${escAttr(tex)}" `);
  return display ? `<div class="dmath">${s}</div>` : `<span class="imath">${s}</span>`;
}
const escAttr = s => s.replace(/&/g, '&amp;').replace(/"/g, '&quot;').replace(/</g, '&lt;').replace(/>/g, '&gt;');
const escHtml = s => s.replace(/&/g, '&amp;').replace(/</g, '&lt;').replace(/>/g, '&gt;');

// ---------------------------------------------------------------- read sources
const texRaw = fs.readFileSync(path.join(D, 'main.tex'), 'utf8');
const bibRaw = fs.readFileSync(path.join(D, 'refs.bib'), 'utf8');
const stripComments = s => s.split('\n').map(l => l.replace(/(^|[^\\])%.*$/, '$1')).join('\n');
const tex = stripComments(texRaw);
const pre = tex.slice(0, tex.indexOf('\\begin{document}'));
let body = tex.slice(tex.indexOf('\\begin{document}') + 16, tex.indexOf('\\end{document}'));

// brace-matched argument reader
function readArg(s, i) { // s[i] must be '{'
  let d = 0, j = i;
  for (; j < s.length; j++) {
    if (s[j] === '\\') { j++; continue; }
    if (s[j] === '{') d++;
    else if (s[j] === '}') { d--; if (d === 0) return [s.slice(i + 1, j), j + 1]; }
  }
  throw new Error('unbalanced brace at ' + s.slice(i, i + 60));
}
function readOpt(s, i) { // s[i] === '[' ; brackets may contain braces
  let d = 0, j = i;
  for (; j < s.length; j++) {
    if (s[j] === '\\') { j++; continue; }
    if (s[j] === '{') d++; else if (s[j] === '}') d--;
    else if (s[j] === ']' && d === 0) return [s.slice(i + 1, j), j + 1];
  }
  throw new Error('unbalanced [ at ' + s.slice(i, i + 60));
}
const grab = (src, cmd) => { const i = src.indexOf('\\' + cmd + '{'); return i < 0 ? '' : readArg(src, i + cmd.length + 1)[0]; };
const titleTex = grab(pre, 'title'), authorTex = grab(pre, 'author'), dateTex = grab(pre, 'date');

// ---------------------------------------------------------------- bibliography
const deaccent = s => s
  .replace(/\{\\L\}/g, 'Ł').replace(/\\L\b/g, 'Ł').replace(/\{\\"(\w)\}/g, (m, c) => c + '̈').replace(/\\"\{?(\w)\}?/g, (m, c) => c + '̈')
  .replace(/\{\\'(\w)\}/g, (m, c) => c + '́').replace(/\\'\{?\\?(\w)\}?/g, (m, c) => (c === 'i' ? 'i' : c) + '́')
  .replace(/\{\\\^(\w)\}/g, (m, c) => c + '̂').replace(/\\H\{(\w)\}/g, (m, c) => c + '̋')
  .normalize('NFC');
const bib = {};
for (const m of bibRaw.matchAll(/@(\w+)\{([^,]+),/g)) {
  const start = m.index + m[0].length - (m[2].length + 2);
  const [inner] = readArg(bibRaw, bibRaw.indexOf('{', m.index));
  const fields = {};
  let s = inner.slice(inner.indexOf(',') + 1);
  const re = /\s*(\w+)\s*=\s*/g; let mm;
  while ((mm = re.exec(s))) {
    let k = mm[1].toLowerCase(), j = re.lastIndex, v;
    if (s[j] === '{') { const [a, e] = readArg(s, j); v = a; re.lastIndex = e; }
    else { const e = s.indexOf(',', j); v = s.slice(j, e < 0 ? s.length : e); re.lastIndex = e < 0 ? s.length : e; }
    fields[k] = v.trim();
  }
  bib[m[2].trim()] = { type: m[1].toLowerCase(), ...fields };
}
// citation numbering: plainnat-like order (first author surname, year, title)
const surname = a => { const f = (a || '').split(/\s+and\s+/)[0].replace(/[{}]/g, ''); return deaccent(f.includes(',') ? f.split(',')[0] : f.split(/\s+/).pop()).toLowerCase(); };
const citedKeys = [...new Set([...body.matchAll(/\\cite[pt]?\{([^}]*)\}/g)].flatMap(m => m[1].split(',').map(x => x.trim())))];
for (const k of citedKeys) if (!bib[k]) throw new Error('missing bib key ' + k);
const sortedKeys = [...citedKeys].sort((a, b) => (surname(bib[a].author) + (bib[a].year || '') + bib[a].title).localeCompare(surname(bib[b].author) + (bib[b].year || '') + bib[b].title));
const citeNo = Object.fromEntries(sortedKeys.map((k, i) => [k, i + 1]));

// ---------------------------------------------------------------- numbering pass (sections, theorems, tables, labels)
const THM = { theorem: 'Theorem', proposition: 'Proposition', corollary: 'Corollary', lemma: 'Lemma', conjecture: 'Conjecture', claim: 'Claimed result', definition: 'Definition', remark: 'Remark', question: 'Question' };
const labelNo = {}; const seqNumbers = [];
{
  let sec = 0, sub = 0, thm = 0, tab = 0, cur = '';
  const re = /\\(section|subsection)(\*?)\{|\\begin\{(theorem|proposition|corollary|lemma|conjecture|claim|definition|remark|question|table)\}|\\label\{([^}]*)\}/g;
  let m;
  while ((m = re.exec(body))) {
    if (m[1] === 'section') { if (m[2]) cur = ''; else { sec++; sub = 0; thm = 0; cur = String(sec); } seqNumbers.push(cur); }
    else if (m[1] === 'subsection') { if (m[2]) cur = ''; else { sub++; cur = sec + '.' + sub; } seqNumbers.push(cur); }
    else if (m[3] === 'table') { tab++; cur = String(tab); seqNumbers.push(cur); }
    else if (m[3]) { thm++; cur = sec + '.' + thm; seqNumbers.push(cur); }
    else if (m[4]) labelNo[m[4]] = cur;
  }
}
let seqI = 0; const nextNo = () => seqNumbers[seqI++];

// ---------------------------------------------------------------- inline conversion
const unknown = new Set();
const PH = []; const ph = html => `\u0000${PH.push(html) - 1}\u0000`;
function inline(s) {
  let out = '', i = 0;
  while (i < s.length) {
    const c = s[i];
    if (c === '\u0000') { const j = s.indexOf('\u0000', i + 1); out += s.slice(i, j + 1); i = j + 1; continue; }
    if (c === '\\') {
      const m = /^\\([A-Za-z]+)\*?|^\\(.)/.exec(s.slice(i));
      const name = m[1] || m[2]; i += m[0].length;
      const arg = () => { while (s[i] === ' ') i++; const [a, e] = readArg(s, i); i = e; return a; };
      const optArg = () => { if (s[i] === '[') { const [a, e] = readOpt(s, i); i = e; return a; } return null; };
      switch (name) {
        case 'emph': case 'textit': out += `<em>${inline(arg())}</em>`; break;
        case 'textbf': out += `<strong>${inline(arg())}</strong>`; break;
        case 'texttt': case 'lean': case 'url': out += `<code>${inline(arg())}</code>`; break;
        case 'textsf': out += `<span class="sf">${inline(arg())}</span>`; break;
        case 'textsuperscript': out += `<sup>${inline(arg())}</sup>`; break;
        case 'textcolor': arg(); out += inline(arg()); break;
        case 'todo': out += `<span class="todo">[TODO: ${inline(arg())}]</span>`; break;
        case 'unv': if (s[i] === '{' && s[i + 1] === '}') i += 2; out += '<sup class="unv" title="reference not verified by the project">†</sup>'; break;
        case 'status': out += `<span class="status">[${inline(arg())}]</span>`; break;
        case 'ref': { const k = arg(); if (labelNo[k] === undefined) throw new Error('unknown label ' + k); out += `<a href="#${k}">${labelNo[k]}</a>`; break; }
        case 'cite': case 'citep': case 'citet': { const ks = arg().split(',').map(x => x.trim()); out += '[' + ks.map(k => `<a href="#bib-${k}">${citeNo[k]}</a>`).join(', ') + ']'; break; }
        case 'label': { const k = arg(); out += `<a id="${k}"></a>`; break; }
        case 'dots': case 'ldots': out += '…'; break;
        case 'S': out += '§'; break;
        case 'dag': out += '†'; break;
        case 'noindent': case 'medskip': case 'centering': case 'small': case 'maketitle': break;
        case 'hfill': out += '<span class="hfill"></span>'; break;
        case 'L': out += 'Ł'; break;
        case 'H': out += deaccent('\\H{' + arg() + '}'); break;
        case '"': case "'": case '^': case '`': { let ch = s[i] === '{' ? arg() : s[i++]; if (ch === '\\i') ch = 'i'; out += (ch + ({ '"': '̈', "'": '́', '^': '̂', '`': '̀' })[name]).normalize('NFC'); break; }
        case ',': out += ' '; break;
        case ' ': out += ' '; break;
        case '\\': out += '<br>'; break;
        case '&': out += '&amp;'; break;
        case '%': case '#': case '_': case '$': case '{': case '}': out += name; break;
        case 'item': unknown.add('stray \\item'); break;
        default: unknown.add('\\' + name); out += escHtml('\\' + name);
      }
      continue;
    }
    if (c === '{' || c === '}') { i++; continue; }
    if (c === '~') { out += ' '; i++; continue; }
    if (s.startsWith('---', i)) { out += '—'; i += 3; continue; }
    if (s.startsWith('--', i)) { out += '–'; i += 2; continue; }
    if (s.startsWith('``', i)) { out += '“'; i += 2; continue; }
    if (s.startsWith("''", i)) { out += '”'; i += 2; continue; }
    if (c === '`') { out += '‘'; i++; continue; }
    if (c === "'") { out += '’'; i++; continue; }
    if (c === '<') { out += '&lt;'; i++; continue; }
    if (c === '>') { out += '&gt;'; i++; continue; }
    if (c === '&') { out += '&amp;'; i++; continue; }
    out += c; i++;
  }
  return out;
}
const unph = s => s.replace(/\u0000(\d+)\u0000/g, (m, n) => unph(PH[+n]));

// ---------------------------------------------------------------- math first (protect it from text conversion)
body = body.replace(/\\\[([\s\S]*?)\\\]/g, (m, t) => '\n\n' + ph(renderMath(t.trim(), true)) + '\n\n');
body = body.replace(/(^|[^\\])\$([^$]+?)\$/g, (m, a, t) => a + ph(renderMath(t, false)));

// ---------------------------------------------------------------- blocks
const enumLabel = (opt, n) => {
  const fmt = (opt || '').replace(/,?\s*resume/, '').replace(/^label=/, '');
  const roman = k => ['i', 'ii', 'iii', 'iv', 'v', 'vi', 'vii', 'viii', 'ix', 'x', 'xi', 'xii'][k - 1];
  if (!fmt) return n + '.';
  return fmt.replace('\\arabic*', n).replace('\\roman*', roman(n)).replace('\\alph*', String.fromCharCode(96 + n));
};
const listStack = []; let lastEnumCount = 0;
function blocks(src) {
  let out = [];
  let i = 0, buf = '';
  const flush = () => { if (buf.trim()) out.push({ t: 'text', s: buf }); buf = ''; };
  while (i < src.length) {
    const rest = src.slice(i);
    let m;
    if ((m = /^\\(section|subsection)(\*?)\{/.exec(rest))) {
      flush(); const [a, e] = readArg(src, i + m[0].length - 1); i = e;
      const no = nextNo(); const lvl = m[1] === 'section' ? 2 : 3;
      out.push({ t: 'html', s: `<h${lvl}>${no ? `<span class="secno">${no}</span> ` : ''}${inline(a)}</h${lvl}>` }); continue;
    }
    if ((m = /^\\paragraph\{/.exec(rest))) {
      flush(); const [a, e] = readArg(src, i + m[0].length - 1); i = e;
      buf += `<strong class="para">${inline(a)}</strong> `; continue;
    }
    if ((m = /^\\begin\{(\w+)\}/.exec(rest))) {
      const env = m[1]; let j = i + m[0].length; let opt = null;
      if (src[j] === '[') { [opt, j] = readOpt(src, j); }
      if (env === 'tabular') { j = readArg(src, j)[1]; }
      if (env === 'thebibliography') throw new Error('no thebibliography expected');
      // find matching \end{env}
      let d = 1, k = j; const reE = new RegExp(`\\\\(begin|end)\\{${env}\\}`, 'g'); reE.lastIndex = j; let em;
      while ((em = reE.exec(src))) { d += em[1] === 'begin' ? 1 : -1; if (d === 0) break; }
      const inner = src.slice(j, em.index); i = em.index + em[0].length;
      flush();
      out.push(...envBlock(env, opt, inner)); continue;
    }
    if (/^\\bibliographystyle\{/.test(rest)) { i += rest.indexOf('}') + 1; continue; }
    if (/^\\bibliography\{/.test(rest)) { flush(); i += rest.indexOf('}') + 1; out.push({ t: 'html', s: bibliographyHtml() }); continue; }
    if (/^\\maketitle/.test(rest)) { flush(); i += 10; out.push({ t: 'html', s: titleHtml() }); continue; }
    if (src.startsWith('\n\n', i) || /^\n\s*\n/.test(rest)) { flush(); const mm = /^\n\s*\n/.exec(rest); i += mm ? mm[0].length : 2; continue; }
    buf += src[i]; i++;
  }
  flush();
  return out;
}
function para(blks) {
  // merge a pending head into the following text; wrap text in <p>
  const html = []; let head = null;
  for (const b of blks) {
    if (b.t === 'head') { head = b.s; continue; }
    if (b.t === 'text') { html.push(`<p>${head ? head + ' ' : ''}${inline(b.s.trim())}</p>`); head = null; }
    else { if (head) { html.push(`<p>${head}</p>`); head = null; } html.push(b.s); }
  }
  if (head) html.push(`<p>${head}</p>`);
  return html.join('\n');
}
function items(inner) {
  // split on top-level \item (ignoring nested environments)
  const parts = []; let d = 0, last = -1;
  const re = /\\(begin|end)\{\w+\}|\\item\b/g; let m;
  while ((m = re.exec(inner))) {
    if (m[1] === 'begin') d++; else if (m[1] === 'end') d--;
    else if (d === 0) { if (last >= 0) parts.push(inner.slice(last, m.index)); last = m.index + 5; }
  }
  if (last >= 0) parts.push(inner.slice(last));
  return parts.map(p => { let lab = null; p = p.replace(/^\s*/, ''); if (p[0] === '[') { const [a, e] = readOpt(p, 0); lab = a; p = p.slice(e); } return { lab, body: p }; });
}
function envBlock(env, opt, inner) {
  if (env === 'abstract') return [{ t: 'html', s: `<section class="abstract"><h2 class="abs">Abstract</h2>${para(blocks(inner))}</section>` }];
  if (THM[env]) {
    const no = nextNo();
    const head = `<span class="thmhead">${THM[env]} ${no}${opt ? ` <span class="thmopt">(${inline(opt)})</span>` : ''}.</span>`;
    return [{ t: 'html', s: `<div class="thm thm-${env}">${para([{ t: 'head', s: head }, ...blocks(inner)])}</div>` }];
  }
  if (env === 'proof') {
    const head = `<em class="proofhead">${opt ? inline(opt) : 'Proof'}.</em>`;
    return [{ t: 'html', s: `<div class="proof">${para([{ t: 'head', s: head }, ...blocks(inner)])}<span class="qed">∎</span></div>` }];
  }
  if (env === 'enumerate' || env === 'itemize') {
    const resume = /resume/.test(opt || ''); let n = resume ? lastEnumCount : 0;
    const lis = items(inner).map(it => { n++; const lab = env === 'enumerate' ? enumLabel(opt, n) : '•'; return `<li><span class="lab">${escHtml(lab)}</span><div>${para(blocks(it.body))}</div></li>`; });
    if (env === 'enumerate') lastEnumCount = n;
    return [{ t: 'html', s: `<ul class="list">${lis.join('')}</ul>` }];
  }
  if (env === 'description') {
    const lis = items(inner).map(it => `<dt>${inline(it.lab || '')}</dt><dd>${para(blocks(it.body))}</dd>`);
    return [{ t: 'html', s: `<dl class="desc">${lis.join('')}</dl>` }];
  }
  if (env === 'table') {
    const no = nextNo();
    let cap = ''; const ci = inner.indexOf('\\caption{'); if (ci >= 0) { const [a, e] = readArg(inner, ci + 8); cap = a; inner = inner.slice(0, ci) + inner.slice(e); }
    const tb = blocks(inner).map(b => b.t === 'html' ? b.s : inline(b.s)).join('');
    return [{ t: 'html', s: `<figure class="table">${tb}<figcaption><strong>Table ${no}.</strong> ${inline(cap)}</figcaption></figure>` }];
  }
  if (env === 'tabular') {
    const rows = inner.replace(/\\(toprule|midrule|bottomrule)/g, '').split(/\\\\/).map(r => r.trim()).filter(Boolean);
    const cells = r => { const out = []; let d = 0, last = 0; for (let k = 0; k < r.length; k++) { if (r[k] === '\\') { k++; continue; } if (r[k] === '{') d++; if (r[k] === '}') d--; if (r[k] === '&' && d === 0) { out.push(r.slice(last, k)); last = k + 1; } } out.push(r.slice(last)); return out; };
    const [h, ...rs] = rows;
    return [{ t: 'html', s: `<table><thead><tr>${cells(h).map(c => `<th>${inline(c.trim())}</th>`).join('')}</tr></thead><tbody>${rs.map(r => `<tr>${cells(r).map(c => `<td>${inline(c.trim())}</td>`).join('')}</tr>`).join('')}</tbody></table>` }];
  }
  unknown.add('env ' + env);
  return [{ t: 'text', s: inner }];
}
function titleHtml() {
  return `<header class="title"><h1>${inline(titleTex.replace(/\\\\\[[^\]]*\]/g, '\\\\').replace(/\\large\s*/g, ''))}</h1>
<p class="author">${inline(authorTex)}</p><p class="date">${inline(dateTex)}</p></header>`;
}
function bibText(s) { // bib field: math + accents + braces
  s = deaccent(s);
  s = s.replace(/\$([^$]+)\$/g, (m, t) => ph(renderMath(t, false)));
  return inline(s);
}
function bibliographyHtml() {
  const li = sortedKeys.map(k => {
    const e = bib[k]; const parts = [];
    const auth = (e.author || '').split(/\s+and\s+/).map(a => a.includes(',') ? a.split(',').reverse().map(x => x.trim()).join(' ') : a).join(', ');
    parts.push(bibText(auth) + '.');
    parts.push(e.type === 'book' ? `<em>${bibText(e.title)}</em>.` : `${bibText(e.title)}.`);
    const venue = e.journal ? `<em>${bibText(e.journal)}</em>${e.volume ? ' ' + e.volume : ''}${e.number ? '(' + e.number + ')' : ''}${e.pages ? ':' + bibText(e.pages) : ''}`
      : e.booktitle ? `In <em>${bibText(e.booktitle)}</em>${e.series ? ', ' + bibText(e.series) : ''}${e.volume ? ' ' + e.volume : ''}${e.pages ? ', pp. ' + bibText(e.pages) : ''}`
      : e.howpublished ? bibText(e.howpublished) : e.publisher ? bibText(e.publisher) : '';
    if (venue) parts.push(venue + (e.year ? ', ' + e.year : '') + '.'); else if (e.year) parts.push(e.year + '.');
    if (e.doi) parts.push(`doi:${escHtml(e.doi)}.`);
    if (e.url) parts.push(`<code class="url">${escHtml(e.url)}</code>.`);
    if (e.note) parts.push(`<span class="bibnote">${bibText(e.note)}</span>`);
    return `<li id="bib-${k}"><span class="lab">[${citeNo[k]}]</span><div>${parts.join(' ')}</div></li>`;
  });
  return `<section class="refs"><h2>References</h2><ul class="list bib">${li.join('')}</ul></section>`;
}

const html = unph(para(blocks(body)))
  // a \label on its own line after a heading becomes the heading's id (no empty paragraph)
  // (the heading body may not contain another heading: an unlabelled subsection must not take the next section's id)
  .replace(/(<h[23])>((?:(?!<h[23][ >])[\s\S])*?<\/h[23]>)\n<p><a id="([^"]+)"><\/a><\/p>/g, '$1 id="$3">$2')
  .replace(/<p>\s*<\/p>/g, '');
if (unknown.size) console.warn('UNHANDLED:', [...unknown].join(' '));
if (mathErrors.length) { console.error('MATH ERRORS:', mathErrors); process.exitCode = 1; }

// ---------------------------------------------------------------- styles and outputs
const INK = '#1b1c20', MUT = '#575a63', RULE = '#d8d6cf', RED = '#b3261e', BG = '#fbfaf7';
const CSS = `
.paper{max-width:760px;margin:0 auto;padding:56px 40px 80px;background:#fff;color:${INK};font-family:'Source Serif 4',Georgia,'Times New Roman',serif;font-size:17px;line-height:1.6}
.paper h1{font-size:28px;line-height:1.25;font-weight:600;margin:0 0 16px;text-align:center}
.paper header.title{margin-bottom:28px;border-bottom:1px solid ${RULE};padding-bottom:20px}
.paper .author,.paper .date{text-align:center;margin:4px 0;color:${MUT}}
.paper h2{font-size:21px;margin:40px 0 12px;font-weight:600}
.paper h3{font-size:18px;margin:28px 0 10px;font-weight:600}
.paper .secno{margin-right:6px}
.paper p{margin:0 0 12px;text-align:left}
.paper .abstract{margin:24px 24px 32px;font-size:16px}
.paper h2.abs{font-size:15px;text-align:center;letter-spacing:.08em;text-transform:uppercase;margin:0 0 8px}
.paper .thm{margin:18px 0}
.paper .thmhead{font-weight:700}
.paper .thm-theorem p,.paper .thm-proposition p,.paper .thm-corollary p,.paper .thm-lemma p,.paper .thm-conjecture p,.paper .thm-claim p{font-style:italic}
.paper .thm-claim{border-left:3px solid #d55e00;padding-left:12px}
.paper .thm-theorem .status,.paper .thm-proposition .status,.paper .thm-corollary .status{font-style:normal}
.paper .thmopt{font-weight:400;font-style:normal}
.paper .proof{margin:8px 0 18px}
.paper .proofhead{font-style:italic;margin-right:4px}
.paper .qed{display:block;text-align:right;margin-top:-10px}
.paper .list{list-style:none;padding:0;margin:8px 0 14px}
.paper .list>li{display:grid;grid-template-columns:44px minmax(0,1fr);column-gap:6px;margin-bottom:6px}
.paper .list>li p{margin:0 0 6px}
.paper .lab{text-align:right;padding-right:6px}
.paper dl.desc{margin:8px 0 14px}.paper dl.desc dt{font-weight:600}.paper dl.desc dd{margin:0 0 8px 28px}
.paper .dmath{text-align:center;margin:12px 0 16px;overflow-x:auto;overflow-y:hidden}
.paper .imath svg{vertical-align:middle}
.paper code{font-family:'IBM Plex Mono',Consolas,monospace;font-size:.86em;background:#f3f2ee;padding:0 3px;border-radius:2px;word-break:break-word}
.paper .sf{font-family:Inter,Helvetica,Arial,sans-serif;font-size:.84em}
.paper .status{font-family:Inter,Helvetica,Arial,sans-serif;font-size:.8em;color:#0b5394;font-weight:500}
.paper .todo{color:${RED};font-weight:700;font-family:Inter,Helvetica,Arial,sans-serif;font-size:.85em}
.paper .unv{color:${RED}}
.paper .para{margin-right:6px}
.paper figure.table{margin:20px 0;overflow-x:auto}
.paper table{border-collapse:collapse;font-size:14px;line-height:1.45;width:100%}
.paper th{text-align:left;border-top:2px solid ${INK};border-bottom:1px solid ${INK};padding:6px 8px}
.paper td{vertical-align:top;border-bottom:1px solid ${RULE};padding:6px 8px}
.paper figcaption{font-size:14px;margin-top:8px;color:${MUT}}
.paper .refs .list>li{grid-template-columns:44px minmax(0,1fr);font-size:15px}
.paper .bibnote{color:${MUT};font-size:.9em}
.paper .url{font-size:.78em}
.paper .hfill{display:inline-block;width:1.5em}
.paper a{color:#0b5394;text-decoration:none}
`;
const banner = `<div class="banner" style="max-width:760px;margin:0 auto;padding:14px 40px;font-family:Inter,Helvetica,Arial,sans-serif;font-size:13px;line-height:1.5;color:${MUT};border-bottom:1px solid ${RULE};background:${BG}">WORKING DRAFT · not submitted, not posted · generated from <code>paper/main.tex</code> by <code>paper/build-html.js</code> on ${new Date().toLocaleString('en-GB', { timeZone: 'Europe/Vilnius', year: 'numeric', month: '2-digit', day: '2-digit', hour: '2-digit', minute: '2-digit' })} Vilnius time · red <span style="color:${RED};font-weight:700">[TODO]</span> marks gaps and items that need the author · <span style="color:${RED}">†</span> marks a reference the project has not read</div>`;
const fontLink = `<link rel="stylesheet" href="https://fonts.googleapis.com/css2?family=Source+Serif+4:ital,opsz,wght@0,8..60,400;0,8..60,600;0,8..60,700;1,8..60,400&amp;family=Inter:wght@400;500;600;700&amp;family=IBM+Plex+Mono:wght@400&amp;display=swap">`;
fs.writeFileSync(path.join(D, 'paper.html'), `<!doctype html>
<html lang="en"><head><meta charset="utf-8"><meta name="viewport" content="width=device-width, initial-scale=1">
<title>${escHtml(titleTex.replace(/\\\\.*$/s, '').replace(/[{}\\]/g, ''))}</title>
${fontLink}
<style>body{margin:0;background:${BG}}${CSS}</style></head>
<body>${banner}<article class="paper">${html}</article></body></html>
`);

// design-canvas frames: same body; braces escaped (the frame format treats {{...}} as template holes).
// The canvas caps a frame at 8000 px and frames must not scroll inside, so a long paper is cut into stacked parts:
//   PAPER_SPLIT=id1,id2   cut before the <h2 id="id1">, <h2 id="id2"> headings -> Paper.dc.html, Paper-part2.dc.html, ...
//   PAPER_HEIGHTS=h1,h2,h3  the frame height of each part ($preview); default 8000 each.
const W = 1200;
const splitIds = (process.env.PAPER_SPLIT || '').split(',').filter(Boolean);
const heights = (process.env.PAPER_HEIGHTS || process.argv[3] || '').split(',').filter(Boolean).map(Number);
const partsHtml = []; { let rest = html;
  for (const id of splitIds) { const k = rest.indexOf(`<h2 id="${id}"`); if (k < 0) throw new Error('split id not found: ' + id); partsHtml.push(rest.slice(0, k)); rest = rest.slice(k); }
  partsHtml.push(rest); }
const NP = partsHtml.length;
const frameFile = i => i === 0 ? 'Paper.dc.html' : `Paper-part${i + 1}.dc.html`;
partsHtml.forEach((ph_, i) => {
  const H = heights[i] || 8000;
  const partNote = NP > 1 ? `<div style="max-width:760px;margin:0 auto;padding:10px 40px;font-family:Inter,Helvetica,Arial,sans-serif;font-size:14px;color:${MUT}">Part ${i + 1} of ${NP}${i > 0 ? ' · continued from the frame above' : ''}${i < NP - 1 ? ' · continues in the frame below' : ''}</div>` : '';
  const frameBody = `<div style="width: ${W}px; box-sizing: border-box; background: ${BG}; padding: 32px 0 48px">${i === 0 ? banner : ''}${partNote}<article class="paper">${ph_}</article></div>`
    .replace(/\{/g, '&#123;').replace(/\}/g, '&#125;');
  fs.writeFileSync(path.join(D, frameFile(i)), `<!doctype html>
<html lang="en">
<head>
<meta charset="utf-8">
<title>Research paper draft${NP > 1 ? ` (part ${i + 1} of ${NP})` : ''}</title>
<script src="./support.js"></script>
</head>
<body>
<x-dc>
<helmet>
${fontLink}
<style>
body{margin:0}
a{color:#0b5394}a:hover{color:#073763}
${CSS}
</style>
</helmet>
${frameBody}
</x-dc>
<script type="text/x-dc" data-dc-script data-props='{"$preview":{"width":${W},"height":${H}}}'>
class Component extends DCLogic {
renderVals() {
return {};
}
}
</script>
</body>
</html>
`);
});
console.log('frames:', partsHtml.map((p, i) => `${frameFile(i)} (${heights[i] || 8000} px)`).join(', '));
console.log('ok', { bytes_html: fs.statSync(path.join(D, 'paper.html')).size, cites: sortedKeys.length, math: PH.length });
