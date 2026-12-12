const fs=require('fs');const d=fs.readFileSync(__dirname+'/hooks.json','utf8');
fs.writeFileSync(__dirname+'/index.html',fs.readFileSync(__dirname+'/page.html','utf8').replace('/*DATA*/null',d.replace(/<\//g,'<\\/')));
