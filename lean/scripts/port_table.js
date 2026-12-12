// Regenerate the port table in ASSEMBLY.md from port-notes logs (latest status per module) and -- PORT counts.
const fs=require('fs');const order=fs.readFileSync('port-notes/order.txt','utf8').trim().split(/\s+/);
const st={};for(const d of ['port-notes/run1','port-notes/run2','port-notes/run3']){try{for(const l of fs.readFileSync(d+'/summary.txt','utf8').split('\n')){const m=l.match(/^(PASS|FAIL|BLOCKED) (\w+)(.*)/);if(m)st[m[2]]=[m[1],m[3].trim()];}}catch(e){}}
for(const f of fs.readdirSync('port-notes/logs').filter(f=>f.endsWith('.log'))){const m=f.slice(0,-4);const s=fs.readFileSync('port-notes/logs/'+f,'utf8');const t=fs.statSync('port-notes/logs/'+f).mtimeMs;
 const r1='port-notes/run1/'+f;const t1=fs.existsSync(r1)?fs.statSync(r1).mtimeMs:0;if(t>=t1||!st[m])st[m]=[/Build completed successfully/.test(s)?'PASS':'FAIL','(rebuilt after fix)'];}
const rows=order.map(m=>{const src=fs.readFileSync('Vendor/MlgrahamDimitrov/'+m+'.lean','utf8').split('\n');const port=src.filter((l,i)=>i>2&&/PORT/.test(l));
 const kinds=[...new Set(port.map(l=>l.replace(/.*PORT: */,'').slice(0,60)))].join('; ');const s=st[m]||['not built',''];
 return `| ${m} | ${s[0]} | ${s[1]} | ${port.length} | ${kinds||'—'} |`;});
const tbl='| File | Builds | Note | Lines changed (`-- PORT`) | Fix |\n|---|---|---|---|---|\n'+rows.join('\n');
const pass=order.filter(m=>(st[m]||[])[0]==='PASS').length;
let a=fs.readFileSync('ASSEMBLY.md','utf8');a=a.replace(/<!--PT-->[\s\S]*<!--\/PT-->|PORT_TABLE_PLACEHOLDER/,'<!--PT-->\n**'+pass+' of 76 build** (the 10 earlier files also build).\n\n'+tbl+'\n<!--/PT-->');fs.writeFileSync('ASSEMBLY.md',a);console.log('pass',pass);
