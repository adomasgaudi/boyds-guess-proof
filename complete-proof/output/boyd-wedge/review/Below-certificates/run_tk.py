"""Serially stage a TK circle row and record compiler wall time and peak RAM."""

import argparse
import json
import os
from pathlib import Path
import re
import subprocess
import sys
import threading
import time

import psutil

HERE = Path(__file__).resolve().parent
COMPILER_TIME = re.compile(r"Lean compiler elapsed ([\d.]+) s")
MIB = 1024**2


def sample_compiler(process_id, done, peak):
    try:
        root = psutil.Process(process_id)
    except psutil.NoSuchProcess:
        return
    while not done.is_set():
        try:
            children = root.children(recursive=True)
        except psutil.Error:
            return
        for child in children:
            try:
                if child.name().lower() in {"lean.exe", "lean"}:
                    info = child.memory_info()
                    peak[0] = max(peak[0], getattr(info, "peak_wset", info.rss))
            except psutil.Error:
                continue
        done.wait(0.25)


def stage(module, transcript):
    start = time.monotonic()
    env = dict(os.environ, PYTHONIOENCODING="utf-8")
    while True:
        seconds = None
        peak = [0]
        done = threading.Event()
        with subprocess.Popen(
            [sys.executable, "-B", "stage.py", module],
            cwd=HERE, env=env, stdout=subprocess.PIPE, stderr=subprocess.STDOUT,
            encoding="utf-8", errors="replace",
        ) as process:
            sampler = threading.Thread(target=sample_compiler, args=(process.pid, done, peak))
            sampler.start()
            try:
                for line in process.stdout:
                    print(line, end="", flush=True)
                    transcript.write(line)
                    transcript.flush()
                    if match := COMPILER_TIME.search(line):
                        seconds = float(match[1])
                status = process.wait()
            finally:
                done.set()
                sampler.join()
        if status != 75:
            result = {"module": module, "status": status, "compiler_seconds": seconds,
                      "elapsed_seconds": round(time.monotonic()-start, 2),
                      "peak_lean_mib": round(peak[0]/MIB, 1)}
            print(json.dumps(result), flush=True)
            return result
        time.sleep(15)


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("row", type=int)
    parser.add_argument("--resume", action="store_true", help="reuse recorded successful modules")
    args = parser.parse_args()
    started = time.monotonic()
    base = f"BelowCertTKR{args.row:02}"
    manifest = json.loads((HERE / "generated" / (base + "Packs.json")).read_text(encoding="utf-8"))
    packs = sorted(manifest, key=lambda p: min(map(int, p["caps"])), reverse=True)
    modules = [base + "Harmonic"]
    for entry in packs:
        modules.extend((entry["arithmetic_module"], entry["cap_module"]))
    modules.append(base + "Circles")
    report = HERE / f"tk-row{args.row:02}-timing.json"
    log = HERE / f"tk-row{args.row:02}.log"
    records = {}
    row_started = time.time()
    prior_wall = 0
    if args.resume and report.exists():
        previous = json.loads(report.read_text(encoding="utf-8"))
        row_started = previous.get("started_at", log.stat().st_ctime)
        prior_wall = previous["elapsed_seconds"]
        for result in previous["modules"]:
            if result["status"] != 0:
                continue
            module = result["module"]
            obj = HERE / "objects" / f"{module}.olean"
            source = HERE / "generated" / f"{module}.lean"
            if obj.is_file() and source.is_file() and obj.stat().st_mtime_ns >= source.stat().st_mtime_ns:
                records[module] = result
    total_caps = sum(len(p["caps"]) for p in packs)
    total_cells = sum(sum(p["caps"].values()) for p in packs)
    with log.open("a" if args.resume else "w", encoding="utf-8") as transcript:
        for module in modules:
            if module in records:
                continue
            result = stage(module, transcript)
            records[module] = result
            summary = {
                "row": args.row, "started_at": row_started,
                "complete": len(records) == len(modules) and result["status"] == 0,
                "caps": total_caps, "cells": total_cells,
                "completed_caps": sum(len(p["caps"]) for p in packs
                                      if records.get(p["cap_module"], {}).get("status") == 0),
                "compiler_seconds": round(sum(r["compiler_seconds"] or 0
                                             for r in records.values()), 2),
                "elapsed_seconds": round(prior_wall + time.monotonic() - started, 2),
                "peak_lean_mib": max(r["peak_lean_mib"] for r in records.values()),
                "modules": list(records.values()),
            }
            pending = report.with_suffix(".pending")
            pending.write_text(json.dumps(summary, indent=2) + "\n", encoding="utf-8")
            pending.replace(report)
            if result["status"] != 0:
                return 1
    print(report, flush=True)
    return 0


if __name__ == "__main__":
    raise SystemExit(main())

