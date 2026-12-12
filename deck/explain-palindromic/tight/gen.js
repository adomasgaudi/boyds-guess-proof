// Builds the narrated widget fragments (Kokoro Opus clip embedded as base64) and full test pages.
// Usage: node gen.js   (run in this folder). Writes <id>.widget.html and <id>.test.html. Plays nothing.
const fs = require('fs');
const STYLE = `<style>.playing .seg{opacity:.22;transition:opacity .35s}.playing .seg.on{opacity:1}.cap{font-size:15px;line-height:1.6;color:var(--text-secondary);padding:2px 8px;margin:0 -8px;border-radius:6px;transition:background .3s}.cap.on{background:var(--bg-accent);color:var(--text-primary)}</style>`;
const BAR = `<div style="display:flex;align-items:center;gap:12px;margin:0 0 12px"><button id="pb"><i class="ti ti-player-play" aria-hidden="true"></i> Play narration</button><span id="pm" style="font-size:13px;color:var(--text-secondary)"></span></div>`;
const PLAYER = `(function(){const PL='<i class="ti ti-player-play" aria-hidden="true"></i> Play narration',ST='<i class="ti ti-player-stop" aria-hidden="true"></i> Stop';
const R=document.getElementById('nr'),B=document.getElementById('pb'),M=document.getElementById('pm');let ctx=null,buf=null,src=null,el=null,t0=0,on=false,raf=0,cur=-1;
const clr=()=>R.querySelectorAll('.on').forEach(e=>e.classList.remove('on'));
const mark=k=>{if(k===cur)return;cur=k;clr();if(k<0)return;T[k][0].split(' ').forEach(d=>{const e=document.getElementById(d);if(e)e.classList.add('on');});};
const bytes=()=>{const s=atob(A),u=new Uint8Array(s.length);for(let i=0;i<s.length;i++)u[i]=s.charCodeAt(i);return u;};
const now=()=>el?el.currentTime:ctx.currentTime-t0;
const tick=()=>{if(!on)return;const t=now();let k=-1;for(let i=0;i<T.length;i++)if(t>=T[i][1]-0.05)k=i;mark(k);raf=requestAnimationFrame(tick);};
const stop=()=>{on=false;cancelAnimationFrame(raf);try{if(src)src.stop();}catch(e){}src=null;if(el){el.pause();el.currentTime=0;}cur=-1;clr();R.classList.remove('playing');B.innerHTML=PL;};
async function start(){try{if(!ctx)ctx=new(window.AudioContext||window.webkitAudioContext)();await ctx.resume();if(!buf)buf=await ctx.decodeAudioData(bytes().buffer);src=ctx.createBufferSource();src.buffer=buf;src.connect(ctx.destination);src.onended=()=>{if(on)stop();};t0=ctx.currentTime+0.05;src.start(t0);}
catch(e){el=el||new Audio('data:audio/ogg;base64,'+A);el.onended=()=>{if(on)stop();};await el.play();}}
B.onclick=async()=>{if(on){stop();return;}M.textContent='';on=true;R.classList.add('playing');B.innerHTML=ST;try{await start();tick();}catch(e){stop();M.textContent='Audio could not play here. Use the mp3 file instead.';}};})();`;

