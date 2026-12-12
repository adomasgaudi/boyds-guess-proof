// post/liar-mandelbrot.js — computes the visual for POST-DRAFT-1.
// Run: node post/liar-mandelbrot.js   → writes post/liar-mandelbrot.png (raster) and post/liar-mandelbrot.svg (raster + labels)
// Every pixel is computed here; nothing is decorative.
//   Top panel:  the Mandelbrot set in the c-plane (escape time, 2×2 supersampled).
//   Bottom:     the orbit (bifurcation) diagram of z ↦ z² + c on the real line, same c axis.
//   The doubled liar σ_p ≡ ¬(c_p ⊗ Tσ ⊗ Tσ) with product conjunction ⊗ has revision x ↦ 1 − p·x²,
//   conjugate by z = −p·x to z ↦ z² + c with c = −p (explore/EXPLORE-1.md §1). So p ∈ [0,1] is c ∈ [−1,0].
//   Insets: filled Julia set of z² − 1 (the classical liar, p = 1) with its 2-cycle {0, −1};
//           filled Julia set of z² (the product truth-teller τ ≡ Tτ ∧ Tτ), whose boundary is the unit circle.
const fs = require('fs'), zlib = require('zlib'), path = require('path');
const OUT = __dirname;

// ---------- palette (Marks & Channels, light) ----------
const hex = h => [parseInt(h.slice(1,3),16), parseInt(h.slice(3,5),16), parseInt(h.slice(5,7),16)];
const SURF = hex('#fbfaf7'), INK = hex('#1b1c20'), MUTED = hex('#575a63'), RULE = hex('#d8d6cf');
const SEQ = ['#e3eef8','#a9cde6','#6aa8d3','#2f78b5','#0b4a86'].map(hex);
const VERM = hex('#d55e00'), BLUE = hex('#0072b2'), STRIP = hex('#e3eef8');
const mix = (a,b,t) => a.map((v,i)=>v+(b[i]-v)*t);
function ramp(t){ // t in [0,1]: surface → seq-5
  const stops=[SURF,...SEQ]; t=Math.max(0,Math.min(1,t))*(stops.length-1);
  const i=Math.min(stops.length-2,Math.floor(t)); return mix(stops[i],stops[i+1],t-i);
}

// ---------- geometry ----------
const W = 1600;
const RE0 = -2.0, RE1 = 0.5, S = W/(RE1-RE0);          // 640 px per unit
const IM = 1.15, MH = Math.round(2*IM*S);               // 1472
const GAP = 48, OH = 440, Z0 = 2.0;                     // orbit panel: z ∈ [−2, 2]
const H = MH + GAP + OH;
const img = new Float32Array(W*H*3);
const put=(x,y,c)=>{ if(x<0||y<0||x>=W||y>=H) return; const k=(y*W+x)*3; img[k]=c[0]; img[k+1]=c[1]; img[k+2]=c[2]; };
const blend=(x,y,c,a)=>{ if(x<0||y<0||x>=W||y>=H) return; const k=(y*W+x)*3; for(let i=0;i<3;i++) img[k+i]+= (c[i]-img[k+i])*a; };
for(let i=0;i<W*H;i++){ img[3*i]=SURF[0]; img[3*i+1]=SURF[1]; img[3*i+2]=SURF[2]; }

let iterCount = 0;
// smooth escape time for z²+c from z0
function escape(zr,zi,cr,ci,max){
  for(let n=0;n<max;n++){ const r2=zr*zr+zi*zi; if(r2>256){ iterCount+=n; return n+1-Math.log2(Math.log2(r2)/2)*1; } const t=zr*zr-zi*zi+cr; zi=2*zr*zi+ci; zr=t; }
  iterCount+=max; return -1;
}
function shadeEscape(v,max){ return v<0 ? INK : ramp(Math.pow(Math.min(1,v/60),0.8)); }

