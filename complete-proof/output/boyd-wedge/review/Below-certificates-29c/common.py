"""Paths for the compact 29-row build."""

import json
import sys
from pathlib import Path

HERE = Path(__file__).resolve().parent
REVIEW = HERE.parent
SHARED = REVIEW / "Below-certificates"
OLD = REVIEW / "Below-certificates-29"
GENERATED = HERE / "generated"
COLUMNS = OLD / "columns-29.json"
COUNT = 29

sys.dont_write_bytecode = True
sys.path.append(str(SHARED))


def load(path):
    return json.loads(Path(path).read_text(encoding="utf-8"))


def write(path, text):
    path.parent.mkdir(parents=True, exist_ok=True)
    if not path.is_file() or path.read_text(encoding="utf-8") != text:
        path.write_text(text, encoding="utf-8")
