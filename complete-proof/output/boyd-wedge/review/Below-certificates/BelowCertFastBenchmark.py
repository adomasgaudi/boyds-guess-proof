"""Replay the frozen row-65 pack with guarded kernel checks and measure peak RSS."""

import argparse
from pathlib import Path
import re
import subprocess
import sys
import time

ROOT = Path(__file__).resolve().parent
LEAF = re.compile(
    r"(?P<header>private theorem (?P<name>c\d+Sector[NP]\d+) : Cell "
    r"(?P<sign>\(-?1\)|1) (?P<radius>⟨\d+, \d+⟩) "
    r"⟨(?P<lo>\d+), (?P<hi>\d+)⟩ "
    r"(?P<harmonics>row\d+Harmonics) (?P<weights>row\d+Weights) "
    r"(?P<target>\(?-?\d+\)?) :=)\n"
    r"  cell_certificate hHarm hWeights \(by decide\) (?P<centered>true|false) "
    r"\(by decide \+kernel\)"
)


def emit(source, batched):
    original = source.read_text(encoding="utf-8")
    original = original.replace(
        "namespace BoydClean.BelowCert",
        "import BelowCertFastSound\n\nnamespace BoydClean.BelowCert.Fast",
    )
    original = original.replace(
        "end BoydClean.BelowCert", "end BoydClean.BelowCert.Fast"
    )
    original = original.replace(
        "#print axioms BoydClean.BelowCert.", "#print axioms BoydClean.BelowCert.Fast."
    )
    if not batched:
        return LEAF.sub(
            lambda leaf: f"{leaf['header']}\n"
            f"  cell_certificate_fast hHarm hWeights (by decide) {leaf['centered']} "
            "(by decide +kernel)",
            original,
        )
    sections = re.split(r"(?=^-- Cap \d+\s*$)", original, flags=re.MULTILINE)
    for position in range(1, len(sections)):
        section = sections[position]
        leaves = list(LEAF.finditer(section))
        if not leaves:
            raise ValueError(f"No original cells in pack section {position}")
        first = leaves[0]
        cap = first["name"].split("Sector")[0]
        fixed = ("radius", "target", "harmonics", "weights")
        if any(leaf[key] != first[key] for leaf in leaves for key in fixed):
            raise ValueError(f"Inconsistent cap inputs at {cap}")
        witnesses = ",\n  ".join(
            f"⟨{leaf['sign']}, {leaf['lo']}, {leaf['hi']}, {leaf['centered']}⟩"
            for leaf in leaves
        )
        check = (
            f"private def {cap}Witnesses : List Witness := [\n  {witnesses}]\n\n"
            f"private theorem {cap}All : cellsOK {first['radius']} "
            f"{first['harmonics']} {first['weights']} ({first['target']}) "
            f"{cap}Witnesses = true := by decide +kernel\n\n"
        )
        section = section[: first.start()] + check + section[first.start() :]
        sections[position] = LEAF.sub(
            lambda leaf: f"{leaf['header']}\n"
            f"  cell_of_cellsOK hHarm hWeights {cap}All (by decide) "
            f"(centered := {leaf['centered']})",
            section,
        )
    return "".join(sections)


def stage_with_memory(module):
    import psutil

    start = time.monotonic()
    proc = subprocess.Popen([sys.executable, "-B", "stage.py", module, "--retry"], cwd=ROOT)
    root = psutil.Process(proc.pid)
    peak = 0
    while proc.poll() is None:
        running = []
        try:
            children = root.children(recursive=True)
        except psutil.NoSuchProcess:
            break
        for child in children:
            try:
                if child.name().lower() == "lean.exe":
                    running.append(child.memory_info().rss)
            except psutil.Error:
                pass
        peak = max(peak, sum(running))
        time.sleep(0.25)
    print(f"Lean peak sampled working set {peak / 1024**2:.0f} MiB", flush=True)
    print(f"Guard, compiler, and measurement elapsed {time.monotonic()-start:.2f} s", flush=True)
    return proc.wait()


def main():
    parser = argparse.ArgumentParser(description="Benchmark the fast checker on a frozen pack")
    parser.add_argument("--per-cell", action="store_true", help="prove each cell separately")
    parser.add_argument("--stage", action="store_true", help="measure a guarded Lean check")
    args = parser.parse_args()
    source = ROOT / "generated" / "BelowCertR65Pack001.lean"
    module = "BelowCertFastR65Pack001" + ("PerCell" if args.per_cell else "")
    target = ROOT / "generated" / f"{module}.lean"
    code = emit(source, not args.per_cell)
    if "cell_certificate hHarm" in code or len(LEAF.findall(source.read_text(encoding="utf-8"))) != 285:
        raise ValueError("Did not transform all 285 frozen leaves")
    target.write_text(code, encoding="utf-8")
    print(f"{target.name}: 285 frozen cells", flush=True)
    if args.stage:
        return stage_with_memory(module)
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
