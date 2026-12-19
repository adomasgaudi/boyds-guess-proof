"""Paths and exact input validation for the independent 29-row build."""

import json
import os
import re
import sys
from fractions import Fraction as Q
from hashlib import file_digest
from pathlib import Path

HERE = Path(__file__).resolve().parent
SHARED = HERE.parent / "Below-certificates"
CANDIDATE = HERE.parents[1] / "below-nine" / "lean-cert" / "columns-lean.json"
GENERATED = HERE / "generated"
COUNT = 29

sys.dont_write_bytecode = True
sys.path.append(str(SHARED))


def write(path, text):
    path.parent.mkdir(parents=True, exist_ok=True)
    if not path.is_file() or path.read_text(encoding="utf-8") != text:
        path.write_text(text, encoding="utf-8")


def dump(path, value):
    write(path, json.dumps(value, indent=2) + "\n")


def load(path):
    return json.loads(path.read_text(encoding="utf-8"))


def digest(path):
    with path.open("rb") as file:
        return file_digest(file, "sha256").hexdigest()


def witness_manifest():
    paths = [HERE / "columns-29.json", GENERATED / "factors.json"]
    paths.extend(GENERATED / f"row{i:02}_{kind}.json"
                 for i in range(1, COUNT + 1) for kind in ("scalar", "taylor"))
    return {path.relative_to(HERE).as_posix(): digest(path) for path in paths}


def below_normal():
    if os.name == "nt":
        import psutil
        psutil.Process().nice(psutil.BELOW_NORMAL_PRIORITY_CLASS)


def read_columns(path):
    from generate import C

    raw = load(path)
    fields = ("left", "upper", "a", "aSlope", "b", "width", "tilt", "head",
              "carlson", "anchor", "caps", "gamma", "weights", "open_upper")
    rows = [{key: row[key] for key in fields} for row in raw]
    assert len(rows) == COUNT
    boundary = Q(1, 9)
    for i, row in enumerate(rows, 1):
        upper = Q(row["upper"])
        caps = [tuple(map(Q, cap)) for cap in row["caps"]]
        assert Q(row["left"]) == boundary < upper, (i, boundary, upper)
        assert row["open_upper"] is (i == COUNT)
        assert len(caps) >= 3 and caps[0][0] == -C * upper and caps[1][0] == 0
        assert all(a[0] < b[0] for a, b in zip(caps, caps[1:]))
        assert caps[1][1] <= caps[0][1]
        assert row["weights"] and all(type(w) is int and w > 0 and p[0] > 0
                                      for p, w in row["weights"])
        assert all(type(g) is int for g in row["gamma"])
        boundary = upper
    assert boundary == Q(1, 3)
    return rows


def isolated(text):
    """Keep row names distinct even when both sets of objects are imported."""
    text = re.sub(r"\bBelowCertRowData\d{2}\b", "BelowCert29Rows", text)
    text = re.sub(r"\bBelowCert(?=R\d|TaylorR\d)", "BelowCert29", text)
    text = re.sub(r"\bTaylorR(?=\d)", "Taylor29R", text)
    return re.sub(r"\brow(\d{2})(?!\d)", r"row29_\1", text)
