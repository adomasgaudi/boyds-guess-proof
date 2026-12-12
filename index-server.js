// Local server for INDEX.html so every link opens something readable.
// Run: node godel-monodromy/index-server.js 8796   (launch name "godel-index")
// Serves the Desktop\coding folder on 127.0.0.1 only:
//   .md            -> rendered as a readable page
//   .lean .tex ... -> shown as text
//   folders        -> list their files
//   .mp4           -> plays (with range requests, so seeking works)
//   /__mtimes      -> last-changed times for INDEX.html's "Changed" sort
const http = require("http"), fs = require("fs"), path = require("path");
const root = path.resolve(__dirname, "..");          // Desktop\coding
const proj = path.basename(__dirname);               // godel-monodromy
const port = +process.argv[2] || 8796;

const esc = s => String(s).replace(/&/g, "&amp;").replace(/</g, "&lt;").replace(/>/g, "&gt;").replace(/"/g, "&quot;");
const MIME = { ".html": "text/html; charset=utf-8", ".js": "text/javascript; charset=utf-8", ".css": "text/css; charset=utf-8",
  ".json": "application/json; charset=utf-8", ".mp4": "video/mp4", ".webm": "video/webm", ".mp3": "audio/mpeg", ".wav": "audio/wav",
  ".jpg": "image/jpeg", ".jpeg": "image/jpeg", ".png": "image/png", ".svg": "image/svg+xml", ".gif": "image/gif", ".webp": "image/webp",
  ".pdf": "application/pdf", ".woff2": "font/woff2" };
const TEXT = new Set([".lean", ".tex", ".txt", ".bib", ".log", ".csv", ".tsv", ".py", ".ts", ".yml", ".yaml", ".toml", ".sh", ".ps1", ".mjs", ".cjs", ".lock", ""]);

const CSS = `:root{--fg:#0b0b0c;--fg2:#4b4b4f;--fg3:#8a8a90;--line:#e6e6e8;--acc:#2563eb}
body{margin:0;font:16px/1.6 Geist,system-ui,sans-serif;color:var(--fg);background:#fff}
main{max-width:820px;margin:0 auto;padding:28px 24px 80px}
nav{font:12px "Geist Mono",ui-monospace,monospace;color:var(--fg3);margin-bottom:20px;border-bottom:1px solid var(--line);padding-bottom:10px}
nav a{color:var(--fg2)}a{color:var(--acc)}
h1{font-size:24px;line-height:1.25}h2{font-size:19px;margin-top:1.8em}h3{font-size:16px}
pre{background:#f6f6f7;border:1px solid var(--line);padding:12px;overflow-x:auto;font:13px/1.5 "Geist Mono",ui-monospace,monospace;white-space:pre-wrap;word-break:break-word}
code{font:13px "Geist Mono",ui-monospace,monospace;background:#f3f3f4;padding:0 3px}pre code{background:none;padding:0}
table{border-collapse:collapse;display:block;overflow-x:auto;font-size:14px}td,th{border:1px solid var(--line);padding:4px 8px;text-align:left;vertical-align:top}
blockquote{margin:0;padding-left:14px;border-left:2px solid var(--line);color:var(--fg2)}
hr{border:0;border-top:1px solid var(--line)}img,video{max-width:100%}
ul.dir{list-style:none;padding:0}ul.dir li{display:flex;gap:12px;padding:5px 0;border-bottom:1px solid var(--line)}
ul.dir a{flex:1;text-decoration:none;color:var(--fg)}ul.dir a:hover{color:var(--acc)}ul.dir span{font:12px "Geist Mono",monospace;color:var(--fg3)}`;

function vilnius(d) {
  return new Intl.DateTimeFormat("en-GB", { timeZone: "Europe/Vilnius", day: "numeric", month: "short", hour: "2-digit", minute: "2-digit" }).format(d);
}
function crumbs(rel) {
  const parts = rel.split("/").filter(Boolean); let acc = "";
  const out = [`<a href="/${proj}/INDEX.html">Index</a>`];
  parts.forEach((p, i) => { acc += "/" + p; out.push(i === parts.length - 1 ? esc(p) : `<a href="${esc(encodeURI(acc))}/">${esc(p)}</a>`); });
  return `<nav>${out.join(" / ")}</nav>`;
}
function page(title, rel, body) {
  return `<!doctype html><html lang="en"><head><meta charset="utf-8"><meta name="viewport" content="width=device-width,initial-scale=1"><title>${esc(title)}</title><style>${CSS}</style></head><body><main>${crumbs(rel)}${body}</main></body></html>`;
}

// Small Markdown renderer: headings, paragraphs, lists, code fences, tables, quotes, rules, links, images, emphasis.
function inline(s) {
  const codes = [];
  s = s.replace(/`([^`]+)`/g, (_, c) => { codes.push(c); return `\u0000${codes.length - 1}\u0000`; });
  s = esc(s);
  s = s.replace(/!\[([^\]]*)\]\(([^)\s]+)[^)]*\)/g, (_, a, u) => `<img alt="${a}" src="${u}">`);
  s = s.replace(/\[([^\]]+)\]\(([^)\s]+)[^)]*\)/g, (_, t, u) => `<a href="${u}">${t}</a>`);
  s = s.replace(/(^|[\s(])(https?:\/\/[^\s<)]+)/g, (_, p, u) => `${p}<a href="${u}">${u}</a>`);
  s = s.replace(/\*\*([^*]+)\*\*/g, "<strong>$1</strong>").replace(/__([^_]+)__/g, "<strong>$1</strong>");
  s = s.replace(/(^|[^*\w])\*([^*\s][^*]*?)\*(?!\*)/g, "$1<em>$2</em>").replace(/(^|[^_\w])_([^_\s][^_]*?)_(?![_\w])/g, "$1<em>$2</em>");
  s = s.replace(/~~([^~]+)~~/g, "<del>$1</del>");
  return s.replace(/\u0000(\d+)\u0000/g, (_, i) => `<code>${esc(codes[+i])}</code>`);
}
function md(src) {
  const L = src.replace(/\r\n?/g, "\n").split("\n"), out = []; let i = 0;
  const isTableSep = l => /^\s*\|?\s*:?-{2,}:?\s*(\|\s*:?-{2,}:?\s*)*\|?\s*$/.test(l);
  const cells = l => l.trim().replace(/^\|/, "").replace(/\|$/, "").split("|").map(c => c.trim());
  if (L[0] === "---") { let j = 1; while (j < L.length && L[j] !== "---") j++; if (j < L.length) { out.push(`<pre>${esc(L.slice(1, j).join("\n"))}</pre>`); i = j + 1; } }
  while (i < L.length) {
    const l = L[i];
    if (/^\s*$/.test(l)) { i++; continue; }
    let m;
    if ((m = l.match(/^(\s*)(```|~~~)\s*(\S*)/))) {
      const fence = m[2], buf = []; i++;
      while (i < L.length && !L[i].trim().startsWith(fence)) buf.push(L[i++]);
      i++; out.push(`<pre><code>${esc(buf.join("\n"))}</code></pre>`); continue;
    }
    if ((m = l.match(/^(#{1,6})\s+(.*?)\s*#*\s*$/))) { const n = m[1].length; out.push(`<h${n}>${inline(m[2])}</h${n}>`); i++; continue; }
    if (/^\s*([-*_])(\s*\1){2,}\s*$/.test(l)) { out.push("<hr>"); i++; continue; }
    if (l.includes("|") && i + 1 < L.length && isTableSep(L[i + 1])) {
      const head = cells(l); i += 2; const rows = [];
      while (i < L.length && L[i].includes("|") && L[i].trim()) rows.push(cells(L[i++]));
      out.push(`<table><thead><tr>${head.map(c => `<th>${inline(c)}</th>`).join("")}</tr></thead><tbody>${rows.map(r => `<tr>${r.map(c => `<td>${inline(c)}</td>`).join("")}</tr>`).join("")}</tbody></table>`);
      continue;
    }
    if (/^\s*>/.test(l)) { const buf = []; while (i < L.length && /^\s*>/.test(L[i])) buf.push(L[i++].replace(/^\s*>\s?/, "")); out.push(`<blockquote>${md(buf.join("\n"))}</blockquote>`); continue; }
    if (/^\s*([-*+]|\d+[.)])\s+/.test(l)) {
      const ordered = /^\s*\d/.test(l), items = [];
      while (i < L.length && (/^\s*([-*+]|\d+[.)])\s+/.test(L[i]) || (/^\s{2,}\S/.test(L[i]) && items.length))) {
        if (/^\s*([-*+]|\d+[.)])\s+/.test(L[i]) && !/^\s{4,}/.test(L[i])) items.push(L[i].replace(/^\s*([-*+]|\d+[.)])\s+/, ""));
        else items[items.length - 1] += "\n" + L[i].trim();
        i++;
      }
      const tag = ordered ? "ol" : "ul";
      out.push(`<${tag}>${items.map(t => `<li>${t.split("\n").map(x => x.replace(/^([-*+]|\d+[.)])\s+/, "• ")).map(inline).join("<br>").replace(/^\[ \]/, "☐").replace(/^\[x\]/i, "☑")}</li>`).join("")}</${tag}>`);
      continue;
    }
    const buf = [];
    while (i < L.length && L[i].trim() && !/^(#{1,6}\s|```|~~~|\s*>|\s*([-*+]|\d+[.)])\s+)/.test(L[i]) && !(L[i].includes("|") && i + 1 < L.length && isTableSep(L[i + 1]))) buf.push(L[i++]);
    out.push(`<p>${buf.map(inline).join(" ")}</p>`);
  }
  return out.join("\n");
}

