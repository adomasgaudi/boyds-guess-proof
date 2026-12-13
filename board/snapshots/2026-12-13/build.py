# Builds: updated scrubber DATA, History artboard, snapshot SVGs + data (AI-only boards, 13 Dec 2026).
import json, re, os, sys, copy, datetime as dt, html
sys.stdout.reconfigure(encoding='utf-8')
S = r'C:\Users\fresh prince\AppData\Local\Temp\claude\s\856824223010\scratchpad'
ART = os.path.join(S, 'art', 'project')
SNAP = r'C:\Users\fresh prince\Desktop\coding\godel-monodromy\board\snapshots\2026-12-13'
os.makedirs(SNAP, exist_ok=True)
esc = lambda s: html.escape(str(s), quote=True)

# ---------------- 1. scrubber data ----------------
src = open(os.path.join(S, 'art', 'orig', 'project', 'T3TimeB-Scrubber-tln1.dc.html'), encoding='utf-8').read()
lines = src.split('\n')
li = [i for i, l in enumerate(lines) if l.startswith('const DATA = ')][0]
D = json.loads(lines[li][len('const DATA = '):].rstrip().rstrip(';'))
assert len(D['steps']) == 79 and D['steps'][-1]['t'] == '13 Dec 10:20'
notes = D['notes']
n82 = len(notes); notes.append('Lean v24–v25 (08:42, 10:01): acceptance of every uniform k = 3 stage (d ≥ 35) kernel-checked; split trees of d = 32–34 logged and kernel-checked (audit C5 closed); certificate bounds still hypotheses')
n83 = len(notes); notes.append('coupled Schur bound + R(z⁴) keys, Arb-proved (13 Dec 10:20); AI referee (10:34): SOUND WITH FIXES, no soundness error, procedural fixes F1–F7 (applied 10:37, re-verification running)')
n84 = len(notes); notes.append('Lean: acceptance kernel-checked; certificate bounds of stage 41–∞ being kernel-checked (T6): 14 of 48 so far')
K3, K2, K4 = 3, 2, 4  # row indices
def with_k3(rows):
    rows = copy.deepcopy(rows)
    rows[K3] = [[a, b, lv, (n82 if (lv == 'PL' and a >= 32) else n)] for a, b, lv, n in rows[K3]]
    return rows
s0830 = D['steps'][77]; s1020 = D['steps'][78]
assert s0830['t'] == '13 Dec 08:30'
s1001 = {k: copy.deepcopy(v) for k, v in s0830.items()}
s1001['t'] = '13 Dec 10:01'
s1001['head'] = 'Lean v25: every uniform k = 3 stage kernel-checked (v24, 08:42); split trees of k = 3, d = 32–34 and k = 4, d = 44–53 fixed to the logged ones (audit C5 closed)'
s1001['rows'] = with_k3(s0830['rows'])
s1020['rows'] = with_k3(s1020['rows'])
s1034 = {k: copy.deepcopy(v) for k, v in s1020.items()}
s1034['t'] = '13 Dec 10:34'
s1034['head'] = 'AI referee: k = 4, d = 41 (coupled bound) SOUND WITH FIXES, no soundness error; fixes applied 10:37. Lean: k = 2 stage 41–∞ at 14 of 48 certificates; k = 4/5 certificate queue (about 860 h kernel time) running'
r4 = s1034['rows'][K4]
for seg in r4:
    if seg[0] == 41 and seg[1] == 41: seg[2] = 'R'; seg[3] = n83
assert any(s[2] == 'R' for s in r4)
for seg in s1034['rows'][K2]:
    if seg[0] == 42: seg[3] = n84
D['steps'] = D['steps'][:78] + [s1001, s1020, s1034]
D['miles'][-1] = len(D['steps']) - 1
lines[li] = 'const DATA = ' + json.dumps(D, ensure_ascii=False, separators=(', ', ': ')) + ';'
open(os.path.join(ART, 'T3TimeB-Scrubber-tln1.dc.html'), 'w', encoding='utf-8', newline='').write('\n'.join(lines))