const W = {};
W.w1 = { segs: [['c1',0.35],['c2',4.15],['seq',8],['g-circ',13.11],['g-out g-in lo li',18.78],['g-lines g-out g-in',24.35],['g-on lu',26.31],['pre',28.74]],
sr: 'Narrated interactive plot: polynomial coefficients and their roots around the unit circle, with mirror pairs joined.',
body: `<div id="c1" class="seg cap">A polynomial is a list of whole numbers, called coefficients.</div>
<div id="c2" class="seg cap" style="margin-bottom:12px">It is a palindrome when the list reads the same from both ends.</div>
<div id="pre" class="seg" style="display:flex;flex-wrap:wrap;gap:8px;align-items:center;margin:0 0 6px">
<input id="co" type="text" value="1 1 0 -1 -1 -1 -1 -1 0 1 1" style="flex:1;min-width:220px;font-family:var(--font-mono)" oninput="document.getElementById('err').textContent=''">
<button onclick="go()">Plot roots</button><button onclick="setc('1 1 0 -1 -1 -1 -1 -1 0 1 1')">Lehmer</button><button onclick="setc('1 -3 1')">1 −3 1</button><button onclick="setc('1 1 0 -1')">Boyd's cubic</button></div>
<div id="err" style="font-size:13px;color:var(--text-danger);min-height:18px"></div>
<div id="seq" class="seg"><div id="pal" style="font-size:15px;margin:0 0 4px"></div><div id="sq" style="font-family:var(--font-mono);font-size:13px;color:var(--text-secondary);white-space:pre"></div></div>
<svg id="pl" width="100%" viewBox="0 0 680 370" role="img"><title>Roots and unit circle</title><desc>Root plot</desc></svg>
<div style="display:flex;flex-wrap:wrap;gap:16px;font-size:12px;color:var(--text-secondary)">
<span id="lo" class="seg" style="display:flex;align-items:center;gap:4px"><span style="width:10px;height:10px;border-radius:50%;background:#D85A30"></span>outside</span>
<span id="li" class="seg" style="display:flex;align-items:center;gap:4px"><span style="width:10px;height:10px;border-radius:2px;background:#1D9E75"></span>inside</span>
<span id="lu" class="seg" style="display:flex;align-items:center;gap:4px"><span style="width:10px;height:10px;transform:rotate(45deg);background:#7F77DD"></span>on the circle (its own mirror)</span>
<span id="cnt"></span></div>`,
pre: `function setc(s){document.getElementById('co').value=s;document.getElementById('err').textContent='';go();}
function mul(a,b){return [a[0]*b[0]-a[1]*b[1],a[0]*b[1]+a[1]*b[0]];}
function dv(a,b){const d=b[0]*b[0]+b[1]*b[1];return [(a[0]*b[0]+a[1]*b[1])/d,(a[1]*b[0]-a[0]*b[1])/d];}
function roots(c){const n=c.length-1;const a=c.map(x=>x/c[0]);let z=[],p=[1,0];for(let k=0;k<n;k++){p=mul(p,[0.4,0.9]);z.push(p.slice());}
for(let it=0;it<800;it++){for(let i=0;i<n;i++){let v=[1,0];for(let k=1;k<=n;k++){v=mul(v,z[i]);v=[v[0]+a[k],v[1]];}
let d=[1,0];for(let j=0;j<n;j++){if(j!==i)d=mul(d,[z[i][0]-z[j][0],z[i][1]-z[j][1]]);}
const q=dv(v,d);z[i]=[z[i][0]-q[0],z[i][1]-q[1]];}}return z;}
function go(){const raw=document.getElementById('co').value.trim().split(/[\\s,]+/).filter(x=>x.length);const err=document.getElementById('err');
if(raw.some(x=>!/^[-−]?\\d+$/.test(x))){err.textContent='Use whole numbers separated by spaces.';return;}
let c=raw.map(x=>parseInt(x.replace('−','-'),10));while(c.length&&c[0]===0)c.shift();while(c.length&&c[c.length-1]===0)c.pop();
if(c.length<2){err.textContent='Enter at least two non-zero coefficients.';return;}
if(c.length>17){err.textContent='Keep it to 16 or fewer degrees.';return;}
const n=c.length-1;const pal=c.every((v,i)=>v===c[n-i])||c.every((v,i)=>v===-c[n-i]);
document.getElementById('pal').innerHTML=pal?'<span style="color:var(--text-success)">Reads the same backwards: roots pair up</span>':'<span style="color:var(--text-danger)">Does not read the same backwards: no pairing</span>';
document.getElementById('sq').textContent='forwards  '+c.join(' ')+'\\nbackwards '+c.slice().reverse().join(' ');
const z=roots(c),cx=340,cy=180,S=105,lim=1.62;let L='',O='',I='',U='',o=0,i=0,u=0;
const P=r=>{const m=Math.hypot(r[0],r[1]),f=m>lim?lim/m:1;return [cx+S*r[0]*f,cy-S*r[1]*f];};
z.forEach(r=>{const m=Math.hypot(r[0],r[1]),p=P(r);
if(Math.abs(m-1)<1e-6){u++;U+='<rect x="'+(p[0]-5)+'" y="'+(p[1]-5)+'" width="10" height="10" fill="#7F77DD" transform="rotate(45 '+p[0]+' '+p[1]+')"/>';}
else if(m>1){o++;O+='<circle cx="'+p[0]+'" cy="'+p[1]+'" r="6" fill="#D85A30"/>';const B=P([r[0]/(m*m),r[1]/(m*m)]);L+='<line x1="'+p[0]+'" y1="'+p[1]+'" x2="'+B[0]+'" y2="'+B[1]+'" stroke="#888780" stroke-width="1.2" stroke-dasharray="4 3"/>';}
else{i++;I+='<rect x="'+(p[0]-5)+'" y="'+(p[1]-5)+'" width="10" height="10" rx="2" fill="#1D9E75"/>';}});
document.getElementById('pl').innerHTML='<title>Roots and unit circle</title><desc>Root plot</desc><line x1="140" y1="'+cy+'" x2="540" y2="'+cy+'" stroke="var(--b)" stroke-width="0.5"/><line x1="'+cx+'" y1="10" x2="'+cx+'" y2="350" stroke="var(--b)" stroke-width="0.5"/><g id="g-circ" class="seg"><circle cx="'+cx+'" cy="'+cy+'" r="'+S+'" fill="none" stroke="var(--t)" stroke-width="1.2"/><text class="ts" x="'+(cx+S+8)+'" y="'+(cy-8)+'">unit circle</text></g><g id="g-lines" class="seg">'+L+'</g><g id="g-out" class="seg">'+O+'</g><g id="g-in" class="seg">'+I+'</g><g id="g-on" class="seg">'+U+'</g>';
document.getElementById('cnt').textContent=o+' outside · '+i+' inside · '+u+' on the circle';}
go();` };

