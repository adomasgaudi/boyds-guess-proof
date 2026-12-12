# Boyd-progress update of the Gödel board (10 Dec 2026). Reads live copies in base/, writes out/.
# python build.py HH:MM [boydDeckUrl]
import json, re, sys, os, html
B = os.path.dirname(os.path.abspath(__file__))
T = sys.argv[1]
DECK = sys.argv[2] if len(sys.argv) > 2 else ''
ART = 'https://claude.ai/artifact/4Cuw8QSFQ5ZkRrg4c92j2b'
def rd(n): return open(os.path.join(B, 'base', n), encoding='utf8').read()
def wr(n, s): open(os.path.join(B, 'out', n), 'w', encoding='utf8', newline='\n').write(s)
def rep(s, a, b, n=1):
    c = s.count(a)
    assert c == n, (a[:80], c)
    return s.replace(a, b)
MONO = "font-family: 'Geist Mono', monospace; font-size: 0.9em; color: #4b4b4f"
def f(p): return f'<span style="{MONO}">{p}</span>'
LAB = 'font-size: 12px; line-height: 16px; font-weight: 600; letter-spacing: 0.06em'
SRC = ', '.join(f('explore/' + x + '.md') for x in ['BOYD-LITERATURE', 'BOYD-VERIFY', 'BOYD-REDUCTION', 'BOYD-HE-PUSH', 'BOYD-S-J2', 'BOYD-S-SMYTH', 'BOYD-F-EFFECTIVE', 'BOYD-REFEREE'])
RE2 = ART + '#artboard-ResultsExplained-part2'
# tag styles (as in the board)
def tag(t, kind):
    st = {'ours': 'background: #2563eb; color: #fff', 'grey': 'border: 1px solid #cfcfd3; color: #4b4b4f',
          'chk': 'border: 1px solid #cfcfd3; color: #0b0b0c', 'neg': 'border: 1.5px solid #b91c1c; color: #b91c1c',
          'bold': 'border: 1.5px solid #0b0b0c; color: #0b0b0c'}[kind]
    return f'<span style="font-family: \'Geist Mono\', monospace; font-size: 11px; font-weight: 600; letter-spacing: 0.04em; padding: 3px 7px; white-space: nowrap; {st}">{t}</span>'

