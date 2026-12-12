# Map frame rebuild, 10 Dec 2026 (lead = Boyd's guess). Writes out/Map.dc.html and out/Map-notes.dc.html.
# python map.py HH:MM
import os, sys
B = os.path.dirname(os.path.abspath(__file__))
T = sys.argv[1]
H = 1330
ART = 'https://claude.ai/artifact/4Cuw8QSFQ5ZkRrg4c92j2b'
MONO = "font-family: 'Geist Mono', monospace"
LAB = 'font-size: 12px; line-height: 16px; font-weight: 600; letter-spacing: 0.06em'
def a(href, t, col='#1e3a8a'): return f'<a href="{href}" target="_blank" rel="noopener" style="color: {col}; font-weight: 600">{t}</a>'
def f(p): return f'<span style="{MONO}; font-size: 0.9em; color: #4b4b4f">{p}</span>'
KIND = {
  'black': ('background: #0b0b0c; color: #ffffff;', 'opacity: 0.8'),
  'lead': ('background: #2563eb; color: #ffffff;', 'opacity: 0.9'),
  'run': ('border: 2px solid #2563eb; background: #eff6ff;', 'color: #2563eb'),
  'out': ('border: 2px solid #ea580c; background: #ffffff;', 'color: #4b4b4f'),
  'grey': ('border: 1.5px dashed #d9d9dc; background: transparent; color: #4b4b4f;', 'opacity: 0.85'),
  'open': ('border: 1.5px solid #0b0b0c; background: #ffffff;', 'color: #4b4b4f'),
  'you': ('border: 2px solid #b91c1c; background: #ffffff;', 'color: #0b0b0c'),
}
def box(x, y, w, h, k, t, s='', ts=15, ss=12):
    st, sst = KIND[k]
    sub = f'<span style="font-size: {ss}px; line-height: {ss + 4}px; {sst}">{s}</span>' if s else ''
    return f'<div style="position: absolute; left: {x}px; top: {y}px; width: {w}px; height: {h}px; box-sizing: border-box; border-radius: 6px; {st} padding: 3px 12px; display: flex; flex-direction: column; justify-content: center;"><span style="font-size: {ts}px; line-height: {ts + 5}px; font-weight: 600">{t}</span>{sub}</div>'
def lab(x, y, t, col='#4b4b4f', w=None):
    ww = f' width: {w}px;' if w else ''
    return f'<div style="position: absolute; left: {x}px; top: {y}px;{ww} {LAB}; color: {col}">{t}</div>'
P = []

# ---------- header ----------
SRC = ['RESULTS.md'] + ['explore/BOYD-' + x + '.md' for x in ['LITERATURE', 'VERIFY', 'REDUCTION', 'HE-PUSH', 'S-J2', 'S-SMYTH', 'F-EFFECTIVE', 'N2', 'REFEREE', 'RECIPROCAL', 'CONJ-H']] + ['board/BOYD-UPDATE-CHECK.md']
P.append('<div style="position: absolute; left: 64px; top: 36px; font-size: 26px; line-height: 32px; font-weight: 600">How it fits</div>')
sw = [('black', 'ours, done'), ('run', 'ours, running'), ('out', 'outside, not ours'), ('open', 'open'), ('grey', 'closed, stopped or overtaken'), ('you', 'needs you')]
leg = ''.join(f'<span style="display: inline-flex; align-items: center; gap: 6px; margin-right: 16px"><span style="display: inline-block; width: 22px; height: 14px; box-sizing: border-box; border-radius: 3px; {KIND[k][0]}"></span>{t}</span>' for k, t in sw)
P.append(f'<div style="position: absolute; left: 64px; top: 76px; width: 1000px; font-size: 13px; line-height: 18px; color: #4b4b4f; display: flex; flex-wrap: wrap; row-gap: 4px">{leg}<span>· ours is checked by AI only, no human referee</span></div>')
P.append(f'<!--stamp--><div style="position: absolute; left: 1100px; top: 40px; width: 436px; font-size: 12px; line-height: 17px; color: #4b4b4f; text-align: right"><b style="color: #0b0b0c">Rebuilt {T} Vilnius, 10 Dec 2026</b> · lead now: Boyd\'s guess · sources and checks in the notes <b style="color: #0b0b0c">▶</b></div><!--/stamp-->')

