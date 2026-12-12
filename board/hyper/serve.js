// Local static server for checking the frame: node serve.js <folder>  (http://127.0.0.1:18931/)
const http = require("http"), fs = require("fs"), path = require("path"); const root = process.argv[2];
http.createServer((q, r) => { const p = path.join(root, decodeURIComponent(q.url.split("?")[0])); fs.readFile(p, (e, d) => { if (e) { r.writeHead(404); r.end("nf"); return; } r.writeHead(200, { "content-type": p.endsWith(".html") ? "text/html; charset=utf-8" : p.endsWith(".js") ? "text/javascript" : "text/plain" }); r.end(d); }); }).listen(18931, "127.0.0.1");
