import sys
s=open('orig.html',encoding='utf-8').read()
n_ed=0
def R(old,new,cnt=1):
    global s,n_ed
    c=s.count(old)
    assert c==cnt,(c,old[:120])
    s=s.replace(old,new);n_ed+=1

LV=lambda t:'<span class="lv">'+t+'</span>'
NOHUMAN='No human mathematician has checked any of our work.'

# 1 hidden colour probes + CSS
R('<span id="pg" style="color:var(--bg)"></span></div>','<span id="pg" style="color:var(--bg)"></span><span id="po" style="color:var(--our)"></span><span id="po2" style="color:var(--our2)"></span><span id="po3" style="color:var(--our3)"></span></div>')
R(".lpa{margin-top:28px;border-top:2px solid var(--ink);padding-top:18px}",
""":root{--our:light-dark(#0b7a55,#45c99a);--our2:light-dark(#c2410c,#f59e5b);--our3:light-dark(#7c3aed,#b69cff)}
.lour{margin:0;padding:8px 10px 9px;border-left:4px solid var(--our);background:color-mix(in srgb,var(--our) 8%,var(--bg));font-size:12.5px;line-height:1.45;border-radius:0 6px 6px 0}
.lour>b:first-child{display:block;font-size:11px;letter-spacing:.06em;text-transform:uppercase;color:var(--our);margin-bottom:2px}
.lour ul{margin:4px 0 0;padding-left:16px}.lour li{margin:2px 0}
.lv{display:inline-block;font-size:11px;font-weight:700;color:var(--mute);border:1px solid var(--line);border-radius:999px;padding:0 6px;margin-left:2px;white-space:normal}
.lour .og{color:var(--our);font-weight:800}.lour .oo{color:var(--our2);font-weight:800}.lour .ov{color:var(--our3);font-weight:800}.lour .om{color:var(--mute);font-weight:800}
#lxbody .lour{margin:12px 0}
.lpa{margin-top:28px;border-top:2px solid var(--ink);padding-top:18px}""")
R("function colors(){const q=id=>getComputedStyle($(id)).color;C={ink:q('pk'),blue:q('pb'),red:q('pr'),line:q('pl'),mute:q('pm'),bg:q('pg')};LAND=null}",
  "function colors(){const q=id=>getComputedStyle($(id)).color;C={ink:q('pk'),blue:q('pb'),red:q('pr'),line:q('pl'),mute:q('pm'),bg:q('pg'),our:q('po'),our2:q('po2'),our3:q('po3')};LAND=null}")

# 2 side callouts
CC=('<div class="lour"><b>Our project</b>In our Gödel work M turned up again: a paradox whose sentences update by a whole-number matrix revises its truth values with entropy log M (F179–F180). '
    +LV('known maths (Lind), our wording')+'</div>')
R('<p class="lsub">each root multiplied by itself, again and again</p>','<p class="lsub">each root multiplied by itself, again and again</p>'+CC)
CD=('<div class="lour"><b>Our project</b>This circle average is Jensen’s formula. It also drives fedja’s proof of Dubinin’s hedgehog bound, which our <b>Theorem J</b> sharpens; that bound is the key step of Dimitrov’s proof (chart 6). '
    +LV('Theorem J: ours, new · Lean, single kernel · no human check')+'</div>')
R('<p class="lsub">so you don\'t have to trust the roots</p>','<p class="lsub">so you don\'t have to trust the roots</p>'+CD)
CE=('<div class="lour"><b>Our project</b>We met Lehmer’s question from the logic side: the least chaotic paradox of our Gödel work is exactly this question, and with 10 sentences Lehmer’s polynomial gives entropy log 1.17628 ≈ 0.162 (F180). '
    +LV('proved · restatement of Lind; Chervonyi–Gukov–Luong 2026')+' Nothing we did bounds M itself: our walls are about the largest root (chart 6).</div>')