W.w2 = { segs: [['c1',0.35],['c2',6.08],['lb',8.59],['lb lm',13.62],['lb lo',18.31],['rb',22.27],['rb rm',25.72],['rb ro',29.09]],
sr: "Narrated diagram of the two halves of Boyd's guess: palindromic and non-palindromic polynomials.",
body: `<div id="c1" class="seg cap">Boyd's guess: the roots of a whole-number polynomial cannot all crowd too close to the circle.</div>
<div id="c2" class="seg cap" style="margin-bottom:8px">Boyd's cubic sits exactly on the limit.</div>
<svg width="100%" viewBox="0 0 680 290" role="img"><title>The two halves of Boyd's guess</title><desc>Palindromes have mirrored roots, at most half outside, and may have roots on the circle; the rest have no mirror rule and contain the extreme case.</desc>
<g id="lb" class="seg"><g class="c-teal"><rect x="40" y="20" width="290" height="250" rx="12" stroke-width="0.5"/><text class="th" x="185" y="48" text-anchor="middle">Palindromic half</text><text class="ts" x="185" y="66" text-anchor="middle">Lehmer-type polynomials</text></g></g>
<g id="rb" class="seg"><g class="c-coral"><rect x="350" y="20" width="290" height="250" rx="12" stroke-width="0.5"/><text class="th" x="495" y="48" text-anchor="middle">Non-palindromic half</text><text class="ts" x="495" y="66" text-anchor="middle">Everything else</text></g></g>
<g id="lm" class="seg"><circle cx="110" cy="150" r="42" fill="none" stroke="var(--t)" stroke-width="1"/><circle cx="168" cy="150" r="5" fill="#D85A30"/><rect x="72" y="146" width="8" height="8" rx="2" fill="#1D9E75"/><line x1="80" y1="150" x2="163" y2="150" stroke="#888780" stroke-width="1" stroke-dasharray="4 3"/>
<text class="ts" x="190" y="120">Every outside root</text><text class="ts" x="190" y="136">has a partner inside</text><text class="ts" x="190" y="164">So at most half</text><text class="ts" x="190" y="180">can be outside</text></g>
<g id="lo" class="seg"><rect x="105" y="103" width="8" height="8" fill="#7F77DD" transform="rotate(45 109 107)"/><rect x="105" y="189" width="8" height="8" fill="#7F77DD" transform="rotate(45 109 193)"/><rect x="135" y="114" width="8" height="8" fill="#7F77DD" transform="rotate(45 139 118)"/><rect x="135" y="178" width="8" height="8" fill="#7F77DD" transform="rotate(45 139 182)"/>
<text class="ts" x="60" y="230">Roots may sit on the circle,</text><text class="ts" x="60" y="246">which makes it slippery</text></g>
<g id="rm" class="seg"><circle cx="420" cy="150" r="42" fill="none" stroke="var(--t)" stroke-width="1"/><circle cx="458" cy="124" r="5" fill="#D85A30"/><circle cx="458" cy="176" r="5" fill="#D85A30"/><rect x="391" y="146" width="8" height="8" rx="2" fill="#1D9E75"/>
<text class="ts" x="490" y="120">No mirror rule</text><text class="ts" x="490" y="136">Most roots can be</text><text class="ts" x="490" y="152">outside the circle</text><text class="ts" x="490" y="180">Never a root on it</text></g>
<g id="ro" class="seg"><text class="ts" x="370" y="230">The extreme case, Boyd's cubic,</text><text class="ts" x="370" y="246">lives in this half</text></g></svg>`, pre: '' };

