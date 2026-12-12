const fs=require('fs'),vm=require('vm');for(const d of process.argv.slice(2))for(const f of fs.readdirSync(d).filter(f=>f.endsWith('.html'))){const s=fs.readFileSync(d+'/'+f,'utf8');const m=s.match(/<script type="text\/x-dc"[^>]*>([\s\S]*?)<\/script>/);if(!m){continue;}
try{new vm.Script(m[1]);}catch(e){console.log('SYNTAX',d+'/'+f,e.message,(e.stack.split('\n')[1]||'').slice(0,150));}}
