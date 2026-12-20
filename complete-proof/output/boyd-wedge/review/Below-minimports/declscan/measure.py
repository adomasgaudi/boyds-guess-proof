"""Measure the source size of the declarations reached by DeclScan and write
the Length page's dependency-closure.json. Usage: measure.py [--out PATH]"""
import json, re, sys
from collections import defaultdict
from datetime import datetime, timezone
from pathlib import Path
HERE = Path(__file__).resolve().parent
sys.path.insert(0, str(HERE.parent / "tools"))
from cone import ROOTS, CORE, SLIM, toolchain, ext_file, resolve, REVIEW, LIBRARY, CODING, count

def source_for(mod):
    top = mod.split('.')[0]
    if top in ROOTS or top in CORE:
        return ext_file(mod), 'external'
    if top == 'GodelMonodromy':
        return resolve(mod), 'project'
    return resolve(mod), 'project'

_text = {}
def lines_of(path):
    if path not in _text:
        t = path.read_bytes().decode('utf8').lstrip('\ufeff').replace('\r\n', '\n').replace('\r', '\n')
        _text[path] = t.split('\n')
    return _text[path]

def slice_chars(path, r):
    l0, c0, l1, c1 = r
    ls = lines_of(path)
    if l0 == l1:
        seg = ls[l0-1][c0:c1]
    else:
        seg = '\n'.join([ls[l0-1][c0:]] + ls[l0:l1-1] + [ls[l1-1][:c1]])
    return len(seg), l1 - l0 + 1

def area(mod, depth):
    parts = mod.split('.')
    return '.'.join(parts[:depth]) if len(parts) > depth else '.'.join(parts[:-1]) or parts[0]

def main():
    out = Path(sys.argv[sys.argv.index('--out')+1]) if '--out' in sys.argv else None
    merged = {}; prefixes = {}
    parts = sorted((HERE/'parts').glob('*.jsonl'))
    for part in parts:
        for l in part.read_text(encoding='utf8').splitlines():
            if l.strip():
                r = json.loads(l)
                (prefixes if r['k'] == 'prefix' else merged).setdefault(r['n'], r)
    rows = list(merged.values())
    for n, r in prefixes.items(): merged.setdefault(n, r)   # owner lookup only
    print(f"{len(parts)} scan parts, {len(rows)} distinct constants")
    AUX = re.compile(r'^(_.*|eq_\d+|eq_def|congr_simp|sizeOf_spec|match_\d+|proof_\d+|inj|injEq|'
                     r'noConfusion|noConfusionType|ctorIdx|rec|recOn|casesOn|below|brecOn|binductionOn|'
                     r'ibelow|induct|fun_cases|mutual_induct|eq_\d+_\w+|ctorElim|ctorElimType|hcongr_\d+|\w+_unfolding|splitter)$')
    def owner(n):
        parts = n.split('.')
        for i, c in enumerate(parts):
            if i and AUX.match(c):
                return '.'.join(parts[:i])
        return n
    unresolved = defaultdict(int); global UNRES; UNRES = []
    fixed = []
    for r in rows:
        o = owner(r['n'])
        if o != r['n']:
            base = merged.get(o)
            if (base is None or base['r'] is None) and o.startswith('_private.') and '.0.' in o:
                base = merged.get(o.split('.0.', 1)[1]) or base
            if base is None or base['r'] is None or not base['m']:
                UNRES.append(r['n']) if len(UNRES) < 40 else None
                unresolved['project' if r['m'] and r['m'].split('.')[0] not in ROOTS and r['m'].split('.')[0] not in CORE else 'external'] += 1
                r = dict(r, r=None)
            else:
                r = dict(r, m=base['m'], r=base['r'])
        fixed.append(r)
    rows = fixed
    spans = {}      # (module, range) -> (chars, lines)
    decls = defaultdict(int); noRange = defaultdict(int)
    for r in rows:
        m = r['m']
        if not m: continue
        kind = 'project' if m.split('.')[0] not in ROOTS and m.split('.')[0] not in CORE else 'external'
        decls[kind] += 1
        if r['r'] is None:
            noRange[kind] += 1; continue
        key = (m, tuple(r['r']))
        if key in spans: continue
        path, _ = source_for(m)
        if r['r'][2] > len(lines_of(path)):
            print('range outside source', r['n'], m, r['r']); noRange[kind] += 1; continue
        spans[key] = slice_chars(path, r['r'])
    tot = defaultdict(lambda: [0, 0, 0]); by3 = defaultdict(lambda: [0, 0, 0]); by2 = defaultdict(lambda: [0, 0, 0])
    pkg = defaultdict(lambda: [0, 0, 0]); modules = defaultdict(set)
    for (m, rg), (c, l) in spans.items():
        top = m.split('.')[0]
        kind = 'project' if top not in ROOTS and top not in CORE else 'external'
        for t in (tot[kind],): t[0] += c; t[1] += l; t[2] += 1
        modules[kind].add(m)
        if kind == 'external':
            for agg, key in ((by3, area(m, 3)), (by2, area(m, 2)), (pkg, top)):
                agg[key][0] += c; agg[key][1] += l; agg[key][2] += 1
    ext = tot['external']
    result = dict(
        root='BoydClean.boyd_nonreciprocal_units_29_native',
        declLevel=dict(chars=ext[0], lines=ext[1], decls=decls['external'], sourceRanges=ext[2],
                       pages=round(ext[0]/3000, 1), modules=len(modules['external']),
                       withoutRange=noRange['external'], auxWithoutReachedOwner=unresolved['external']),
        ourDeclLevel=dict(chars=tot['project'][0], lines=tot['project'][1], decls=decls['project'],
                          modules=len(modules['project'])),
        byPackage=[dict(area=k, chars=v[0], lines=v[1], ranges=v[2]) for k, v in sorted(pkg.items(), key=lambda x: -x[1][0])],
        byArea=[dict(area=k, chars=v[0], lines=v[1], ranges=v[2]) for k, v in sorted(by3.items(), key=lambda x: -x[1][0])],
        byArea2=[dict(area=k, chars=v[0], lines=v[1], ranges=v[2]) for k, v in sorted(by2.items(), key=lambda x: -x[1][0])],
    )
    json.dump(result, open(HERE/'decl-measure.json', 'w'), indent=1)
    if '--debug' in sys.argv: print(UNRES)
    print(json.dumps(result['declLevel']), json.dumps(result['ourDeclLevel']))
    for a in result['byArea'][:30]: print(a)
    return result

if __name__ == '__main__':
    main()