W.w3 = { segs: [['c1',0.35],['tg',5.7],['r1',8.88],['r2',12.97],['r3',18.91],['r4 tg',21.2],['r5 tg',27.16],['c2',32.95]],
sr: "Narrated race chart of proven lower bounds for palindromic polynomials against Boyd's target.",
style: `<style>.rw{display:grid;grid-template-columns:190px minmax(0,1fr);gap:10px;align-items:center;margin:0 0 12px;font-size:13px}.tr{position:relative;height:22px}.br{height:22px;border-radius:0 4px 4px 0}.lb{font-size:12px;color:var(--text-secondary)}</style>`,
body: `<div id="c1" class="seg cap" style="margin-bottom:10px">Each bar is a guaranteed distance from the circle. A longer bar is a stronger promise.</div>
<div id="race" style="position:relative;padding:4px 0 0"></div>
<div style="display:flex;flex-wrap:wrap;gap:16px;font-size:12px;color:var(--text-secondary);margin:4px 0 10px">
<span style="display:flex;align-items:center;gap:4px"><span style="width:10px;height:10px;border-radius:2px;background:#888780"></span>earlier results</span>
<span style="display:flex;align-items:center;gap:4px"><span style="width:10px;height:10px;border-radius:2px;background:#378ADD"></span>ours</span>
<span style="display:flex;align-items:center;gap:4px"><span style="width:10px;height:10px;border-radius:2px;border:1px dashed #888780"></span>special case only</span>
<span style="display:flex;align-items:center;gap:4px"><span style="width:14px;border-top:2px dashed #D85A30"></span>Boyd's target</span></div>
<div id="c2" class="seg cap">Also proved: Boyd's guess holds outright for palindromes with at most about 37% of roots outside. Still open: between about 37% and 50%.</div>`,
pre: `const rows=[['r1','Dimitrov 2019','all polynomials',0.1733,'#888780',0],['r2','shou, Nov 2026','unrefereed preprint',0.3723,'#888780',0],['r3','Ours, earlier','first version',0.3794,'#85B7EB',0],['r4','Ours, now','every palindrome',0.38795,'#378ADD',0],['r5','Pritsker 2021','only if no root on circle',0.4407,'#888780',1]];
const max=0.46,target=0.4218;let h='';
rows.forEach(r=>{const w=(r[3]/max*100).toFixed(1);
h+='<div id="'+r[0]+'" class="rw seg"><div><div style="font-weight:500">'+r[1]+'</div><div class="lb">'+r[2]+'</div></div><div class="tr"><div class="br" style="width:'+w+'%;'+(r[5]?'border:1.5px dashed '+r[4]+';background:transparent':'background:'+r[4])+'"></div><span class="lb" style="position:absolute;left:calc('+w+'% + 6px);top:3px">'+r[3]+'</span></div></div>';});
h+='<div id="tg" class="seg" style="position:absolute;top:0;bottom:0;left:0;right:0;pointer-events:none"><div style="position:absolute;top:0;bottom:24px;left:calc(200px + (100% - 200px)*'+(target/max)+');border-left:2px dashed #D85A30"></div><span class="lb" style="position:absolute;bottom:2px;left:calc(200px + (100% - 200px)*'+(target/max)+' - 64px)">Boyd target 0.4218</span></div><div style="height:22px"></div>';
document.getElementById('race').innerHTML=h;` };

