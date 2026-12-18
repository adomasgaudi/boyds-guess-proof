"""Check the published records with Python 3. No Lean execution."""
from hashlib import sha256
from pathlib import Path
import re
import sys

here = Path(__file__).resolve().parent


def read(name):
    return (here / name).read_text(encoding="utf-8")


def require(ok, message):
    if not ok:
        raise SystemExit(message)


def verify_files(root, manifest):
    for line in read(manifest).splitlines():
        digest, name = line.split("  ", 1)
        require(sha256((root / name).read_bytes()).hexdigest() == digest,
                "SHA-256 mismatch in " + name)


def headers(name):
    entries = re.findall(r"^theorem (\w+) (\(P : Polynomial ℤ\).*? := by)$", read(name), re.M | re.S)
    return dict(entries)


verify_files(here, "SHA256SUMS")
questions = headers("questions.txt")
proofs = headers("proofs.txt")
accepted = read("accepted.txt")
passed = re.findall(r"^PASS RegionsAudit\.(\w+)$", accepted, re.M)
require(len(questions) == len(passed) == 11 and set(questions) == set(passed),
        "Unexpected accepted names")
for name, header in questions.items():
    require(proofs.get(name) == header, "Header mismatch for " + name)

old = headers("mismatch.txt")["reciprocal"]
require(old == questions["reciprocal"], "First source header differs")
extra = "    (hd : 4 ≤ P.natDegree)\n"
control = headers("control.txt")["reciprocal"]
require(control.count(extra) == 1 and control.replace(extra, "") == old,
        "Unexpected control change")
for file in ("control.txt", "mismatch.txt"):
    record = read(file)
    for pin in accepted.splitlines()[1:3] + [accepted.splitlines()[4]]:
        require(pin in record, "Changed comparison input in " + file)
    require("do not match: 'RegionsAudit.reciprocal'" in record and "exit 1" in record,
            "Missing rejection in " + file)
print("Published hashes, 11 source headers and PASS names, and both rejection records agree.")

if len(sys.argv) == 2:
    root = Path(sys.argv[1])
    verify_files(root, "sources.sha256")
    for path in here.glob("*.txt"):
        lines = read(path.name).splitlines()
        for i, line in enumerate(lines):
            if not line.startswith("=== "):
                continue
            _, name, span, _ = line.split()
            a, b = map(int, span.split("-"))
            raw = (root / name).read_bytes()
            source = raw.decode("utf-16" if raw.startswith(b"\xff\xfe") else "utf-8")
            require(lines[i+1:i+2+b-a] == source.splitlines()[a-1:b],
                    "Different source text in " + line)
    print("Original file hashes and excerpt lines agree.")