# ---------- the night's route (file save times, Vilnius) ----------
ROUTE = [
  ('night', 'grey', 'Third attempt on Conjecture A <b>stopped</b>: you redirected the night to Boyd\'s guess', 'orchestrator brief; no result file in explore/'),
  ('03:48', 'done', 'Reduction: Boyd holds when ≤ 2/3 of the conjugates are outside, or ≤ 1 inside; all α of degree ≤ 6; map of what is left', 'explore/BOYD-REDUCTION.md'),
  ('03:50', 'grey', 'He\'s method pushed: it cannot pass 0.3466 (explicit configuration); 43% loose at the extremal cubic', 'explore/BOYD-HE-PUSH.md'),
  ('08:06', 'turn', 'Checked by computer for every degree ≤ 40 (literature: 28); new exact minima 29–36; surprise: degree 31 → x³¹ − 2', 'explore/BOYD-VERIFY.md, BOYD-LITERATURE.md'),
  ('08:15', 'done', 'Theorem F: Boyd holds in large degree when few conjugates are inside (threshold not effective); two-inside case not reached', 'explore/BOYD-S-J2.md'),
  ('08:23', 'done', 'Smyth\'s method rebuilt: classes S1 (0.4812) and S2 (0.3822 > He); finite-coefficient arguments cannot prove Conjecture S', 'explore/BOYD-S-SMYTH.md'),
  ('09:07', 'turn', 'Theorem F made effective: N(1) = 967, N(2) = 9 353; two-inside case open only for 41 ≤ n ≤ 9 352', 'explore/BOYD-F-EFFECTIVE.md'),
  ('09:13', 'done', 'Degree 37 also goes to a non-unit: m(37) = 2^(1/37), x³⁷ − 2', 'explore/BOYD-VERIFY.md'),
  ('09:23', 'done', 'AI referee: no proof wrong; degrees 37–39 search gap found and repaired; floating-point caveat stays', 'explore/BOYD-REFEREE.md'),
  ('09:37', 'done', 'Deck "Boyd\'s guess: the progress" published (26 slides, voiced)', 'deck/BOYD-CHECK.md'),
]
NEXT = [
  ('nobody', 'Close the two-inside case for 41 ≤ n ≤ 9 352 (lower N(2), or search further)', 'nobody on it · N(2) ≤ 40 is out of reach of the effective method'),
  ('run', 'The reciprocal side of Boyd\'s guess', 'running · explore/BOYD-RECIPROCAL.md'),
  ('nobody', 'Classify complex Pisot numbers up to modulus 1.2348 (would give the two-inside case in low degree)', 'nobody on it · thesis-sized (Garth 2003 stops at 1.17)'),
  ('you', 'A specialist to read the night\'s proofs (Theorem F, the classes)', 'needs you · checked by an AI referee only, no human'),
]
DOT = {'done': 'width: 12px; height: 12px; background: #0b0b0c', 'turn': 'width: 12px; height: 12px; background: #2563eb',
       'grey': 'width: 12px; height: 12px; background: #d9d9dc', 'run': 'width: 12px; height: 12px; border-radius: 50%; background: #2563eb',
       'nobody': 'width: 12px; height: 12px; box-sizing: border-box; border: 2px dashed #d9d9dc', 'you': 'width: 12px; height: 12px; transform: rotate(45deg) scale(0.85); background: #b91c1c'}
def dot(k): return f'<span style="display: inline-block; flex-shrink: 0; {DOT[k]}"></span>'

# ================= Timeline (DIRECTION) =================
s = rd('Timeline.dc.html')
rows = ''.join(f'<div style="display: grid; grid-template-columns: 20px 56px minmax(0, 1fr) 300px; column-gap: 10px; align-items: center; min-height: 34px; border-bottom: 1px solid #e6e6e8">{dot(k)}<span style="font-family: \'Geist Mono\', monospace; font-size: 13px; color: #4b4b4f">{t}</span><span style="font-size: 15px; line-height: 21px">{x}</span><span style="font-size: 12px; line-height: 17px; text-align: right">{f(src)}</span></div>' for t, k, x, src in ROUTE)
nxt = ''.join(f'<div style="display: grid; grid-template-columns: 20px minmax(0, 1fr) 420px; column-gap: 10px; align-items: center; min-height: 34px; border-bottom: 1px solid #e6e6e8">{dot(k)}<span style="font-size: 15px; line-height: 21px">{x}</span><span style="font-size: 13px; line-height: 18px; color: #4b4b4f">{w}</span></div>' for k, x, w in NEXT)
blk = f'''<div style="display: flex; flex-direction: column; gap: 14px; padding: 20px 24px; border: 2px solid #2563eb; border-radius: 8px">
<span style="{LAB}; color: #2563eb">DIRECTION NOW · {T} Vilnius, 10 Dec</span>
<h1 style="margin: 0; font-size: 28px; line-height: 35px; font-weight: 600">Live lead: Boyd's guess, the sharp constant 0.4218. Not proved; partial results.</h1>
<span style="font-size: 15px; line-height: 22px; color: #4b4b4f">Boyd's guess: n·log house(α) ≥ (3/2)·log θ₀ = 0.4218 for every algebraic integer α that is not a root of unity (equality for x³ + x² − 1). Best proved for all α: 0.3466 (He + shou, Nov 2026). Nothing below is checked by a human or in Lean.</span>
<span style="{LAB}; color: #4b4b4f; margin-top: 4px">ROUTE TONIGHT · night of 9–10 Dec, file save times, Vilnius</span>
<div style="display: flex; flex-direction: column">{rows}</div>
<span style="{LAB}; color: #4b4b4f; margin-top: 4px">NEXT ON BOYD'S GUESS</span>
<div style="display: flex; flex-direction: column">{nxt}</div>
</div>
<span style="{LAB}; color: #8a8a90">BELOW: THE DIRECTION OF 8 DEC, KEPT AS HISTORY</span>
'''
s = rep(s, '<!--/stamp-->', '<!--/stamp-->\n' + blk)
s = rep(s, '<b style="color: #0b0b0c">Updated 18:35 Vilnius time, 8 Dec 2026</b> · from', f'<b style="color: #0b0b0c">Boyd block added {T} Vilnius, 10 Dec</b> from {SRC}; the rest <b style="color: #0b0b0c">updated 18:35 Vilnius time, 8 Dec 2026</b> · from')
s = rep(s, 'Live lead: can a two-length hedgehog inequality', 'Lead on 8 Dec: can a two-length hedgehog inequality')
s = rep(s, 'NEXT ON THE LIVE LEAD', 'NEXT ON THE 8 DEC LEAD (HISTORY)')
TL_H = int(sys.argv[3]) if len(sys.argv) > 3 else 2500
s = rep(s, 'width: 1200px; height: 1900px;', f'width: 1200px; height: {TL_H}px;')
s = rep(s, '"$preview":{"width":1200,"height":1900}', f'"$preview":{{"width":1200,"height":{TL_H}}}')
wr('Timeline.dc.html', s)