# ---------------- 2. series ----------------
def ptime(t):
    m = re.match(r'(\d+) Dec(?: (\d\d):(\d\d))?', t)
    day = int(m.group(1)); h = int(m.group(2) or 12); mi = int(m.group(3) or 0)
    return dt.datetime(2026, 12, day, h, mi)
PROVED = {'P', 'R', 'L1', 'L2', 'PL'}
DMAX = 100
rowsK = [(1, 1), (2, 2), (3, 3), (4, 4), (5, 5)]  # (k, row index)
def lvl_at(segs, d):
    for a, b, lv, n in segs:
        if d >= a and (b < 0 or d <= b): return lv
    return None
series = []
for st in D['steps']:
    rec = {'t': ptime(st['t']).strftime('%Y-%m-%dT%H:%M'), 'label': st['t'].replace(' ≈', ''), 'head': st['head'], 'open': {}, 'L1': 0, 'PL': 0, 'ANY': 0, 'cells': 0}
    for k, ri in rowsK:
        d0 = D['rows'][ri][2]; o = 0
        for d in range(d0, DMAX + 1):
            lv = lvl_at(st['rows'][ri], d); rec['cells'] += 1
            if lv not in PROVED: o += 1
            if lv == 'L1': rec['L1'] += 1
            if lv == 'PL': rec['PL'] += 1
            if lv in ('PL', 'L1', 'L2'): rec['ANY'] += 1
        rec['open'][k] = o
    series.append(rec)

lean_ms = [  # from lean-team/STATUS.md batch notes and scrubber steps (machine clock)
    ('2026-12-12T23:26', 'k ≥ d/3 row fully in Lean (Smyth proved)'),
    ('2026-12-13T00:35', 'k = 1 row proved (d ≥ 9), D–P tree in the kernel'),
    ('2026-12-13T01:15', 'search d ≤ 8 kernel-checked (v15)'),
    ('2026-12-13T01:26', 'first region stage in the kernel: k = 3, 41–44 (v16)'),
    ('2026-12-13T03:59', 'search d ≤ 9 kernel-checked (v18)'),
    ('2026-12-13T05:38', 'k = 2 stage 31–41: 16 certificates in the kernel (v20)'),
    ('2026-12-13T05:55', 'k = 2 acceptance in the kernel, both stages (v21)'),
    ('2026-12-13T08:42', 'all 12 uniform k = 3 stages kernel-checked (v24)'),
    ('2026-12-13T10:01', 'split trees fixed to logged ones, audit C5 closed (v25)'),
]
k3stages = [('2026-12-13T01:26', 1), ('2026-12-13T03:04', 2), ('2026-12-13T03:59', 4), ('2026-12-13T04:56', 7),
            ('2026-12-13T06:47', 9), ('2026-12-13T07:44', 11), ('2026-12-13T08:42', 12)]
leanrows = [  # STATUS.md per-row table: % of logical steps formalised (before -> now); kernel = fully kernel-checked, no trusted input (coordinator state 13 Dec ~10:45)
    ('|P(0)| ≥ 2', 100, 100, 'fully kernel-checked'),
    ('search, d ≤ 31', 45, 85, 'd ≤ 9 fully kernel-checked; 10–31 trusts the search output'),
    ('k = 1', 0, 100, 'fully kernel-checked for d ≥ 32 (d ≤ 31 goes to the search row)'),
    ('k ≥ d/3 (Smyth)', 0, 100, 'fully kernel-checked'),
    ('reciprocal', 0, 60, 'Theorem T is a hypothesis; Kronecker proved'),
    ('k = 2, d ≥ 32', 30, 95, 'd = 32–41 fully kernel-checked; stage 41–∞: 14 of 48 certificates'),
    ('k = 3, d ≥ 32', 35, 75, 'acceptance of all 12 uniform stages kernel-checked; certificate bounds are hypotheses'),
    ('k = 4, d ≥ 44', 35, 75, 'K45 certificate queue running (k = 4 about 250 h); 0 stages landed'),
    ('k = 5, d ≥ 75', 33, 75, 'K45 queue (k = 5 about 610 h) after k = 4; C11 re-runs pending'),
]
ag = json.load(open(os.path.join(S, 'work', 'agents_hourly.json')))
def loc(h): return (dt.datetime.strptime(h, '%Y-%m-%dT%H') + dt.timedelta(hours=2))
agents = {}
for kind in ('main', 'sub'):
    for h, n in ag[kind].items():
        t = loc(h)
        if t < dt.datetime(2026, 12, 8): continue
        agents.setdefault(t, [0, 0])[0 if kind == 'main' else 1] += n

