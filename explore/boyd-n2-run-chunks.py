r"""Chunked, resumable driver for boyd-n2-certify.py (BOYD-N2 section 8).
usage: TSPLIT=19/20 JJ=2 python boyd-n2-run-chunks.py N1 CASE PER_CHUNK_SECONDS TOTAL_SECONDS
State file boyd-n2-chunks-N1-CASE-jJ.json: {prefix: status}; status in {open, CLOSED, SPLIT, NOT_CLOSED}.
A chunk that times out is SPLIT into its certified children 6 levels deeper (listing run = same DFS with the same
certified prunes); a SPLIT chunk is closed iff all its children are.  The case is closed iff every leaf is CLOSED.
"""
import sys, os, json, subprocess, time

PY = os.path.expanduser(r"~/.claude/math-venv/Scripts/python.exe")
N1, CASE, PER, TOTAL = sys.argv[1], sys.argv[2], float(sys.argv[3]), float(sys.argv[4])
J = os.environ.get("JJ", "2")
ST = f"boyd-n2-chunks-{N1}-{CASE}-j{J}.json"
LOG = f"boyd-n2-chunks-{N1}-{CASE}-j{J}.log"


def run(prefix, listd=0, timeout=PER):
    env = dict(os.environ, PREFIX=",".join(map(str, prefix)), LISTD=str(listd))
    try:
        out = subprocess.run([PY, "boyd-n2-certify.py", N1, CASE, "80"], env=env, capture_output=True, text=True,
                             timeout=timeout).stdout
    except subprocess.TimeoutExpired:
        return "TIMEOUT", None
    if listd:
        fn = f"boyd-n2-chunks-{N1}-{CASE}.txt"
        kids = [[int(x) for x in l.split(",") if x != ""] for l in open(fn).read().split("\n") if l.strip()]
        os.remove(fn)
        if "unproved" in out and "not re-proved=0" not in out:
            return "BAD", None
        return "LISTED", kids
    if "CLOSED (certified)" in out and "not re-proved=0" in out:
        line = [l for l in out.split("\n") if l.startswith("nodes=")][0]
        return "CLOSED", line
    if "NOT CLOSED" in out:
        return "NOT_CLOSED", [l for l in out.split("\n") if "survivor" in l][:3]
    return "ERROR", out[-500:]


def main():
    t0 = time.time()
    st = json.load(open(ST)) if os.path.exists(ST) else {}
    if not st:
        status, kids = run([], listd=10, timeout=600)
        assert status == "LISTED", status
        st = {",".join(map(str, k)): "open" for k in kids}
        st["__root__"] = "SPLIT"
    log = open(LOG, "a")
    while time.time() - t0 < TOTAL:
        todo = [k for k, v in st.items() if v == "open"]
        if not todo:
            break
        k = todo[0]
        pre = [int(x) for x in k.split(",") if x != ""]
        status, info = run(pre)
        if status == "TIMEOUT":
            s2, kids = run(pre, listd=len(pre) + 6, timeout=600)
            if s2 == "LISTED":
                st[k] = "SPLIT"
                for kid in kids:
                    st[",".join(map(str, kid))] = "open"
                log.write(f"[{k}] TIMEOUT -> SPLIT into {len(kids)}\n")
            else:
                log.write(f"[{k}] TIMEOUT, split failed ({s2})\n")
                break
        else:
            st[k] = status if status in ("CLOSED", "NOT_CLOSED") else "open"
            log.write(f"[{k}] {status} {info}\n")
            if status not in ("CLOSED", "NOT_CLOSED"):
                break
        log.flush()
        json.dump(st, open(ST, "w"))
    json.dump(st, open(ST, "w"))
    leaves = {k: v for k, v in st.items() if v != "SPLIT"}
    nc = sum(v == "CLOSED" for v in leaves.values())
    nn = sum(v == "NOT_CLOSED" for v in leaves.values())
    no = sum(v == "open" for v in leaves.values())
    print(f"N1={N1} case={CASE} j={J}: leaves={len(leaves)} closed={nc} not_closed={nn} open={no}  "
          + ("CASE CLOSED (certified)" if nc == len(leaves) else ""))


if __name__ == "__main__":
    main()
