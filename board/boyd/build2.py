# Findings (results table + D rows + counts), ResultsExplained 1/2/notes, Links strips.
# python build2.py HH:MM [boydDeckUrl] [RE2_H] [RE1_H]
import json, re, sys, os
B = os.path.dirname(os.path.abspath(__file__))
T = sys.argv[1]
DECK = sys.argv[2] if len(sys.argv) > 2 and sys.argv[2] != '-' else ''
ART = 'https://claude.ai/artifact/4Cuw8QSFQ5ZkRrg4c92j2b'
def rd(n): return open(os.path.join(B, 'base', n), encoding='utf8').read()
def wr(n, s): open(os.path.join(B, 'out', n), 'w', encoding='utf8', newline='\n').write(s)
def rep(s, a, b, n=1):
    c = s.count(a)
    assert c == n, (a[:90], c)
    return s.replace(a, b)
F = json.load(open(os.path.join(B, 'findings.json'), encoding='utf8'))
REF = os.path.exists(os.path.join(B, '..', '..', 'explore', 'BOYD-REFEREE.md'))

# ======================= Findings =======================
s = rd('Findings.dc.html')
PILL = 'display: inline-block; padding: 1px 6px; font-size: 10px; line-height: 14px; font-weight: 600; letter-spacing: 0.03em; border-radius: 2px; white-space: nowrap;'
def pill(t, k):
    st = {'nov': 'background: #ffffff; color: #1e3a8a; border: 1.5px solid #1e3a8a;', 'chk': 'background: #ffffff; color: #4b4b4f; border: 1.5px solid #cfcfd3;',
          'known': 'background: #ffffff; color: #4b4b4f; border: 1.5px solid #8a8a90;', 'neg': 'background: #ffffff; color: #b91c1c; border: 1.5px solid #b91c1c;'}[k]
    return f'<span style="{PILL} {st}">{t}</span>'