# ---------------- 3. SVG helpers ----------------
T0, T1 = dt.datetime(2026, 12, 8), dt.datetime(2026, 12, 13, 12)
FONT = 'font-family="system-ui, -apple-system, Segoe UI, Helvetica, Arial, sans-serif"'
INK, MUTE, GRID = '#18181b', '#52525b', '#e4e4e7'
ROWC = {1: '#6d28d9', 2: '#0e7490', 3: '#15803d', 4: '#c2410c', 5: '#be185d'}
def svg(w, h, body, title):
    return (f'<svg xmlns="http://www.w3.org/2000/svg" width="{w}" height="{h}" viewBox="0 0 {w} {h}" {FONT} font-size="12" role="img" aria-label="{esc(title)}">'
            f'<rect width="{w}" height="{h}" fill="#ffffff"></rect>{body}</svg>')
def T(x, y, s, **kw):
    a = ' '.join(f'{k.replace("_", "-")}="{esc(v)}"' for k, v in kw.items())
    return f'<text x="{x:.1f}" y="{y:.1f}" {a}>{esc(s)}</text>'
def L(x1, y1, x2, y2, c=GRID, w=1, extra=''):
    return f'<line x1="{x1:.1f}" y1="{y1:.1f}" x2="{x2:.1f}" y2="{y2:.1f}" stroke="{c}" stroke-width="{w}" {extra}></line>'
def R(x, y, w, h, fill, stroke='none', extra=''):
    return f'<rect x="{x:.1f}" y="{y:.1f}" width="{max(0, w):.1f}" height="{max(0, h):.1f}" fill="{fill}" stroke="{stroke}" {extra}></rect>'
def P(pts, c, w=2):
    return f'<path d="{"M " + " L ".join(f"{x:.1f} {y:.1f}" for x, y in pts)}" fill="none" stroke="{c}" stroke-width="{w}" stroke-linejoin="round"></path>'
def time_axis(x0, x1, ybot, ytop, t0=T0, t1=T1):
    sx = lambda t: x0 + (t - t0).total_seconds() / (t1 - t0).total_seconds() * (x1 - x0)
    b = ''
    d = t0.replace(hour=0, minute=0)
    while d <= t1:
        if d >= t0:
            b += L(sx(d), ytop, sx(d), ybot) + T(sx(d) + 3, ybot + 15, d.strftime('%d Dec'), fill=MUTE)
        d += dt.timedelta(days=1)
    return sx, b

def chart_open(W=1440, H=380):
    x0, x1, yt, yb = 70, W - 260, 50, H - 40
    sx, b = time_axis(x0, x1, yb, yt)
    ymax = 100
    sy = lambda v: yb - v / ymax * (yb - yt)
    for v in (0, 25, 50, 75, 100):
        b += L(x0, sy(v), x1, sy(v)) + T(x0 - 8, sy(v) + 4, v, fill=MUTE, text_anchor='end')
    tnow = dt.datetime(2026, 12, 13, 10, 45)
    lab = []
    for k in (1, 2, 3, 4, 5):
        pts = []
        prev = None
        for r in series:
            t = dt.datetime.strptime(r['t'], '%Y-%m-%dT%H:%M'); v = r['open'][k]
            if prev is not None: pts.append((sx(t), sy(prev)))
            pts.append((sx(t), sy(v))); prev = v
        pts.append((sx(tnow), sy(prev)))
        b += P(pts, ROWC[k], 2.2)
        lab.append((sy(prev), k, prev))
    lab.sort(); last = -99
    for y, k, v in lab:
        y = max(y, last + 15); last = y
        b += T(sx(tnow) + 8, y + 4, f'k = {k}: {v} open', fill=ROWC[k], font_weight='600')
    b += T(x0, 28, 'Open degrees left per row (d ≤ 100), replayed from the scrubber\'s 81 steps', fill=INK, font_size='16', font_weight='700')
    b += T(x0, 44, 'open = not proved (open, numerical or partly proved). k = 4: 33–40, 42–43 (10 degrees); k = 5: 33–74 (42 degrees). AI-only.', fill=MUTE)
    return svg(W, H, b, 'Open degrees per row over time')

