# K4R: greedy pruning of a certificate file against a float-certificate ('all') region run (PLAYBOOK rule 6).  Writes
# file_pruned.json with the certificates that are kept.  Not part of any proof; the pruned set is then Arb-verified and the
# final check rerun with "Arb-proved only".   usage: python k4R_prune.py rows file.json d   |   (rows m <= 3 via k4R_region3)
import sys, json, os
import k4R_region3 as R
mode, fn, d = sys.argv[1], sys.argv[2], int(sys.argv[3])
raw = json.load(open(fn)); keep = list(range(len(raw))); tmp = fn.replace('.json', '_pruning.json')
def ok(idx):
    json.dump([raw[i] for i in idx], open(tmp, 'w')); return R.region(tmp, 4, d, 3, use_all=True, log=False)[0]
assert ok(keep)
for i in sorted(range(len(raw)), key=lambda i: -raw[i]['x0'] * 0 + raw[i]['x0']):   # try lowest design points first
    trial = [j for j in keep if j != i]
    if ok(trial): keep = trial
os.remove(tmp); out = fn.replace('.json', '_pruned.json'); json.dump([raw[i] for i in keep], open(out, 'w'))
print(fn, 'kept', len(keep), 'of', len(raw), [(raw[i]['n'], raw[i]['sig'], round(raw[i]['x0'], 4)) for i in keep], flush=True)