# ---------- how we got here ----------
P.append(lab(64, 122, 'HOW WE GOT HERE →'))
chain = [('grey', 'Gödel question', 'closed · no escape, 8 Dec'), ('grey', 'Mandelbrot liar', 'z² + c in Lean · known'),
         ('grey', 'Dimitrov constant', 'lead from 8 Dec 17:35'), ('grey', 'Doubled, in Lean', 'He\'s leg ✓ · Theorem J ✓'),
         ('open', 'Conjecture A', 'two-length · = Dubinin\'s exercise'), ('lead', 'Boyd\'s guess', 'the lead since 9–10 Dec night')]
svg = []
for i, (k, t, s) in enumerate(chain):
    x = 64 + i * 252
    P.append(box(x, 146, 220, 58, k, t, s))
    if i: svg.append(f'<line x1="{x - 30}" y1="175" x2="{x - 6}" y2="175" stroke="#9a9aa0" stroke-width="2"/><path d="M{x - 6} 175 l-7 -4.5 v9 z" fill="#9a9aa0"/>')

# ---------- centre ----------
cx, cy, d = 620, 244, 360
svg.append(f'<line x1="470" y1="{cy + d // 2}" x2="{cx}" y2="{cy + d // 2}" stroke="#d9d9dc" stroke-width="2"/><line x1="{cx + d}" y1="{cy + d // 2}" x2="1120" y2="{cy + d // 2}" stroke="#d9d9dc" stroke-width="2"/>')
P.append(f'''<!-- centre -->
<div style="position: absolute; left: {cx}px; top: {cy}px; width: {d}px; height: {d}px; box-sizing: border-box; border: 5px solid #2563eb; border-radius: 50%; background: #ffffff; display: flex; flex-direction: column; align-items: center; justify-content: center; text-align: center; gap: 4px; padding: 34px">
<span style="{LAB}; color: #2563eb">THE LEAD NOW</span>
<b style="font-size: 25px; line-height: 30px">Boyd's guess</b>
<span style="font-size: 18px; line-height: 24px; {MONO}">n·log house(α) ≥ 0.4218</span>
<span style="font-size: 12px; line-height: 16px; color: #4b4b4f">= (3/2)·log θ₀, sharp for x³ + x² − 1<br>(the sharp Schinzel–Zassenhaus constant)</span>
<span style="font-size: 13px; line-height: 18px; font-weight: 700; letter-spacing: 0.06em; border: 1.5px solid #0b0b0c; padding: 1px 8px; margin: 3px 0">NOT PROVED · PARTIAL RESULTS</span>
<span style="font-size: 12px; line-height: 16px; color: #4b4b4f">proved for every α: <b style="color: #0b0b0c">0.3466</b> (outside)<br>open: two inside, 41 ≤ n ≤ 2 388<br>and reciprocal, 0.374 &lt; κ &lt; ½</span>
</div>''')

# ---------- left: where the guess stands ----------
x0, w0 = 64, 406
P.append(lab(x0, 248, 'WHERE THE GUESS STANDS · ours, AI-checked', '#0b0b0c', w0))
P.append(lab(x0, 274, 'NON-RECIPROCAL α', '#8a8a90'))
y = 294
for k, t, s, h in [
    ('black', 'At most 1 inside, or at most 2/3 outside', 'reduction · so every α of degree ≤ 6', 46),
    ('black', 'Every α of degree ≤ 40', 'computer check · literature stopped at 28', 46),
    ('black', 'Few inside, large degree: Theorem F', '2 inside: n ≥ 2 389 · 3 inside: n ≥ 5 750 (certified)', 46),
    ('black', 'Smyth classes S1, S2', 'S1 ≥ 0.4812 · S2 ≥ 0.3822, above He\'s 0.3466', 46),
    ('open', 'Open: 2 inside, 41–2 388 · 3 inside, 41–5 749', 'and more inside in middle degrees', 46)]:
    P.append(box(x0, y, w0, h, k, t, s, 14)); y += h + 6
y += 8
P.append(lab(x0, y, 'RECIPROCAL α · κ = half the share of conjugates off the circle', '#8a8a90', w0)); y += 20
for k, t, s, h in [
    ('black', 'κ ≤ 0.374: Theorem J_G', 'Arb-certified · given the chart lemma and Dimitrov\'s reduction', 46),
    ('black', 'Every reciprocal α: 0.38795', 'was 0.3794 (ours) and 0.372 (shou, outside)', 46),
    ('open', 'Open: 0.374 < κ < ½', 'Conjecture H would close it · Conjecture A settles κ ≥ 0.4717', 46)]:
    P.append(box(x0, y, w0, h, k, t, s, 14)); y += h + 6
