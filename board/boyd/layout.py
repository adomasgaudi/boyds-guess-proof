# python layout.py live-canvas.json out-canvas.json  -> applies the Boyd-update layout and checks overlaps on page "now"
import json, sys
c = json.load(open(sys.argv[1], encoding='utf8'))
b = c['boards']
H = json.load(open(sys.argv[3], encoding='utf8')) if len(sys.argv) > 3 else {}
def h(k, v): b[k]['h'] = v
def dy(k, d): b[k]['y'] += d
# Goal row grows upward (Goal content was already cut off at h 920)
GH = H.get('Goal', 1680)
d = (-420 - GH) - b['Goal.dc.html']['y']
for k in ['Goal.dc.html', 'Goal-notes.dc.html', 'Links-thmJ-goal.dc.html']: dy(k, d)
if 'boyd-mark' in c['notes']: c['notes']['boyd-mark']['y'] += d
h('Goal.dc.html', GH)
# Map grows down; Strategy moves under it
MH = H.get('Map', 1330); h('Map.dc.html', MH)
need = b['Map.dc.html']['y'] + MH + 120 - b['Strategy.dc.html']['y']
if need > 0:
    for k in ['Strategy.dc.html', 'Strategy-notes.dc.html']: dy(k, need)
h('Strategy.dc.html', H.get('Strategy', 2250))
h('Timeline.dc.html', H.get('Timeline', 2730))
h('Lean.dc.html', H.get('Lean', 1790))
# Findings grows; its column below moves down by the same amount
FH = H.get('Findings', 2870); dF = FH - b['Findings.dc.html']['h']
h('Findings.dc.html', FH)
for k in ['ValueSpaces.dc.html', 'ValueSpaces-notes.dc.html', 'FindingsPCA.dc.html', 'FindingsPCA-notes.dc.html']: dy(k, dF)
h('FindingsPCA-notes.dc.html', H.get('FindingsPCA-notes', 1840))
h('ResultsExplained-part2.dc.html', H.get('RE2', 5630))
h('ResultsExplained-notes.dc.html', H.get('REN', 2110))
b['ResultsExplained-part2.dc.html']['title'] = 'RESULTS EXPLAINED · part 2 · the 16 results (11–16: Boyd\'s guess, 9–10 Dec): plain words, beaten or not, checking, history, impact and difficulty'
# Rules and the science deck tile: below whatever ends above them in their columns
def page(k): return b[k].get('page', 'now')
def ov(a, k):
    A, K = b[a], b[k]
    return not (A['x'] + A['w'] <= K['x'] or K['x'] + K['w'] <= A['x'] or A['y'] + A['h'] <= K['y'] or K['y'] + K['h'] <= A['y'])
for k in ['Rules.dc.html', 'Links-science-team.dc.html']:
    for _ in range(20):
        hit = [a for a in b if a != k and page(a) == page(k) and ov(a, k)]
        if not hit: break
        b[k]['y'] = max(b[a]['y'] + b[a]['h'] for a in hit) + 120
json.dump(c, open(sys.argv[2], 'w', encoding='utf8'), ensure_ascii=False, separators=(',', ':'))
bad = [(a, k) for a in b for k in b if a < k and page(a) == page(k) and ov(a, k)]
print('overlaps:', bad)
for k in ['Goal.dc.html', 'Goal-notes.dc.html', 'Links-thmJ-goal.dc.html', 'Strategy.dc.html', 'Strategy-notes.dc.html', 'ValueSpaces.dc.html', 'FindingsPCA.dc.html', 'FindingsPCA-notes.dc.html', 'Rules.dc.html', 'Links-science-team.dc.html']:
    print(k, b[k]['x'], b[k]['y'], b[k]['w'], b[k]['h'])
