// Local preview of board frames that are built but not yet published.
// Run: node godel-monodromy/board/local-dev/server.js 8795
const http = require("http"), fs = require("fs"), path = require("path");
const board = path.resolve(__dirname, "..");
const port = +process.argv[2] || 8795;
const fallbackSupport = path.join(board, "appmock", "out", "support.js");
function frames() {
  const out = [];
  for (const d of fs.readdirSync(board, { withFileTypes: true })) {
    if (!d.isDirectory()) continue;
    const o = path.join(board, d.name, "out");
    if (!fs.existsSync(o)) continue;
    for (const f of fs.readdirSync(o)) if (f.endsWith(".dc.html"))
      out.push({ dir: d.name, file: f, m: fs.statSync(path.join(o, f)).mtime });
  }
  return out.sort((a, b) => b.m - a.m);
}
http.createServer((q, r) => {
  const u = decodeURIComponent(q.url.split("?")[0]);
  if (u === "/" && fs.existsSync(path.join(__dirname, "index.html"))) { r.writeHead(200, { "content-type": "text/html; charset=utf-8" }); r.end(fs.readFileSync(path.join(__dirname, "index.html"))); return; }
  if (u === "/list" || u === "/") {
    const rows = frames().map(f => `<tr><td><a href="/${f.dir}/out/${f.file}">${f.file.replace(".dc.html", "")}</a></td><td>${f.dir}</td><td>${f.m.toLocaleTimeString("lt-LT", { hour: "2-digit", minute: "2-digit" })}</td></tr>`).join("");
    r.writeHead(200, { "content-type": "text/html; charset=utf-8" });
    r.end(`<!doctype html><meta charset=utf-8><title>Board frames, local</title><style>body{font:16px/1.5 system-ui;background:#16171b;color:#eceae4;max-width:820px;margin:40px auto;padding:0 20px}a{color:#7fb0ea;font-size:18px}td{padding:6px 14px 6px 0;border-bottom:1px solid #2a2c33}h1{font-size:22px}small{color:#9a9a96}</style><h1>Board frames on this PC</h1><small>newest first · not yet on the live board</small><table>${rows}</table>`);
    return;
  }
  let p = path.join(board, u);
  if (!p.startsWith(board)) { r.writeHead(403); r.end(); return; }
  if (!fs.existsSync(p) && path.basename(p) === "support.js") p = fallbackSupport;
  // media moved out of update-all/out (uploaded as board assets at publish time): serve the local copy
  if (!fs.existsSync(p) && /.(mp4|jpg)$/.test(p) && path.dirname(p) === path.join(board, "update-all", "out")) p = path.join(board, "update-all", "assets", path.basename(p));
  fs.readFile(p, (e, d) => {
    if (e) { r.writeHead(404); r.end("not found"); return; }
    const t = p.endsWith(".html") ? "text/html; charset=utf-8" : p.endsWith(".js") ? "text/javascript; charset=utf-8" : p.endsWith(".json") ? "application/json" : p.endsWith(".mp4") ? "video/mp4" : p.endsWith(".jpg") ? "image/jpeg" : p.endsWith(".png") ? "image/png" : "text/plain; charset=utf-8";
    r.writeHead(200, { "content-type": t }); r.end(d);
  });
}).listen(port, "127.0.0.1", () => console.log("board local preview on http://localhost:" + port));