BR = [
  ('B1', "Boyd's bound checked by computer for every degree n ≤ 40", ': literature n ≤ 28 (Rhin–Wu 2007); AI referee repaired a gap in degrees 37–39', 'explore/BOYD-VERIFY.md §3 · explore/BOYD-REFEREE.md', [('OURS · NOVELTY UNCHECKED', 'nov')], [('COMPUTED', 'chk'), ('NOT INTERVAL ARITHMETIC', 'chk'), ('AI-REFEREED', 'chk')]),
  ('B2', 'New exact minima m(29)–m(37), m(39)', ': surprise, m(31) = 2^{1/31} and m(37) = 2^{1/37}, only xⁿ ∓ 2, answers a question of Stankov 2018', 'explore/BOYD-VERIFY.md §4', [('OURS · NOVELTY UNCHECKED', 'nov')], [('COMPUTED', 'chk')]),
  ('B3', 'Theorem F, made effective', ': j conjugates inside and degree ≥ N(j) ⇒ Boyd; N(1) = 967, N(2) = 9 353; two-inside open for 41 ≤ n ≤ 9 352', 'explore/BOYD-S-J2.md §3 · explore/BOYD-F-EFFECTIVE.md', [('OURS · NOVELTY UNCHECKED', 'nov')], [('PROVED ON PAPER', 'chk'), ('AI-REFEREED (NON-EFFECTIVE PART)', 'chk')]),
  ('B4', 'Boyd in classes', ': ≤ 2/3 of conjugates outside, or ≤ 1 inside; so every α of degree ≤ 6', 'explore/BOYD-REDUCTION.md §2–3', [('PARTLY KNOWN', 'known')], [('PROVED ON PAPER', 'chk'), ('AI-REFEREED', 'chk')]),
  ('B5', 'Smyth classes S1, S2', ': 0.4812 and 0.3822 (above He\'s 0.3466) for every k in the class', 'explore/BOYD-S-SMYTH.md §2–3', [('OURS · NOVELTY UNCHECKED', 'nov')], [('PROVED + EXACT CHECK', 'chk'), ('AI-REFEREED', 'chk')]),
  ('B6', 'Where the methods stop', ": He's method cannot pass 0.3466; finite-coefficient arguments cannot prove Conjecture S", 'explore/BOYD-HE-PUSH.md · explore/BOYD-S-SMYTH.md §5', [('OURS · NEGATIVE', 'neg')], [('ARGUMENT + COMPUTATION', 'chk')]),
]
def brow(n, b, rest, src, nov, chk):
    return f'''<div style="display: grid; grid-template-columns: 26px minmax(0, 1fr) 190px 170px; column-gap: 12px; align-items: start; padding: 8px 10px; border-top: 1px solid #e6e6e8; background: #ffffff;">
<span style="font-family: 'Geist Mono', monospace; font-size: 15px; line-height: 20px; font-weight: 600; color: #4b4b4f">{n}</span>
<div style="display: flex; flex-direction: column; gap: 3px"><span style="font-size: 14px; line-height: 19px"><b style="color: #0b0b0c">{b}</b><span style="color: #4b4b4f">{rest}</span></span><span style="font-family: 'Geist Mono', monospace; font-size: 11px; line-height: 15px; color: #8a8a90">{src}</span></div>
<div style="display: flex; flex-direction: column; gap: 3px; align-items: flex-start">{''.join(pill(*p) for p in nov)}</div>
<div style="display: flex; flex-direction: column; gap: 3px; align-items: flex-start"><span style="display: flex; flex-wrap: wrap; gap: 4px">{''.join(pill(*p) for p in chk)}</span></div>
</div>
'''
head = f'''<div style="display: flex; align-items: baseline; gap: 12px; padding: 8px 10px; border-top: 2px solid #1e3a8a; background: #eff6ff;"><span style="font-size: 13px; line-height: 18px; font-weight: 600; letter-spacing: 0.04em; color: #1e3a8a">BOYD'S GUESS · NIGHT OF 9–10 DEC · {T} VILNIUS</span><span style="font-size: 13px; line-height: 18px; color: #0b0b0c">the sharp constant 0.4218 is <b style="color: #b91c1c">not proved</b>; partial results below · AI referee found no wrong proof · no human check, nothing in Lean · RESULTS.md</span></div>
'''
anchor = 'math/O4.md §6</span></div>'
i = s.find(anchor); assert s.count(anchor) == 1
j = s.find('</div>\n</div>\n<div style="display: grid; grid-template-columns: 1fr 1fr; gap: 12px">', i)
assert j > 0
j += len('</div>\n')
s = s[:j] + head + ''.join(brow(*r) for r in BR) + s[j:]
s = rep(s, "Dubinin's Exercise 4.4(7). Two proof attempts failed.</div>", "Dubinin's Exercise 4.4(7). Two proof attempts failed; a third was stopped on the night of 9–10 Dec (you redirected to Boyd's guess).</div>")
# D rows
i = s.find('const D = '); j = s.find('];\n', i)
D = json.loads(s[i + 10:j + 1])
ids = {r[0] for r in D}
for x in F:
    assert x['id'] not in ids
    D.append([x['id'], x['text'], x['kind'] + ' · ' + x['src'].replace('negative · ', '').replace('decision · ', ''), x['s7'], x['p'], x['c'], x['k'], x['st'], x['ct'], x['pt'], x['hand'], 0, 0])
def js(o): return json.dumps(o, ensure_ascii=False).replace("'", "\\u0027")
s = s[:i + 10] + js(D) + s[j + 1:]
# header counts (results of ours: r6 <= 4 and r3 > 0)
res = [r for r in D if r[6] <= 4 and r[3] > 0]
ours = [r for r in D if r[6] <= 4]
phd = [r for r in res if r[3] == 4]; gr = [r for r in res if r[3] == 3]; ug = [r for r in res if r[3] == 2]
lean1 = [r for r in res if r[4] == 5]
print('Findings rows', len(D), 'results', len(res), 'phd', [r[0] for r in phd], 'grad', len(gr), 'ug', len(ug), 'lean', len(lean1))
s = rep(s, 'EVERY FINDING (376 ROWS, FINDINGS.md) · PLACED 20:13 VILNIUS, 9 DEC', f'EVERY FINDING ({len(D)} ROWS, FINDINGS.md) · PLACED 20:13 VILNIUS, 9 DEC; BOYD ROWS F372–F388 ADDED {T}, 10 DEC')
s = rep(s, '· 3 at PhD level (Theorem J, its Lean check, the doubled Dimitrov constant) · 32 graduate · 172 undergraduate · 14 Lean, single kernel',
        f'· {len(phd)} at PhD level (Theorem J, its Lean check, the doubled Dimitrov constant, the degree-31 surprise m(31) = 2^(1/31)) · {len(gr)} graduate · {len(ug)} undergraduate · {len(lean1)} Lean, single kernel')
