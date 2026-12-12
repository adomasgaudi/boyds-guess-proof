# Timeline (DIRECTION) frame: bring the Boyd block up to date (10 Dec 2026, midday).
# Reads the live copies in live/ (re-fetch before each publish), writes out/.
# python build.py HH:MM [HIST_ZOOM] [--tag]
import os, re, sys
B = os.path.dirname(os.path.abspath(__file__))
T = sys.argv[1]
ZOOM = sys.argv[2] if len(sys.argv) > 2 and not sys.argv[2].startswith('--') else '1'
TAG = '--tag' in sys.argv
def rd(n): return open(os.path.join(B, 'live', n), encoding='utf8').read()
def wr(n, s): open(os.path.join(B, 'out', n), 'w', encoding='utf8', newline='\n').write(s)
def rep(s, a, b, n=1):
    c = s.count(a)
    assert c == n, (a[:80], c)
    return s.replace(a, b)
MONO = "font-family: 'Geist Mono', monospace; font-size: 0.9em; color: #4b4b4f"
def f(p): return f'<span style="{MONO}">{p}</span>'
LAB = 'font-size: 12px; line-height: 16px; font-weight: 600; letter-spacing: 0.06em'
SRCS = ['BOYD-LITERATURE', 'BOYD-VERIFY', 'BOYD-REDUCTION', 'BOYD-HE-PUSH', 'BOYD-S-J2', 'BOYD-S-SMYTH', 'BOYD-F-EFFECTIVE',
        'BOYD-REFEREE', 'BOYD-N2', 'BOYD-RECIPROCAL', 'BOYD-CONJ-H', 'BOYD-SUMMARY']
SRC = ', '.join(f('explore/' + x + '.md') for x in SRCS) + ', ' + f('deck/BOYD-CHECK.md')

# file save times, Vilnius (explore/*.md and the run logs named)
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
  ('10:13', 'done', 'Two inside: N(2) 9 353 → <b>3 162</b>; three inside: N(3) → 8 769 (sharper cross terms, split by size of the inside roots)', 'explore/BOYD-N2.md (bound-j2 log)'),
  ('10:28', 'turn', 'Theorem J generalised (J_G): Boyd holds for reciprocal α with κ ≤ <b>0.374</b>; every reciprocal α has n·log house ≥ <b>0.38795</b> (was 0.3794). Arb-certified', 'explore/BOYD-CONJ-H.md (conjh-arb script)'),
  ('10:32', 'done', 'Reciprocal side: Pritsker\'s method fails when conjugates lie on the circle; given Conjecture A, Boyd holds for κ ≥ 0.4717', 'explore/BOYD-RECIPROCAL.md'),
  ('11:07', 'turn', 'N(2) → <b>2 389</b> by a certified search over the start of g = P/P*, all degrees at once (0 unproved prunes)', 'explore/BOYD-N2.md (certify-2389 log)'),
  ('11:23', 'done', 'N(3) → 5 750. Blocker found: "Boyd-core" starts 1 − z⁴ − z⁶, whose two zeros have product exactly 1/θ₀; only the budgets remove them, from n ≈ 2 365', 'explore/BOYD-N2.md'),
  ('12:01', 'grey', 'Reciprocal band: shape lemma false; Dubinin\'s machinery generalises only one configuration at a time; no mixed Jensen identity found. κ stays 0.374', 'explore/BOYD-CONJ-H.md §6–8'),
  ('12:01', 'done', 'Exact LP test supports Conjecture H: margin δ ≥ 0.17 for κ ≤ 0.45 in every search (evidence, not proof)', 'explore/BOYD-CONJ-H.md §8'),
  ('12:13', 'done', 'Proof work paused at your request; everything so far gathered in one file: 30 results, open regions R1 (non-reciprocal) and R2 (reciprocal)', 'explore/BOYD-SUMMARY.md'),
]
NEXT = [
  ('run', 'Two inside conjugates, non-reciprocal α, degrees 41 ≤ n ≤ 2 388', 'running · certified search in chunks at degree 800, log still growing at 12:14; next idea: a gap lemma that removes the Boyd cores · explore/BOYD-N2.md'),
  ('nobody', 'Reciprocal α with 0.374 < κ < ½ (0.374–0.4717 if Conjecture A holds)', 'blocked · needs a certificate that works for all angles at once (a mixed Jensen identity): the same core as Conjecture A'),
  ('nobody', 'Classify complex Pisot numbers up to modulus 1.2348 (would give the two-inside case in low degree)', 'nobody on it · thesis-sized (Garth 2003 stops at 1.17)'),
  ('you', 'A specialist to read the proofs (Theorem F and its effective forms, the classes, Theorem J_G)', 'needs you · AI referee only, and not yet for BOYD-F-EFFECTIVE, -N2, -CONJ-H; no human'),
]
DOT = {'done': 'width: 12px; height: 12px; background: #0b0b0c', 'turn': 'width: 12px; height: 12px; background: #2563eb',
       'grey': 'width: 12px; height: 12px; background: #d9d9dc', 'run': 'width: 12px; height: 12px; border-radius: 50%; background: #2563eb',
       'nobody': 'width: 12px; height: 12px; box-sizing: border-box; border: 2px dashed #d9d9dc', 'you': 'width: 12px; height: 12px; transform: rotate(45deg) scale(0.85); background: #b91c1c'}
