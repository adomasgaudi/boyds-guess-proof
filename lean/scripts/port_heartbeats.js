// Usage: node scripts/port_heartbeats.js <Module> <log>  — for every heartbeat-timeout error in the
// log, put `set_option maxHeartbeats 1600000 in -- PORT` before the enclosing declaration (above its docstring).
const fs=require('fs');const [mod,log]=process.argv.slice(2);const f=`Vendor/MlgrahamDimitrov/${mod}.lean`;
const L=fs.readFileSync(f,'utf8').split('\n');const lines=new Set();
for(const m of fs.readFileSync(log,'utf8').matchAll(new RegExp(mod+"[.]lean:([0-9]+):[0-9]+: [(]deterministic[)] timeout","g")))lines.add(+m[1]);
const starts=new Set();const decl=/^(private |protected |noncomputable |@\[[^\]]*\] )*(theorem|lemma|def|instance|abbrev)\b/;
for(const ln of lines){let i=ln-1;while(i>=0&&!decl.test(L[i]))i--;if(i<0)continue;
 let j=i;if(j>0&&/-\/\s*$/.test(L[j-1])){j--;while(j>=0&&!L[j].startsWith('/--'))j--;}
 if(j>0&&L[j-1].startsWith('set_option maxHeartbeats'))continue;starts.add(j);}
[...starts].sort((a,b)=>b-a).forEach(j=>L.splice(j,0,'set_option maxHeartbeats 1600000 in -- PORT: timed out at 200000 on Lean 4.36'));
fs.writeFileSync(f,L.join('\n'));console.log(mod,'inserted',starts.size,'at',[...starts].map(x=>x+1).join(','));