# closeness counts in legend: recompute over results of ours
from collections import Counter
cc = Counter(r[5] for r in res)
for name, k in [('Same theorem known', 0), ('Close prior work', 1), ('Related work', 2), ('Nothing found', 3), ('Not searched', 5)]:
    m = re.search(re.escape(name) + r' \((\d+)\)', s[:i])
    if m:
        s = s[:m.start()] + f'{name} ({cc[k]})' + s[m.end():]
        i = s.find('const D = ')
nres = len([r for r in D if r[6] <= 4 and r[3] > 0])
s = re.sub(r'none yet, 0 of \d+', f'none yet, 0 of {nres}', s, count=1)
FH = 2870
s = rep(s, 'width: 100%; height: 2400px; box-sizing: border-box; padding: 32px 48px 32px;', f'width: 100%; height: {FH}px; box-sizing: border-box; padding: 32px 48px 32px;')
s = rep(s, '"$preview":{"width":1200,"height":2400}', f'"$preview":{{"width":1200,"height":{FH}}}')
wr('Findings.dc.html', s)
json.dump(D, open(os.path.join(B, 'out', 'D.json'), 'w', encoding='utf8'), ensure_ascii=False)

# ======================= ResultsExplained part 2 =======================
s = rd('ResultsExplained-part2.dc.html')
def tg(t, k):
    st = {'ours': 'background: #2563eb; color: #fff', 'chk': 'border: 1px solid #cfcfd3; color: #0b0b0c', 'grey': 'border: 1px solid #cfcfd3; color: #4b4b4f', 'neg': 'border: 1.5px solid #b91c1c; color: #b91c1c'}[k]
    return f'<span style="font-family: \'Geist Mono\', monospace; font-size: 11px; font-weight: 600; letter-spacing: 0.04em; padding: 3px 7px; white-space: nowrap; {st}">{t}</span>'
def bt(t, k):
    st = {'not': 'border: 1.5px solid #0b0b0c; color: #0b0b0c', 'unk': 'border: 1px solid #cfcfd3; color: #4b4b4f', 'neg': 'border: 1.5px solid #b91c1c; color: #b91c1c'}[k]
    return f'<span style="font-family: \'Geist Mono\', monospace; font-size: 11px; font-weight: 600; letter-spacing: 0.04em; padding: 3px 7px; white-space: nowrap; {st}">{t}</span>'
def bars(n):
    return ''.join('<span style="display: inline-block; width: 18px; height: 12px; box-sizing: border-box; background: #0b0b0c"></span>' if i < n else '<span style="display: inline-block; width: 18px; height: 12px; box-sizing: border-box; border: 1px solid #cfcfd3"></span>' for i in range(4))
def rating(lab, n, word, txt):
    return f'<div style="display: grid; grid-template-columns: 86px 88px minmax(0, 1fr); align-items: center; column-gap: 10px"><span style="font-family: \'Geist Mono\', monospace; font-size: 11px; letter-spacing: 0.06em; text-transform: uppercase; color: #4b4b4f">{lab}</span><span style="display: flex; gap: 3px">{bars(n)}</span><span style="font-size: 13px; font-weight: 600">{word}</span></div><div style="font-size: 12px; line-height: 16px; color: #4b4b4f; padding-left: 96px">{txt}</div>'