// ---------- Mandelbrot panel ----------
const MAXM = 400;
for(let y=0;y<MH;y++) for(let x=0;x<W;x++){
  let acc=[0,0,0];
  for(const [dx,dy] of [[.25,.25],[.75,.25],[.25,.75],[.75,.75]]){
    const cr=RE0+(x+dx)/S, ci=IM-(y+dy)/S;
    const c=shadeEscape(escape(0,0,cr,ci,MAXM),MAXM); acc=acc.map((v,i)=>v+c[i]/4);
  }
  put(x,y,acc);
}
const cx = c => Math.round((c-RE0)*S), cyM = im => Math.round((IM-im)*S);
// liar segment c ∈ [−1, 0] on the real axis, drawn in vermillion
for(let x=cx(-1);x<=cx(0);x++) for(let d=-3;d<=3;d++) put(x,cyM(0)+d,VERM);
const square=(x,y,r,c,border)=>{ for(let i=-r-(border?2:0);i<=r+(border?2:0);i++) for(let j=-r-(border?2:0);j<=r+(border?2:0);j++) put(x+i,y+j,(Math.abs(i)>r||Math.abs(j)>r)?border:c); };
square(cx(-1),cyM(0),9,VERM,SURF); square(cx(-0.75),cyM(0),7,SURF,VERM); square(cx(0),cyM(0),7,SURF,VERM);

// ---------- insets: filled Julia sets ----------
function julia(x0,y0,w,h,re0,re1,cr,ci,marks){
  const s=w/(re1-re0), im0=h/2/s;
  for(let y=0;y<h;y++) for(let x=0;x<w;x++){
    let acc=[0,0,0];
    for(const [dx,dy] of [[.25,.25],[.75,.25],[.25,.75],[.75,.75]]){
      const zr=re0+(x+dx)/s, zi=im0-(y+dy)/s; const c=shadeEscape(escape(zr,zi,cr,ci,300),300); acc=acc.map((v,i)=>v+c[i]/4);
    }
    put(x0+x,y0+y,acc);
  }
  for(let x=0;x<w;x++){ put(x0+x,y0,RULE); put(x0+x,y0+h-1,RULE);} for(let y=0;y<h;y++){ put(x0,y0+y,RULE); put(x0+w-1,y0+y,RULE);}
  for(const [mr,mi] of marks) square(x0+Math.round((mr-re0)*s), y0+Math.round((im0-mi)*s), 7, VERM, SURF);
  return {s,im0};
}
const INSET1 = {x:24,y:24,w:448,h:224,re0:-1.8,re1:1.8};   // basilica z² − 1
julia(INSET1.x,INSET1.y,INSET1.w,INSET1.h,INSET1.re0,INSET1.re1,-1,0,[[0,0],[-1,0]]);
const INSET2 = {x:24,y:MH-24-224,w:224,h:224,re0:-1.5,re1:1.5}; // z², Julia set = unit circle
julia(INSET2.x,INSET2.y,INSET2.w,INSET2.h,INSET2.re0,INSET2.re1,0,0,[]);

// ---------- orbit diagram ----------
const OY = MH+GAP, sz = OH/(2*Z0), cyO = z => OY + Math.round((Z0 - z)*sz);
for(let x=cx(-1);x<=cx(0);x++) for(let y=OY;y<OY+OH;y++) put(x,y,STRIP);
for(let y=OY;y<OY+OH;y++){ put(cx(-1),y,RULE); put(cx(0),y,RULE); }
for(let x=0;x<W;x++) put(x,cyO(0),RULE);
let orbitPts = 0;
const SUB = 4;
for(let x=0;x<W*SUB;x++){
  const c = RE0 + (x+0.5)/(S*SUB); if(c>0.25) continue;     // real attractor exists for c ≤ 1/4
  let z=0; for(let i=0;i<2000;i++) z=z*z+c;
  const col = (c>=-1 && c<=0) ? INK : MUTED;
  for(let i=0;i<300;i++){ z=z*z+c; if(Math.abs(z)>Z0) break; blend(Math.floor(x/SUB), cyO(z), col, 0.35); orbitPts++; }
}
// the classical liar's 2-cycle {0, −1} at c = −1, and the fixed point before the split
square(cx(-1),cyO(0),7,VERM,SURF); square(cx(-1),cyO(-1),7,VERM,SURF);