def chart_lean(W=1440, H=360):
    t0 = dt.datetime(2026, 12, 12, 18); t1 = dt.datetime(2026, 12, 13, 11)
    x0, x1, yt, yb = 70, 800, 50, H - 40
    sx = lambda t: x0 + (t - t0).total_seconds() / (t1 - t0).total_seconds() * (x1 - x0)
    b = ''
    for hh in range(0, 18, 2):
        t = t0 + dt.timedelta(hours=hh)
        b += L(sx(t), yt, sx(t), yb) + T(sx(t) - 14, yb + 15, t.strftime('%H:%M'), fill=MUTE)
    sy = lambda v: yb - v * (yb - yt)
    for v in (0, .25, .5, .75, 1):
        b += L(x0, sy(v), x1, sy(v)) + T(x0 - 8, sy(v) + 4, f'{int(v * 100)} %', fill=MUTE, text_anchor='end')
    tnow = dt.datetime(2026, 12, 13, 10, 45)
    for key, c, name in (('ANY', '#7c3aed', 'in Lean at all'), ('L1', '#2563eb', 'fully kernel-checked')):
        pts = []; prev = 0
        for r in series:
            t = dt.datetime.strptime(r['t'], '%Y-%m-%dT%H:%M')
            if t < t0: prev = r[key] / r['cells']; continue
            pts += [(sx(t), sy(prev)), (sx(t), sy(r[key] / r['cells']))]; prev = r[key] / r['cells']
        pts = [(x0, pts[0][1] if pts else sy(prev))] + pts + [(sx(tnow), sy(prev))]
        b += P(pts, c, 2.4) + T(sx(tnow) + 6, sy(prev) + 4, f'{name}: {prev * 100:.0f} %', fill=c, font_weight='600')
    # k = 3 stages count on right axis (of 12)
    pts = [(sx(t0), sy(0))]; prev = 0
    for t, n in k3stages:
        t = dt.datetime.strptime(t, '%Y-%m-%dT%H:%M'); pts += [(sx(t), sy(prev / 12)), (sx(t), sy(n / 12))]; prev = n
    pts.append((sx(tnow), sy(prev / 12)))
    b += P(pts, '#15803d', 2).replace('stroke-linejoin', 'stroke-dasharray="6 3" stroke-linejoin')
    b += T(sx(tnow) + 6, sy(1) + 4, 'k = 3 stages: 12 of 12', fill='#15803d', font_weight='600')
    for i, (t, s) in enumerate(lean_ms):
        t = dt.datetime.strptime(t, '%Y-%m-%dT%H:%M')
        b += f'<circle cx="{sx(t):.1f}" cy="{yb:.1f}" r="4" fill="{INK}"></circle>'
        b += T(1000, yt + 8 + i * 30, t.strftime('%d Dec %H:%M') + '  ' + s, fill=INK, font_size='12')
        b += T(sx(t) + 1, yb - 6 - (i % 3) * 12, str(i + 1), fill=INK, font_size='10', text_anchor='middle')
        b = b.replace(T(1000, yt + 8 + i * 30, t.strftime('%d Dec %H:%M') + '  ' + s, fill=INK, font_size='12'), T(1000, yt + 8 + i * 30, f'{i + 1}. ' + t.strftime('%d Dec %H:%M') + '  ' + s, fill=INK, font_size='12'))
    b += T(x0, 28, 'Lean coverage over time: share of (k, d) cells, k = 1..5, d ≤ 100', fill=INK, font_size='16', font_weight='700')
    b += T(x0, 44, 'Purple = fully kernel-checked or partly in Lean; blue = fully kernel-checked (scrubber levels). Dashed = k = 3 stages kernel-checked (STATUS.md). Numbered dots = milestones, list right.', fill=MUTE)
    return svg(W, H, b, 'Lean coverage over time')