# ================= Strategy (RESULTS · what we know) =================
s = rd('Strategy.dc.html')
OUT = [
  ('PROVED · IN A CLASS', 'Boyd holds for non-reciprocal α with ≤ 2/3 of conjugates outside the circle, or ≤ 1 inside; so for every α of degree ≤ 6', 'proved on paper, no referee; first part known in spirit', 'BOYD-REDUCTION §2–3'),
  ('PROVED · LARGE DEGREE', 'Theorem F: with a fixed number j of conjugates inside, Boyd holds once the degree is large; made effective: N(1) = 967, N(2) = 9 353, so two-inside is open only for 41 ≤ n ≤ 9 352', 'proved on paper; AI referee: no error (non-effective version); effective version not yet refereed', 'BOYD-S-J2 §3; BOYD-F-EFFECTIVE'),
  ('PROVED · IN A CLASS', 'Smyth classes: first coefficient of P/P* of size ≥ 2 → 0.4812; class S2 → 0.3822, above He\'s 0.3466', 'proved + exact check, no referee', 'BOYD-S-SMYTH §2–3'),
  ('COMPUTED', 'Checked for every α of degree ≤ 40 (literature: 28); exact minima for degrees 29–37; degrees 31 and 37: xⁿ − 2', 'float pruning with margins + exact certification; AI referee repaired a gap in 37–39; Rhin–Wu not read first-hand', 'BOYD-VERIFY; BOYD-REFEREE'),
  ('LIMIT OF A METHOD', 'He\'s method cannot pass 0.3466; finite-coefficient (Smyth-type) arguments cannot prove Conjecture S', 'argument + computation', 'BOYD-HE-PUSH; BOYD-S-SMYTH §5'),
  ('STILL OPEN', 'Non-reciprocal units with 2 ≤ j < n/3 conjugates inside (outside the classes); part of the reciprocal side', '—', 'BOYD-REDUCTION §6'),
]
TCOL = {'COMPUTED': '#2563eb', 'LIMIT OF A METHOD': '#4b4b4f', 'STILL OPEN': '#b91c1c'}
orow = ''.join(f'<div style="display: grid; grid-template-columns: 190px minmax(0, 1fr) 300px; column-gap: 14px; align-items: start; padding: 8px 0; border-bottom: 1px solid #e6e6e8"><span style="font-family: \'Geist Mono\', monospace; font-size: 11px; line-height: 20px; font-weight: 600; letter-spacing: 0.04em; color: {TCOL.get(t, "#0b0b0c")}">{t}</span><span style="font-size: 15px; line-height: 21px">{x}</span><span style="font-size: 12px; line-height: 17px; color: #4b4b4f">{c} · {f(src)}</span></div>' for t, x, c, src in OUT)
blk = f'''<div style="display: flex; flex-direction: column; gap: 10px; padding: 20px 24px; border: 2px solid #2563eb; border-radius: 8px">
<span style="{LAB}; color: #2563eb">THE LIVE LEAD NOW · BOYD'S GUESS, THE SHARP CONSTANT 0.4218 · NOT PROVED</span>
<span style="font-size: 17px; line-height: 25px">Overnight 9–10 Dec. Proved for some classes of α and checked by computer to degree 40; the general case is open. Best proved for all α stays <b>0.3466</b>. An AI referee found no wrong proof. Nothing here is human-checked or in Lean.</span>
<div style="display: flex; flex-direction: column">{orow}</div>
<span style="font-size: 13px; line-height: 19px; color: #4b4b4f">Conjecture A (below) was the lead of 8 Dec; a third attempt on it was <b style="color: #0b0b0c">stopped</b> on the night of 9–10 Dec when you redirected the night to Boyd's guess.</span>
</div>
'''
s = rep(s, '<!--/stamp-->', '<!--/stamp-->\n' + blk)
s = rep(s, '<b style="color: #0b0b0c">Updated 18:35 Vilnius time, 8 Dec 2026</b> · from', f'<b style="color: #0b0b0c">Boyd block added {T} Vilnius, 10 Dec</b> from {SRC}; the rest <b style="color: #0b0b0c">updated 18:35 Vilnius time, 8 Dec 2026</b> · from')
s = rep(s, "THE LIVE LEAD · DIMITROV'S CONSTANT · CONJECTURE, NOT PROVED", "THE LEAD OF 8 DEC · DIMITROV'S CONSTANT · CONJECTURE A, NOT PROVED · THIRD ATTEMPT STOPPED 9–10 DEC")
s = rep(s, 'No theorem that matters yet. The live lead is a conjecture.', 'Earlier: the lead of 8 Dec was a conjecture.')
ST_H = int(sys.argv[4]) if len(sys.argv) > 4 else 2300
s = rep(s, 'width: 1200px; height: 1690px;', f'width: 1200px; height: {ST_H}px;')
s = rep(s, '"$preview":{"width":1200,"height":1690}', f'"$preview":{{"width":1200,"height":{ST_H}}}')
wr('Strategy.dc.html', s)