def row(n, title, area, tags, body, why, beat, beattxt, checked, red, hist, imp, dif):
    redd = f'\n<div style="font-size: 13px; line-height: 18px; color: #b91c1c">{red}</div>' if red else ''
    return f'''<div style="display: grid; grid-template-columns: 40px minmax(0, 1fr) 330px; column-gap: 20px; padding: 18px 0; border-top: 1px solid #e6e6e8">
<div style="font-family: 'Geist Mono', monospace; font-size: 22px; font-weight: 600; color: #2563eb">{n}</div>
<div style="display: flex; flex-direction: column; gap: 8px; min-width: 0">
<div style="display: flex; flex-wrap: wrap; align-items: baseline; gap: 6px 12px"><span style="font-size: 18px; font-weight: 600">{title}</span><span style="font-size: 12px; color: #8a8a90">{area}</span></div>
<div style="display: flex; flex-wrap: wrap; gap: 6px">{''.join(tg(*t) for t in tags)}</div>
<div style="font-size: 15px; line-height: 22px">{body}</div>
<div style="font-size: 14px; line-height: 20px; color: #4b4b4f"><b style="color: #0b0b0c">Why care.</b> {why}</div>
<div style="display: grid; grid-template-columns: 112px minmax(0, 1fr); column-gap: 10px; row-gap: 8px; align-items: start; font-size: 13px; line-height: 19px; color: #4b4b4f; background: #fafafa; border: 1px solid #e6e6e8; padding: 10px 12px">
<span style="font-family: 'Geist Mono', monospace; font-size: 11px; letter-spacing: 0.06em; text-transform: uppercase; padding-top: 2px">Beaten?</span><span>{bt(*beat)} {beattxt}</span>
<span style="font-family: 'Geist Mono', monospace; font-size: 11px; letter-spacing: 0.06em; text-transform: uppercase; padding-top: 2px">Checked by</span><span>{checked}</span>
<span style="font-family: 'Geist Mono', monospace; font-size: 11px; letter-spacing: 0.06em; text-transform: uppercase; padding-top: 2px">History</span><span>{hist}</span>
</div>{redd}
</div>
<div style="display: flex; flex-direction: column; gap: 10px; padding-left: 16px; border-left: 1px solid #e6e6e8">
{rating('Impact', *imp)}
{rating('Difficulty', *dif)}
</div></div>'''
REFNOTE = '' if not REF else ' An AI referee re-ran the skipped subtrees in degrees 37–39 and ran its own rigorous search to degree 13: same results.'
ROWS = [
 (11, "Boyd's bound checked by computer to degree 40", 'Schinzel–Zassenhaus, the sharp constant', [('OURS · NOVELTY UNCHECKED', 'ours'), ('COMPUTED', 'chk')],
  "Boyd guessed that n·log house(α) is always at least 0.4218. We searched every algebraic integer of degree up to 40 with a small house: none goes below 0.4218, and the only ones that reach it are Boyd's own family x³ᵏ + x²ᵏ − 1.",
  'It does not prove the guess, but it pushes the checked range from 28 to 40 degrees, and every new degree costs about 1.6 times the last.',
  ('NOT BEATEN', 'not'), 'Literature stops at degree 28 (Rhin and Wu, 2007, read only through Stankov\'s reprint of their table). No later extension found (3 searches, 10 Dec).',
  'No Lean. Exhaustive search with floating-point pruning and generous margins (not interval arithmetic); survivors factored exactly (FLINT) and their houses enclosed in certified balls (Arb). Brute force agrees for degrees 4–6; all 28 of Rhin–Wu\'s minima reproduced.' + REFNOTE,
  'The AI referee found the degree-37–39 runs had skipped subtrees (worker count changed mid-run) and re-ran them; the result stands, with the floating-point caveat.', 'Boyd 1985 guessed it from data to degree 12; Rhin–Wu 2007 reached 28; ours, 10 Dec 2026 (file 08:06): 40; referee repair 09:23.',
  (2, 'specialists', 'people who tabulate small houses and Mahler measures'), (3, 'hard', '206 billion search nodes in degree 40; careful certification')),
 (12, 'Exact smallest houses for degrees 29–37, and the degree-31 and degree-37 surprise', 'Schinzel–Zassenhaus, tables', [('OURS · NOVELTY UNCHECKED', 'ours'), ('COMPUTED', 'chk')],
  'For each degree n the smallest possible house m(n) is now known up to 37. All but two match what the literature expected. The exceptions: in degrees 31 and 37 the winner is xⁿ − 2, whose roots all sit at 2^(1/n), and no unit does better.',
  'Stankov asked in 2018 whether any prime degree other than 2 has this property. Degrees 31 and 37 say yes, if nobody found it first.',
  ('NOT BEATEN', 'not'), 'No source states m(29)–m(36). Rhin–Wu 2007 and Wu 2010 were not read first-hand (the AMS site blocked automated access), so "new" is not settled.',
  'No Lean. The same exhaustive search, run at the radius of the best known candidate; the degree-31 run at radius 2^(1/31)(1 + 10⁻⁹). The AI referee checked the degree-31 run is complete but could not re-search it.',
  'Needs a check against Rhin–Wu\'s paper before it is called new.', 'Wu 2010 expected m(29); Stankov 2018 conjectured 32, 34, 35 and asked the degree-31 question; ours, 10 Dec 2026 (08:06; degree 37 at 09:13).',
  (2, 'specialists', 'a small table result with one genuine surprise'), (2, 'solid', 'the same search, longer runs')),
 (13, 'Theorem F: Boyd holds in large degree when few roots are inside', 'Schinzel–Zassenhaus, non-reciprocal case', [('OURS · NOVELTY UNCHECKED', 'ours'), ('PROVED ON PAPER', 'chk'), ('AI-REFEREED', 'chk'), ('NOW EFFECTIVE', 'grey')],
  'Fix a number j. Among non-reciprocal α with exactly j roots inside the unit circle, Boyd\'s bound holds once the degree is large enough; in the limit the constant is at least 0.5493. A second proof made "large enough" explicit: degree 967 with one root inside, 9 353 with two.',
  'It says Boyd\'s guess can only fail where the number of inside roots grows with the degree, as in Boyd\'s own extremal family.',
  ('NOT BEATEN', 'not'), 'Not found in the literature (one web search); it combines classical tools and may be folklore among specialists.',
  'No Lean. Proved on paper by one AI author (Dufresnoy–Pisot limit argument plus Bilu\'s equidistribution theorem); an AI referee checked every step and found no error. The effective version (resultant energy identity + Lebedev–Milin, certified constants) is not yet refereed.',
  'Two inside roots: open only for degrees 41 to 9 352.', 'Proved 10 Dec 2026 (file 08:15); made effective at 09:07 (BOYD-F-EFFECTIVE.md); refereed 09:23.',
  (2, 'specialists', 'specialists in Mahler measure; may already be known to them'), (2, 'solid', 'a short limit argument with heavy classical inputs')),
 (14, 'Boyd holds in two classes: few outside, or at most one inside', 'Schinzel–Zassenhaus, non-reciprocal case', [('PARTLY KNOWN', 'grey'), ('PROVED ON PAPER', 'chk')],
  'If at most 2/3 of the roots of a non-reciprocal α lie outside the circle, Boyd\'s bound follows from Smyth\'s 1971 theorem in one line. If at most one root lies inside, it follows from the classification of small Pisot numbers. Together: every α of degree ≤ 6.',
  'The first class passes exactly through Boyd\'s extremal x³ + x² − 1, so it shows where any proof has no room to lose.',
  ('NOT BEATEN', 'not'), 'The first part is surely known in some form; the second is a clean case, novelty unchecked.',
  'No Lean. Proved on paper; the Pisot classification is cited second-hand. An AI referee checked every step and recomputed the margins: correct, given the classification.',
  '', 'Smyth 1971 (M ≥ θ₀); Dufresnoy–Pisot 1955; ours, 10 Dec 2026 (file 03:48).',
  (1, 'nobody', 'a reduction that maps what is left'), (1, 'routine', 'a few lines on top of known theorems')),
 (15, 'Smyth classes S1 and S2', 'Schinzel–Zassenhaus, non-reciprocal case', [('OURS · NOVELTY UNCHECKED', 'ours'), ('PROVED + EXACT CHECK', 'chk')],
  "We rebuilt Smyth's 1971 method from its outline. Reading the first coefficients of P/P* sorts α into classes. If the first non-zero coefficient has size 2 or more, n·log house ≥ 0.4812. In class S2 it is ≥ 0.3822, above He's 0.3466, whatever the number of roots outside.",
  'A graded inequality that beats the newest record (He, Nov 2026) on a whole class.',
  ('NOT BEATEN', 'not'), 'In its class, 0.3822 is above He\'s 0.3466; not a bound for all α. Smyth\'s own paper was not reached.',
  'No Lean. Proved on paper; the class-S2 constant has an exact-rational certificate (script). An AI referee re-derived the S2 constants independently and found no error.',
  '', 'Smyth 1971 (sharp θ₀); He 2026 (0.3466); ours, 10 Dec 2026 (file 08:23).',
  (2, 'specialists', 'specialists in Mahler measure'), (2, 'solid', 'Schur conditions plus an exact certificate')),
 (16, 'Where the methods stop', 'Schinzel–Zassenhaus, limits of methods', [('OURS · NEGATIVE', 'neg'), ('ARGUMENT + COMPUTATION', 'chk')],
  "He's method cannot be pushed past 0.3466: a configuration of points satisfies every inequality it uses and still gets there. At Boyd's cubic, He's main inequality is 43% loose. And no argument that reads only finitely many coefficients of P/P* can prove the missing piece (Conjecture S).",
  'It tells the next attempt what not to try.',
  ('NOT APPLICABLE', 'unk'), 'A negative result about methods; nothing to beat.',
  'No Lean. Written arguments with exact and floating-point computation; an AI referee found no error (one rounding nit: 1.4304 → 1.43016).',
  'Boyd\'s guess itself is not proved.', 'Both found 10 Dec 2026 (files 03:50 and 08:23).',
  (1, 'nobody', 'useful to whoever tries next'), (2, 'solid', 'explicit configurations and counterexamples')),
]
rows = ''.join(row(*r) for r in ROWS)
sec = f'''
<div style="font-family: 'Geist Mono', monospace; font-size: 12px; font-weight: 600; letter-spacing: 0.08em; text-transform: uppercase; color: #2563eb; border-bottom: 1px solid #2563eb; padding: 18px 0 6px">Rows 11–16 · Boyd's guess, night of 9–10 Dec · added {T} Vilnius · the guess itself is not proved</div>
{rows}'''
s = rep(s, '</div></div></div>\n\n<div style="font-family: \'Geist Mono\', monospace; font-size: 12px; font-weight: 600; letter-spacing: 0.08em; text-transform: uppercase; color: #4b4b4f; border-bottom: 1px solid #cfcfd3; padding-bottom: 6px">Where this leaves things</div>',
        '</div></div>' + sec + '</div>\n\n<div style="font-family: \'Geist Mono\', monospace; font-size: 12px; font-weight: 600; letter-spacing: 0.08em; text-transform: uppercase; color: #4b4b4f; border-bottom: 1px solid #cfcfd3; padding-bottom: 6px">Where this leaves things</div>')
