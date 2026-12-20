"""Combine the file-level and declaration-level measurements into
t3-live-status/proof-structure/dependency-closure.json."""
import json, sys
from datetime import datetime, timezone
from pathlib import Path
HERE = Path(__file__).resolve().parents[1]
CODING = HERE.parents[3]
sys.path.insert(0, str(HERE / "tools"))
from cone import SLIM

def main():
    fc = json.loads((HERE / "results/closure.json").read_text(encoding="utf-8"))
    dm = json.loads((HERE / "declscan/decl-measure.json").read_text(encoding="utf-8"))
    rb = [json.loads(l) for l in (HERE / "results/rebuild.jsonl").read_text(encoding="utf-8").splitlines() if l.strip()]
    last = {}
    for r in rb: last[r["module"]] = r["exit"]
    final_ok = last.get("BelowCertificates29Native") == 0
    manifest = json.loads((SLIM / "lake-manifest.json").read_text(encoding="utf-8"))
    rev = next(p["rev"] for p in manifest["packages"] if p["name"] == "mathlib")
    def level(x):
        return dict(chars=x["total"]["chars"], lines=x["total"]["lines"], files=x["total"]["modules"],
                    mathlib=dict(chars=x["mathlib"]["chars"], lines=x["mathlib"]["lines"], files=x["mathlib"]["modules"]),
                    core=dict(chars=x["core"]["chars"], lines=x["core"]["lines"], files=x["core"]["modules"]),
                    projectFiles=x["files"])
    d = dm["declLevel"]
    out = dict(
        root="BoydClean.boyd_nonreciprocal_units_29_native",
        mathlibRev=rev,
        toolchain=(SLIM / "lean-toolchain").read_text().strip(),
        pageChars=3000,
        fileLevel=dict(**level(fc["before"]),
            meaning="Every Mathlib, package and Lean core file in the transitive import closure of the 410 hand-written "
                    "files of the compiled 29-row cone, as published today. Whole files count, used or not."),
        fileLevelMinimized=dict(**level(fc["after"]), verified=final_ok,
            folder="output/boyd-wedge/review/Below-minimports",
            meaning="The same cone after import minimization (copy in Below-minimports). Verified means every changed "
                    "module and everything downstream recompiled, ending with the final export."),
        declLevel=dict(chars=d["chars"], lines=d["lines"], decls=d["decls"], pages=round(d["chars"] / 3000, 1),
                       sourceRanges=d["sourceRanges"], files=d["modules"], withoutRange=d["withoutRange"],
            meaning="Source text of the Mathlib, package and Lean core declarations that the final theorem's proof term "
                    "reaches, following every constant in types and values. Each declaration's source range counts once; "
                    "generated lemmas count as their parent declaration."),
        ourDeclLevel=dict(chars=dm["ourDeclLevel"]["chars"], lines=dm["ourDeclLevel"]["lines"],
                          decls=dm["ourDeclLevel"]["decls"], files=dm["ourDeclLevel"]["modules"]),
        byArea=[dict(area=a["area"], chars=a["chars"], lines=a["lines"], decls=a["ranges"]) for a in dm["byArea"][:30]],
        byPackage=[dict(area=a["area"], chars=a["chars"], lines=a["lines"], decls=a["ranges"]) for a in dm["byPackage"]],
        measuredAt=datetime.now(timezone.utc).isoformat(timespec="seconds"),
        reproduce="output/boyd-wedge/review/Below-minimports/README.md",
    )
    target = CODING / "t3-live-status/proof-structure/dependency-closure.json"
    target.parent.mkdir(parents=True, exist_ok=True)
    target.write_text(json.dumps(out, indent=1, ensure_ascii=False) + "\n", encoding="utf-8")
    print(target, "verified" if final_ok else "NOT YET VERIFIED")
    print(json.dumps({k: out[k] for k in ("fileLevel", "fileLevelMinimized", "declLevel")}, indent=1)[:1500])

if __name__ == "__main__":
    main()