R('<p class="lsub">smallest M above 1, degree by degree; tap a mark</p>','<p class="lsub">smallest M above 1, degree by degree; tap a mark</p>'+CE)
CF=('<div class="lour"><b>Our project · newer walls</b>Switch them in the controls. Details: <i>Dimitrov’s proof</i>.<ul>'
    +'<li><span class="og">Green, doubled</span>: largest root ≥ 2<sup>1/2n</sup>, twice Dimitrov. He Qijun + shou posted it first (Nov 2026, unrefereed); ours is a second route, and we checked He’s inequality in Lean. '+LV('not ours first · paper, AI-refereed · Lean assembly unfinished')+'</li>'
    +'<li><span class="oo">Orange, 0.3794</span>: only for polynomials that read the same both ways. '+LV('ours, new · proved given Theorem J · AI-refereed')+'</li>'
    +'<li><span class="ov">Violet, Theorem K</span>: higher when only k pairs of roots leave the circle. '+LV('ours, new · proved given J · no referee')+'</li>'
    +'<li><span class="om">Dotted, Conjecture A</span> (0.2228): open, now below the green wall. '+LV('conjecture · superseded')+'</li></ul>'
    +'Every red dot is a one-way (non-reciprocal) polynomial, so only the green wall applies to them, and all clear it. '+NOHUMAN+'</div>')
R('<p class="lsub">how close can the largest root get to the circle?</p>','<p class="lsub">how close can the largest root get to the circle?</p>'+CF)
LG='<span><i style="background:none;border:2px dashed var(--our);border-radius:2px"></i>doubled wall (Nov 2026)</span>'
R('<span><i style="background:none;border:2px solid var(--red)"></i>record for this degree</span></p>','<span><i style="background:none;border:2px solid var(--red)"></i>record for this degree</span>'+LG+'</p>')
R('<span><i style="background:var(--blue);opacity:.5"></i>impossible (Dimitrov)</span></p><div class="lslot"></div><button class="lxb" data-x="K">',
  '<span><i style="background:var(--blue);opacity:.5"></i>impossible (Dimitrov)</span>'+LG+'</p><div class="lslot"></div><button class="lxb" data-x="K">')
CQ=('<div class="lour"><b>Our project</b>Green dashed: the doubled wall, width ≥ 2<sup>1/2n</sup> (1.189 at degree 2; Dimitrov’s is 1.091). He Qijun + shou first (Nov 2026, unrefereed); our second route is on paper. '
    +LV('not ours first · AI-refereed · no human check')+'</div>')
R('<p class="lsub">width: the largest root · height: the other growers multiplied</p>','<p class="lsub">width: the largest root · height: the other growers multiplied</p>'+CQ)
CK=('<div class="lour"><b>Our project</b>Green dashed slab: the doubled wall, longest edge ≥ 2<sup>1/2n</sup> (1.122 at degree 3; Dimitrov’s is 1.059). '
    +LV('He + shou first, Nov 2026 · our second route AI-refereed')+'</div>')
R('<p class="lsub">edges: the largest root, the next grower, the rest multiplied</p>','<p class="lsub">edges: the largest root, the next grower, the rest multiplied</p>'+CK)