const DEFS = `<defs><marker id="arrow" viewBox="0 0 10 10" refX="8" refY="5" markerWidth="6" markerHeight="6" orient="auto-start-reverse"><path d="M2 1L8 5L2 9" fill="none" stroke="context-stroke" stroke-width="1.5" stroke-linecap="round" stroke-linejoin="round"/></marker></defs>`;
W.w4a = { segs: [['c1',0.35],['rt',2.64],['ra',4.49],['st',6.18],['st cp',10.21],['c3 st',21.38]],
sr: "Narrated picture of Dimitrov's trick: roots become spikes of a hedgehog whose electric capacity must reach a minimum.",
body: `<div id="c1" class="seg cap" style="margin-bottom:6px">The proof starts with a trick from Dimitrov's 2019 paper.</div>
<svg width="100%" viewBox="0 0 680 290" role="img"><title>Dimitrov's hedgehog</title><desc>Roots near the circle are raised to a power and drawn as spikes from the centre; as a metal star it must hold a charge of at least 1.</desc>${DEFS}
<g id="rt" class="seg"><circle cx="170" cy="130" r="60" fill="none" stroke="var(--t)" stroke-width="1"/><circle cx="236" cy="122" r="4" fill="#D85A30"/><circle cx="156" cy="66" r="4" fill="#D85A30"/><circle cx="122" cy="178" r="4" fill="#D85A30"/>
<rect x="215" y="161" width="7" height="7" fill="#7F77DD" transform="rotate(45 218 165)"/><rect x="107" y="112" width="7" height="7" fill="#7F77DD" transform="rotate(45 110 116)"/><text class="ts" x="170" y="226" text-anchor="middle">Roots near the circle</text></g>
<g id="ra" class="seg"><line x1="262" y1="130" x2="322" y2="130" class="arr" marker-end="url(#arrow)"/><text class="ts" x="292" y="114" text-anchor="middle">raise</text></g>
<g id="st" class="seg"><g stroke="#BA7517" stroke-width="2.5" stroke-linecap="round"><line x1="440" y1="130" x2="530" y2="104"/><line x1="440" y1="130" x2="420" y2="44"/><line x1="440" y1="130" x2="366" y2="192"/><line x1="440" y1="130" x2="500" y2="184"/><line x1="440" y1="130" x2="372" y2="110"/><line x1="440" y1="130" x2="470" y2="62"/></g>
<circle cx="440" cy="130" r="4" fill="var(--p)"/><text class="ts" x="440" y="226" text-anchor="middle">Hedgehog: one spike per root</text></g>
<g id="cp" class="seg"><g fill="#EF9F27" opacity="0.7"><circle cx="530" cy="104" r="3.5"/><circle cx="420" cy="44" r="3.5"/><circle cx="366" cy="192" r="3.5"/><circle cx="500" cy="184" r="3.5"/><circle cx="372" cy="110" r="3.5"/><circle cx="470" cy="62" r="3.5"/></g>
<text class="ts" x="440" y="248" text-anchor="middle">As a metal star, it must hold</text><text class="ts" x="440" y="264" text-anchor="middle">a charge of at least 1</text></g></svg>
<div id="c3" class="seg cap">If every root sat close to the circle, every spike would be short, and the star would hold too little charge. That cannot happen.</div>`, pre: '' };

