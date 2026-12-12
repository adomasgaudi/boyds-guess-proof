// Static server for the explainer quality map. Usage: node serve.js [port]
const http = require('http'), fs = require('fs'), path = require('path');
const port = +process.argv[2] || 8802;
const T = { '.html': 'text/html; charset=utf-8', '.json': 'application/json', '.js': 'text/javascript' };
http.createServer((q, r) => {
  let name = decodeURIComponent(q.url.split('?')[0]).split('/').filter(s => s && s !== '..').join('/') || 'index.html';
  const f = path.join(__dirname, name);
  fs.readFile(f, (e, b) => {
    if (e) { r.writeHead(404); return r.end('not found'); }
    r.writeHead(200, { 'content-type': T[path.extname(f)] || 'application/octet-stream', 'cache-control': 'no-store' });
    r.end(b);
  });
}).listen(port, () => console.log('http://localhost:' + port));