// ---------- PNG encode ----------
function crc32(buf){ let c, crc=0xffffffff; for(let n=0;n<buf.length;n++){ c=(crc^buf[n])&0xff; for(let k=0;k<8;k++) c=c&1?0xedb88320^(c>>>1):c>>>1; crc=(crc>>>8)^c; } return (crc^0xffffffff)>>>0; }
function chunk(type,data){ const len=Buffer.alloc(4); len.writeUInt32BE(data.length); const td=Buffer.concat([Buffer.from(type),data]); const crc=Buffer.alloc(4); crc.writeUInt32BE(crc32(td)); return Buffer.concat([len,td,crc]); }
const raw = Buffer.alloc((W*3+1)*H);
for(let y=0;y<H;y++){ raw[y*(W*3+1)]=0; for(let x=0;x<W*3;x++) raw[y*(W*3+1)+1+x]=Math.max(0,Math.min(255,Math.round(img[y*W*3+x]))); }
const ihdr=Buffer.alloc(13); ihdr.writeUInt32BE(W,0); ihdr.writeUInt32BE(H,4); ihdr[8]=8; ihdr[9]=2; ihdr[10]=0; ihdr[11]=0; ihdr[12]=0;
const png = Buffer.concat([Buffer.from([137,80,78,71,13,10,26,10]), chunk('IHDR',ihdr), chunk('IDAT',zlib.deflateSync(raw,{level:9})), chunk('IEND',Buffer.alloc(0))]);
fs.writeFileSync(path.join(OUT,'liar-mandelbrot.png'), png);

// ---------- facts for labels, computed ----------
const fmt = n => n.toLocaleString('en-US');
// liar fixed point at p = 1 is 1/φ; loses stability at p = 3/4 (f'(x*) = −1)
const p=0.75, xs=(Math.sqrt(1+4*p)-1)/(2*p);
const facts = { width:W, height:H, mandelbrotIterations:iterCount, orbitPointsPlotted:orbitPts,
  derivativeAtThreeQuarters: -2*p*xs, liarFixedPointAtP1: (Math.sqrt(5)-1)/2,
  pngBytes: png.length, date:'2026-12-08' };
fs.writeFileSync(path.join(OUT,'liar-mandelbrot.facts.json'), JSON.stringify(facts,null,2));

