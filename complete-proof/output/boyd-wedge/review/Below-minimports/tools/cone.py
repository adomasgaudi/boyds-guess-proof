"""Cone of the 29-row native export, resolved exactly as the Length page does,
plus the file-level external import closure (Mathlib + packages + core)."""
import json, re, sys, os
from pathlib import Path

CODING = Path(__file__).resolve().parents[5]
REVIEW = CODING / "output/boyd-wedge/review"
LIBRARY = CODING / "godel-monodromy/lean"
SLIM = CODING / "boyds-guess-proof-slim/lean"
DIRS = ['Below-certificates-29','Below-certificates-29/generated',
    'Below-certificates','Below-certificates/generated','Below-certificates/factors',
    'Below-certificates/factors/generated','Below-integration','Below-proximity',
    'Below-energy','Below-coefficients','Below-radial','Below-smyth',
    'Nine-integration','Nine-circles-lean','Nine-energy','Nine-exceptions',
    'Nine-factors-lean','Nine-margins','Nine-quartic','Nine-scalar','Nine-trace','Nine-weighted']
ROOTS = {'Mathlib':'mathlib','Batteries':'batteries','Aesop':'aesop','Qq':'Qq','ProofWidgets':'proofwidgets',
  'Plausible':'plausible','ImportGraph':'importGraph','LeanSearchClient':'LeanSearchClient'}
CORE = {'Init','Std','Lean','Lake'}

def header(text):
    text = text.lstrip('\ufeff'); names = []; depth = 0
    for line in text.split('\n'):
        code = ''; i = 0
        while i < len(line):
            if not depth and line.startswith('--', i): break
            if line.startswith('/-', i): depth += 1; i += 1; code += ' '
            elif depth and line.startswith('-/', i): depth -= 1; i += 1
            elif not depth: code += line[i]
            i += 1
        code = code.strip()
        if not code or re.fullmatch(r'module|prelude', code): continue
        m = re.match(r'^(?:(?:public|meta|private)\s+)*import\s+(?:all\s+)?(.*)$', code)
        if not m: break
        names += m.group(1).split()
    return names

def external(n): return n.split('.')[0] in ROOTS or n.split('.')[0] in CORE

def count(raw):
    t = raw.decode('utf8').replace('\r\n', '\n').replace('\r', '\n')
    chars = len(t) - len(re.findall(r'[\U00010000-\U0010ffff]', t))
    lines = t.count('\n') + (1 if t and not t.endswith('\n') else 0)
    return chars, lines

def toolchain():
    name = (SLIM/'lean-toolchain').read_text().strip().replace('/','--').replace(':','---')
    return Path.home()/'.elan/toolchains'/name/'src/lean'

_ext = {}
def ext_file(n):
    top = n.split('.')[0]
    if top in CORE:
        d = toolchain() / ('lake' if top == 'Lake' else '')
    else:
        d = SLIM/'.lake/packages'/ROOTS[top]
    return d.joinpath(*n.split('.')).with_suffix('.lean')

def ext_info(n):
    if n not in _ext:
        raw = ext_file(n).read_bytes()
        c, l = count(raw)
        _ext[n] = dict(chars=c, lines=l, imports=[x for x in header(raw.decode('utf8')) if external(x)],
                       core=n.split('.')[0] in CORE)
    return _ext[n]

def ext_closure(starts):
    seen = list(dict.fromkeys(s for s in starts if external(s))); s = set(seen)
    for n in seen:
        for d in ext_info(n)['imports']:
            if d not in s: s.add(d); seen.append(d)
    return seen

def measure(starts):
    tot = {'mathlib': [0,0,0], 'core': [0,0,0]}
    for n in ext_closure(starts):
        i = ext_info(n); t = tot['core' if i['core'] else 'mathlib']
        t[0] += 1; t[1] += i['chars']; t[2] += i['lines']
    return {k: dict(modules=v[0], chars=v[1], lines=v[2]) for k, v in tot.items()}

def resolve(mod, dirs=DIRS, review=REVIEW, library=LIBRARY):
    if '.' in mod:
        return library.joinpath(*mod.split('.')).with_suffix('.lean')
    c = [review/d/(mod+'.lean') for d in dirs if (review/d/(mod+'.lean')).is_file()]
    if not c: raise FileNotFoundError(mod)
    return c[0]

def cone(entry, res=resolve):
    seen = {entry: None}; order = [entry]; ext = {}
    for p in order:
        names = header(p.read_text(encoding='utf8'))
        ext[p] = [n for n in names if external(n)]
        for n in names:
            if external(n): continue
            q = res(n)
            if q not in seen: seen[q] = None; order.append(q)
    return order, ext

if __name__ == '__main__':
    entry = REVIEW/'Below-certificates-29/generated/BelowCertificates29Native.lean'
    order, ext = cone(entry)
    allstarts = [n for p in order for n in ext[p]]
    res = dict(files=len(order), measure=measure(allstarts),
               imports=sorted(set(allstarts)))
    per = {str(p.relative_to(CODING)): ext[p] for p in order}
    json.dump(dict(summary=res, per=per), open(sys.argv[1], 'w'), indent=1)
    print(json.dumps(res['measure']), res['files'])
    print(sorted(set(allstarts)))