# 3 explainer dialogs
old_F='Nobody knows whether the gap between them can be filled.</p></div>'
newF=('Nobody knows whether the gap between them can be filled.</p>'
 '<h4>How the proof goes</h4><p>Dimitrov squares the roots and raises them to the fourth power, then draws a spike from 0 to each: a <i>hedgehog</i>. If the largest root were too close to the circle, the hedgehog would have capacity below 1, and a rationality theorem of Pólya and Bertrandias would force every root onto the circle. The step from “short spikes” to “small capacity” is <b>Dubinin’s hedgehog bound</b> (1984): N spikes of length at most L give capacity at most L·4<sup>−1/N</sup>, with equality only for a regular star. '+LV('published, not ours')+'</p>'
 '<h4>Where our work comes in</h4>'
 '<div class="lour"><b>Theorem J (ours)</b>Dubinin’s bound treats every spike as if it were the longest. Theorem J counts each spike by its own length: 2π·log(λ/(λ−1)) ≤ (1/n)·Σ m(M<sub>k</sub>/λ). It sharpens fedja’s Jensen-formula proof of Dubinin’s bound (Jensen’s formula is chart 4). '+LV('ours, new · Lean, single kernel: theorem_J, no sorry · the same AI session wrote statement and proof')+'</div>'
 '<p><b>Reciprocal bound, orange line.</b> For polynomials that read the same both ways, half the spikes are short or sit on the circle, and Theorem J gives n·log(largest root) ≥ <b>0.3794</b> (Dimitrov: 0.1733; shou’s unrefereed preprint: 0.3723). '+LV('ours, new · proved given J · AI-refereed')+'</p>'
 '<p><b>Theorem K, violet line.</b> If only k pairs of roots leave the circle (a share κ = k/n), the bound grows like ¼·log(1/κ): 0.629 at κ = 0.1. The slider picks k. '+LV('ours, new · proved given J · numerical checks, no referee')+'</p>'
 '<p><b>Doubled wall, green line.</b> In November 2026 preprints by He Qijun and by shou together give n·log(largest root) ≥ (log 2)/2 = 0.3466 for every polynomial: twice Dimitrov’s constant. They were first. Our 0.3794 plus He’s bound for one-way polynomials is a second route to the same wall. We checked He’s inequality in Lean (618 lines, no sorry); the full Lean assembly stopped part-way (44 of 76 files build). '+LV('not ours first · second route on paper, AI-refereed · Lean in progress')+'</p>'
 '<p><b>Conjecture A, dotted line.</b> From the hedgehog alone we conjectured 0.2228, close to an open exercise in Dubinin’s book (4.4(7)). Two proof attempts failed. It is still open, and the doubled wall has overtaken it. '+LV('conjecture · superseded')+'</p>'
 '<p><b>'+NOHUMAN+'</b> Our Lean checks are single kernel. More in the decks <a href="https://claude.ai/artifact/W5MUpUHNy3so2G4GiMPWLx" target="_blank" rel="noopener">Dubinin’s hedgehog bound and the doubled Dimitrov constant</a> and <a href="https://claude.ai/artifact/BQSUc6fDTo1PM2AeeGtqaU" target="_blank" rel="noopener">Theorem J, simply</a>.</p></div>')
R(old_F,newF)
R('Otherwise at least one root sticks out beyond the circle by about 0.17 ÷ degree. Chart 6.</span></li>',
  'Otherwise at least one root sticks out beyond the circle by about 0.17 ÷ degree. Chart 6.</span></li>\n    <li><b>Doubled, Nov 2026</b><i class="op">preprints, unrefereed</i><span>He Qijun and shou: about 0.35 ÷ degree, twice Dimitrov. Our project found a second route and checked He’s half in Lean; no human has checked our work. Chart 6.</span></li>')

# 4 chart 6 drawing + controls
R("const FX=EX,FY=(H,p)=>H-26-(H-46)*Math.min(p,LC.fz)/LC.fz,",
  "const WC=(c,d)=>100*(Math.exp(c/d)-1),TKK=[[.5,.379],[.45,.391],[.4,.405],[1/3,.428],[.25,.469],[.2,.504],[1/6,.534],[.125,.586],[.1,.629],[.05,.777],[.02,.996],[.01,1.17],[.005,1.345],[.001,1.753],[.0001,2.333]],KC=k=>{let v=.379;for(const[t,w]of TKK)if(t>=k-1e-12)v=w;return Math.max(v,Math.log(1/k)/4)};\nconst FX=EX,FY=(H,p)=>H-26-(H-46)*Math.min(p,LC.fz)/LC.fz,")
OURS=("\n  // our project's walls (n·log house ≥ c): green doubled (He + shou), orange reciprocal 0.3794, violet Theorem K, dotted Conjecture A\n"
 "  {const OL=(ds,fn,col,dash,lw)=>{g.strokeStyle=col;g.lineWidth=lw;g.setLineDash(dash);g.beginPath();ds.forEach((d,i)=>{const x=FX(W,d),y=FY(H,fn(d));i?g.lineTo(x,y):g.moveTo(x,y)});g.stroke();g.setLineDash([])},DS=[];for(let d=2;d<=18;d+=.25)DS.push(d);\n"
 "  if(LC.oA)OL(DS,d=>WC(.2228,d),C.mute,[1.5,4],2);\n"
 "  if(LC.od){g.fillStyle=C.our;g.globalAlpha=.12;g.beginPath();DS.forEach(d=>g.lineTo(FX(W,d),FY(H,WC(Math.LN2/2,d))));DS.slice().reverse().forEach(d=>g.lineTo(FX(W,d),FY(H,FL(d))));g.closePath();g.fill();g.globalAlpha=1;OL(DS,d=>WC(Math.LN2/2,d),C.our,[],2.5)}\n"
 "  if(LC.orc)OL(DS,d=>WC(.3794,d),C.our2,[7,3],2);\n"
 "  if(LC.oK){const ev=[];for(let d=Math.max(2,2*LC.okk);d<=18;d+=2)ev.push(d);OL(ev,d=>WC(KC(LC.okk/d),d),C.our3,[2,3],2.5);g.fillStyle=C.our3;ev.forEach(d=>{g.beginPath();g.arc(FX(W,d),FY(H,WC(KC(LC.okk/d),d)),2.5,0,7);g.fill()})}}")