s = rep(s, '<b>Still open:</b> Conjecture A (0.2228 from the hedgehog alone) and Dubinin\'s Exercise 4.4(7).</p>',
        '<b>Still open:</b> Conjecture A (0.2228 from the hedgehog alone; a third attempt was stopped on the night of 9–10 Dec) and Dubinin\'s Exercise 4.4(7). <b>Boyd\'s guess (rows 11–16):</b> not proved; checked to degree 40, proved in classes, and the limits of two methods mapped. Nothing here is human-checked.</p>')
H2 = int(sys.argv[3]) if len(sys.argv) > 3 else 5200
s = rep(s, 'min-height: 3700px;', f'min-height: {H2}px;')
s = rep(s, '"$preview":{"width":1200,"height":3700}', f'"$preview":{{"width":1200,"height":{H2}}}')
wr('ResultsExplained-part2.dc.html', s)

# ======================= ResultsExplained part 1: matrix rows + Boyd section =======================
s = rd('ResultsExplained.dc.html')
C = '<div style="display: flex; justify-content: center; align-items: center; height: 26px">'
box = C + '<span style="width: 16px; height: 16px; box-sizing: border-box; border: 2px solid #0b0b0c"></span></div>'
dash = C + '<span style="width: 16px; height: 2px; background: #d9d9dc"></span></div>'
def mrow(n, name, paper, ai):
    cells = [box if paper else dash, box if ai else dash] + [dash] * 6
    return f'<div style="font-family: \'Geist Mono\', monospace; font-size: 13px; font-weight: 600; color: #2563eb">{n}</div><div style="font-size: 13px; line-height: 26px; white-space: nowrap; overflow: hidden; text-overflow: ellipsis">{name}</div>' + ''.join(cells)