y += 14
P.append(lab(x0, y, 'NEEDS YOU', '#b91c1c')); y += 22
P.append(box(x0, y, w0, 62, 'you', 'A human expert to check the night\'s proofs', 'reduction, Theorem F, Smyth classes: AI referee only · effective F, the N(2) search and J_G: not refereed at all', 14, 12)); y += 62 + 20
P.append(lab(x0, y, 'SETTLED · the Gödel phase, 8 Dec', '#8a8a90')); y += 22
P.append(f'<div style="position: absolute; left: {x0}px; top: {y}px; width: {w0}px; box-sizing: border-box; border-radius: 6px; border: 1.5px dashed #d9d9dc; padding: 8px 12px; font-size: 12px; line-height: 17px; color: #4b4b4f"><b style="color: #0b0b0c">No escape from Gödel</b> (proved) · the liar = z² + c, in Lean (known: {a("https://pgrim.org/articles/self-referenceandchaosinfuzzylogic.pdf", "Grim 1993")}) · circle truth = revision theory · Theorem J and He\'s leg compile in Lean · reciprocal 0.3794 (now 0.38795)</div>')
LEFT_END = y + 70

# ---------- middle: plan now, outside, decks ----------
x1, w1 = 520, 560
P.append(lab(x1, 628, 'THE PLAN NOW · next on Boyd\'s guess', '#2563eb'))
DOT = {'run': 'width: 12px; height: 12px; border-radius: 50%; background: #2563eb',
       'nobody': 'width: 12px; height: 12px; box-sizing: border-box; border: 2px dashed #9a9aa0',
       'you': 'width: 12px; height: 12px; transform: rotate(45deg) scale(0.85); background: #b91c1c'}
rows = ''.join(f'<div style="display: grid; grid-template-columns: 18px minmax(0, 1fr) 118px; column-gap: 8px; align-items: center; min-height: 36px; border-bottom: 1px solid #e6e6e8"><span style="display: inline-block; {DOT[k]}"></span><span style="font-size: 13px; line-height: 18px">{t}</span><span style="font-size: 12px; line-height: 16px; color: {c}; font-weight: 600">{w}</span></div>' for k, t, w, c in [
    ('run', 'Close two-inside for 41 ≤ n ≤ 2 388 (certified search)', 'running', '#2563eb'),
    ('nobody', 'Gap lemma: no non-reciprocal measure just above θ₀ (would remove the last obstructions to the search)', 'nobody on it', '#4b4b4f'),
    ('nobody', 'Conjecture H, a three-length hedgehog bound: closes the reciprocal side', 'open core', '#4b4b4f'),
    ('you', 'A human expert check of the night\'s proofs', 'needs you', '#b91c1c')])
P.append(f'<div style="position: absolute; left: {x1}px; top: 650px; width: {w1}px; display: flex; flex-direction: column; border-top: 1px solid #e6e6e8">{rows}</div>')
P.append(lab(x1, 836, 'OUTSIDE · other people\'s results, not ours'))
y = 860
for t, s, h in [
    ('Boyd 1985: the guess', 'extremal α non-reciprocal; x³ᵏ + x²ᵏ − 1 extremal · gives 0.4218', 46),
    (f'{a("https://zenodo.org/records/24225091", "He Qijun")} and {a("https://zenodo.org/records/24143384", "shou")}, preprints, Nov 2026', '0.3466 for every α (doubles Dimitrov\'s 0.173) · unrefereed', 46),
    ('Smyth 1971 · Rhin–Wu 2007 · ' + a('https://arxiv.org/abs/1912.12545', 'Dimitrov 2019') + ' · ' + a('https://arxiv.org/abs/2101.06710', 'Pritsker 2021'), 'non-reciprocal M ≥ θ₀ · checked to degree 28 · the reduction · the method we tried to extend', 46),
    ('Dubinin\'s 2014 book, Exercise 4.4(7)', 'asks our Conjecture A (four spikes) · no answer given · still open', 46)]:
    P.append(box(x1, y, w1, h, 'out', t, s, 13)); y += h + 6
