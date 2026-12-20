"""File-level import closure of the 29-row native cone, before (original
folders, resolved as the Length page does) and after (src/ copy).
Writes results/closure.json and prints a summary."""
import json, sys
from datetime import datetime, timezone
from pathlib import Path
HERE = Path(__file__).resolve().parents[1]
sys.path.insert(0, str(HERE / "tools"))
from cone import cone, header, external, measure, resolve, DIRS, REVIEW, CODING

SRC = HERE / "src"
def resolve_src(mod):
    if "." in mod:
        return SRC / "lean" / Path(*mod.split(".")).with_suffix(".lean")
    for d in DIRS:
        p = SRC / "review" / d / f"{mod}.lean"
        if p.is_file(): return p
    raise FileNotFoundError(mod)

def analyse(entry, res):
    order, ext = cone(entry, res)
    proj = {p: [res(n) for n in header(p.read_text(encoding="utf-8-sig")) if not external(n)] for p in order}
    memo = {}
    def closure(p):
        if p not in memo:
            s = {p}
            for q in proj[p]: s |= closure(q)
            memo[p] = s
        return memo[p]
    per = {}
    for p in order:
        cl = closure(p)
        m = measure([n for q in cl for n in ext[q]])
        per[p.stem] = dict(external=ext[p], mathlibModules=m["mathlib"]["modules"], mathlibChars=m["mathlib"]["chars"],
                           coreModules=m["core"]["modules"], coreChars=m["core"]["chars"])
    whole = measure([n for p in order for n in ext[p]])
    own = [p.read_bytes() for p in order]
    return dict(files=len(order), whole=whole, perModule=per)

def main():
    before = analyse(REVIEW / "Below-certificates-29/generated/BelowCertificates29Native.lean", resolve)
    after = analyse(SRC / "review/Below-certificates-29/generated/BelowCertificates29Native.lean", resolve_src)
    tot = lambda w: {k: w["mathlib"][k] + w["core"][k] for k in ("modules", "chars", "lines")}
    res = dict(measuredAt=datetime.now(timezone.utc).isoformat(timespec="seconds"),
               before=dict(files=before["files"], **before["whole"], total=tot(before["whole"])),
               after=dict(files=after["files"], **after["whole"], total=tot(after["whole"])),
               perModule={k: dict(before=before["perModule"][k], after=after["perModule"].get(k))
                          for k in before["perModule"]})
    (HERE / "results").mkdir(exist_ok=True)
    (HERE / "results/closure.json").write_text(json.dumps(res, indent=1), encoding="utf-8")
    print(json.dumps({k: res[k] for k in ("before", "after")}, indent=1))
    changed = {k: v for k, v in res["perModule"].items()
               if v["after"] and (v["before"]["mathlibModules"], v["before"]["coreModules"]) != (v["after"]["mathlibModules"], v["after"]["coreModules"])}
    free_b = [k for k, v in res["perModule"].items() if v["before"]["mathlibModules"] == 0]
    free_a = [k for k, v in res["perModule"].items() if v["after"] and v["after"]["mathlibModules"] == 0]
    initonly = [k for k, v in res["perModule"].items() if v["after"] and v["after"]["mathlibModules"] == 0 and v["after"]["coreModules"] < 600]
    print(len(changed), "modules with a smaller closure;", len(free_b), "Mathlib-free before,", len(free_a), "after;",
          len(initonly), "Init-only after")
    return res

if __name__ == "__main__":
    main()