R("g.stroke();g.setLineDash([])}\n  g.strokeStyle=C.ink;g.lineWidth=2.5;g.beginPath();g.moveTo(26,FY(H,0));g.lineTo(W-8,FY(H,0));g.stroke();\n  const apF=AP();",
  "g.stroke();g.setLineDash([])}"+OURS+"\n  g.strokeStyle=C.ink;g.lineWidth=2.5;g.beginPath();g.moveTo(26,FY(H,0));g.lineTo(W-8,FY(H,0));g.stroke();\n  const apF=AP();")
oldleg="{const lx=W-190,ly=30;g.fillStyle=C.bg;g.globalAlpha=.88;g.fillRect(lx-8,ly-10,196,58);g.globalAlpha=1;g.fillStyle=C.red;g.beginPath();g.arc(lx,ly,4.5,0,7);g.fill();g.strokeStyle=C.mute;g.lineWidth=1.5;g.setLineDash([4,3]);g.beginPath();g.moveTo(lx-6,ly+18);g.lineTo(lx+6,ly+18);g.stroke();g.setLineDash([]);g.fillStyle=C.blue;g.globalAlpha=.35;g.fillRect(lx-6,ly+30,12,12);g.globalAlpha=1;g.font='700 11px '+F;g.textAlign='left';g.textBaseline='middle';g.fillStyle=C.red;g.fillText('closest known',lx+12,ly);g.fillStyle=C.mute;g.fillText('guessed true wall (Boyd)',lx+12,ly+18);g.fillStyle=C.blue;g.fillText('impossible (Dimitrov, proved)',lx+12,ly+36)}"
assert s.count(oldleg)==1
newleg=(oldleg[:-1]
 +";const ox=[];if(LC.od)ox.push([C.our,[],'doubled: He + shou, Nov 2026']);if(LC.orc)ox.push([C.our2,[7,3],'0.3794: ours, reciprocal only']);if(LC.oK)ox.push([C.our3,[2,3],'Theorem K (ours), k = '+LC.okk]);if(LC.oA)ox.push([C.mute,[1.5,4],'Conjecture A 0.2228 (open)']);"
 "if(ox.length){const y0=ly+54;g.fillStyle=C.bg;g.globalAlpha=.88;g.fillRect(lx-8,y0-9,196,ox.length*17+2);g.globalAlpha=1;ox.forEach(([col,dash,t],i)=>{const y=y0+i*17;g.strokeStyle=col;g.lineWidth=2.5;g.setLineDash(dash);g.beginPath();g.moveTo(lx-6,y);g.lineTo(lx+6,y);g.stroke();g.setLineDash([]);g.fillStyle=col;g.fillText(t,lx+12,y)})}FLB=ly+54+ox.length*17}")
R(oldleg,newleg)
R("tag(g,'yours: +'+p.toFixed(2)+'%'+(p>24?' ↑':''),Math.min(W-8,x+13),Math.max(100,y-14),C.ink,x>W-120?'right':'left')}}",
  "tag(g,'yours: +'+p.toFixed(2)+'%'+(p>24?' ↑':''),Math.min(W-8,x+13),Math.max(x>W-230?FLB+12:100,y-14),C.ink,x>W-120?'right':'left')}}\nlet FLB=100;")