M = [(11, "Boyd's bound to degree 40 (computed)", 0, 1), (12, 'Minima 29–37, degrees 31, 37 (computed)', 0, 1), (13, 'Theorem F (now effective)', 1, 1),
     (14, 'Boyd in two classes', 1, 1), (15, 'Smyth classes S1, S2', 1, 1), (16, 'Where the methods stop', 1, 1)]
end = 'Sharp Lipschitz threshold</div>'
k = s.find(end); assert s.count(end) == 1
k2 = s.find('</div>\n<div style="display: flex; flex-wrap: wrap; gap: 8px 22px; font-size: 12px; color: #4b4b4f; align-items: center">', k)
assert k2 > 0
s = s[:k2] + ''.join(mrow(*m) for m in M) + s[k2:]
s = rep(s, 'not done, or no Lean</span></div>', 'not done, or no Lean</span><span>rows 11–16: Boyd\'s guess, 9–10 Dec; nothing in Lean; AI referee for all six (BOYD-REFEREE); "computed" rows have no paper proof to mark</span></div>')
sec1 = f'''
<div style="font-family: 'Geist Mono', monospace; font-size: 12px; font-weight: 600; letter-spacing: 0.08em; text-transform: uppercase; color: #2563eb; border-bottom: 1px solid #2563eb; padding-bottom: 6px">Tonight · Boyd's guess, the sharp constant · {T} Vilnius, 10 Dec</div>
<div style="display: flex; flex-direction: column; gap: 10px; font-size: 15px; line-height: 23px">
<p style="margin: 0">In 1985 <b>David Boyd</b>, after long computer searches, guessed the best possible constant: <b>n·log house(α) ≥ (3/2)·log θ₀ = 0.4218</b>, where θ₀ = 1.3247 is the smallest Pisot number (the "plastic number"). The polynomial x³ + x² − 1 reaches it exactly, so nothing larger can hold. Overnight on 9–10 Dec the project tried to prove it. <b style="color: #b91c1c">It is not proved.</b></p>
<p style="margin: 0">What came out: a computer check of every degree up to 40 (the literature stopped at 28), with surprises in degrees 31 and 37; proofs for several classes of α (few roots outside, at most one inside, Smyth's classes, and large degree when few roots are inside); and two maps of where known methods stop. An AI referee found no wrong proof and repaired a gap in the search. Rows 11–16 of part 2 explain each one. Nothing is checked by a human or in Lean.</p>
</div>
<svg width="1104" height="108" viewBox="0 0 1104 108" role="img" aria-label="History of the sharp constant: Boyd 1985 guess, Rhin and Wu 2007 check to degree 28, Dimitrov 2019, He and shou 2026, ours 2026 check to degree 40" style="display: block">
<line x1="20" y1="40" x2="1084" y2="40" stroke="#cfcfd3" stroke-width="1.5"/>
<g font-size="12" fill="#0b0b0c">
<circle cx="40" cy="40" r="6" fill="#8a8a90"/><text x="40" y="22" text-anchor="start">Smyth · 1971</text><text x="40" y="64" text-anchor="start" fill="#4b4b4f">0.4218 cannot be beaten</text>
<circle cx="250" cy="40" r="6" fill="#8a8a90"/><text x="250" y="22">Boyd · 1985</text><text x="250" y="64" fill="#4b4b4f">guesses 0.4218 is the truth</text><text x="250" y="80" fill="#4b4b4f">(checked to degree 12)</text>
<circle cx="470" cy="40" r="6" fill="#8a8a90"/><text x="470" y="22">Rhin–Wu · 2007</text><text x="470" y="64" fill="#4b4b4f">checked to degree 28</text>
<circle cx="660" cy="40" r="6" fill="#8a8a90"/><text x="660" y="22">Dimitrov · 2019</text><text x="660" y="64" fill="#4b4b4f">proves 0.1733 for all α</text>
<circle cx="840" cy="40" r="7" fill="#fff7ed" stroke="#ea580c" stroke-width="2" stroke-dasharray="3 2"/><text x="840" y="22">He + shou · Nov 2026</text><text x="840" y="64" fill="#4b4b4f">0.3466 (unrefereed)</text>
<circle cx="1000" cy="40" r="7" fill="#2563eb"/><text x="1000" y="22" font-weight="600">ours · 10 Dec 2026</text><text x="1000" y="64" fill="#4b4b4f">checked to degree 40</text><text x="1000" y="80" fill="#4b4b4f">guess not proved</text>
</g></svg>
'''
anchor1 = '<div style="font-family: \'Geist Mono\', monospace; font-size: 12px; font-weight: 600; letter-spacing: 0.08em; text-transform: uppercase; color: #4b4b4f; border-bottom: 1px solid #cfcfd3; padding-bottom: 6px">The tool: hedgehogs and capacity</div>'
s = rep(s, anchor1, sec1 + '\n' + anchor1)
s = rep(s, 'The 10 results one by one', 'The 16 results one by one (rows 11–16: Boyd\'s guess)')
H1 = int(sys.argv[4]) if len(sys.argv) > 4 else 3140
s = re.sub(r'min-height: 3140px;', f'min-height: {H1}px;', s, count=1)
s = rep(s, '"$preview":{"width":1200,"height":3140}', f'"$preview":{{"width":1200,"height":{H1}}}')
wr('ResultsExplained.dc.html', s)