y += 12
P.append(lab(x1, y, 'DECKS, VIDEO, DRAFTS · nothing posted or submitted')); y += 24
decks = [('https://claude.ai/artifact/YDbPTWD1assoJs1PF3JVaJ', 'Deck: Boyd\'s guess, progress', True),
         ('https://claude.ai/artifact/W5MUpUHNy3so2G4GiMPWLx', 'Deck: Dubinin\'s question', True),
         ('https://claude.ai/artifact/NWgYBunz1J1PHQBQPccDua#mahler', 'Video: Lehmer and Mahler', True),
         ('https://claude.ai/artifact/BQSUc6fDTo1PM2AeeGtqaU', 'Deck: Theorem J explained', False),
         ('https://claude.ai/artifact/AeRL22MH57i4dcVdypBmGP', 'Deck: how it fits, 8 Dec', False),
         ('https://claude.ai/artifact/KhLuZir7p8e9FVxVk8Kj6j', 'Deck: the Gödel results', False),
         ('https://claude.ai/artifact/4HGVJrApRp8up4vDSGpw6K', 'Deck: the Mandelbrot liar', False),
         (ART + '#page-paper', 'Paper draft (page 6)', False)]
items = ''.join(f'<span>▶ {a(u, t)}{" <span style=\"font-size: 11px; font-weight: 600; color: #2563eb\">NEW</span>" if n else ""}</span>' for u, t, n in decks)
P.append(f'<div style="position: absolute; left: {x1}px; top: {y}px; width: {w1}px; display: grid; grid-template-columns: 1fr 1fr; gap: 6px 20px; font-size: 14px; line-height: 20px">{items}</div>')
MID_END = y + 4 * 26

# ---------- right: the lead's timeline ----------
x2 = 1130
P.append(lab(x2, 248, 'ON THE LEAD · 9–10 Dec, file times, Vilnius', '#2563eb'))
ROWS = [
  ('night', 'grey', 'Conjecture A, attempt 3 stopped', 'you redirected the night to Boyd\'s guess'),
  ('03:48', 'black', 'Reduction', 'Boyd holds if ≤ 2/3 outside or ≤ 1 inside'),
  ('03:50', 'grey', 'He\'s method pushed: stops at 0.3466', 'a limit of the method, not a gain'),
  ('08:06', 'black', 'Computer check to degree 40', 'was 28 · degrees 31, 37 → xⁿ − 2 (37 at 09:13)'),
  ('08:15', 'black', 'Theorem F', 'few inside: Boyd holds in large degree'),
  ('08:23', 'black', 'Smyth classes S1, S2', '0.4812 · 0.3822, above He\'s 0.3466'),
  ('09:07', 'black', 'Theorem F made effective', 'two inside: N(2) = 9 353'),
  ('09:23', 'black', 'AI referee: no wrong proof', 'search gap in degrees 37–39 found and repaired'),
  ('10:32', 'black', 'Reciprocal side: Conjecture H stated', 'numerical margin ≥ 0.13 · Conj. A settles κ ≥ 0.4717'),
  ('11:23', 'black', 'N(2): 9 353 → 3 162 → 2 389', 'three inside: N(3) = 5 750 · certified search'),
  ('12:01', 'black', 'Theorem J_G: reciprocal κ ≤ 0.374', 'new reciprocal constant 0.38795 · Arb-certified'),
  ('12:01', 'grey', 'Mixed-identity attempt', 'failed: no such identity found'),
  ('now', 'run', 'Two-inside search, 41 ≤ n ≤ 2 388', 'running'),
]
y = 274
for t, k, a1, b1 in ROWS:
    P.append(f'<div style="position: absolute; left: {x2}px; top: {y + 12}px; width: 50px; {MONO}; font-size: 12px; color: #4b4b4f">{t}</div>')
    P.append(box(x2 + 50, y, 364, 40, k, a1, b1, 13, 11)); y += 46
P.append(f'<div style="position: absolute; left: {x2}px; top: {y + 4}px; width: 414px; font-size: 12px; line-height: 17px; color: #4b4b4f">Earlier lead (8 Dec): Dimitrov\'s constant → Theorem J → the doubled constant checked in Lean (He\'s leg, Theorem J). Kept above as history.</div>')
RIGHT_END = y + 60

# ---------- footer ----------
FY = max(LEFT_END, MID_END, RIGHT_END) + 10
P.append(f'<div style="position: absolute; left: 64px; top: {FY}px; width: 1472px; border-top: 1px solid #e6e6e8; padding-top: 10px; font-size: 12px; line-height: 17px; color: #4b4b4f">Nothing on this map is checked by a human; nothing from the Boyd work is in Lean. · {a(ART + "#artboard-ResultsExplained-part2", "all results, explained ↗")} · from {", ".join(f(s) for s in SRC)}</div>')
assert FY + 60 <= H, FY