R("boyd:1,fz:24,fd:10,","boyd:1,od:1,orc:1,oK:0,okk:1,oA:0,fz:24,fd:10,")
R("['t','boyd','Boyd\\'s guess']],","['t','boyd','Boyd\\'s guess'],['t','od','Doubled (He + shou)'],['t','orc','Ours: 0.3794'],['t','oK','Ours: Theorem K'],['r','okk','Theorem K: root pairs off the circle',1,4,1,v=>v],['t','oA','Conjecture A']],")
R("if(s[1]==='walk')togOn(g,'wk')","if(s[1]==='walk')togOn(g,'wk');if(s[1]==='okk')togOn(g,'oK')")
R("F:{fd:0,fz:1,boyd:2}","F:{fd:0,fz:1,boyd:2,od:3,orc:4,oK:5,okk:6,oA:7}")

# 5 charts 7, 8: doubled wall
R("  g.fillStyle=C.blue;g.globalAlpha=.35;g.fillRect(X(1),Y(R),X(wall)-X(1),Y(1)-Y(R));g.globalAlpha=1}",
  "  g.fillStyle=C.blue;g.globalAlpha=.35;g.fillRect(X(1),Y(R),X(wall)-X(1),Y(1)-Y(R));g.globalAlpha=1;\n  // our project: the doubled wall 2^(1/2n) (He + shou, Nov 2026; our second route)\n  {const w2=Math.pow(2,1/(2*n));g.strokeStyle=C.our;g.lineWidth=2;g.setLineDash([6,4]);g.beginPath();g.moveTo(X(w2),Y(1));g.lineTo(X(w2),Y(R));g.stroke();g.setLineDash([])}}")
R("tag(g,'never found: area below 1.17628',X(LEH)+8,Y(1.05),C.red)}}",
  "tag(g,'never found: area below 1.17628',X(LEH)+8,Y(1.05),C.red);{const w2=Math.pow(2,1/(2*n)),xr=X(w2)>W-200;tag(g,'doubled (Nov 2026): ≥ '+w2.toFixed(4),xr?X(w2)-6:X(w2)+6,Y(R)+30,C.our,xr?'right':'left')}}}")
R("box([1,0,0],[wall,1,1],C.blue,.3,C.blue,1)}","box([1,0,0],[wall,1,1],C.blue,.3,C.blue,1);box([1,0,0],[Math.pow(2,1/(2*n)),1,1],null,0,C.our,1.6,[5,4])}")
R("tag(g,'pink cube: volume 1.17628, Lehmer\\'s record',12,52,C.red)}}",
  "tag(g,'pink cube: volume 1.17628, Lehmer\\'s record',12,52,C.red);tag(g,'green dashed: doubled wall ≥ '+Math.pow(2,1/(2*n)).toFixed(4)+' (Nov 2026)',12,70,C.our)}}")

# 6 lessons
R("  {c:[1,0,-1,-1],look:'C',say:'One grower of size 1.3247 and two shrinkers. So M = 1.3247.'}]},",
  "  {c:[1,0,-1,-1],look:'C',say:'One grower of size 1.3247 and two shrinkers. So M = 1.3247.'},\n  {c:[1,0,-2],look:'C',say:'A note from our project: the same M turned up in our work on paradoxes. A paradox whose sentences update by a whole-number matrix revises its truth values with entropy log M. That is known mathematics (Lind) in our words.'}]},")
R("  {c:[1,0,0,0,-1],look:'D',say:'For x⁴ − 1 the red and blue balance exactly, so M = 1.'}]},",
  "  {c:[1,0,0,0,-1],look:'D',say:'For x⁴ − 1 the red and blue balance exactly, so M = 1.'},\n  {c:[1,-1,-1],look:'D',say:'A note from our project: this circle average is Jensen’s formula. It also drives the proof behind our Theorem J, a sharper form of the bound Dimitrov’s proof uses (lesson 7). Theorem J is checked in Lean, single kernel. No human mathematician has checked it.'}]},")
R("Nobody knows. That is Lehmer\\'s conjecture.'}]},",
  "Nobody knows. That is Lehmer\\'s conjecture.'},\n  {c:LP,look:'E',say:'A note from our project: in our Gödel work, the least chaotic paradox is exactly this question. With 10 sentences, Lehmer’s polynomial gives the smallest known entropy, log 1.17628. Known mathematics (Lind; Chervonyi, Gukov and Luong) in new words. Nothing we did moves Lehmer’s wall.'}]},")
