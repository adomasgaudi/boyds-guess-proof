#!/usr/bin/env python3
"""Bookkeeping only: run pending subtree jobs of the queued searches on NPROC cores for at most
<seconds>, then exit.  State = the .res files (written atomically by szsearch).  A run is the tree of
jobs rooted at 'root'; a job whose .res lists 'SUB s PENDING' has child jobs prefix+[s].
usage: driver.py <seconds> [--status]"""
import os, sys, time, subprocess, json
HERE = os.path.dirname(os.path.abspath(__file__))
NPROC = int(os.environ.get("SZ_NPROC", "2"))
TJOB = float(os.environ.get("SZ_TJOB", "45"))

def rundir(d, B, u):
    return os.path.join(HERE, "runs", f"d{d}_B{B}_u{u}")

def jobfile(rd, prefix):
    return os.path.join(rd, ("p_" + "_".join(map(str, prefix)) if prefix else "root") + ".res")

def parse(path):
    """returns (pending_subs, polys, stats) of one result file"""
    subs, polys, st = [], [], {}
    with open(path) as f:
        lines = f.read().split("\n")
    if not any(l.startswith("END ") for l in lines):
        raise RuntimeError("truncated result file " + path)
    for l in lines:
        if l.startswith("SUB ") and l.endswith("PENDING"):
            subs.append(int(l.split()[1]))
        elif l.startswith("P "):
            polys.append(l[2:])
        elif l.startswith("END "):
            for kv in l.split()[1:]:
                k, v = kv.split("=")
                st[k] = v
    return subs, polys, st

def traverse(rd):
    """walk the job tree; returns (pending prefixes in DFS order, polys, totals)"""
    pending, polys = [], []
    tot = dict(nodes=0, leaves=0, cyc=0, surv=0, time=0.0, maxslack=0.0, files=0)
    stack = [()]
    while stack:
        p = stack.pop()
        f = jobfile(rd, p)
        if not os.path.exists(f):
            pending.append(p)
            continue
        subs, pl, st = parse(f)
        polys += pl
        tot["files"] += 1
        for k in ("nodes", "leaves", "cyc", "surv"):
            tot[k] += int(st[k])
        tot["time"] += float(st["time"])
        tot["maxslack"] = max(tot["maxslack"], float(st["maxslack"]))
        for s in reversed(subs):
            stack.append(p + (s,))
    return pending, polys, tot

def finish(rd, polys, tot):
    with open(os.path.join(rd, "survivors.txt.tmp"), "w") as f:
        f.write("\n".join(polys) + ("\n" if polys else ""))
    os.replace(os.path.join(rd, "survivors.txt.tmp"), os.path.join(rd, "survivors.txt"))
    with open(os.path.join(rd, "summary.json.tmp"), "w") as f:
        json.dump(tot, f)
    os.replace(os.path.join(rd, "summary.json.tmp"), os.path.join(rd, "summary.json"))

def queue():
    q = []
    for l in open(os.path.join(HERE, "queue.txt")):
        l = l.split("#")[0].split()
        if len(l) >= 3:
            q.append((int(l[0]), l[1], int(l[2])))
    return q

def status():
    for d, B, u in queue():
        rd = rundir(d, B, u)
        if os.path.exists(os.path.join(rd, "summary.json")):
            t = json.load(open(os.path.join(rd, "summary.json")))
            print(f"d={d} B={B} units={u}: COMPLETE nodes={t['nodes']} cpu={t['time']:.0f}s surv={t['surv']}")
        elif os.path.isdir(rd):
            pend, _, t = traverse(rd)
            print(f"d={d} B={B} units={u}: IN PROGRESS files={t['files']} pending_jobs={len(pend)} nodes={t['nodes']} cpu={t['time']:.0f}s")
        else:
            print(f"d={d} B={B} units={u}: not started")

def work(d, B, u, deadline):
    rd = rundir(d, B, u)
    os.makedirs(rd, exist_ok=True)
    if os.path.exists(os.path.join(rd, "summary.json")):
        return True
    exe = os.path.join(HERE, "szsearch" if d <= 44 and float(B) <= 2.2 else "szsearch_big")
    pending, polys, tot = traverse(rd)
    pending.reverse()            # pop() takes them in DFS order
    running = {}
    failed = False
    while True:
        now = time.time()
        while pending and len(running) < NPROC and deadline - now > 6 and not failed:
            p = pending.pop()
            T = min(TJOB, deadline - now - 4)
            cmd = [exe, str(d), B, str(u), f"{T:.1f}", jobfile(rd, p)] + [str(x) for x in p]
            running[subprocess.Popen(cmd)] = p
        if not running:
            break
        time.sleep(0.02)
        for pr in list(running):
            rc = pr.poll()
            if rc is None:
                continue
            p = running.pop(pr)
            if rc != 0:
                print(f"JOB FAILED rc={rc} d={d} B={B} prefix={p}", flush=True)
                failed = True
                continue
            subs, _, _ = parse(jobfile(rd, p))
            for s in reversed(subs):
                pending.append(p + (s,))
    if failed:
        sys.exit(1)
    if pending:
        return False
    pend, polys, tot = traverse(rd)
    assert not pend
    finish(rd, polys, tot)
    print(f"COMPLETE d={d} B={B} units={u} nodes={tot['nodes']} cpu={tot['time']:.0f}s leaves={tot['leaves']} cyc={tot['cyc']} surv={tot['surv']} maxslack={tot['maxslack']:.2g}", flush=True)
    return True

if __name__ == "__main__":
    if "--status" in sys.argv:
        status(); sys.exit(0)
    deadline = time.time() + float(sys.argv[1])
    for d, B, u in queue():
        if not work(d, B, u, deadline):
            pend, _, tot = traverse(rundir(d, B, u))
            print(f"PAUSED in d={d} B={B} units={u}: pending_jobs={len(pend)} done_files={tot['files']} nodes={tot['nodes']} cpu={tot['time']:.0f}s")
            sys.exit(0)
    print("QUEUE COMPLETE")