// ---------- SVG with labels (PNG embedded) ----------
const TOP = 300, BOT = 110, SW = W, SH = TOP + H + BOT;
const t = (x,y,s,txt,o={}) => `<text x="${x}" y="${y}" font-size="${s}" fill="${o.fill||'#1b1c20'}" font-weight="${o.w||400}" text-anchor="${o.a||'start'}" ${o.mono?'font-family="IBM Plex Mono, Menlo, monospace"':''}>${txt}</text>`;
const yM = v => TOP + v, yO = z => TOP + cyO(z);
const L = [];
const MUT = '#575a63', LIGHT = '#ecebe6', V = '#c45a0c';
L.push(t(48,70,28,'THE LIAR PARADOX, INSIDE THE MANDELBROT SET',{w:600,fill:MUT}));
L.push(t(48,140,58,'“This sentence is false”, with product truth,',{w:600}));
L.push(t(48,208,58,'is the map z ↦ z² + c',{w:600}));
L.push(t(48,262,28,'Doubled liar σ ≡ ¬(c_p ⊗ Tσ ⊗ Tσ), ⊗ = product, v(c_p) = p: x ↦ 1 − p·x². With z = −p·x: z ↦ z² + c, c = −p.',{fill:MUT}));
// inset 1: basilica
const i1x = INSET1.x+INSET1.w+20;
L.push(t(i1x, yM(INSET1.y+44), 32, 'Inset: Julia set of z² − 1', {w:600}));
L.push(t(i1x, yM(INSET1.y+84), 28, 'the classical liar (p = 1). Squares:', {}));
L.push(t(i1x, yM(INSET1.y+120), 28, 'its cycle 0 → −1 → 0, which is', {}));
L.push(t(i1x, yM(INSET1.y+156), 28, 'false → true → false', {w:600}));
// inset 2: truth-teller
const i2x = INSET2.x+INSET2.w+20;
L.push(t(i2x, yM(INSET2.y+110), 32, 'Inset: the truth-teller τ ≡ Tτ ∧ Tτ is z ↦ z²', {w:600}));
L.push(t(i2x, yM(INSET2.y+150), 28, 'its Julia set is exactly the unit circle,', {}));
L.push(t(i2x, yM(INSET2.y+186), 28, 'the circle of truth values this project started from', {}));
// main markers
const cr = c => cx(c);
L.push(`<line x1="${cr(-1)}" y1="${yM(cyM(0)+14)}" x2="${cr(-1)}" y2="${yM(cyM(0)+236)}" stroke="#d55e00" stroke-width="3"/>`);
L.push(t(cr(-1)-14, yM(cyM(0)+250+20), 32, 'c = −1, p = 1: the classical liar', {w:600, a:'end'}));
L.push(t(cr(-1)-14, yM(cyM(0)+250+58), 28, 'centre of the period-2 bulb', {a:'end'}));
L.push(`<line x1="${cr(-0.75)}" y1="${yM(cyM(0)-14)}" x2="${cr(-0.75)}" y2="${yM(cyM(0)-300)}" stroke="#d55e00" stroke-width="3"/>`);
L.push(t(cr(-0.75)-14, yM(cyM(0)-318), 32, 'c = −¾, p = ¾:', {w:600, a:'end'}));
L.push(t(cr(-0.75)-14, yM(cyM(0)-280), 28, 'the liar starts to oscillate', {a:'end'}));
L.push(t(cr(-0.5), yM(cyM(0)+48), 30, 'p from 1 to 0', {a:'middle', fill:LIGHT, w:600}));
// orbit panel labels
L.push(t(48, yO(Z0)-14, 26, 'BELOW: WHERE THE REVISION SETTLES (attractor of z ↦ z² + c, same c axis)', {w:600, fill:MUT}));
L.push(t(cr(-0.5), yO(1.75), 26, 'shaded: p in [0, 1], values stay truth values', {a:'middle', fill:'#0b4a86', w:600}));
L.push(t(cr(-1)+16, yO(-1)+36, 28, '−1 = true', {fill:V, w:600}));
L.push(t(cr(-1)+16, yO(0)-14, 28, '0 = false', {fill:V, w:600}));
L.push(t(cr(-1.45), yO(1.55), 26, 'p > 1: values leave [0, 1]', {a:'middle', fill:MUT}));
L.push(t(cr(-1.45), yO(1.55)+34, 26, '(period doubling, then chaos)', {a:'middle', fill:MUT}));
for(const c of [-2,-1.5,-1,-0.5,0,0.5]){ L.push(t(Math.min(SW-24,Math.max(24,cr(c))), TOP+H+38, 24, (c<0?'−':'')+Math.abs(c), {a: c===-2?'start':c===0.5?'end':'middle', fill:MUT, mono:true})); }
L.push(t(cr(0.25), TOP+H+38, 24, 'c', {a:'middle', fill:MUT, mono:true}));
// counters + date stamp
L.push(t(48, SH-22, 24, '2026-12-08', {mono:true, fill:MUT}));
L.push(t(SW-48, SH-22, 24, `${fmt(iterCount)} iterations · ${fmt(orbitPts)} orbit points`, {a:'end', mono:true, fill:MUT}));
const svg = `<svg xmlns="http://www.w3.org/2000/svg" xmlns:xlink="http://www.w3.org/1999/xlink" width="${SW}" height="${SH}" viewBox="0 0 ${SW} ${SH}" font-family="Inter, Helvetica Neue, Arial, sans-serif">
<rect width="${SW}" height="${SH}" fill="#fbfaf7"/>
<image x="0" y="${TOP}" width="${W}" height="${H}" xlink:href="data:image/png;base64,${png.toString('base64')}"/>
${L.join('\n')}
</svg>`;
fs.writeFileSync(path.join(OUT,'liar-mandelbrot.svg'), svg);
console.log(JSON.stringify(facts));

// ---------- label layer alone (for the board frame and a local preview that link the PNG instead of embedding it) ----------
fs.writeFileSync(path.join(OUT,'liar-mandelbrot.labels.svgfrag'), L.join('\n'));
fs.writeFileSync(path.join(OUT,'preview.html'), `<!doctype html><meta charset="utf-8"><title>preview</title><body style="margin:0;background:#fbfaf7"><svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 ${SW} ${SH}" style="width:100%;max-width:1000px;display:block" font-family="Inter, Helvetica Neue, Arial, sans-serif"><rect width="${SW}" height="${SH}" fill="#fbfaf7"/><image x="0" y="${TOP}" width="${W}" height="${H}" href="liar-mandelbrot.png"/>${L.join('\n')}</svg></body>`);