# ======================= ResultsExplained notes =======================
s = rd('ResultsExplained-notes.dc.html')
NS = f'<div style="display: flex; flex-direction: column; gap: 8px"><div style="font-size: 11px; line-height: 14px; font-weight: 600; letter-spacing: 0.08em; text-transform: uppercase; font-family: &quot;Geist Mono&quot;, monospace; color: #b5b5ba">Rows 11–16 · added {T} Vilnius, 10 Dec</div><div style="font-size: 13px; line-height: 19px; color: #b5b5ba">Boyd&#39;s guess, night of 9–10 Dec, from <span style="font-family: &quot;Geist Mono&quot;, monospace">explore/BOYD-VERIFY.md</span>, <span style="font-family: &quot;Geist Mono&quot;, monospace">BOYD-LITERATURE.md</span>, <span style="font-family: &quot;Geist Mono&quot;, monospace">BOYD-REDUCTION.md</span>, <span style="font-family: &quot;Geist Mono&quot;, monospace">BOYD-HE-PUSH.md</span>, <span style="font-family: &quot;Geist Mono&quot;, monospace">BOYD-S-J2.md</span>, <span style="font-family: &quot;Geist Mono&quot;, monospace">BOYD-S-SMYTH.md</span>, BOYD-F-EFFECTIVE.md, BOYD-REFEREE.md and RESULTS.md rows B1–B6. Same ratings and tags; a History line was added to each card. <b>The guess itself is not proved.</b> "Computed" = exhaustive search with floating-point pruning (margins, not interval arithmetic) and exact certification. AI referee only; no Lean, no human.</div></div>'
anc = "<div style=\"display: flex; flex-direction: column; gap: 8px\"><div style=\"font-size: 11px; line-height: 14px; font-weight: 600; letter-spacing: 0.08em; text-transform: uppercase; font-family: 'Geist Mono', monospace; color: #b5b5ba\">Sources</div>"
s = rep(s, anc, NS + anc)
NH = int(sys.argv[5]) if len(sys.argv) > 5 else 2000
s = rep(s, 'min-height: 2000px;', f'min-height: {NH}px;')
s = rep(s, '"$preview":{"width":440,"height":2000}', f'"$preview":{{"width":440,"height":{NH}}}')
wr('ResultsExplained-notes.dc.html', s)