body = '\n'.join(P)
svgs = f'<svg width="1600" height="{H}" viewBox="0 0 1600 {H}" style="position: absolute; left: 0; top: 0" aria-hidden="true">{"".join(svg)}</svg>'
page = f'''<!doctype html>
<html lang="en">
<head>
<meta charset="utf-8">
<title>Overview map</title>
<script src="./support.js"></script>
</head>
<body>
<x-dc>
<helmet>
<link rel="stylesheet" href="https://fonts.googleapis.com/css2?family=Geist:wght@400;500;600;700&amp;family=Geist+Mono:wght@400;500;600&amp;display=swap">
<style>
body{{margin:0}}
</style>
</helmet>
<div data-ds="lima-mc-1" data-root style="position: relative; width: 1600px; height: {H}px; overflow: hidden; background: #ffffff; font-family: Geist, 'Helvetica Neue', system-ui, sans-serif; color: #0b0b0c">
{svgs}
{body}
</div>
</x-dc>
<script type="text/x-dc" data-dc-script data-props='{{"$preview":{{"width":1600,"height":{H}}}}}'>
class Component extends DCLogic {{
renderVals() {{ return {{}}; }}
}}
</script>
</body>
</html>
'''
os.makedirs(os.path.join(B, 'out'), exist_ok=True)
open(os.path.join(B, 'out', 'Map.dc.html'), 'w', encoding='utf8', newline='\n').write(page)

# ---------- notes ----------
n = open(os.path.join(B, 'live', 'Map-notes.dc.html'), encoding='utf8').read()
old_stamp = 'Rebuilt at 21:49 Vilnius time, 8 Dec 2026, from tonight\'s files.'
assert n.count(old_stamp) == 1
n = n.replace(old_stamp, f'Rebuilt at {T} Vilnius time, 10 Dec 2026. The lead is now Boyd\'s guess (not proved).')
NL = "font-size: 11px; line-height: 14px; font-weight: 600; letter-spacing: 0.08em; text-transform: uppercase; font-family: 'Geist Mono', monospace; color: #b5b5ba"
def sec(h, body): return f'<div style="display: flex; flex-direction: column; gap: 8px">\n<div style="{NL}">{h}</div>\n<div class="n" style="font-size: 13px; line-height: 19px; color: #b5b5ba">{body}</div>\n</div>'
def m(p): return f'<span style="font-family: \'Geist Mono\', monospace; font-size: 0.9em; color: #b5b5ba">{p}</span>'
old_sec_start = n.index('<div style="display: flex; flex-direction: column; gap: 8px">')
old_sec_end = n.index('</div>\n</x-dc>')
secs = '\n\n'.join([
  sec('Sources and method', 'Step times are file save times (Vilnius). Read: ' + ', '.join(m(s) for s in SRC) + '. Every node is checked in ' + m('board/MAP-REBUILD-CHECK.md') + '; generator ' + m('board/map-rebuild/map.py') + '.'),
  sec('Honest labels', '<b>Not proved:</b> Boyd\'s guess. <b>AI referee only:</b> reduction, Theorem F, Smyth classes, limits; the degree ≤ 40 check keeps a floating-point-pruning caveat. <b>Not refereed:</b> effective Theorem F, the N(2) / N(3) search, Theorem J_G and its Arb certificates (J_G also assumes the chart lemma and Dimitrov\'s reduction). <b>No human</b> has checked anything here; <b>nothing</b> from the Boyd work is in Lean.'),
  sec('What changed from 8 Dec', 'Centre: Boyd\'s guess replaces "check the doubled constant in Lean". Chain: + Conjecture A → Boyd\'s guess. Lead column: 13 steps of 9–10 Dec. Needs you: only the human check, the one ask the Boyd files make; asks from 8 Dec are not repeated here. Decks: + Boyd deck, Dubinin deck, Lehmer video. The Gödel phase is one box.'),
])
n = n[:old_sec_start] + secs + '\n' + n[old_sec_end:]
NH = int(sys.argv[2]) if len(sys.argv) > 2 else 250
n = n.replace('"$preview":{"width":440,"height":250}', f'"$preview":{{"width":440,"height":{NH}}}')
open(os.path.join(B, 'out', 'Map-notes.dc.html'), 'w', encoding='utf8', newline='\n').write(n)
print('footer y', FY)
