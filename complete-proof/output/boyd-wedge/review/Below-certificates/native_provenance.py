"""Fingerprint explicit native libraries and guarded Lean artifacts."""

import hashlib
import json
import os
from pathlib import Path
import re

from axiom_audit import allowed


HERE = Path(__file__).resolve().parent
OBJECTS = HERE / "objects-native"
CODE = HERE / "native-code"
COLUMNS = HERE.parents[1] / "below-nine" / "proximity" / "columns.json"
TOOLCHAIN = HERE.parents[3] / "godel-monodromy" / "lean" / "lean-toolchain"
IMPORT = re.compile(r"^(?:(?:public|private|meta) )*import (?:all )?([\w.]+)\s*$", re.M)
PRINT = re.compile(r"^\s*#print axioms ([\w.]+)\s*$", re.M)
PRIVATE = re.compile(r"^_private\.[\w.]+?\.\d+\.")


def sha256(path):
    with Path(path).open("rb") as stream:
        return hashlib.file_digest(stream, "sha256").hexdigest()


def file_ref(path):
    path = Path(path).resolve()
    return {"path": str(path), "sha256": sha256(path)}


def matches(ref):
    return sha256(ref["path"]) == ref["sha256"]


def read_json(path):
    return json.loads(Path(path).read_text(encoding="utf-8"))


def write_json(path, value):
    tmp = path.with_name(f"{path.name}.{os.getpid()}.tmp")
    try:
        tmp.write_text(json.dumps(value, ensure_ascii=False, indent=2) + "\n", encoding="utf-8")
        tmp.replace(path)
    finally:
        tmp.unlink(missing_ok=True)


def library_manifest(path):
    return path.with_suffix(path.suffix + ".build.json")


def pin_library(path):
    path = Path(path).resolve()
    try:
        record = read_json(library_manifest(path))
        actual = file_ref(path)
        if record["library"] != actual:
            raise ValueError(f"{path.name} SHA-256 {actual['sha256']} does not match its build "
                             f"record {record['library']['sha256']}")
        if not record["sources"] or not all(matches(ref) for ref in record["sources"]):
            raise ValueError(f"{path.name} build source SHA-256 does not match")
    except (OSError, KeyError) as error:
        raise ValueError(f"Missing library provenance for {path.name}. Rebuild the checker.") from error
    expected = record["library"]["sha256"]
    pinned = CODE / "verified" / expected / path.name
    pinned.parent.mkdir(parents=True, exist_ok=True)
    if not pinned.is_file():
        payload = path.read_bytes()
        if hashlib.sha256(payload).hexdigest() != expected:
            raise ValueError(f"{path.name} changed while pinning its bytes")
        tmp = pinned.with_name(f"{pinned.name}.{os.getpid()}.tmp")
        try:
            tmp.write_bytes(payload)
            try:
                os.link(tmp, pinned)
            except FileExistsError:
                pass
        finally:
            tmp.unlink(missing_ok=True)
    if sha256(pinned) != expected:
        raise ValueError(f"{pinned} SHA-256 does not match its build record")
    return {**record, "loaded": file_ref(pinned)}


def normalized_declaration(name):
    return PRIVATE.sub("", name).removesuffix("✝")


def audit_matches(expected, names):
    normalized = [normalized_declaration(name) for name in names]
    return len(expected) == len(names) == len(set(normalized)) and all(
        name == query or (not query.startswith("BoydClean.") and name.endswith("." + query))
        for query, name in zip(expected, normalized, strict=True)
    )


def expected_export(module):
    row = re.fullmatch(r"BelowCertR(\d{2})(Circles|Inward)?Native", module)
    if row:
        component = {"Circles": "circles", "Inward": "inward", None: "certificate"}[row[2]]
        return f"BoydClean.BelowCert.row{row[1]}_{component}_native"
    if module == "BelowCertificatesNative":
        return "BoydClean.boyd_nonreciprocal_units_native"
    return None


def receipt_path(object_path):
    return object_path.with_suffix(".audit.json")


def pass_line(module, object_hash):
    return f"Native audit PASS {module} sha256={object_hash}"


def valid_inputs(record):
    libs = record["libraries"]
    refs = [record["source"], record["columns"], record["toolchain"],
            *record["imports"].values()]
    for lib in libs:
        if lib["loaded"]["sha256"] != lib["library"]["sha256"] or not lib["sources"]:
            return False
        refs.extend([lib["loaded"], lib["library"], *lib["sources"]])
    return all(matches(ref) for ref in refs)


def snapshot(source, libraries):
    payload = source.read_bytes()
    text = payload.decode("utf-8-sig")
    roots = [Path(p) for p in os.environ["LEAN_PATH"].split(os.pathsep)]
    imports = {}
    for name in IMPORT.findall(text):
        relative = Path(*name.split(".")).with_suffix(".olean")
        path = next((base / relative for base in roots if (base / relative).is_file()), None)
        if path is not None:
            imports[name] = file_ref(path)
    expected = PRINT.findall(text)
    export = expected_export(source.stem)
    if export is not None and export not in expected:
        raise ValueError(f"Missing required native audit for {export}")
    return {
        "module": source.stem,
        "source": {"path": str(source.resolve()), "sha256": hashlib.sha256(payload).hexdigest()},
        "columns": file_ref(COLUMNS),
        "toolchain": file_ref(TOOLCHAIN), "imports": imports, "libraries": libraries,
        "expected": expected,
    }


def audited_native(module, declaration=None, *, source=None, libraries=None, verified=None):
    if verified is None:
        verified = {}
    if module not in verified:
        # A cycle or incomplete publication is never eligible for cache reuse.
        verified[module] = None
        path = OBJECTS / (module + ".olean")
        try:
            receipt = read_json(receipt_path(path))
            object_hash = sha256(path)
            axioms = receipt["axioms"]
            if (receipt["module"] == module and receipt["exit"] == 0
                    and receipt["object_sha256"] == object_hash
                    and receipt["pass"] == pass_line(module, object_hash)
                    and audit_matches(receipt["expected"], list(axioms))
                    and all(allowed(a, True) for names in axioms.values() for a in names)
                    and valid_inputs(receipt)
                    and all(audited_native(name, verified=verified)
                            for name, ref in receipt["imports"].items()
                            if Path(ref["path"]).parent == OBJECTS)):
                verified[module] = receipt
        except (OSError, ValueError, KeyError, TypeError):
            pass
    receipt = verified[module]
    if receipt is None or not receipt["axioms"]:
        return False
    name = declaration or expected_export(module)
    return (
        (name is None or name in map(normalized_declaration, receipt["axioms"]))
        and (source is None or receipt["source"] == file_ref(source))
        and (libraries is None or libraries == [lib["library"]["path"] for lib in receipt["libraries"]])
    )


def linked_inputs(receipt):
    """Include the libraries inherited through audited native imports in the transcript."""
    libraries = {}
    seen = set()

    def collect(record):
        for library in record["libraries"]:
            libraries[library["loaded"]["path"]] = library
        for name, ref in record["imports"].items():
            path = Path(ref["path"])
            if path.parent != OBJECTS or name in seen:
                continue
            seen.add(name)
            try:
                child = read_json(receipt_path(path))
            except OSError:
                continue
            if child["object_sha256"] == ref["sha256"]:
                collect(child)

    collect(receipt)
    return list(libraries.values())
