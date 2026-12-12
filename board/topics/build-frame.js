try { require(require('path').join(__dirname, '../ds/hook.js')); } catch (e) { console.warn('design-system hook not loaded: ' + e.message); } // LiMA + Marks & Channels pass on every .dc.html written (board/DESIGN-SYSTEM-MAP.md)
// Writes the RecordTopics frame from ../record-topics.json.
// Usage: node build-frame.js <out.html> <HH:MM Vilnius> <frame height>
const fs=require('fs');const [OUT,NOW,HS]=process.argv.slice(2);const H=+(HS||2000);
const D=JSON.parse(fs.readFileSync(__dirname+'/../record-topics.json','utf8'));
const C=Object.fromEntries(D.categories.map(c=>[c.key,c]));const P=D.pca;
const esc=s=>String(s).replace(/&/g,'&amp;').replace(/</g,'&lt;').replace(/>/g,'&gt;').replace(/"/g,'&quot;');
const pct=x=>(100*x).toFixed(1)+'%';
// scatter
const W=1104,SH=660,m={l:56,r:24,t:34,b:48};const pw=W-m.l-m.r,ph=SH-m.t-m.b;
const xs=D.rows.map(r=>r.pc1),ys=D.rows.map(r=>r.pc2);const x0=-0.45,x1=0.55,y0=-0.4,y1=0.55;
const X=v=>m.l+(v-x0)/(x1-x0)*pw,Y=v=>m.t+(y1-v)/(y1-y0)*ph;
const mark=(r)=>{const x=X(r.pc1),y=Y(r.pc2),c=C[r.category].color,t=`<title>${esc(r.time+' '+r.kind+' · '+r.text+' · '+C[r.category].name)}</title>`;
 if(r.kind==='Q')return `<circle cx="${x.toFixed(1)}" cy="${y.toFixed(1)}" r="6" fill="${c}" fill-opacity="0.85" stroke="#fbfaf7" stroke-width="1.2">${t}</circle>`;
 if(r.kind==='D')return `<rect x="${(x-5.5).toFixed(1)}" y="${(y-5.5).toFixed(1)}" width="11" height="11" fill="${c}" fill-opacity="0.85" stroke="#fbfaf7" stroke-width="1.2">${t}</rect>`;
 return `<path d="M${x.toFixed(1)} ${(y-7).toFixed(1)} L${(x+6.5).toFixed(1)} ${(y+5).toFixed(1)} L${(x-6.5).toFixed(1)} ${(y+5).toFixed(1)} Z" fill="${c}" fill-opacity="0.85" stroke="#fbfaf7" stroke-width="1.2">${t}</path>`;};
const ticks=[];for(let v=-0.4;v<=0.5001;v+=0.1){ticks.push(`<line x1="${X(v)}" x2="${X(v)}" y1="${m.t}" y2="${m.t+ph}" stroke="${Math.abs(v)<1e-9?'#c4c2bb':'#efede8'}" stroke-width="1"/>`);}
for(let v=-0.4;v<=0.5501;v+=0.1){ticks.push(`<line x1="${m.l}" x2="${m.l+pw}" y1="${Y(v)}" y2="${Y(v)}" stroke="${Math.abs(v)<1e-9?'#c4c2bb':'#efede8'}" stroke-width="1"/>`);}
// category centroids
const cen=D.categories.map(c=>{const rs=D.rows.filter(r=>r.category===c.key);return {c,x:rs.reduce((a,r)=>a+r.pc1,0)/rs.length,y:rs.reduce((a,r)=>a+r.pc2,0)/rs.length};});
const cenSvg=cen.map(({c,x,y})=>{const px=X(x),py=Y(y);return `<g><line x1="${px-11}" x2="${px+11}" y1="${py}" y2="${py}" stroke="${c.color}" stroke-width="3"/><line x1="${px}" x2="${px}" y1="${py-11}" y2="${py+11}" stroke="${c.color}" stroke-width="3"/></g>`;}).join('');
// a few labelled points: the most extreme row in a few directions, chosen by rule, not by hand
const LBL=[];const pick=(f,dx,dy,anchor)=>{const r=D.rows.slice().sort((a,b)=>f(b)-f(a))[0];if(LBL.find(l=>l.r===r))return;LBL.push({r,dx,dy,anchor});};
pick(r=>r.pc1,-10,-12,'end');pick(r=>r.pc2,10,4,'start');pick(r=>-r.pc1,10,-10,'start');pick(r=>-r.pc2,10,14,'start');pick(r=>-r.pc1-r.pc2,10,16,'start');pick(r=>r.pc1-r.pc2,-10,16,'end');
const short=s=>{s=s.split(' — ')[0];return s.length>44?s.slice(0,42)+'…':s;};
const lblSvg=LBL.map(({r,dx,dy,anchor})=>`<text x="${(X(r.pc1)+dx).toFixed(1)}" y="${(Y(r.pc2)+dy).toFixed(1)}" text-anchor="${anchor}" font-size="12" fill="#3a3c42">${esc(r.time+' '+short(r.text))}</text>`).join('');
const axisTxt=`<text x="${m.l}" y="${SH-12}" font-size="13" fill="#575a63">← mathematics (core maths, Lean, proofs)</text>
<text x="${m.l+pw}" y="${SH-12}" font-size="13" fill="#575a63" text-anchor="end">board, frames, layout →</text>
<text x="${m.l+pw/2}" y="${SH-12}" font-size="13" font-weight="600" fill="#1b1c20" text-anchor="middle">PC1 · ${pct(P.pc1Share)} of variance</text>
<text transform="translate(16 ${m.t+ph/2}) rotate(-90)" font-size="13" font-weight="600" fill="#1b1c20" text-anchor="middle">PC2 · ${pct(P.pc2Share)} of variance</text>
<text transform="translate(34 ${m.t}) rotate(-90)" font-size="13" fill="#575a63" text-anchor="end">decks, voice, the post →</text>
<text transform="translate(34 ${m.t+ph}) rotate(-90)" font-size="13" fill="#575a63" text-anchor="start">← internal notes and frames</text>`;
const svg=`<svg viewBox="0 0 ${W} ${SH}" width="${W}" height="${SH}" style="display: block; background: #ffffff; border: 1px solid #ebe9e3" font-family="Inter, 'Helvetica Neue', system-ui, sans-serif" role="img" aria-label="Scatter of the Record's rows on the first two principal components, coloured by category">${ticks.join('')}${cenSvg}${D.rows.map(mark).join('')}${lblSvg}${axisTxt}</svg>`;
// legend with counts as bars
const maxc=Math.max(...D.categories.map(c=>c.count));
const legend=D.categories.map(c=>`<div style="display: grid; grid-template-columns: 16px 190px 150px minmax(0, 1fr); column-gap: 12px; align-items: center; padding: 6px 0; border-bottom: 1px solid #ebe9e3">
<span style="display: block; width: 14px; height: 14px; background: ${c.color}"></span>
<span style="font-size: 15px; line-height: 20px; font-weight: 600">${esc(c.name)}</span>
<span style="display: flex; align-items: center; gap: 8px"><span style="display: block; height: 12px; width: ${Math.round(110*c.count/maxc)}px; background: ${c.color}; opacity: 0.85"></span><span style="font-family: 'IBM Plex Mono', monospace; font-size: 13px">${c.count}</span></span>
<span style="font-size: 13px; line-height: 18px; color: #3a3c42">${esc(c.line)}</span></div>`).join('');
// variance bars against shuffled data
const sb=P.shuffledBaseline;const bw=440,sc=bw/0.05;
const vb=[['PC1',P.pc1Share,sb.pc1Mean,sb.pc1Max],['PC2',P.pc2Share,sb.pc2Mean,sb.pc2Max]].map(([n,v,mn,mx])=>`<div style="display: grid; grid-template-columns: 40px minmax(0, 1fr); column-gap: 10px; row-gap: 2px; align-items: center">
<span style="font-family: 'IBM Plex Mono', monospace; font-size: 13px; font-weight: 600">${n}</span>
<div style="position: relative; width: ${bw}px; height: 22px; background: #f1efea"><span style="position: absolute; left: 0; top: 4px; height: 14px; width: ${(v*sc).toFixed(0)}px; background: #1b1c20"></span><span style="position: absolute; left: ${(mn*sc).toFixed(0)}px; top: 0; width: 2px; height: 22px; background: #c45a0c"></span><span style="position: absolute; left: ${(mx*sc).toFixed(0)}px; top: 0; width: 0; height: 22px; border-left: 2px dashed #c45a0c"></span></div>
<span></span><span style="font-size: 13px; line-height: 18px; color: #3a3c42"><b>${pct(v)}</b> of the variation · shuffled text: ${pct(mn)} on average, ${pct(mx)} at most</span></div>`).join('');
const leg2=`<div style="display: flex; flex-wrap: wrap; gap: 6px 18px; font-size: 12px; color: #575a63; align-items: center">
<span style="display: flex; gap: 6px; align-items: center"><svg width="14" height="14"><circle cx="7" cy="7" r="6" fill="#575a63"/></svg>Q · you asked</span>
<span style="display: flex; gap: 6px; align-items: center"><svg width="14" height="14"><rect x="1.5" y="1.5" width="11" height="11" fill="#575a63"/></svg>D · you decided</span>
<span style="display: flex; gap: 6px; align-items: center"><svg width="14" height="14"><path d="M7 0 L13.5 12 L0.5 12 Z" fill="#575a63"/></svg>A · agent task</span>
<span style="display: flex; gap: 6px; align-items: center"><svg width="16" height="16"><line x1="1" x2="15" y1="8" y2="8" stroke="#575a63" stroke-width="3"/><line x1="8" x2="8" y1="1" y2="15" stroke="#575a63" stroke-width="3"/></svg>centre of a category</span>
<span>· hover a mark in Play for its row</span></div>`;
const tot=P.pc1Share+P.pc2Share;
const html=`<!doctype html>
<html lang="en">
<head>
<meta charset="utf-8">
<title>Record by topic</title>
<script src="./support.js"></script>
</head>
<body>
<x-dc>
<helmet>
<link rel="stylesheet" href="https://fonts.googleapis.com/css2?family=Inter:wght@400;500;600&amp;family=IBM+Plex+Mono:wght@400;500;600&amp;display=swap">
<style>
body{margin:0}
</style>
</helmet>
<div style="width: 100%; min-height: ${H}px; box-sizing: border-box; padding: 40px 48px; background: #fbfaf7; font-family: Inter, 'Helvetica Neue', system-ui, sans-serif; color: #1b1c20; display: flex; flex-direction: column; gap: 24px">
<!--stamp--><div style="font-size: 12px; line-height: 16px; color: #575a63; border-bottom: 1px solid #ebe9e3; padding-bottom: 8px">Updated ${NOW} Vilnius time, 8 Dec · from the Record's ${D.rowCount} rows (board/gen2/build-record.js), your messages in the orchestrator log and each agent's brief · data <span style="font-family: 'IBM Plex Mono', monospace">board/record-topics.json</span> · method <span style="font-family: 'IBM Plex Mono', monospace">board/RECORD-TOPICS.md</span></div><!--/stamp-->
<div style="display: flex; flex-direction: column; gap: 6px"><span style="font-size: 12px; line-height: 16px; font-weight: 600; letter-spacing: 0.06em; color: #575a63">RECORD · BY TOPIC · companion to the Record frame</span>
<h1 style="margin: 0; font-size: 26px; line-height: 32px; font-weight: 600">Five topics. Board work separates clearly from the maths; the rest overlaps</h1>
<p style="margin: 0; font-size: 15px; line-height: 22px; color: #3a3c42; max-width: 980px">Every row of the Record, placed by the words in its full text: your message for what you asked or decided, the agent's brief for an agent task. The two axes together carry only <b>${pct(tot)}</b> of the variation in wording, a little more than shuffled text gives. Read the picture as a rough map, not as clean clusters.</p></div>
<div style="display: flex; flex-direction: column; gap: 0"><span style="font-size: 12px; font-weight: 600; letter-spacing: 0.06em; color: #575a63; padding-bottom: 6px">FIVE CATEGORIES · rows in each</span>${legend}</div>
<div style="display: flex; flex-direction: column; gap: 10px">${leg2}${svg}</div>
<div style="display: grid; grid-template-columns: repeat(2, minmax(0, 1fr)); gap: 28px">
<div style="display: flex; flex-direction: column; gap: 8px"><span style="font-size: 12px; font-weight: 600; letter-spacing: 0.06em; color: #575a63">WHAT THE AXES MEAN</span>
<p style="margin: 0; font-size: 14px; line-height: 20px"><b>PC1</b>, left to right: from mathematics (words like <i>${P.pc1.minus.slice(0,5).join(', ')}</i>) to board work (<i>${P.pc1.plus.slice(0,5).join(', ')}</i>). This is the clearest split: the board rows sit on the right.</p>
<p style="margin: 0; font-size: 14px; line-height: 20px"><b>PC2</b>, bottom to top: from internal notes and frames (<i>${P.pc2.minus.slice(0,5).join(', ')}</i>) to what is shown to others (<i>${P.pc2.plus.slice(0,5).join(', ')}</i>). It lifts the voiceover and post rows; most rows stay near the middle.</p>
<p style="margin: 0; font-size: 14px; line-height: 20px; color: #3a3c42">Gödel mathematics and the hunt for a result share their vocabulary and overlap on the left. Running the team has no words of its own and sits in the middle.</p></div>
<div style="display: flex; flex-direction: column; gap: 8px"><span style="font-size: 12px; font-weight: 600; letter-spacing: 0.06em; color: #575a63">HOW STRONG IS THIS?</span>
${vb}
<div style="font-size: 12px; color: #575a63; display: flex; gap: 14px; align-items: center"><span style="display: flex; gap: 5px; align-items: center"><span style="width: 2px; height: 12px; background: #c45a0c"></span>shuffled average</span><span style="display: flex; gap: 5px; align-items: center"><span style="width: 0; height: 12px; border-left: 2px dashed #c45a0c"></span>shuffled maximum (30 runs) · scale 0–5%</span></div>
<ul style="margin: 0; padding-left: 18px; font-size: 14px; line-height: 20px">
<li>From its position on these two axes alone, a row's category is guessed right ${Math.round(100*P.leaveOneOutNearestCentroidOnTwoAxes)}% of the time (always guessing the largest category: ${Math.round(100*P.largestCategoryShare)}%).</li>
<li>Letting the computer cluster the rows into five groups (k-means) matches these hand-made categories on ${Math.round(100*P.kmeansAgreement)}% of rows.</li>
<li>${D.rowCount} short texts and ${P.vocabulary} words: weak structure is expected. The categories are a reading aid chosen by hand, not something the analysis proved.</li></ul></div></div>
<p style="margin: 0; font-size: 12px; line-height: 18px; color: #575a63">Method: TF-IDF word weights (words in at least 3 and at most half of the rows), each row scaled to length 1, principal components computed in Node by eigen-decomposition (board/topics/pca.js). Categories assigned by hand from the full texts (board/topics/categories.js). Orchestrator decisions with no message of yours behind them are placed by their one-line text only.</p>
</div>
</x-dc>
<script type="text/x-dc" data-dc-script data-props='{"$preview":{"width":1200,"height":${H}}}'>
class Component extends DCLogic {
renderVals() { return {}; }
}
</script>
</body>
</html>
`;
fs.writeFileSync(OUT,html);console.log('ok',OUT);
