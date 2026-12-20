"""Generate per-module declaration scans (the full environment needs > 4 GiB)."""
from pathlib import Path
HERE = Path(__file__).resolve().parent
body = (HERE / "DeclScan.lean").read_text(encoding="utf-8")
head, rest = body.split("\nopen Lean\n", 1)
core = "open Lean\n" + rest

def scan(name, module, roots):
    text = core.replace('  let root := `BoydClean.boyd_nonreciprocal_units_29_native\n  unless env.contains root do throwError "missing {root}"\n  let mut seen : NameHashSet := {}\n  let mut stack : Array Name := #[root]\n',
        "  let roots : Array Name := #[" + ", ".join("`" + r for r in roots) + "]\n"
        "  let mut seen : NameHashSet := {}\n  let mut stack : Array Name := roots.filter env.contains\n"
        "  for r in roots do unless env.contains r do IO.println s!\"ROOT-MISSING {r}\"\n")
    text = text.replace('"declscan/decls.jsonl"', f'"declscan/parts/{name}.jsonl"')
    assert "roots" in text and "parts/" in text
    (HERE / "parts").mkdir(exist_ok=True)
    (HERE / "scans").mkdir(exist_ok=True)
    (HERE / "scans" / f"{name}.lean").write_text(f"import {module}\n\n" + text, encoding="utf-8")

glue = (HERE / "glue.txt").read_text().split() if (HERE / "glue.txt").exists() else []
scan("Integrated29", "Integrated29", ["BoydClean.boyd_nonreciprocal_units_29", *glue])
for i in range(1, 30):
    scan(f"R{i:02}", f"BelowCert29R{i:02}Native", [f"BoydClean.BelowCert.row29_{i:02}_certificate_native"])