R("No polynomial can ever put a red dot in the blue.'},",
  "No polynomial can ever put a red dot in the blue.'},\n  {ch:['H',18],look:'F',on:['od'],say:'A note from our project: in November 2026 He Qijun and shou posted preprints that together double Dimitrov’s constant: the largest root must be at least 2^(1/2n), the green line. They were first, and neither preprint is refereed yet. We checked He’s inequality by machine, in Lean, and found a second route on paper to the same wall.'},\n  {c:LP,look:'F',on:['orc','oK'],say:'For polynomials that read the same both ways, our bound n·log(largest root) ≥ 0.3794 is a little higher: the orange line. Theorem K, violet, goes higher still when only a few pairs of roots leave the circle. Both rest on our Theorem J. The orange bound was checked only by an AI referee, and Theorem K by no referee at all. No human mathematician has checked any of this.'},")
R("Blue: the slab Dimitrov proved the longest edge must cross.'}]}];",
  "Blue: the slab Dimitrov proved the longest edge must cross.'},\n  {c:[1,-1,-1],look:'Q',say:'A note from our project: the green dashed line is the doubled wall from November 2026: the width must be at least 2^(1/2n). He Qijun and shou posted it first; we found a second route on paper. None of it is refereed, and no human mathematician has checked ours.'}]}];")
R("const sl=$('la'+S.look).querySelector('.lslot');if($('lcard').parentNode!==sl)sl.appendChild($('lcard'))}",
  "const sl=$('la'+S.look).querySelector('.lslot');if($('lcard').parentNode!==sl)sl.appendChild($('lcard'))}if(S.on){const g=document.querySelector('#lctl .lcg[data-c=\"'+S.look+'\"]');if(g){S.on.forEach(k=>togOn(g,k));draw()}}")

# 7 tutorial notes (audio unchanged)
R("note:'Mahler measure: Kurt Mahler, 1962 (Lehmer used it in 1933)',","note:'Mahler measure: Kurt Mahler, 1962 (Lehmer used it in 1933) · our project: paradox entropy = log M (known, Lind; F180)',")
R("note:'Jensen’s formula, Johan Jensen, Copenhagen, 1899',","note:'Jensen’s formula, Johan Jensen, Copenhagen, 1899 · our project: our Theorem J sharpens fedja’s Jensen-formula proof of Dubinin’s bound (Lean; no human check)',")
R("{act:H=>H.range('E','ez',.7),hi:cv('E'),cap:'tap a mark to load that degree’s record',","{act:H=>H.range('E','ez',.7),hi:cv('E'),cap:'tap a mark to load that degree’s record',note:'our project: the least chaotic paradox is Lehmer’s question (known maths, our wording); nothing of ours bounds M',")
R("note:'Schinzel and Zassenhaus asked 1965 · Dimitrov proved 2019',","note:'Schinzel and Zassenhaus asked 1965 · Dimitrov proved 2019 · Nov 2026: doubled to 2^(1/2n) by He + shou (unrefereed), the green line',")
R("hi:cv('F'),cap:'Dimitrov: proved · Lehmer: open',","hi:cv('F'),cap:'Dimitrov: proved · Lehmer: open',note:'our project: green doubled (He + shou first; our second route) · orange 0.3794 (ours, AI-refereed) and violet Theorem K (ours, no referee), reciprocal only · no human check',")
R("cap:'red ring: the record for degree 2 (golden ratio) · pink: 1 < area < 1.17628 · blue: width < 2^(1/4n)',","cap:'red ring: the record for degree 2 (golden ratio) · pink: 1 < area < 1.17628 · blue: width < 2^(1/4n)',note:'green dashed: the doubled wall 2^(1/2n), He + shou, Nov 2026 (unrefereed)',")
R("cap:'blue slab: longest edge ≥ 2^(1/4n)',","cap:'blue slab: longest edge ≥ 2^(1/4n)',note:'green dashed slab: the doubled wall 2^(1/2n), Nov 2026 (unrefereed)',")

open('index.html','w',encoding='utf-8').write(s)
print('edits',n_ed)