W.w4b = { segs: [['ob',0.15],['nb',3.19],['ib',10.13],['c4',18.52]],
sr: 'Narrated diagram of our improvement: Theorem J uses every spike length, checked by interval arithmetic.',
body: `<svg width="100%" viewBox="0 0 680 120" role="img"><title>Our improvement</title><desc>Older estimate uses the longest spike; our Theorem J uses every spike length with an optimised test function; interval arithmetic checks the bounds.</desc>${DEFS}
<g id="ob" class="seg"><g class="c-gray"><rect x="40" y="20" width="180" height="80" rx="8" stroke-width="0.5"/><text class="th" x="130" y="50" text-anchor="middle">Older estimate</text><text class="ts" x="130" y="72" text-anchor="middle">Uses the longest spike</text></g></g>
<g id="nb" class="seg"><line x1="222" y1="60" x2="246" y2="60" class="arr" marker-end="url(#arrow)"/><g class="c-blue"><rect x="250" y="20" width="180" height="80" rx="8" stroke-width="0.5"/><text class="th" x="340" y="44" text-anchor="middle">Our Theorem J</text><text class="ts" x="340" y="64" text-anchor="middle">Uses every spike length</text><text class="ts" x="340" y="82" text-anchor="middle">Optimised test function</text></g></g>
<g id="ib" class="seg"><line x1="432" y1="60" x2="456" y2="60" class="arr" marker-end="url(#arrow)"/><g class="c-teal"><rect x="460" y="20" width="180" height="80" rx="8" stroke-width="0.5"/><text class="th" x="550" y="50" text-anchor="middle">Interval arithmetic</text><text class="ts" x="550" y="72" text-anchor="middle">Computer-checked bounds</text></g></g></svg>
<div id="c4" class="seg cap" style="margin-top:8px">Caveats: not refereed and not checked by a human. The proof relies on two cited steps: the chart lemma (C) and Dimitrov's reduction (D).</div>`, pre: '' };

for (const [id, w] of Object.entries(W)) {
  const b64 = fs.readFileSync(id + '.ogg').toString('base64');
  const frag = `<h2 class="sr-only">${w.sr}</h2>\n${STYLE}${w.style || ''}\n<div id="nr">\n${BAR}\n${w.body}\n</div>\n<script>\n${w.pre}\nconst T=${JSON.stringify(w.segs)};\n${PLAYER}\n</script>\n<script>var A="${b64}";</script>`;
  fs.writeFileSync(id + '.widget.html', frag);
  fs.writeFileSync(id + '.test.html', `<!doctype html><html><head><meta charset="utf-8"><title>${id}</title><style>:root{--text-primary:#1a1a1a;--text-secondary:#666;--bg-accent:#dbe9fb;--text-danger:#c00;--text-success:#080;--t:#666;--b:#ccc;--p:#222;--font-mono:monospace}body{font-family:sans-serif;max-width:680px;margin:20px auto}.sr-only{position:absolute;width:1px;height:1px;overflow:hidden;clip:rect(0 0 0 0)}.ts{font-size:12px;fill:#666}.th{font-size:14px;font-weight:500;fill:#222}.c-gray>rect,.c-teal>rect,.c-coral>rect,.c-blue>rect{fill:#eee;stroke:#999}</style></head><body>${frag}</body></html>`);
  console.log(id, 'audio b64', b64.length, 'widget', fs.statSync(id + '.widget.html').size);
}
