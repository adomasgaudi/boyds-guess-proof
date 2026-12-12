const http=require("http"),fs=require("fs"),path=require("path");const root=process.argv[2];
http.createServer((q,r)=>{const p=path.join(root,decodeURIComponent(q.url.split("?")[0]));fs.readFile(p,(e,d)=>{if(e){r.writeHead(404);r.end("nf");return;}r.writeHead(200,{"content-type":p.endsWith(".html")?"text/html; charset=utf-8":"text/plain"});r.end(d);});}).listen(18923,"127.0.0.1");