# ================= Goal =================
s = rd('Goal.dc.html')
card = lambda h, body: f'<div style="display: flex; flex-direction: column; gap: 4px; padding: 10px 14px; border-left: 4px solid #2563eb; background: #ffffff"><span style="font-size: 18px; line-height: 24px; font-weight: 600">{h}</span><span style="font-size: 15px; line-height: 21px; color: #4b4b4f">{body}</span></div>'
blk = f'''<div style="display: flex; flex-direction: column; gap: 14px; padding: 18px 22px; border: 3px solid #2563eb; background: #eff6ff">
<div style="display: flex; align-items: baseline; justify-content: space-between; gap: 24px"><div style="font-size: 18px; line-height: 22px; font-weight: 600; letter-spacing: 0.08em; color: #1e3a8a">TONIGHT'S GOAL · night of 9–10 Dec · your words</div><div style="font-size: 16px; line-height: 22px; color: #4b4b4f">set after you redirected the night from Conjecture A</div></div>
<div style="display: flex; align-items: center; gap: 24px; flex-wrap: wrap"><div style="font-size: 44px; line-height: 54px; font-weight: 500">“try to prove Boyd's guess”</div><div style="padding: 6px 20px; background: #b91c1c; color: #ffffff; font-size: 34px; line-height: 44px; font-weight: 600; letter-spacing: 0.02em">NOT PROVED</div><div style="font-size: 18px; line-height: 24px; color: #0b0b0c">partial results only<br>no human check · nothing in Lean</div></div>
<div style="font-size: 17px; line-height: 25px">Boyd's guess: n·log house(α) ≥ (3/2)·log θ₀ = <b>0.4218</b> for every algebraic integer α of degree n that is not a root of unity; x³ + x² − 1 reaches it exactly. The best proved constant for all α is still <b>0.3466</b> (He + shou, Nov 2026).</div>
<div style="display: grid; grid-template-columns: repeat(3, minmax(0, 1fr)); gap: 10px">
{card('Checked by computer to degree 40', 'The literature stopped at 28 (Rhin–Wu 2007). New exact minima for degrees 29–37. Surprise: in degrees 31 and 37 the smallest house is xⁿ − 2, not a unit. Computed, not interval arithmetic; an AI referee repaired a gap in degrees 37–39.')}
{card('Proved in classes', 'At most 2/3 of conjugates outside; at most one inside (so every α of degree ≤ 6); Smyth classes S1, S2; large degree with few inside (Theorem F, now effective: two inside, degree ≥ 9 353). Paper proofs; an AI referee found no error.')}
{card('Where the methods stop', "He's method cannot pass 0.3466; arguments from finitely many coefficients cannot prove Conjecture S. Open: non-reciprocal α with 2 ≤ j < n/3 conjugates inside, and part of the reciprocal side.")}
</div>
<div style="font-size: 15px; line-height: 21px; color: #4b4b4f">Earlier tonight: a third attempt on Conjecture A (the two-length hedgehog bound) was <b style="color: #0b0b0c">stopped</b> when you redirected the night to Boyd's guess. No hook judges this goal. From {SRC} · <a href="{RE2}" target="_blank" rel="noopener" style="color: #1e3a8a; font-weight: 600">all results, explained ↗</a></div>
</div>
'''
s = rep(s, '<!--/stamp-->', '<!--/stamp-->\n' + blk)
s = rep(s, '<!--stamp--><div style="font-size: 14px; line-height: 18px; color: #4b4b4f">Updated 21:50 Vilnius time, 8 Dec ·', f'<!--stamp--><div style="font-size: 14px; line-height: 18px; color: #4b4b4f">Tonight\'s goal added {T} Vilnius, 10 Dec · the 8 Dec goal below updated 21:50 Vilnius time, 8 Dec ·')
s = rep(s, 'THE GOAL · your words</div>', 'EARLIER GOAL · 8 Dec · your words</div>')
GO_H = int(sys.argv[5]) if len(sys.argv) > 5 else 1600
s = rep(s, 'min-height: 1240px;', f'min-height: {GO_H}px;')
s = rep(s, '"$preview":{"width":1600,"height":1240}', f'"$preview":{{"width":1600,"height":{GO_H}}}')
wr('Goal.dc.html', s)

