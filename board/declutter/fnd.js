const fs=require('fs');const f='out/Findings.dc.html';let s=fs.readFileSync(f,'utf8');
const L=s.split('\n');
const m=s.match(/<script type="text\/x-dc"[^>]*>([\s\S]*?)<\/script>/);
global.DCLogic=class{constructor(){this.state={};this.props={}}setState(){}};const C=new Function(m[1]+";return Component")();const c=new C();if(!c.state)c.state={};const STAND=c.renderVals().standLine;
const take=(a)=>{const n=s.split(a).length-1;if(n!==1)throw new Error('count '+n+' '+a.slice(0,80));s=s.replace(a,'');return a;};
const strip=x=>x.trim().replace(/^<(p|span)[^>]*>/,'').replace(/<\/(p|span)>$/,'');
const par=" (saved 18:44 Vilnius, 285 rows, absolute log scales S and I; “ours” and “outside” from each row's Kind cell)";
take(par);
const st='FINDINGS.md</span></div><!--/stamp-->';if(s.split(st).length!==2)throw new Error('stamp');
s=s.replace(st,'FINDINGS.md</span> · <b style="color: #1b1c20">notes ▶</b></div><!--/stamp-->');
take(L[23]+'\n');take(L[55]+'\n');
if(!L[57].startsWith('<div style="display: grid; grid-template-columns: repeat(2')||L[68]!=='</div>')throw new Error('block bounds');
take(L.slice(57,69).join('\n')+'\n');
take('scroll inside this box · ');
fs.writeFileSync(f,s);
const rows=L.slice(58,67).map(x=>x.replace(/grid-column: 1 \/ -1; /,''));
const spec={for:'Findings.dc.html',forTitle:'RESULTS · All findings',moved:'18:56',sections:[
 {h:'What it says',items:['<b>Where we stand (ours only):</b> '+STAND+' <i>(as computed in the 18:45 build)</i>']},
 {h:'How to read it',items:[strip(L[23]),strip(L[55]),'scroll inside this box']},
 {h:'Sources and method',items:[par.trim()]},
 {h:'Links',items:rows}]};
fs.writeFileSync('specs/Findings.json',JSON.stringify(spec,null,1));