function listDir(abs, rel) {
  const ents = fs.readdirSync(abs, { withFileTypes: true }).filter(d => !d.name.startsWith("."))
    .map(d => { let st; try { st = fs.statSync(path.join(abs, d.name)); } catch { return null; } return { name: d.name, dir: d.isDirectory(), m: st.mtime, size: st.size }; })
    .filter(Boolean).sort((a, b) => (b.dir - a.dir) || a.name.localeCompare(b.name));
  const rows = ents.map(e => `<li><a href="${esc(encodeURIComponent(e.name))}${e.dir ? "/" : ""}">${esc(e.name)}${e.dir ? "/" : ""}</a><span>${e.dir ? "folder" : (e.size / 1024).toFixed(1) + " KB"}</span><span>${vilnius(e.m)}</span></li>`).join("");
  return page(rel + "/", rel, `<h1>${esc(path.basename(abs))}/</h1><p style="color:var(--fg3);font-size:13px">${ents.length} items · folders first, then A–Z · times in Vilnius</p><ul class="dir">${rows}</ul>`);
}

function sendFile(q, r, abs, type) {
  const st = fs.statSync(abs), range = q.headers.range;
  if (range && /^bytes=/.test(range)) {
    let [s, e] = range.replace("bytes=", "").split("-");
    s = s ? +s : st.size - +e; e = (e && s !== st.size - +e) ? +e : st.size - 1;
    if (isNaN(s) || s >= st.size) { r.writeHead(416, { "content-range": `bytes */${st.size}` }); r.end(); return; }
    r.writeHead(206, { "content-type": type, "content-range": `bytes ${s}-${e}/${st.size}`, "accept-ranges": "bytes", "content-length": e - s + 1 });
    fs.createReadStream(abs, { start: s, end: e }).pipe(r); return;
  }
  r.writeHead(200, { "content-type": type, "content-length": st.size, "accept-ranges": "bytes", "cache-control": "no-store" });
  fs.createReadStream(abs).pipe(r);
}