# ================= Map =================
s = rd('Map.dc.html')
MH = 1100; BAND = 230
nodes = [
  ('Conjecture A, attempt 3', 'stopped · you redirected', 'grey'),
  ('Reduction', '≤ 2/3 outside · ≤ 1 inside', 'black'),
  ("He's method pushed", 'stops at 0.3466', 'grey'),
  ('Checked to degree 40', 'was 28 · degrees 31, 37: xⁿ − 2', 'blue'),
  ('Theorem F, effective', 'N(2) = 9 353 · referee: no error', 'black'),
  ('Smyth classes', 'S1 0.4812 · S2 0.3822', 'black'),
]
NST = {'grey': 'border: 1.5px dashed #d9d9dc; background: transparent; color: #4b4b4f;', 'black': 'background: #0b0b0c; color: #ffffff;', 'blue': 'background: #2563eb; color: #ffffff;'}
nh = ''.join(f'<div style="position: absolute; left: {64 + i * 252}px; top: {MH + 58}px; width: 220px; height: 64px; box-sizing: border-box; border-radius: 6px; {NST[k]} padding: 3px 10px; display: flex; flex-direction: column; justify-content: center;"><span style="font-size: 15px; line-height: 20px; font-weight: 600">{a}</span><span style="font-size: 12px; line-height: 16px; opacity: 0.85">{b}</span></div>' for i, (a, b, k) in enumerate(nodes))
ln = ''.join(f'<line x1="{64 + i * 252 + 220}" y1="{MH + 90}" x2="{64 + (i + 1) * 252}" y2="{MH + 90}" stroke="#d9d9dc" stroke-width="2" stroke-linecap="round"/>' for i in range(5))
band = f'''
<!-- Boyd band, {T} 10 Dec -->
<div style="position: absolute; left: 64px; top: {MH + 10}px; width: 1472px; border-top: 2px solid #2563eb"></div>
<div style="position: absolute; left: 64px; top: {MH + 24}px; font-size: 12px; line-height: 16px; font-weight: 600; letter-spacing: 0.06em; color: #2563eb">TONIGHT · 9–10 DEC · THE LEAD NOW: BOYD'S GUESS, THE SHARP CONSTANT 0.4218 · NOT PROVED</div>
<svg width="1600" height="{BAND}" viewBox="0 {MH} 1600 {BAND}" style="position: absolute; left: 0; top: {MH}px" aria-hidden="true">{ln}</svg>
{nh}
<div style="position: absolute; left: 64px; top: {MH + 136}px; width: 1472px; font-size: 13px; line-height: 19px; color: #4b4b4f">Best proved for all α stays 0.3466. Open: non-reciprocal α with 2 ≤ j &lt; n/3 conjugates inside, and part of the reciprocal side. An AI referee found no wrong proof and repaired a search gap (degrees 37–39). Running: the reciprocal side. Nothing here is human-checked or in Lean. Blue = turning point. · <a href="{RE2}" target="_blank" rel="noopener" style="color: #1e3a8a; font-weight: 600">all results, explained ↗</a> · from {SRC}</div>
'''
s = rep(s, '</div>\n</x-dc>', band + '</div>\n</x-dc>')
H2 = MH + BAND
s = rep(s, 'position: relative; width: 1600px; height: 1100px;', f'position: relative; width: 1600px; height: {H2}px;')
s = rep(s, '"$preview":{"width":1600,"height":1100}', f'"$preview":{{"width":1600,"height":{H2}}}')
s = rep(s, 'THE PLAN NOW</span>', 'THE PLAN, 8–9 DEC</span>')
s = rep(s, '<b style="color: #0b0b0c">Updated 21:49 Vilnius time, 8 Dec 2026</b>', f'<b style="color: #0b0b0c">Boyd band added {T} Vilnius, 10 Dec; the rest updated 21:49 Vilnius time, 8 Dec 2026</b>')
wr('Map.dc.html', s)

# ================= Lean =================
s = rd('Lean.dc.html')
LN = f'<div style="padding: 10px 14px; border-left: 4px solid #2563eb; background: #eff6ff; font-size: 15px; line-height: 21px"><b>{T} Vilnius, 10 Dec · Boyd&#39;s guess (overnight 9–10 Dec): nothing in Lean.</b> Every Boyd result of the night is computed (exhaustive search, exact factorisation, Arb balls) or proved on paper; none is formalised. The Lean state below is unchanged since 8 Dec.</div>'
s = rep(s, '<!--/stamp-->', '<!--/stamp-->' + LN)
LE_H = int(sys.argv[6]) if len(sys.argv) > 6 else 1780
s = rep(s, 'min-height: 1700px;', f'min-height: {LE_H}px;')
s = rep(s, '"$preview":{"width":1200,"height":1700}', f'"$preview":{{"width":1200,"height":{LE_H}}}')
wr('Lean.dc.html', s)
print('ok', T)
