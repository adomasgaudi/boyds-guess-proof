# appends one degree summary to SEARCH-LOG.md (search state files + certify output)
import json, sys
d = int(sys.argv[1]); nodes = 0; sec = 0.0; fb = 0; nq = 0
for w in range(6):
    s = json.load(open('runs/boyd-%d.W6.w%d.jsonl.state.json' % (d, w))); assert s['done']
    nodes += s['nodes']; sec += s['secTotal']; fb += s['numFallback']; nq += s['numNegQ']
c = json.loads([l for l in open('runs/certify-%d.txt' % d) if l.startswith('{')][-1])
ok = c['in_disc_equals_generated'] and c['generated_all_found_by_search'] and c['other_factors_all_certified_outside']
line = '| %d | %d | %.0f | %d | %d | %d | %s | %s | %s | %s |' % (d, nodes, sec, c['survivors'], c['in_disc'], c['other_factors'], c['other_factors_all_certified_outside'], c['in_disc_equals_generated'], 'fallback %d, negQ %d' % (fb, nq), 'PROVED' if ok and fb == 0 and nq == 0 else 'CHECK')
open('SEARCH-LOG.md', 'a').write(line + '\n'); print(line)