def dot(k): return f'<span style="display: inline-block; flex-shrink: 0; {DOT[k]}"></span>'
KEY = [('done', 'done'), ('turn', 'turning point'), ('grey', 'dropped or no gain'), ('run', 'running'), ('nobody', 'nobody on it / blocked'), ('you', 'needs you')]
key = ''.join(f'<span style="display: inline-flex; align-items: center; gap: 6px">{dot(k)}{t}</span>' for k, t in KEY)

s = rd('Timeline.dc.html')
# drop an "updating" tag if the live copy carries one
s = re.sub(r'\n<div data-updating-tag[^\n]*</div>', '', s)
s = s.replace('gap: 28px; position: relative">', 'gap: 28px">', 1)
if TAG:
    s = rep(s, 'display: flex; flex-direction: column; gap: 28px">\n', 'display: flex; flex-direction: column; gap: 28px; position: relative">\n<div data-updating-tag style="position: absolute; top: 10px; right: 14px; font-family: \'Geist Mono\', monospace; font-size: 11px; line-height: 14px; font-weight: 600; letter-spacing: 0.06em; padding: 3px 8px; background: #f97316; color: #fff; border-radius: 4px">UPDATING…</div>\n')

rows = ''.join(f'<div style="display: grid; grid-template-columns: 20px 56px minmax(0, 1fr) 300px; column-gap: 10px; align-items: center; min-height: 32px; padding: 2px 0; border-bottom: 1px solid #e6e6e8">{dot(k)}<span style="font-family: \'Geist Mono\', monospace; font-size: 13px; color: #4b4b4f">{t}</span><span style="font-size: 15px; line-height: 20px">{x}</span><span style="font-size: 12px; line-height: 17px; text-align: right">{f(src)}</span></div>' for t, k, x, src in ROUTE)
nxt = ''.join(f'<div style="display: grid; grid-template-columns: 20px minmax(0, 1fr) 420px; column-gap: 10px; align-items: center; min-height: 34px; padding: 2px 0; border-bottom: 1px solid #e6e6e8">{dot(k)}<span style="font-size: 15px; line-height: 21px">{x}</span><span style="font-size: 13px; line-height: 18px; color: #4b4b4f">{w}</span></div>' for k, x, w in NEXT)
blk = f'''<div style="display: flex; flex-direction: column; gap: 14px; padding: 20px 24px; border: 2px solid #2563eb; border-radius: 8px">
<span style="{LAB}; color: #2563eb">DIRECTION NOW · {T} Vilnius, 10 Dec</span>
<h1 style="margin: 0; font-size: 28px; line-height: 35px; font-weight: 600">Live lead: Boyd's guess, the sharp constant 0.4218. Not proved; partial results.</h1>
<span style="font-size: 15px; line-height: 22px; color: #4b4b4f">Boyd's guess: n·log house(α) ≥ (3/2)·log θ₀ = 0.4218 for every algebraic integer α that is not a root of unity (equality for x³ + x² − 1). Best proved for all α: 0.3466 (He + shou, Nov 2026). <b style="color: #0b0b0c">Still open:</b> non-reciprocal α with two conjugates inside the circle in degrees 41–2 388 (three inside: 41–5 749), and reciprocal α with 0.374 < κ < ½ (κ = share of conjugates outside the circle). Nothing below is checked by a human or in Lean.</span>
<div style="display: flex; flex-wrap: wrap; column-gap: 18px; row-gap: 4px; font-size: 12px; line-height: 16px; color: #4b4b4f">{key}</div>
<span style="{LAB}; color: #4b4b4f; margin-top: 4px">ROUTE · night of 9–10 Dec and the morning after, file save times, Vilnius</span>
<div style="display: flex; flex-direction: column">{rows}</div>
<span style="{LAB}; color: #4b4b4f; margin-top: 4px">NEXT ON BOYD'S GUESS · as of {T}</span>
<div style="display: flex; flex-direction: column">{nxt}</div>
</div>
'''
BELOW = f'<span style="{LAB}; color: #8a8a90">BELOW: THE DIRECTION OF 8 DEC, KEPT AS HISTORY</span>'
a = s.index('<!--/stamp-->\n') + len('<!--/stamp-->\n')
b = s.index(BELOW)
s = s[:a] + blk + s[b:]
# stamp
s, k = re.subn(r'<b style="color: #0b0b0c">Boyd block (added|updated) [0-9:]+ Vilnius, 10 Dec</b> from .*?; the rest',
               f'<b style="color: #0b0b0c">Boyd block updated {T} Vilnius, 10 Dec</b> from {SRC.replace(chr(92), chr(92)*2)}; the rest', s, count=1, flags=re.S)
