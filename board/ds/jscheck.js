// Syntax-check every inline script of each frame: node board/ds/jscheck.js <files>
const fs=require('fs'),vm=require('vm');let bad=0;
for(const f of process.argv.slice(2)){const h=fs.readFileSync(f,'utf8');const re=/<script(?![^>]*\bsrc=)[^>]*>([\s\S]*?)<\/script>/g;let m,i=0;
 while((m=re.exec(h))){i++;try{new vm.Script(m[1]);}catch(e){bad++;console.log('BAD',require('path').basename(f),'script',i,e.message);}}}
console.log(bad?bad+' bad scripts':'all scripts parse');process.exitCode=bad?1:0;