# ======================= Links strips =======================
BOYD_URL = DECK or ''
NEW = [
  (BOYD_URL or ART + '#artboard-ResultsExplained-part2', '▶ Boyd\'s guess: progress' if BOYD_URL else 'Boyd deck: link coming', ('OURS · deck · 26 slides · voiced · not proved' if BOYD_URL else 'being built now · meanwhile opens Results explained')),
  ('https://claude.ai/artifact/W5MUpUHNy3so2G4GiMPWLx', '▶ Dubinin\'s hedgehog bound', 'OURS · deck · 33 slides · voiced · the doubled constant'),
  ('https://claude.ai/artifact/NWgYBunz1J1PHQBQPccDua#mahler', '▶ Lehmer\'s problem', 'video · 9 min 45 s · Mahler measure · mostly known maths'),
]
def tile(u, t, sub):
    return f'<a href="{u}" target="_blank" rel="noopener" style="flex: 1 1 0; min-width: 0; display: flex; flex-direction: column; justify-content: center; gap: 6px; box-sizing: border-box; padding: 10px 14px; border: 3px solid #2563eb; background: #ffffff; color: #0b0b0c; text-decoration: none"><span style="font-size: 22px; line-height: 28px; font-weight: 600; color: #1e3a8a">{t}</span><span style="font-size: 13px; line-height: 17px; color: #4b4b4f">{sub}</span></a>'
for name in ['Links-now', 'Links-team', 'Links-research', 'Links-archive']:
    s = rd(name + '.dc.html')
    s = s.replace('padding: 16px 20px; border: 3px solid #0b0b0c;', 'padding: 10px 14px; border: 3px solid #0b0b0c;')
    s = s.replace('font-size: 30px; line-height: 36px; font-weight: 600; color: #1e3a8a', 'font-size: 22px; line-height: 28px; font-weight: 600; color: #1e3a8a')
    s = s.replace('font-size: 15px; line-height: 20px; color: #4b4b4f">', 'font-size: 13px; line-height: 17px; color: #4b4b4f">')
    s = rep(s, '<div style="flex: 1 1 auto; display: flex; gap: 14px; align-items: stretch">', '<div style="flex: 1 1 auto; display: flex; gap: 10px; align-items: stretch">' + ''.join(tile(*t) for t in NEW))
    s = rep(s, 'Updated 18:21 Vilnius time, 8 Dec · PRESENTATIONS AND PAGES · links open in Play or full screen', f'Updated {T} Vilnius time, 10 Dec (3 new, blue) · PRESENTATIONS AND PAGES · links open in Play or full screen')
    wr(name + '.dc.html', s)
print('ok', T, 'referee file:', REF)