assert k == 1
# history: compact with zoom (wrapper keeps the 28px rhythm)
if '<div data-history' not in s:
    h0 = s.index(BELOW) + len(BELOW)
    h1 = s.rindex('\n\n</div>\n</x-dc>')
    s = s[:h0] + '\n<div data-history style="display: flex; flex-direction: column; gap: 28px; zoom: ' + ZOOM + '">' + s[h0:h1] + '\n</div>' + s[h1:]
else:
    s = re.sub(r'(<div data-history [^>]*zoom: )[0-9.]+', r'\g<1>' + ZOOM, s, count=1)
wr('Timeline.dc.html', s)

# ---------- notes ----------
n = rd('Timeline-notes.dc.html')
H = "font-size: 11px; line-height: 14px; font-weight: 600; letter-spacing: 0.08em; text-transform: uppercase; font-family: 'Geist Mono', monospace; color: #b5b5ba"
N = 'font-size: 13px; line-height: 19px; color: #b5b5ba'
NM = "font-family: 'Geist Mono', monospace; font-size: 0.9em; color: #b5b5ba"
boyd = f'''<div data-boyd-notes style="display: flex; flex-direction: column; gap: 8px">
<div style="{H}">Top block: Boyd's guess (updated {T}, 10 Dec)</div>
<div class="n" style="{N}">Live lead since the night of 9–10 Dec; not proved. N(2): degree from which the two-inside case is proved; κ: share of conjugates outside the circle; "certified", "Arb": computer-assisted proofs. No human has checked any of it. Sources: <span style="{NM}">explore/BOYD-*.md</span>, run logs <span style="{NM}">explore/boyd-n2-*.log</span>.</div>
</div>
'''
n = re.sub(r'<div data-boyd-notes.*?\n</div>\n</div>\n', '', n, flags=re.S) if '<div data-boyd-notes' in n else n
WHAT = f'<div style="display: flex; flex-direction: column; gap: 8px">\n<div style="{H}">What it says</div>'
n = rep(n, WHAT, boyd + '\n' + WHAT.replace('What it says', 'Below: 8 Dec history · what it says'))
# 8 Dec sources: same words, fewer lines (the notes frame is 740 px tall)
i = n.index('<div class="n" style="font-size: 13px; line-height: 19px; color: #b5b5ba">from board/STATUS.md and the prior-art check</div>')
j = n.index('<div class="n" style="font-size: 13px; line-height: 19px; color: #b5b5ba">Project files are local, so they are named, not linked.</div>')
n = n[:i] + f'''<div class="n" style="{N}">From board/STATUS.md and the prior-art check; targets from <span style="{NM}">explore/TARGETS-2.md</span> (two items without odds left out; before proposing a benchmark target, check <a href="https://github.com/leanprover/lean-eval-submissions/tree/main/results" target="_blank" rel="noopener" style="color: #60a5fa; font-weight: 600; text-decoration: underline; text-underline-offset: 2px">lean-eval results</a> for solved status); <span style="{NM}">explore/TWO-LENGTH-PROOF.md</span> (18:15), <span style="{NM}">explore/SN-ATTEMPT-PRELIM.md</span> (18:24), <span style="{NM}">FINDINGS.md</span> (F258–F264), file times. Project files are local, so they are named, not linked.</div>
''' + n[n.index('\n', j) + 1:]
# 8 Dec "how to read" folded into one line
HOW = n[n.index(f'<div style="display: flex; flex-direction: column; gap: 8px">\n<div style="{H}">How to read it</div>'):]
HOW = HOW[:HOW.index('</div>\n</div>\n') + len('</div>\n</div>\n')]
n = rep(n, HOW, '')
n = rep(n, '<div class="n" style="font-size: 13px; line-height: 19px; color: #b5b5ba">where the project is going, and how it got here</div>\n', '')
n = rep(n, 'the aim is something a research mathematician would stop for.</div>', 'the aim is something a research mathematician would stop for. Chart: position = time, row = workstream.</div>')
wr('Timeline-notes.dc.html', n)
print('ok')