http.createServer((q, r) => {
  try {
    const url = new URL(q.url, "http://x");
    let rel = decodeURIComponent(url.pathname);
    if (rel === "/") { r.writeHead(302, { location: `/${proj}/INDEX.html` }); r.end(); return; }
    if (rel === "/__mtimes") {
      const base = path.join(root, proj), outp = {};
      for (const h of (url.searchParams.get("p") || "").split(",").filter(Boolean)) {
        const abs = path.resolve(base, decodeURIComponent(h));
        if (abs.startsWith(root)) try { outp[h] = fs.statSync(abs).mtimeMs; } catch {}
      }
      r.writeHead(200, { "content-type": "application/json", "cache-control": "no-store" }); r.end(JSON.stringify(outp)); return;
    }
    const abs = path.resolve(root, "." + rel);
    if (abs !== root && !abs.startsWith(root + path.sep)) { r.writeHead(403); r.end("forbidden"); return; }
    if (!fs.existsSync(abs)) { r.writeHead(404, { "content-type": "text/html; charset=utf-8" }); r.end(page("Not found", rel, `<h1>Not found</h1><p><code>${esc(rel)}</code> does not exist on this PC.</p>`)); return; }
    const st = fs.statSync(abs), relPath = path.relative(root, abs).split(path.sep).join("/");
    if (st.isDirectory()) {
      if (!rel.endsWith("/")) { r.writeHead(301, { location: encodeURI(rel) + "/" }); r.end(); return; }
      r.writeHead(200, { "content-type": "text/html; charset=utf-8", "cache-control": "no-store" }); r.end(listDir(abs, relPath)); return;
    }
    const ext = path.extname(abs).toLowerCase(), raw = url.searchParams.has("raw");
    if (ext === ".md" && !raw) {
      const src = fs.readFileSync(abs, "utf8");
      const title = (src.match(/^#\s+(.+)$/m) || [, path.basename(abs)])[1];
      r.writeHead(200, { "content-type": "text/html; charset=utf-8", "cache-control": "no-store" });
      r.end(page(title, relPath, `<p style="color:var(--fg3);font:12px 'Geist Mono',monospace;margin:0 0 8px">Changed ${vilnius(st.mtime)} Vilnius · <a href="?raw">raw text</a></p>` + md(src))); return;
    }
    if ((TEXT.has(ext) || ext === ".md") && !MIME[ext]) {
      const src = fs.readFileSync(abs, "utf8");
      r.writeHead(200, { "content-type": "text/html; charset=utf-8", "cache-control": "no-store" });
      r.end(page(path.basename(abs), relPath, `<h1>${esc(path.basename(abs))}</h1><p style="color:var(--fg3);font:12px 'Geist Mono',monospace">Changed ${vilnius(st.mtime)} Vilnius · ${src.split("\n").length} lines</p><pre><code>${esc(src)}</code></pre>`)); return;
    }
    // Wrap media in a player page only when it is opened as a page; <audio>/<video>/fetch requests get the raw file.
    const asPage = (q.headers["sec-fetch-dest"] || "document") === "document" && !q.headers.range;
    if (/^(video|audio)\//.test(MIME[ext] || "") && !raw && asPage) {
      const tag = MIME[ext].startsWith("video") ? "video" : "audio";
      r.writeHead(200, { "content-type": "text/html; charset=utf-8", "cache-control": "no-store" });
      r.end(page(path.basename(abs), relPath, `<h1>${esc(path.basename(abs))}</h1><p style="color:var(--fg3);font:12px 'Geist Mono',monospace">Changed ${vilnius(st.mtime)} Vilnius · ${(st.size / 1048576).toFixed(1)} MB · press play to start · <a href="?raw">file only</a></p><${tag} controls preload="metadata" src="?raw" style="width:100%;background:#000"></${tag}>`)); return;
    }
    sendFile(q, r, abs, MIME[ext] || "application/octet-stream");
  } catch (e) { r.writeHead(500, { "content-type": "text/plain" }); r.end(String(e)); }
}).listen(port, "127.0.0.1", () => console.log(`index on http://localhost:${port}/${proj}/INDEX.html`));