def chart_agents(W=1440, H=300):
    x0, x1, yt, yb = 70, W - 200, 50, H - 40
    sx, b = time_axis(x0, x1, yb, yt)
    mx = max(m + s for m, s in agents.values())
    top = 20 * ((mx + 19) // 20)
    sy = lambda v: yb - v / top * (yb - yt)
    for v in range(0, top + 1, 20):
        b += L(x0, sy(v), x1, sy(v)) + T(x0 - 8, sy(v) + 4, v, fill=MUTE, text_anchor='end')
    bw = (x1 - x0) / ((T1 - T0).total_seconds() / 3600) - 1
    for t, (m, s) in sorted(agents.items()):
        if t > T1: continue
        x = sx(t)
        b += R(x, sy(m), bw, yb - sy(m), '#0e7490') + R(x, sy(m + s), bw, sy(m) - sy(m + s), '#f59e0b')
    b += R(x1 + 20, 60, 14, 10, '#0e7490') + T(x1 + 40, 69, 'sessions', fill=INK)
    b += R(x1 + 20, 80, 14, 10, '#f59e0b') + T(x1 + 40, 89, 'subagents', fill=INK)
    b += T(x1 + 20, 112, f'peak {mx} in one hour', fill=MUTE)
    b += T(x0, 28, 'Agents over time: Claude Code logs with at least one event in each hour (local time)', fill=INK, font_size='16', font_weight='700')
    b += T(x0, 44, 'All projects on this machine (not only Boyd). Background Lean/Arb jobs are not agents and are not counted. 13 Dec 10:00 hour partial.', fill=MUTE)
    return svg(W, H, b, 'Agents per hour')

LEVC = {'O': ('#ffffff', '#a1a1aa'), 'N': ('#f4f4f5', '#a1a1aa'), 'A': ('#fef3c7', '#d97706'), 'P': ('#dcfce7', '#16a34a'),
        'R': ('#4ade80', '#15803d'), 'L1': ('#3b82f6', '#1e40af'), 'PL': ('#ddd6fe', '#7c3aed'), 'S': ('#e4e4e7', '#a1a1aa')}
def chart_region(W=1440, H=440):
    last = D['steps'][-1]
    x0, yt = 110, 70; cw = 11.5; ch = 34
    b = ''
    kmax = 8
    for k in range(1, kmax + 1):
        y = yt + (kmax - k) * ch
        b += T(x0 - 10, y + ch / 2 + 4, f'k = {k}', fill=INK, text_anchor='end', font_weight='600')
        for d in range(1, DMAX + 2):
            x = x0 + (d - 1) * cw
            if d <= 3 * k or (k > d): lv = 'L1'  # k ≥ d/3 (Smyth, fully kernel-checked); k > d impossible -> same shade
            elif k <= 5:
                lv = lvl_at(last['rows'][k], d if d <= DMAX else 10 ** 6)
            else:
                lv = 'P' if d <= 32 else lvl_at(last['rows'][6], d if d <= DMAX else 10 ** 6)
                if d <= 32: lv = 'PL' if d >= 10 else 'L1'
            if k > d: f, s = '#fafafa', '#fafafa'
            else: f, s = LEVC.get(lv, ('#fff', '#000'))
            b += R(x + .5, y + .5, cw - 1, ch - 1, f, s, 'stroke-width="0.6"')
    yb = yt + kmax * ch
    for d in (1, 10, 20, 32, 41, 44, 50, 60, 70, 75, 80, 90, 100):
        x = x0 + (d - 1) * cw + cw / 2
        b += L(x, yb, x, yb + 5, MUTE) + T(x, yb + 18, d, fill=MUTE, text_anchor='middle', font_size='11')
    b += T(x0 + DMAX * cw + cw / 2 + 8, yb + 32, '>100', fill=MUTE, text_anchor='middle', font_size='11')
    b += T(x0 + 50 * cw, yb + 36, 'degree d', fill=MUTE, text_anchor='middle')
    # line d = 3k
    b += P([(x0 + 3 * k * cw, yt + (kmax - k + 1) * ch) for k in range(1, kmax + 1)] + [(x0 + 3 * kmax * cw, yt)], '#1e40af', 1.2).replace('fill="none"', 'fill="none" stroke-dasharray="3 3"')
    # annotations
    def ann(d, k, s, c='#b91c1c', dy=0):
        x = x0 + (d - 1) * cw; y = yt + (kmax - k) * ch
        return T(x, y - 4 + dy, s, fill=c, font_size='11', font_weight='600')
    b += ann(33, 4, 'open 33–40, 42–43') + ann(41, 4, '↓ 41 AI-refereed', '#15803d', -12)
    b += ann(44, 4, '44+ proved, partly in Lean', '#7c3aed', 0).replace(f'x="{x0 + 43 * cw:.1f}"', f'x="{x0 + 46 * cw:.1f}"')
    b += ann(33, 5, 'open 33–74 (73–74 float pass)')
    b += ann(40, 7, 'k ≥ 6: open above d = 32 (search) and right of d = 3k (Smyth); partly proved only far out (k ≤ d/38)', '#3f3f46', 22)
    lg = [('L1', 'fully kernel-checked'), ('PL', 'proved; partly in Lean'), ('P', 'proved (search / Arb), not in Lean'),
          ('R', 'proved + AI-refereed'), ('N', 'numerical only'), ('O', 'open'), ('A', 'partly proved')]
    for i, (lv, s) in enumerate(lg):
        x = x0 - 90 + i * 196
        b += R(x, 38, 16, 12, *LEVC[lv]) + T(x + 22, 49, s, fill=INK, font_size='11')
    b += T(x0 - 90, 24, 'Proved region now (13 Dec 10:45): k roots inside × degree d, non-reciprocal', fill=INK, font_size='16', font_weight='700')
    b += T(x0 + 800, 24, 'dashed = d = 3k (k ≥ d/3 left of it). AI-only, unrefereed except where marked.', fill=MUTE, font_size='11')
    return svg(W, H, b, 'Proved region, k versus d')

def chart_leanrows(W=1440, H=440):
    x0, x1, yt = 200, 760, 60; rh = 38
    b = ''
    for v in (0, 25, 50, 75, 100):
        x = x0 + v / 100 * (x1 - x0)
        b += L(x, yt - 6, x, yt + len(leanrows) * rh, GRID) + T(x, yt + len(leanrows) * rh + 16, f'{v} %', fill=MUTE, text_anchor='middle')
    for i, (name, a, n, note) in enumerate(leanrows):
        y = yt + i * rh
        full = note.startswith('fully') or 'fully kernel-checked' in note.split(';')[0]
        b += T(x0 - 10, y + 20, name, fill=INK, text_anchor='end', font_weight='600')
        b += R(x0, y + 6, (x1 - x0) * n / 100, 22, '#3b82f6' if n == 100 else '#a78bfa')
        b += R(x0, y + 6, (x1 - x0) * a / 100, 22, 'none', INK, 'stroke-width="1.2" stroke-dasharray="3 2"')
        b += T(x0 + (x1 - x0) * n / 100 + 8, y + 22, f'{a} → {n} %', fill=INK, font_weight='600')
        b += T(x1 + 90, y + 22, note, fill=MUTE)
    b += T(40, 24, 'Lean progress per row (BoydAssembly2 v25, 13 Dec 10:01)', fill=INK, font_size='16', font_weight='700')
    b += T(40, 42, 'Bar = share of the row\'s logical steps formalised (STATUS.md per-row table), not effort. Dashed box = before the Lean team (BoydAssembly). Blue = no hypothesis left.', fill=MUTE)
    return svg(W, H, b, 'Lean progress per row')

charts = {'open-degrees-over-time': chart_open(), 'lean-coverage-over-time': chart_lean(), 'agents-over-time': chart_agents(),
          'proved-region-k-vs-d': chart_region(), 'lean-progress-per-row': chart_leanrows()}
for k, v in charts.items():
    open(os.path.join(SNAP, k + '.svg'), 'w', encoding='utf-8').write('<?xml version="1.0" encoding="UTF-8"?>\n' + v + '\n')
json.dump({'note': 'AI-only, unrefereed. Built 13 Dec 2026 ~10:50 from the scrubber data (artifact 5f8d92f4…, T3TimeB-Scrubber-tln1), lean-team/STATUS.md, K45CERTS.md, T6.md, K4-OPUC-REFEREE.md, search/SEARCH-LOG.md and the Claude Code logs (hourly counts).',
           'steps': series, 'lean_milestones': lean_ms, 'k3_stages_kernel': k3stages, 'lean_rows': leanrows,
           'agents_per_hour_local': {t.strftime('%Y-%m-%dT%H'): v for t, v in sorted(agents.items())}},
          open(os.path.join(SNAP, 'data.json'), 'w', encoding='utf-8'), ensure_ascii=False, indent=1)

# ---------------- 4. History artboard ----------------
order = ['proved-region-k-vs-d', 'open-degrees-over-time', 'lean-progress-per-row', 'lean-coverage-over-time', 'agents-over-time']
def scaled(s):  # fit 1440 wide charts in the 1472 content width
    return s
blocks = '\n'.join(f'<div style="border:1px solid #e4e4e7;border-radius:10px;padding:12px;background:#ffffff">{charts[k]}</div>' for k in order)
hist_rows = ''.join(
    f'<div style="display:flex;gap:16px;padding:6px 0;border-top:1px solid #f4f4f5;font-size:14px;line-height:1.4"><div style="width:130px;flex:none;color:#52525b;font-variant-numeric:tabular-nums">{esc(r["label"])}</div><div style="flex:1">{esc(r["head"])}</div><div style="width:200px;flex:none;color:#52525b;text-align:right">k4 {r["open"][4]} · k5 {r["open"][5]} open</div></div>'
    for r in series[-16:][::-1])
art = f'''<!doctype html>
<html lang="en">
<head>
<meta charset="utf-8">
<title>Boyd history and graphs, 13 Dec</title>
<script src="./support.js"></script>
</head>
<body>
<x-dc>
<helmet>
<style>
body{{margin:0;background:#ffffff}}
a{{color:#2563eb}}a:hover{{color:#1e40af}}
</style>
</helmet>
<div style="width:1600px;box-sizing:border-box;padding:48px 64px;background:#ffffff;font-family:system-ui,sans-serif;color:#18181b;display:flex;flex-direction:column;gap:24px">
<div style="display:flex;flex-direction:column;gap:8px">
<h1 style="margin:0;font-size:34px;font-weight:700">Boyd's guess, 8–13 Dec: history in graphs</h1>
<div style="font-size:15px;color:#52525b;max-width:1300px">State 13 Dec 2026, about 10:45. AI-only, unrefereed unless marked. Proved: every k for d ≤ 32 (exact search); k = 2, 3 all d; k = 4 at d = 41 (coupled bound, AI-refereed: sound with fixes) and d ≥ 44; k = 5 d ≥ 75; k ≥ d/3; k = 1; reciprocal. Open: k = 4 at 33–40, 42–43; k = 5 at 33–74. Lean (BoydAssembly2 v25) fully kernel-checks |P(0)| ≥ 2, k ≥ d/3, k = 1 for d ≥ 32, the search for d ≤ 9 and k = 2 at d = 32–41; everything else is a stated hypothesis.</div>
</div>
{blocks}
<div style="display:flex;flex-direction:column;gap:4px">
<h2 style="margin:0 0 6px 0;font-size:22px;font-weight:700">Last 16 events (newest first)</h2>
{hist_rows}
</div>
<div style="font-size:12px;color:#71717a">Sources: scrubber data on this canvas; lean-team STATUS.md, K45CERTS.md, T6.md, TREES.md, AUDIT.md; K4-OPUC-REFEREE.md; search/SEARCH-LOG.md; region.log; hourly counts from the local Claude Code logs. Same graphs as SVG in board/snapshots/2026-12-13/.</div>
</div>
</x-dc>
<script type="text/x-dc" data-dc-script data-props='{{"$preview":{{"width":1600,"height":3000}}}}'>
class Component extends DCLogic {{
renderVals() {{
return {{}};
}}
}}
</script>
</body>
</html>
'''
open(os.path.join(ART, 'HistoryGraphs-1213.dc.html'), 'w', encoding='utf-8').write(art)
print('steps', len(D['steps']), 'miles', D['miles'])
print('last open', series[-1]['open'], 'L1', series[-1]['L1'], 'PL', series[-1]['PL'], 'cells', series[-1]['cells'])
print('agents peak', max(m + s for m, s in agents.values()))
